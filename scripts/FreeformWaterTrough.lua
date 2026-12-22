FreeformWaterTrough = {}

local FREEFORM_WATER_TROUGH_MOD_NAME = g_currentModName

local function getPastureManager()
    return g_currentMission ~= nil and g_currentMission.DerwenFieldPastures or nil
end

local function logInfo(text, ...)
    Logging.info("[FreeformPastures:WaterTrough] " .. tostring(text), ...)
end

local function clearActivationFoliage(self, spec)
    if not self.isServer or spec == nil or spec.clearAreaStartNode == nil or spec.clearAreaWidthNode == nil or spec.clearAreaHeightNode == nil then
        return
    end

    local x, _, z = getWorldTranslation(spec.clearAreaStartNode)
    local x1, _, z1 = getWorldTranslation(spec.clearAreaWidthNode)
    local x2, _, z2 = getWorldTranslation(spec.clearAreaHeightNode)

    -- Match the foliage-clearing part of GIANTS PlaceableClearAreas without
    -- deleting stones, tyre tracks or tipped material beneath movable kit.
    if FSDensityMapUtil ~= nil then
        if FSDensityMapUtil.removeFieldArea ~= nil then
            FSDensityMapUtil.removeFieldArea(x, z, x1, z1, x2, z2, false)
        end
        if FSDensityMapUtil.removeWeedArea ~= nil then
            FSDensityMapUtil.removeWeedArea(x, z, x1, z1, x2, z2)
        end
        if FSDensityMapUtil.clearDecoArea ~= nil then
            FSDensityMapUtil.clearDecoArea(x, z, x1, z1, x2, z2)
        end
    end
end

local rwsmApiSuccessLogged = false
local rwsmApiUnavailableLogged = false
local rwsmRainActiveLogged = false

local function validRainRate(value)
    value = tonumber(value)
    if value == nil or value ~= value or value < 0 or value > 1000 then
        return nil
    end
    return value
end

-- RWSM runs in an isolated mod environment. Its globals are therefore not
-- directly visible to Freeform Pastures. RWSM deliberately publishes the
-- cross-environment mission bridge at g_currentMission.rwsmVmtBridge; use its
-- exact precipitation state rather than probing RWSM implementation globals.
-- A nil return means the bridge is not ready, allowing the caller to use the
-- normal GIANTS weather fallback.
local function getRwsmRainfallMmPerHour(x, z)
    if g_modIsLoaded == nil or g_modIsLoaded["FS25_RealisticWaterSoilManagement"] ~= true then
        return nil, nil
    end
    if DerwenWeatherDemandAdapter == nil or type(DerwenWeatherDemandAdapter.getRwsmPrecipitationState) ~= "function" then
        return nil, nil
    end

    local state = DerwenWeatherDemandAdapter:getRwsmPrecipitationState()
    if state == nil then
        if not rwsmApiUnavailableLogged then
            rwsmApiUnavailableLogged = true
            Logging.warning(("[FreeformPastures:WaterTrough] RWSM is loaded but its public mission precipitation bridge is not available yet; using GIANTS "
                .. "weather fallback until the bridge becomes ready"))
        end
        return nil, nil
    end

    local rate = validRainRate(state.rateMMH)
    if rate == nil then
        return nil, nil
    end
    local label = string.lower(tostring(state.label or "dry"))
    if label ~= "rain" and label ~= "thunder" then
        rate = 0
    end

    if not rwsmApiSuccessLogged then
        rwsmApiSuccessLogged = true
        rwsmApiUnavailableLogged = false
        logInfo("RWSM rainfall source resolved through public mission bridge v%s: getPrecipitationState", tostring(state.bridgeVersion or "unknown"))
    end
    return rate, state.sourceDetail or "rwsmVmtBridge.getPrecipitationState"
end


function FreeformWaterTrough.prerequisitesPresent(specializations)
    return SpecializationUtil.hasSpecialization(FillUnit, specializations)
end

function FreeformWaterTrough.initSpecialization()
    local schema = Vehicle.xmlSchema
    schema:setXMLSpecializationType("FreeformWaterTrough")
    schema:register(XMLValueType.INT, "vehicle.freeformWaterTrough#fillUnitIndex", "Water fill unit index", 1)
    schema:register(XMLValueType.FLOAT, "vehicle.freeformWaterTrough#activationDistance", "Player activation distance", 3)
    schema:register(XMLValueType.FLOAT, "vehicle.freeformWaterTrough#movementTolerance", "Distance the trough may move before automatic deactivation", 1.5)
    schema:register(XMLValueType.INT, "vehicle.freeformWaterTrough#restoreRetryInterval", "Milliseconds between savegame relink attempts", 1000)
    schema:register(XMLValueType.NODE_INDEX, "vehicle.freeformWaterTrough.clearArea#startNode", "Foliage clear-area start node")
    schema:register(XMLValueType.NODE_INDEX, "vehicle.freeformWaterTrough.clearArea#widthNode", "Foliage clear-area width node")
    schema:register(XMLValueType.NODE_INDEX, "vehicle.freeformWaterTrough.clearArea#heightNode", "Foliage clear-area height node")
    UnloadTrigger.registerXMLPaths(schema, "vehicle.freeformWaterTrough.unloadTrigger")
    schema:register(XMLValueType.NODE_INDEX, "vehicle.freeformWaterTrough.waterPlane#node", "Water surface node; visible whenever the trough contains water")
    schema:register(XMLValueType.NODE_INDEX, "vehicle.freeformWaterTrough.marker#node", "Optional water marker parent node")
    schema:register(XMLValueType.STRING, "vehicle.freeformWaterTrough.marker#filename", "Water marker i3d file")
    schema:register(XMLValueType.FLOAT, "vehicle.freeformWaterTrough.marker#offsetX", "Marker X offset when no marker node is supplied", 0)
    schema:register(XMLValueType.FLOAT, "vehicle.freeformWaterTrough.marker#offsetY", "Marker Y offset when no marker node is supplied", 0)
    schema:register(XMLValueType.FLOAT, "vehicle.freeformWaterTrough.marker#offsetZ", "Marker Z offset when no marker node is supplied", 0)
    schema:register(XMLValueType.FLOAT, "vehicle.freeformWaterTrough.rainCollection#catchmentArea", "Open trough catchment area in square metres", 4.0)
    schema:register(XMLValueType.FLOAT, "vehicle.freeformWaterTrough.rainCollection#maxRainfallMmPerHour", "Rainfall equivalent at native rain scale 1.0", 8.0)
    schema:register(XMLValueType.FLOAT, "vehicle.freeformWaterTrough.rainCollection#efficiency", "Fraction of incident rainfall retained in the trough", 0.9)
    schema:register(XMLValueType.INT, "vehicle.freeformWaterTrough.rainCollection#updateInterval", "Milliseconds between rain collection applications", 5000)
    schema:setXMLSpecializationType()

    local saveSchema = Vehicle.xmlSchemaSavegame
    local shortSpecName = "freeformWaterTrough"
    local saveSpecName = shortSpecName
    if FREEFORM_WATER_TROUGH_MOD_NAME ~= nil and FREEFORM_WATER_TROUGH_MOD_NAME ~= "" then
        saveSpecName = FREEFORM_WATER_TROUGH_MOD_NAME .. "." .. shortSpecName
    end
    saveSchema:register(XMLValueType.BOOL, "vehicles.vehicle(?)." .. saveSpecName .. "#isActive", "Whether the water trough is linked to a Freeform pasture")
end

function FreeformWaterTrough.registerFunctions(vehicleType)
    SpecializationUtil.registerFunction(vehicleType, "getFreeformWaterTroughIsActive", FreeformWaterTrough.getFreeformWaterTroughIsActive)
    SpecializationUtil.registerFunction(vehicleType, "setFreeformWaterTroughActive", FreeformWaterTrough.setFreeformWaterTroughActive)
    SpecializationUtil.registerFunction(vehicleType, "getFreeformWaterTroughPlayerDistance", FreeformWaterTrough.getFreeformWaterTroughPlayerDistance)
    SpecializationUtil.registerFunction(vehicleType, "getIsFreeformWaterTroughPlayerInRange", FreeformWaterTrough.getIsFreeformWaterTroughPlayerInRange)
    SpecializationUtil.registerFunction(vehicleType, "updateFreeformWaterTroughVisuals", FreeformWaterTrough.updateFreeformWaterTroughVisuals)
    SpecializationUtil.registerFunction(vehicleType, "getFreeformWaterAvailable", FreeformWaterTrough.getFreeformWaterAvailable)
    SpecializationUtil.registerFunction(vehicleType, "getFreeformWaterCapacity", FreeformWaterTrough.getFreeformWaterCapacity)
    SpecializationUtil.registerFunction(vehicleType, "consumeFreeformWater", FreeformWaterTrough.consumeFreeformWater)
    SpecializationUtil.registerFunction(vehicleType, "clearFreeformWater", FreeformWaterTrough.clearFreeformWater)
    SpecializationUtil.registerFunction(vehicleType, "loadFreeformWaterTroughMarker", FreeformWaterTrough.loadFreeformWaterTroughMarker)
    SpecializationUtil.registerFunction(vehicleType, "onFreeformWaterTroughMarkerLoaded", FreeformWaterTrough.onFreeformWaterTroughMarkerLoaded)

    SpecializationUtil.registerFunction(vehicleType, "getIsFillTypeAllowed", FreeformWaterTrough.getIsFillTypeAllowed)
    SpecializationUtil.registerFunction(vehicleType, "getIsToolTypeAllowed", FreeformWaterTrough.getIsToolTypeAllowed)
    SpecializationUtil.registerFunction(vehicleType, "addFillLevelFromTool", FreeformWaterTrough.addFillLevelFromTool)
    SpecializationUtil.registerFunction(vehicleType, "getFreeCapacity", FreeformWaterTrough.getFreeCapacity)
end

function FreeformWaterTrough.registerEventListeners(vehicleType)
    SpecializationUtil.registerEventListener(vehicleType, "onLoad", FreeformWaterTrough)
    SpecializationUtil.registerEventListener(vehicleType, "onPostLoad", FreeformWaterTrough)
    SpecializationUtil.registerEventListener(vehicleType, "onDelete", FreeformWaterTrough)
    SpecializationUtil.registerEventListener(vehicleType, "onUpdate", FreeformWaterTrough)
    SpecializationUtil.registerEventListener(vehicleType, "onFillUnitFillLevelChanged", FreeformWaterTrough)
    SpecializationUtil.registerEventListener(vehicleType, "onReadStream", FreeformWaterTrough)
    SpecializationUtil.registerEventListener(vehicleType, "onWriteStream", FreeformWaterTrough)
    SpecializationUtil.registerEventListener(vehicleType, "saveToXMLFile", FreeformWaterTrough)
end

local function resolveSpec(self)
    local spec = nil
    if FreeformWaterTrough.SPEC_NAME ~= nil then
        spec = self["spec_" .. FreeformWaterTrough.SPEC_NAME]
    end
    if spec == nil and self.specializationNames ~= nil then
        for _, specializationName in ipairs(self.specializationNames) do
            if specializationName == "freeformWaterTrough" or string.sub(specializationName, -20) == ".freeformWaterTrough" then
                spec = self["spec_" .. specializationName]
                if spec ~= nil then
                    break
                end
            end
        end
    end
    return spec
end

function FreeformWaterTrough:onLoad(savegame)
    local spec = resolveSpec(self)
    if spec == nil then
        Logging.xmlError(self.xmlFile, "Unable to resolve Freeform water-trough specialization state")
        return
    end
    self.spec_freeformWaterTrough = spec
    spec.fillUnitIndex = self.xmlFile:getValue("vehicle.freeformWaterTrough#fillUnitIndex", 1)
    spec.activationDistance = self.xmlFile:getValue("vehicle.freeformWaterTrough#activationDistance", 3)
    spec.movementTolerance = self.xmlFile:getValue("vehicle.freeformWaterTrough#movementTolerance", 1.5)
    spec.restoreRetryInterval = self.xmlFile:getValue("vehicle.freeformWaterTrough#restoreRetryInterval", 1000)
    spec.restoreRetryTimer = 0
    spec.rainCatchmentArea = math.max(0, self.xmlFile:getValue("vehicle.freeformWaterTrough.rainCollection#catchmentArea", 4.0))
    spec.rainMaxMmPerHour = math.max(0, self.xmlFile:getValue("vehicle.freeformWaterTrough.rainCollection#maxRainfallMmPerHour", 8.0))
    spec.rainCollectionEfficiency = math.clamp(self.xmlFile:getValue("vehicle.freeformWaterTrough.rainCollection#efficiency", 0.9), 0, 1)
    spec.rainUpdateInterval = math.max(250, self.xmlFile:getValue("vehicle.freeformWaterTrough.rainCollection#updateInterval", 5000))
    spec.rainUpdateTimer = 0
    spec.rainPendingLitres = 0
    spec.totalRainCollectedLitres = 0
    spec.isActive = false
    spec.pastureKey = 0
    spec.registeredPastureKey = 0
    spec.linkX, spec.linkY, spec.linkZ = nil, nil, nil
    spec.pendingRestore = false
    spec.clearAreaStartNode = self.xmlFile:getValue("vehicle.freeformWaterTrough.clearArea#startNode", nil, self.components, self.i3dMappings)
    spec.clearAreaWidthNode = self.xmlFile:getValue("vehicle.freeformWaterTrough.clearArea#widthNode", nil, self.components, self.i3dMappings)
    spec.clearAreaHeightNode = self.xmlFile:getValue("vehicle.freeformWaterTrough.clearArea#heightNode", nil, self.components, self.i3dMappings)

    spec.waterPlaneNode = self.xmlFile:getValue("vehicle.freeformWaterTrough.waterPlane#node", nil, self.components, self.i3dMappings)

    spec.markerAnchorOwned = false
    spec.markerNode = self.xmlFile:getValue("vehicle.freeformWaterTrough.marker#node", nil, self.components, self.i3dMappings)
    if spec.markerNode == nil and self.isClient and self.rootNode ~= nil and self.rootNode ~= 0 then
        spec.markerNode = createTransformGroup("freeformWaterTroughMarker")
        link(self.rootNode, spec.markerNode)
        setTranslation(
            spec.markerNode,
            self.xmlFile:getValue("vehicle.freeformWaterTrough.marker#offsetX", 0),
            self.xmlFile:getValue("vehicle.freeformWaterTrough.marker#offsetY", 0),
            self.xmlFile:getValue("vehicle.freeformWaterTrough.marker#offsetZ", 0)
        )
        spec.markerAnchorOwned = true
    end
    spec.markerSharedLoadRequestId = nil
    spec.markerVisualNode = nil
    if spec.markerNode ~= nil then
        setVisibility(spec.markerNode, false)
        if self.isClient then
            self:loadFreeformWaterTroughMarker()
        end
    end

    spec.unloadTrigger = nil
    local exactFillNode = self.xmlFile:getValue("vehicle.freeformWaterTrough.unloadTrigger#exactFillRootNode", nil, self.components, self.i3dMappings)
    if exactFillNode ~= nil then
        local group, mask = getCollisionFilter(exactFillNode)
        local requiredGroup = bit32.bor(group, CollisionFlag.FILLABLE)
        if requiredGroup ~= group then
            setCollisionFilter(exactFillNode, requiredGroup, mask)
        end
        spec.unloadTrigger = UnloadTrigger.new(self.isServer, self.isClient)
        if not spec.unloadTrigger:load(self.components, self.xmlFile, "vehicle.freeformWaterTrough.unloadTrigger", self, nil, self.i3dMappings) then
            spec.unloadTrigger:delete()
            spec.unloadTrigger = nil
            Logging.xmlWarning(self.xmlFile, "Unable to load Freeform water-trough unload target")
        end
    end

    if self.isClient and g_currentMission ~= nil and g_currentMission.activatableObjectsSystem ~= nil then
        spec.activatable = FreeformWaterTroughActivatable.new(self)
        g_currentMission.activatableObjectsSystem:addActivatable(spec.activatable)
    end

    if savegame ~= nil and savegame.xmlFile ~= nil and not savegame.resetVehicles then
        local shortSpecName = "freeformWaterTrough"
        local saveSpecName = shortSpecName
        if FREEFORM_WATER_TROUGH_MOD_NAME ~= nil and FREEFORM_WATER_TROUGH_MOD_NAME ~= "" then
            saveSpecName = FREEFORM_WATER_TROUGH_MOD_NAME .. "." .. shortSpecName
        end
        spec.pendingRestore = savegame.xmlFile:getValue(savegame.key .. "." .. saveSpecName .. "#isActive") == true
    end

    self:updateFreeformWaterTroughVisuals()
end

function FreeformWaterTrough:onPostLoad(savegame)
    local spec = self.spec_freeformWaterTrough
    if spec == nil or not self.isServer then
        return
    end
    if not spec.pendingRestore then
        self:clearFreeformWater(false)
    end
    self:updateFreeformWaterTroughVisuals()
end

function FreeformWaterTrough:onDelete()
    local spec = self.spec_freeformWaterTrough
    if spec == nil then
        return
    end
    local manager = getPastureManager()
    if manager ~= nil and manager.unregisterWaterTrough ~= nil and spec.registeredPastureKey ~= 0 then
        manager:unregisterWaterTrough(self, spec.registeredPastureKey)
    end
    if spec.unloadTrigger ~= nil then
        spec.unloadTrigger:delete()
        spec.unloadTrigger = nil
    end
    if spec.markerVisualNode ~= nil and spec.markerVisualNode ~= 0 and entityExists(spec.markerVisualNode) then
        delete(spec.markerVisualNode)
        spec.markerVisualNode = nil
    end
    if spec.markerSharedLoadRequestId ~= nil and g_i3DManager ~= nil then
        g_i3DManager:releaseSharedI3DFile(spec.markerSharedLoadRequestId)
        spec.markerSharedLoadRequestId = nil
    end
    if spec.markerAnchorOwned and spec.markerNode ~= nil and spec.markerNode ~= 0 and entityExists(spec.markerNode) then
        delete(spec.markerNode)
        spec.markerNode = nil
    end
    if self.isClient and spec.activatable ~= nil and g_currentMission ~= nil and g_currentMission.activatableObjectsSystem ~= nil then
        g_currentMission.activatableObjectsSystem:removeActivatable(spec.activatable)
        spec.activatable = nil
    end
end

function FreeformWaterTrough:loadFreeformWaterTroughMarker()
    local spec = self.spec_freeformWaterTrough
    if spec == nil or spec.markerNode == nil or not self.isClient then
        return
    end
    local markerFilename = self.xmlFile:getValue("vehicle.freeformWaterTrough.marker#filename")
    if markerFilename == nil or markerFilename == "" then
        return
    end
    if string.sub(markerFilename, 1, 1) ~= "$" then
        markerFilename = Utils.getFilename(markerFilename, self.baseDirectory)
    end
    local loadingTask = self:createLoadingTask(spec)
    local args = {markerNode = spec.markerNode, loadingTask = loadingTask}
    spec.markerSharedLoadRequestId = g_i3DManager:loadSharedI3DFileAsync(markerFilename, false, false, self.onFreeformWaterTroughMarkerLoaded, self, args)
end

function FreeformWaterTrough:onFreeformWaterTroughMarkerLoaded(i3dNode, failedReason, args)
    local spec = self.spec_freeformWaterTrough
    if spec == nil then
        if i3dNode ~= nil and i3dNode ~= 0 then delete(i3dNode) end
        self:finishLoadingTask(args.loadingTask)
        return
    end
    if i3dNode ~= nil and i3dNode ~= 0 then
        link(args.markerNode, i3dNode)
        setTranslation(i3dNode, 0, 0, 0)
        setRotation(i3dNode, 0, 0, 0)
        spec.markerVisualNode = i3dNode
        setVisibility(spec.markerVisualNode, spec.isActive == true)
    else
        Logging.xmlWarning(self.xmlFile, "Unable to load water-trough marker i3d (reason=%s)", tostring(failedReason))
    end
    self:finishLoadingTask(args.loadingTask)
    self:updateFreeformWaterTroughVisuals()
end

local function refreshExactFillTarget(self)
    local spec = self.spec_freeformWaterTrough
    local trigger = spec ~= nil and spec.unloadTrigger or nil
    local node = trigger ~= nil and trigger.exactFillRootNode or nil
    local mission = g_currentMission
    if node == nil or mission == nil or mission.removeNodeObject == nil or mission.addNodeObject == nil then
        return
    end

    -- Refresh the native GIANTS exact-fill target after activation so tankers
    -- and other discharge tools can resolve the trough immediately.
    mission:removeNodeObject(node)
    mission:addNodeObject(node, trigger)
end

local function ensureManagerRegistration(self)
    local spec = self.spec_freeformWaterTrough
    local manager = getPastureManager()
    if spec == nil or manager == nil or manager.registerWaterTrough == nil then
        return false
    end
    if not spec.isActive or spec.pastureKey == 0 then
        if spec.registeredPastureKey ~= 0 and manager.unregisterWaterTrough ~= nil then
            manager:unregisterWaterTrough(self, spec.registeredPastureKey)
            spec.registeredPastureKey = 0
        end
        return false
    end
    if spec.registeredPastureKey ~= spec.pastureKey then
        if spec.registeredPastureKey ~= 0 and manager.unregisterWaterTrough ~= nil then
            manager:unregisterWaterTrough(self, spec.registeredPastureKey)
            spec.registeredPastureKey = 0
        end
        if manager:registerWaterTrough(self, spec.pastureKey) then
            spec.registeredPastureKey = spec.pastureKey
        else
            return false
        end
    end
    return true
end

function FreeformWaterTrough:onUpdate(dt)
    local spec = self.spec_freeformWaterTrough
    if spec == nil then return end
    ensureManagerRegistration(self)
    if not self.isServer then return end

    -- Rainfall ownership is external to the trough. When RWSM is loaded, read
    -- its public cross-environment mission bridge and use the exact precipitation
    -- rate in mm/h. GIANTS weather remains the fallback only when the RWSM
    -- bridge is unavailable. Freeform owns only the conversion to litres
    -- and the resulting native WATER FillUnit state.
    if spec.isActive and spec.rainCatchmentArea > 0 and spec.rainMaxMmPerHour > 0 and spec.rainCollectionEfficiency > 0 then
        local mission = g_currentMission
        local weather = mission ~= nil and mission.environment ~= nil and mission.environment.weather or nil
        local x, _, z = getWorldTranslation(self.rootNode)
        local isIndoor = false
        if mission ~= nil and mission.indoorMask ~= nil and mission.indoorMask.getIsIndoorAtWorldPosition ~= nil then
            isIndoor = mission.indoorMask:getIsIndoorAtWorldPosition(x, z) == true
        end

        local temperature = weather ~= nil and weather.getCurrentTemperature ~= nil and (tonumber(weather:getCurrentTemperature()) or 1) or 1
        local timeScale = mission ~= nil and mission.getEffectiveTimeScale ~= nil and (tonumber(mission:getEffectiveTimeScale()) or 1) or 1
        local gameHours = math.max(0, tonumber(dt) or 0) * math.max(0, timeScale) / 3600000
        local rainfallRateMmPerHour = nil

        if g_modIsLoaded ~= nil and g_modIsLoaded["FS25_RealisticWaterSoilManagement"] == true then
            rainfallRateMmPerHour = getRwsmRainfallMmPerHour(x, z)
        end

        if rainfallRateMmPerHour ~= nil then
            if rainfallRateMmPerHour > 0 and temperature > 0 and not isIndoor then
                if not rwsmRainActiveLogged then
                    rwsmRainActiveLogged = true
                    logInfo("RWSM precipitation collection active at %.2f mm/h", rainfallRateMmPerHour)
                end
                local rainfallMm = rainfallRateMmPerHour * gameHours
                spec.rainPendingLitres = spec.rainPendingLitres + rainfallMm * spec.rainCatchmentArea * spec.rainCollectionEfficiency
            end
        elseif weather ~= nil and weather.getRainFallScale ~= nil then
            local rainScale = math.max(0, tonumber(weather:getRainFallScale()) or 0)
            local timeSinceLastRain = weather.getTimeSinceLastRain ~= nil and (tonumber(weather:getTimeSinceLastRain()) or math.huge) or 0
            if rainScale > 0.1 and timeSinceLastRain < 30 and temperature > 0 and not isIndoor then
                local rainfallMm = rainScale * spec.rainMaxMmPerHour * gameHours
                spec.rainPendingLitres = spec.rainPendingLitres + rainfallMm * spec.rainCatchmentArea * spec.rainCollectionEfficiency
            end
        end

        spec.rainUpdateTimer = spec.rainUpdateTimer - math.max(0, tonumber(dt) or 0)
        if spec.rainUpdateTimer <= 0 then
            spec.rainUpdateTimer = spec.rainUpdateInterval
            local pending = math.max(0, tonumber(spec.rainPendingLitres) or 0)
            if pending > 0.001 then
                local freeCapacity = math.max(0, self:getFillUnitFreeCapacity(spec.fillUnitIndex) or 0)
                local requested = math.min(pending, freeCapacity)
                if requested > 0.001 then
                    local applied = self:addFillUnitFillLevel(self:getOwnerFarmId(), spec.fillUnitIndex, requested, FillType.WATER, ToolType.UNDEFINED, nil)
                    local added = math.max(0, tonumber(applied) or 0)
                    spec.totalRainCollectedLitres = spec.totalRainCollectedLitres + added
                    spec.rainPendingLitres = math.max(0, pending - added)
                else
                    spec.rainPendingLitres = 0
                end
            end
        end
    else
        spec.rainPendingLitres = 0
        spec.rainUpdateTimer = spec.rainUpdateInterval or 5000
    end

    if spec.pendingRestore and not spec.isActive then
        spec.restoreRetryTimer = spec.restoreRetryTimer - dt
        if spec.restoreRetryTimer <= 0 then
            spec.restoreRetryTimer = spec.restoreRetryInterval
            if self:setFreeformWaterTroughActive(true, true, nil) then
                spec.pendingRestore = false
                FreeformWaterTroughSetActiveEvent.broadcastState(self)
            end
        end
    end

    if spec.isActive then
        local manager = getPastureManager()
        local x, y, z = getWorldTranslation(self.rootNode)
        local invalid = manager == nil or manager.isWaterTroughLinkValid == nil or not manager:isWaterTroughLinkValid(self, spec.pastureKey, x, z, self:getOwnerFarmId())
        local movedDistance = 0
        local moved = false
        if spec.linkX ~= nil then
            movedDistance = MathUtil.vector3Length(x - spec.linkX, y - spec.linkY, z - spec.linkZ)
            moved = movedDistance > spec.movementTolerance
        end
        if invalid or moved then
            if moved then
                logInfo("Water trough moved %.2fm after activation; deactivating", movedDistance)
            else
                logInfo("Water trough is no longer inside its linked Freeform pasture; deactivating")
            end
            self:setFreeformWaterTroughActive(false, false, nil)
            FreeformWaterTroughSetActiveEvent.broadcastState(self)
        end
    end
end

function FreeformWaterTrough:getFreeformWaterTroughIsActive()
    return self.spec_freeformWaterTrough ~= nil and self.spec_freeformWaterTrough.isActive == true
end

function FreeformWaterTrough:getFreeformWaterTroughPlayerDistance(player)
    local spec = self.spec_freeformWaterTrough
    if spec == nil or self.rootNode == nil or self.rootNode == 0 or player == nil or player.rootNode == nil or player.rootNode == 0 then
        return math.huge
    end
    local px, py, pz = getWorldTranslation(player.rootNode)
    local rx, ry, rz = getWorldTranslation(self.rootNode)
    return MathUtil.vector3Length(px - rx, py - ry, pz - rz)
end

function FreeformWaterTrough:getIsFreeformWaterTroughPlayerInRange(player)
    local spec = self.spec_freeformWaterTrough
    return spec ~= nil and self:getFreeformWaterTroughPlayerDistance(player) <= (spec.activationDistance or 3)
end

function FreeformWaterTrough:setFreeformWaterTroughActive(isActive, isRestore, pastureKey)
    local spec = self.spec_freeformWaterTrough
    isActive = isActive == true
    local manager = getPastureManager()

    if isActive then
        local resolvedKey = tonumber(pastureKey) or 0
        if self.isServer then
            if manager == nil or manager.getWaterTroughSessionAtPosition == nil then return false end
            local x, y, z = getWorldTranslation(self.rootNode)
            local session = manager:getWaterTroughSessionAtPosition(x, z, self:getOwnerFarmId())
            if session == nil then
                if not isRestore then logInfo("Activation rejected because the trough is not inside an active Freeform pasture owned by this farm") end
                return false
            end
            resolvedKey = tonumber(session.fieldId) or 0
            if resolvedKey == 0 then return false end
            spec.linkX, spec.linkY, spec.linkZ = x, y, z
        elseif resolvedKey == 0 and manager ~= nil and manager.getWaterTroughSessionAtPosition ~= nil then
            local x, _, z = getWorldTranslation(self.rootNode)
            local session = manager:getWaterTroughSessionAtPosition(x, z, self:getOwnerFarmId())
            resolvedKey = session ~= nil and (tonumber(session.fieldId) or 0) or 0
        end
        if resolvedKey == 0 then return false end

        if spec.registeredPastureKey ~= 0 and spec.registeredPastureKey ~= resolvedKey and manager ~= nil and manager.unregisterWaterTrough ~= nil then
            manager:unregisterWaterTrough(self, spec.registeredPastureKey)
            spec.registeredPastureKey = 0
        end
        local wasActive = spec.isActive == true
        spec.pastureKey = resolvedKey
        spec.isActive = true
        spec.pendingRestore = false
        ensureManagerRegistration(self)
        if not wasActive then
            refreshExactFillTarget(self)
            clearActivationFoliage(self, spec)
        end
    else
        if spec.isActive then
            self:clearFreeformWater(true)
        end
        if manager ~= nil and manager.unregisterWaterTrough ~= nil and spec.registeredPastureKey ~= 0 then
            manager:unregisterWaterTrough(self, spec.registeredPastureKey)
        end
        spec.isActive = false
        spec.pastureKey = 0
        spec.registeredPastureKey = 0
        spec.linkX, spec.linkY, spec.linkZ = nil, nil, nil
        spec.pendingRestore = false
    end

    if spec.unloadTrigger ~= nil then spec.unloadTrigger.isEnabled = spec.isActive end
    self:updateFreeformWaterTroughVisuals()
    return true
end

function FreeformWaterTrough:updateFreeformWaterTroughVisuals()
    local spec = self.spec_freeformWaterTrough
    if spec == nil then return end

    -- These troughs use a fixed water surface.  The fill unit remains the
    -- authoritative water amount; the plane is only a binary visual indicator.
    -- Any stored water shows the plane, an empty trough hides it.
    local fillLevel = math.max(0, self:getFillUnitFillLevel(spec.fillUnitIndex) or 0)
    if spec.waterPlaneNode ~= nil then
        setVisibility(spec.waterPlaneNode, fillLevel > 0.01)
    end

    if spec.markerNode ~= nil then setVisibility(spec.markerNode, spec.isActive) end
    if spec.markerVisualNode ~= nil and spec.markerVisualNode ~= 0 and entityExists(spec.markerVisualNode) then
        setVisibility(spec.markerVisualNode, spec.isActive)
    end
end

function FreeformWaterTrough:onFillUnitFillLevelChanged(fillUnitIndex, fillLevelDelta, fillTypeIndex, toolType, fillPositionData, appliedDelta)
    local spec = self.spec_freeformWaterTrough
    if spec ~= nil and fillUnitIndex == spec.fillUnitIndex then
        self:updateFreeformWaterTroughVisuals()
    end
end

function FreeformWaterTrough:getFreeformWaterAvailable()
    local spec = self.spec_freeformWaterTrough
    if spec == nil or not spec.isActive then return 0 end
    return math.max(self:getFillUnitFillLevel(spec.fillUnitIndex) or 0, 0)
end

function FreeformWaterTrough:getFreeformWaterCapacity()
    local spec = self.spec_freeformWaterTrough
    if spec == nil or not spec.isActive then return 0 end
    return math.max(self:getFillUnitCapacity(spec.fillUnitIndex) or 0, 0)
end


function FreeformWaterTrough:consumeFreeformWater(requestedLitres)
    local spec = self.spec_freeformWaterTrough
    if not self.isServer or spec == nil or not spec.isActive then return 0 end
    local available = math.max(self:getFillUnitFillLevel(spec.fillUnitIndex) or 0, 0)
    local amount = math.min(available, math.max(tonumber(requestedLitres) or 0, 0))
    if amount <= 0 then return 0 end
    local appliedDelta = self:addFillUnitFillLevel(self:getOwnerFarmId(), spec.fillUnitIndex, -amount, FillType.WATER, ToolType.UNDEFINED, nil)
    return math.abs(appliedDelta or 0)
end

function FreeformWaterTrough:clearFreeformWater(logRemoval)
    local spec = self.spec_freeformWaterTrough
    if not self.isServer or spec == nil then return 0 end
    local fillLevel = math.max(self:getFillUnitFillLevel(spec.fillUnitIndex) or 0, 0)
    if fillLevel <= 0.01 then return 0 end
    local appliedDelta = self:addFillUnitFillLevel(self:getOwnerFarmId(), spec.fillUnitIndex, -math.huge, FillType.WATER, ToolType.UNDEFINED, nil)
    local removed = math.abs(appliedDelta or 0)
    if logRemoval == true and removed > 0.01 then
        logInfo("Water trough deactivated; cleared %.0f l of stored water", removed)
    end
    return removed
end

function FreeformWaterTrough:getIsFillTypeAllowed(fillTypeIndex, extraAttributes)
    local spec = self.spec_freeformWaterTrough
    return spec ~= nil and fillTypeIndex == FillType.WATER and self:getFillUnitAllowsFillType(spec.fillUnitIndex, fillTypeIndex)
end

function FreeformWaterTrough:getIsToolTypeAllowed(toolType)
    return self.spec_freeformWaterTrough ~= nil
end

function FreeformWaterTrough:addFillLevelFromTool(farmId, fillLevelDelta, fillTypeIndex, fillPositionData, toolType, extraAttributes)
    local spec = self.spec_freeformWaterTrough
    if spec == nil or not spec.isActive or not self:getIsFillTypeAllowed(fillTypeIndex, extraAttributes) then return 0 end
    return self:addFillUnitFillLevel(farmId, spec.fillUnitIndex, fillLevelDelta, fillTypeIndex, toolType, fillPositionData)
end

function FreeformWaterTrough:getFreeCapacity(fillTypeIndex, farmId, extraAttributes)
    local spec = self.spec_freeformWaterTrough
    if spec == nil or not self:getIsFillTypeAllowed(fillTypeIndex, extraAttributes) then return 0 end

    -- Advertise the physical WATER target consistently so a tanker already in
    -- range before activation does not retain an invalid-target result. Actual
    -- transfer is still refused above until the trough is active.
    return self:getFillUnitFreeCapacity(spec.fillUnitIndex)
end

function FreeformWaterTrough:onWriteStream(streamId, connection)
    if not connection:getIsServer() then
        local spec = self.spec_freeformWaterTrough
        streamWriteBool(streamId, spec.isActive == true)
        streamWriteInt32(streamId, spec.pastureKey or 0)
    end
end

function FreeformWaterTrough:onReadStream(streamId, connection)
    if connection:getIsServer() then
        self:setFreeformWaterTroughActive(streamReadBool(streamId), false, streamReadInt32(streamId))
    end
end

function FreeformWaterTrough:saveToXMLFile(xmlFile, key, usedModNames)
    xmlFile:setValue(key .. "#isActive", self.spec_freeformWaterTrough.isActive == true)
end
