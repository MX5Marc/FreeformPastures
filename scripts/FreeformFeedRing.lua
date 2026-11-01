FreeformFeedRing = {}

-- Capture the owning mod name while this specialization source is loaded.
-- GIANTS namespaces custom vehicle specializations with this value in vehicles.xml.
local FREEFORM_FEED_RING_MOD_NAME = g_currentModName

local function getPastureManager()
    return g_currentMission ~= nil and g_currentMission.DerwenFieldPastures or nil
end

local function logInfo(text, ...)
    Logging.info("[FreeformPastures:FeedRing] " .. tostring(text), ...)
end

local function clearActivationFoliage(self, spec)
    if not self.isServer or spec == nil or spec.clearAreaStartNode == nil or spec.clearAreaWidthNode == nil or spec.clearAreaHeightNode == nil then
        return
    end

    local x, _, z = getWorldTranslation(spec.clearAreaStartNode)
    local x1, _, z1 = getWorldTranslation(spec.clearAreaWidthNode)
    local x2, _, z2 = getWorldTranslation(spec.clearAreaHeightNode)

    -- Use the same GIANTS density-map operations as PlaceableClearAreas for
    -- foliage, while deliberately leaving stones, tyre tracks and tipped
    -- material untouched because this feeder is movable equipment.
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

function FreeformFeedRing.prerequisitesPresent(specializations)
    return SpecializationUtil.hasSpecialization(FillUnit, specializations)
end

function FreeformFeedRing.initSpecialization()
    local schema = Vehicle.xmlSchema
    schema:setXMLSpecializationType("FreeformFeedRing")
    schema:register(XMLValueType.INT, "vehicle.freeformFeedRing#fillUnitIndex", "Food fill unit index", 1)
    schema:register(XMLValueType.FLOAT, "vehicle.freeformFeedRing#activationDistance", "Player activation distance", 3)
    schema:register(XMLValueType.FLOAT, "vehicle.freeformFeedRing#movementTolerance", "Distance the ring may move before automatic deactivation", 1.5)
    schema:register(XMLValueType.INT, "vehicle.freeformFeedRing#restoreRetryInterval", "Milliseconds between savegame relink attempts", 1000)
    schema:register(XMLValueType.NODE_INDEX, "vehicle.freeformFeedRing.clearArea#startNode", "Foliage clear-area start node")
    schema:register(XMLValueType.NODE_INDEX, "vehicle.freeformFeedRing.clearArea#widthNode", "Foliage clear-area width node")
    schema:register(XMLValueType.NODE_INDEX, "vehicle.freeformFeedRing.clearArea#heightNode", "Foliage clear-area height node")
    BaleUnloadTrigger.registerXMLPaths(schema, "vehicle.freeformFeedRing.baleTrigger")
    FillPlane.registerXMLPaths(schema, "vehicle.freeformFeedRing.foodPlane")
    schema:register(XMLValueType.STRING, "vehicle.freeformFeedRing.foodPlane#defaultFillType", "Default fill-plane material", "DRYGRASS_WINDROW")
    schema:register(XMLValueType.NODE_INDEX, "vehicle.freeformFeedRing.marker#node", "Food marker node")
    schema:register(XMLValueType.STRING, "vehicle.freeformFeedRing.marker#filename", "Food marker i3d file", "objects/ringFeeder/markerIconFood.i3d")
    schema:register(XMLValueType.NODE_INDEX, "vehicle.freeformFeedRing.foodPlaces.foodPlace(?)#node", "Native animal food place")
    schema:setXMLSpecializationType()

    local saveSchema = Vehicle.xmlSchemaSavegame
    local shortSpecName = "freeformFeedRing"
    local saveSpecName = shortSpecName
    if FREEFORM_FEED_RING_MOD_NAME ~= nil and FREEFORM_FEED_RING_MOD_NAME ~= "" then
        saveSpecName = FREEFORM_FEED_RING_MOD_NAME .. "." .. shortSpecName
    end
    local saveBaseKey = "vehicles.vehicle(?)." .. saveSpecName
    saveSchema:register(XMLValueType.BOOL, saveBaseKey .. "#isActive", "Whether the feed ring is linked to a Freeform pasture")

    -- Legacy paths from the first feed-ring persistence test builds. Keeping
    -- them registered lets an existing save be migrated when the old value was
    -- actually written, while all new saves use the exact GIANTS namespaced key.
    if saveSpecName ~= shortSpecName then
        saveSchema:register(XMLValueType.BOOL, "vehicles.vehicle(?)." .. shortSpecName .. "#isActive", "Legacy Freeform feed-ring active state")
    end
    saveSchema:register(XMLValueType.BOOL, saveBaseKey .. "." .. shortSpecName .. "#isActive", "Legacy malformed Freeform feed-ring active state")
end

function FreeformFeedRing.registerFunctions(vehicleType)
    SpecializationUtil.registerFunction(vehicleType, "getFreeformFeedRingIsActive", FreeformFeedRing.getFreeformFeedRingIsActive)
    SpecializationUtil.registerFunction(vehicleType, "setFreeformFeedRingActive", FreeformFeedRing.setFreeformFeedRingActive)
    SpecializationUtil.registerFunction(vehicleType, "getFreeformFeedRingPlayerDistance", FreeformFeedRing.getFreeformFeedRingPlayerDistance)
    SpecializationUtil.registerFunction(vehicleType, "getIsFreeformFeedRingPlayerInRange", FreeformFeedRing.getIsFreeformFeedRingPlayerInRange)
    SpecializationUtil.registerFunction(vehicleType, "updateFreeformFeedRingVisuals", FreeformFeedRing.updateFreeformFeedRingVisuals)
    SpecializationUtil.registerFunction(vehicleType, "getFreeformFoodAvailable", FreeformFeedRing.getFreeformFoodAvailable)
    SpecializationUtil.registerFunction(vehicleType, "getFreeformFoodCapacity", FreeformFeedRing.getFreeformFoodCapacity)
    SpecializationUtil.registerFunction(vehicleType, "getFreeformFoodFillType", FreeformFeedRing.getFreeformFoodFillType)
    SpecializationUtil.registerFunction(vehicleType, "getFreeformFeedPlaceNodes", FreeformFeedRing.getFreeformFeedPlaceNodes)
    SpecializationUtil.registerFunction(vehicleType, "consumeFreeformFood", FreeformFeedRing.consumeFreeformFood)
    SpecializationUtil.registerFunction(vehicleType, "clearFreeformFeedRingFood", FreeformFeedRing.clearFreeformFeedRingFood)
    SpecializationUtil.registerFunction(vehicleType, "loadFreeformFeedRingMarker", FreeformFeedRing.loadFreeformFeedRingMarker)
    SpecializationUtil.registerFunction(vehicleType, "onFreeformFeedRingMarkerLoaded", FreeformFeedRing.onFreeformFeedRingMarkerLoaded)

    -- Interface required by GIANTS UnloadTrigger/BaleUnloadTrigger.
    SpecializationUtil.registerFunction(vehicleType, "getIsFillTypeAllowed", FreeformFeedRing.getIsFillTypeAllowed)
    SpecializationUtil.registerFunction(vehicleType, "getIsToolTypeAllowed", FreeformFeedRing.getIsToolTypeAllowed)
    SpecializationUtil.registerFunction(vehicleType, "addFillLevelFromTool", FreeformFeedRing.addFillLevelFromTool)
    SpecializationUtil.registerFunction(vehicleType, "getFreeCapacity", FreeformFeedRing.getFreeCapacity)
end

function FreeformFeedRing.registerEventListeners(vehicleType)
    SpecializationUtil.registerEventListener(vehicleType, "onLoad", FreeformFeedRing)
    SpecializationUtil.registerEventListener(vehicleType, "onPostLoad", FreeformFeedRing)
    SpecializationUtil.registerEventListener(vehicleType, "onDelete", FreeformFeedRing)
    SpecializationUtil.registerEventListener(vehicleType, "onUpdate", FreeformFeedRing)
    SpecializationUtil.registerEventListener(vehicleType, "onFillUnitFillLevelChanged", FreeformFeedRing)
    SpecializationUtil.registerEventListener(vehicleType, "onReadStream", FreeformFeedRing)
    SpecializationUtil.registerEventListener(vehicleType, "onWriteStream", FreeformFeedRing)
    SpecializationUtil.registerEventListener(vehicleType, "saveToXMLFile", FreeformFeedRing)
end

function FreeformFeedRing:onLoad(savegame)
    -- Mod specializations are namespaced by GIANTS (for example
    -- FS25_FreeformPastures.freeformFeedRing). Resolve that generated
    -- specialization table first, then retain the short alias used by the
    -- rest of this specialization and the Freeform integration code.
    local spec = nil
    if FreeformFeedRing.SPEC_NAME ~= nil then
        spec = self["spec_" .. FreeformFeedRing.SPEC_NAME]
    end
    if spec == nil and self.specializationNames ~= nil then
        for _, specializationName in ipairs(self.specializationNames) do
            if specializationName == "freeformFeedRing" or string.sub(specializationName, -17) == ".freeformFeedRing" then
                spec = self["spec_" .. specializationName]
                if spec ~= nil then
                    break
                end
            end
        end
    end
    if spec == nil then
        Logging.xmlError(self.xmlFile, "Unable to resolve Freeform feed-ring specialization state")
        return
    end
    self.spec_freeformFeedRing = spec
    spec.fillUnitIndex = self.xmlFile:getValue("vehicle.freeformFeedRing#fillUnitIndex", 1)
    spec.activationDistance = self.xmlFile:getValue("vehicle.freeformFeedRing#activationDistance", 3)
    spec.movementTolerance = self.xmlFile:getValue("vehicle.freeformFeedRing#movementTolerance", 1.5)
    spec.restoreRetryInterval = self.xmlFile:getValue("vehicle.freeformFeedRing#restoreRetryInterval", 1000)
    spec.restoreRetryTimer = 0
    spec.isActive = false
    spec.pastureKey = 0
    spec.registeredPastureKey = 0
    spec.linkX, spec.linkY, spec.linkZ = nil, nil, nil
    spec.pendingRestore = false
    spec.clearAreaStartNode = self.xmlFile:getValue("vehicle.freeformFeedRing.clearArea#startNode", nil, self.components, self.i3dMappings)
    spec.clearAreaWidthNode = self.xmlFile:getValue("vehicle.freeformFeedRing.clearArea#widthNode", nil, self.components, self.i3dMappings)
    spec.clearAreaHeightNode = self.xmlFile:getValue("vehicle.freeformFeedRing.clearArea#heightNode", nil, self.components, self.i3dMappings)

    spec.foodPlaceNodes = {}
    self.xmlFile:iterate("vehicle.freeformFeedRing.foodPlaces.foodPlace", function(_, key)
        local node = self.xmlFile:getValue(key .. "#node", nil, self.components, self.i3dMappings)
        if node ~= nil then
            table.insert(spec.foodPlaceNodes, node)
        end
    end)

    spec.markerNode = self.xmlFile:getValue("vehicle.freeformFeedRing.marker#node", nil, self.components, self.i3dMappings)
    spec.markerSharedLoadRequestId = nil
    spec.markerVisualNode = nil
    if spec.markerNode ~= nil then
        setVisibility(spec.markerNode, false)
        if self.isClient then
            self:loadFreeformFeedRingMarker()
        end
    end

    spec.foodPlane = nil
    spec.defaultFillType = FillType.DRYGRASS_WINDROW
    if self.isClient then
        spec.foodPlane = FillPlane.new()
        if spec.foodPlane:load(self.components, self.xmlFile, "vehicle.freeformFeedRing.foodPlane", self.i3dMappings) then
            local defaultFillTypeName = self.xmlFile:getValue("vehicle.freeformFeedRing.foodPlane#defaultFillType", "DRYGRASS_WINDROW")
            spec.defaultFillType = g_fillTypeManager:getFillTypeIndexByName(defaultFillTypeName) or FillType.DRYGRASS_WINDROW
            spec.foodPlane:setFillType(spec.defaultFillType)
            spec.foodPlane:setState(0)
            setVisibility(spec.foodPlane.node, false)
        else
            spec.foodPlane:delete()
            spec.foodPlane = nil
            Logging.xmlWarning(self.xmlFile, "Unable to load Freeform feed-ring food plane")
        end
    end

    -- A native BaleUnloadTrigger must see both loose dynamic bales and bale-loader
    -- vehicles. The supplied model only carries the DYNAMIC_OBJECT mask, which
    -- is sufficient for loose bales but prevents BaleLoader from registering this
    -- ring as an unload destination. Add the native VEHICLE flag before loading
    -- the trigger rather than hard-coding an engine bit value in the I3D.
    local baleTriggerNode = self.xmlFile:getValue("vehicle.freeformFeedRing.baleTrigger#triggerNode", nil, self.components, self.i3dMappings)
    if baleTriggerNode ~= nil then
        local collisionMask = getCollisionFilterMask(baleTriggerNode)
        local requiredMask = bit32.bor(collisionMask, CollisionFlag.DYNAMIC_OBJECT, CollisionFlag.VEHICLE)
        if requiredMask ~= collisionMask then
            setCollisionFilterMask(baleTriggerNode, requiredMask)
        end
    end

    spec.baleTrigger = BaleUnloadTrigger.new(self.isServer, self.isClient)
    if spec.baleTrigger:load(self.components, self.xmlFile, "vehicle.freeformFeedRing.baleTrigger", self, nil, self.i3dMappings) then
        -- Keep the native trigger callback active so it continuously tracks loose
        -- bales and BaleLoader vehicles entering/leaving the ring. Actual intake
        -- remains gated by getIsFillTypeAllowed/getIsToolTypeAllowed and the
        -- update loop below, which only runs while the ring is activated.
        spec.baleTrigger.isEnabled = true
    else
        spec.baleTrigger:delete()
        spec.baleTrigger = nil
        Logging.xmlWarning(self.xmlFile, "Unable to load Freeform feed-ring bale trigger")
    end

    if self.isClient and g_currentMission ~= nil and g_currentMission.activatableObjectsSystem ~= nil then
        spec.activatable = FreeformFeedRingActivatable.new(self)
        g_currentMission.activatableObjectsSystem:addActivatable(spec.activatable)
    end

    if savegame ~= nil and savegame.xmlFile ~= nil and not savegame.resetVehicles then
        local shortSpecName = "freeformFeedRing"
        local saveSpecName = shortSpecName
        if FREEFORM_FEED_RING_MOD_NAME ~= nil and FREEFORM_FEED_RING_MOD_NAME ~= "" then
            saveSpecName = FREEFORM_FEED_RING_MOD_NAME .. "." .. shortSpecName
        end
        local activeKey = savegame.key .. "." .. saveSpecName .. "#isActive"
        local activeValue = savegame.xmlFile:getValue(activeKey)

        -- Migrate the two paths used by the early persistence test builds.
        if activeValue == nil then
            activeValue = savegame.xmlFile:getValue(savegame.key .. "." .. shortSpecName .. "#isActive")
        end
        if activeValue == nil then
            activeValue = savegame.xmlFile:getValue(savegame.key .. "." .. saveSpecName .. "." .. shortSpecName .. "#isActive")
        end

        spec.pendingRestore = activeValue == true
    end

    self:updateFreeformFeedRingVisuals()
end

function FreeformFeedRing:onPostLoad(savegame)
    local spec = self.spec_freeformFeedRing
    if spec == nil or not self.isServer then
        return
    end

    -- FillUnit restores its fill type/level during onPostLoad. Only clear the
    -- native FillUnit after that restoration has happened, and only when the
    -- ring was genuinely saved inactive. An active saved ring keeps its native
    -- contents while the pasture link is retried in onUpdate.
    if not spec.pendingRestore then
        self:clearFreeformFeedRingFood()
    end

    self:updateFreeformFeedRingVisuals()
end

function FreeformFeedRing:onDelete()
    local spec = self.spec_freeformFeedRing
    if spec == nil then
        return
    end
    local manager = getPastureManager()
    if manager ~= nil and manager.unregisterFeedRing ~= nil and spec.registeredPastureKey ~= 0 then
        manager:unregisterFeedRing(self, spec.registeredPastureKey)
    end

    if spec.markerVisualNode ~= nil and spec.markerVisualNode ~= 0 and entityExists(spec.markerVisualNode) then
        delete(spec.markerVisualNode)
        spec.markerVisualNode = nil
    end
    if spec.markerSharedLoadRequestId ~= nil and g_i3DManager ~= nil then
        g_i3DManager:releaseSharedI3DFile(spec.markerSharedLoadRequestId)
        spec.markerSharedLoadRequestId = nil
    end

    if spec.baleTrigger ~= nil then
        spec.baleTrigger:delete()
        spec.baleTrigger = nil
    end
    if spec.foodPlane ~= nil then
        spec.foodPlane:delete()
        spec.foodPlane = nil
    end
    if self.isClient and spec.activatable ~= nil and g_currentMission ~= nil and g_currentMission.activatableObjectsSystem ~= nil then
        g_currentMission.activatableObjectsSystem:removeActivatable(spec.activatable)
        spec.activatable = nil
    end
end

function FreeformFeedRing:loadFreeformFeedRingMarker()
    local spec = self.spec_freeformFeedRing
    if spec == nil or spec.markerNode == nil or not self.isClient then
        return
    end

    local markerFilename = self.xmlFile:getValue("vehicle.freeformFeedRing.marker#filename", "objects/ringFeeder/markerIconFood.i3d")
    if markerFilename == nil or markerFilename == "" then
        return
    end

    -- Keep GIANTS $data/$dataS paths intact. Only mod-relative marker paths
    -- should be resolved against this vehicle's base directory.
    if string.sub(markerFilename, 1, 1) ~= "$" then
        markerFilename = Utils.getFilename(markerFilename, self.baseDirectory)
    end

    local loadingTask = self:createLoadingTask(spec)
    local args = {
        markerNode = spec.markerNode,
        loadingTask = loadingTask
    }
    spec.markerSharedLoadRequestId = g_i3DManager:loadSharedI3DFileAsync(markerFilename, false, false, self.onFreeformFeedRingMarkerLoaded, self, args)
end

function FreeformFeedRing:onFreeformFeedRingMarkerLoaded(i3dNode, failedReason, args)
    local spec = self.spec_freeformFeedRing
    if spec == nil then
        if i3dNode ~= nil and i3dNode ~= 0 then
            delete(i3dNode)
        end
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
        Logging.xmlWarning(self.xmlFile, "Unable to load feed-ring marker i3d (reason=%s)", tostring(failedReason))
    end

    self:finishLoadingTask(args.loadingTask)
    self:updateFreeformFeedRingVisuals()
end

local function refreshExactFillTarget(self)
    local spec = self.spec_freeformFeedRing
    local trigger = spec ~= nil and spec.baleTrigger or nil
    local node = trigger ~= nil and trigger.exactFillRootNode or nil
    local mission = g_currentMission
    if node == nil or mission == nil or mission.removeNodeObject == nil or mission.addNodeObject == nil then
        return
    end

    -- GIANTS unloading/discharge systems resolve exact-fill targets through the
    -- mission node-object map. Re-registering the existing native target when
    -- the ring is activated makes the state change visible immediately without
    -- rebuilding the BaleUnloadTrigger or requiring a save/reload.
    mission:removeNodeObject(node)
    mission:addNodeObject(node, trigger)
end

local function ensureManagerRegistration(self)
    local spec = self.spec_freeformFeedRing
    if spec == nil then
        return false
    end
    local manager = getPastureManager()
    if manager == nil or manager.registerFeedRing == nil then
        return false
    end

    if not spec.isActive or spec.pastureKey == 0 then
        if spec.registeredPastureKey ~= 0 and manager.unregisterFeedRing ~= nil then
            manager:unregisterFeedRing(self, spec.registeredPastureKey)
            spec.registeredPastureKey = 0
        end
        return false
    end

    if spec.registeredPastureKey ~= spec.pastureKey then
        if spec.registeredPastureKey ~= 0 and manager.unregisterFeedRing ~= nil then
            manager:unregisterFeedRing(self, spec.registeredPastureKey)
            spec.registeredPastureKey = 0
        end
        if manager:registerFeedRing(self, spec.pastureKey) then
            spec.registeredPastureKey = spec.pastureKey
        else
            -- The vehicle can arrive on a client before the Freeform session
            -- sync. Leave this unregistered so onUpdate retries automatically.
            return false
        end
    end
    return true
end

function FreeformFeedRing:onUpdate(dt)
    local spec = self.spec_freeformFeedRing
    if spec == nil then
        return
    end

    if spec.baleTrigger ~= nil and spec.isActive then
        spec.baleTrigger:update(dt)
    end

    ensureManagerRegistration(self)

    if not self.isServer then
        return
    end

    if spec.pendingRestore and not spec.isActive then
        spec.restoreRetryTimer = spec.restoreRetryTimer - dt
        if spec.restoreRetryTimer <= 0 then
            spec.restoreRetryTimer = spec.restoreRetryInterval
            if self:setFreeformFeedRingActive(true, true, nil) then
                spec.pendingRestore = false
                FreeformFeedRingSetActiveEvent.broadcastState(self)
            end
        end
    end

    if spec.isActive then
        local manager = getPastureManager()
        local x, y, z = getWorldTranslation(self.rootNode)
        local invalid = manager == nil or manager.isFeedRingLinkValid == nil or not manager:isFeedRingLinkValid(self, spec.pastureKey, x, z, self:getOwnerFarmId())
        local moved = false
        local movedDistance = 0
        if spec.linkX ~= nil then
            movedDistance = MathUtil.vector3Length(x - spec.linkX, y - spec.linkY, z - spec.linkZ)
            moved = movedDistance > spec.movementTolerance
        end

        if invalid or moved then
            if moved then
                logInfo("Ring feeder moved %.2fm after activation; deactivating", movedDistance)
            else
                logInfo("Ring feeder is no longer inside its linked Freeform pasture; deactivating")
            end
            self:setFreeformFeedRingActive(false, false, nil)
            FreeformFeedRingSetActiveEvent.broadcastState(self)
        end
    end
end

function FreeformFeedRing:getFreeformFeedRingIsActive()
    return self.spec_freeformFeedRing.isActive == true
end

function FreeformFeedRing:getFreeformFeedRingPlayerDistance(player)
    local spec = self.spec_freeformFeedRing
    if spec == nil or self.rootNode == nil or self.rootNode == 0 or player == nil or player.rootNode == nil or player.rootNode == 0 then
        return math.huge
    end

    local px, py, pz = getWorldTranslation(player.rootNode)
    local rx, ry, rz = getWorldTranslation(self.rootNode)
    return MathUtil.vector3Length(px - rx, py - ry, pz - rz)
end

function FreeformFeedRing:getIsFreeformFeedRingPlayerInRange(player)
    local spec = self.spec_freeformFeedRing
    if spec == nil then
        return false
    end

    return self:getFreeformFeedRingPlayerDistance(player) <= (spec.activationDistance or 3)
end

function FreeformFeedRing:setFreeformFeedRingActive(isActive, isRestore, pastureKey)
    local spec = self.spec_freeformFeedRing
    isActive = isActive == true
    local manager = getPastureManager()

    if isActive then
        local resolvedKey = tonumber(pastureKey) or 0
        if self.isServer then
            if manager == nil or manager.getFeedRingSessionAtPosition == nil then
                return false
            end
            local x, y, z = getWorldTranslation(self.rootNode)
            local session = manager:getFeedRingSessionAtPosition(x, z, self:getOwnerFarmId())
            if session == nil then
                if not isRestore then
                    logInfo("Activation rejected because the ring is not inside an active Freeform pasture owned by this farm")
                end
                return false
            end
            resolvedKey = tonumber(session.fieldId) or 0
            if resolvedKey == 0 then
                return false
            end
            spec.linkX, spec.linkY, spec.linkZ = x, y, z
        elseif resolvedKey == 0 and manager ~= nil and manager.getFeedRingSessionAtPosition ~= nil then
            local x, _, z = getWorldTranslation(self.rootNode)
            local session = manager:getFeedRingSessionAtPosition(x, z, self:getOwnerFarmId())
            resolvedKey = session ~= nil and (tonumber(session.fieldId) or 0) or 0
        end

        if resolvedKey == 0 then
            return false
        end

        if spec.registeredPastureKey ~= 0 and spec.registeredPastureKey ~= resolvedKey and manager ~= nil and manager.unregisterFeedRing ~= nil then
            manager:unregisterFeedRing(self, spec.registeredPastureKey)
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
            self:clearFreeformFeedRingFood()
        end
        if manager ~= nil and manager.unregisterFeedRing ~= nil and spec.registeredPastureKey ~= 0 then
            manager:unregisterFeedRing(self, spec.registeredPastureKey)
        end
        spec.isActive = false
        spec.pastureKey = 0
        spec.registeredPastureKey = 0
        spec.linkX, spec.linkY, spec.linkZ = nil, nil, nil
        spec.pendingRestore = false
    end

    if spec.baleTrigger ~= nil then
        -- Leave the native trigger callback enabled in both states so BaleLoader
        -- vehicles can remain registered while the ring is activated/deactivated.
        -- Actual transfer is still blocked while inactive by the target-interface
        -- checks and because BaleUnloadTrigger:update() only runs for an active ring.
        spec.baleTrigger.isEnabled = true
    end
    self:updateFreeformFeedRingVisuals()
    return true
end

function FreeformFeedRing:updateFreeformFeedRingVisuals()
    local spec = self.spec_freeformFeedRing
    if spec == nil then
        return
    end
    local fillLevel = self:getFillUnitFillLevel(spec.fillUnitIndex) or 0
    local capacity = self:getFillUnitCapacity(spec.fillUnitIndex) or 0
    local state = capacity > 0 and math.clamp(fillLevel / capacity, 0, 1) or 0

    if spec.foodPlane ~= nil then
        local fillType = self:getFillUnitFillType(spec.fillUnitIndex)
        if fillType == nil or fillType == FillType.UNKNOWN then
            fillType = spec.defaultFillType
        end
        if fillType ~= nil then
            spec.foodPlane:setFillType(fillType)
        end
        spec.foodPlane:setState(state)
        setVisibility(spec.foodPlane.node, spec.isActive)
    end

    if spec.markerNode ~= nil then
        setVisibility(spec.markerNode, spec.isActive)
    end
    if spec.markerVisualNode ~= nil and spec.markerVisualNode ~= 0 and entityExists(spec.markerVisualNode) then
        setVisibility(spec.markerVisualNode, spec.isActive)
    end
end

function FreeformFeedRing:onFillUnitFillLevelChanged(fillUnitIndex, fillLevelDelta, fillTypeIndex, toolType, fillPositionData, appliedDelta)
    local spec = self.spec_freeformFeedRing
    if spec ~= nil and fillUnitIndex == spec.fillUnitIndex then
        self:updateFreeformFeedRingVisuals()
        local manager = getPastureManager()
        if manager ~= nil and manager.updateNativeEquipmentFeedingPlaces ~= nil and (tonumber(spec.pastureKey) or 0) ~= 0 then
            manager:updateNativeEquipmentFeedingPlaces(spec.pastureKey, self, "food", "feed level changed")
        end
    end
end

function FreeformFeedRing:getFreeformFoodAvailable()
    local spec = self.spec_freeformFeedRing
    if not spec.isActive then
        return 0
    end
    return math.max(self:getFillUnitFillLevel(spec.fillUnitIndex) or 0, 0)
end

function FreeformFeedRing:getFreeformFoodCapacity()
    local spec = self.spec_freeformFeedRing
    if not spec.isActive then
        return 0
    end
    return math.max(self:getFillUnitCapacity(spec.fillUnitIndex) or 0, 0)
end

function FreeformFeedRing:getFreeformFoodFillType()
    return self:getFillUnitFillType(self.spec_freeformFeedRing.fillUnitIndex)
end

function FreeformFeedRing:getFreeformFeedPlaceNodes()
    local spec = self.spec_freeformFeedRing
    return spec ~= nil and spec.foodPlaceNodes or nil
end

function FreeformFeedRing:consumeFreeformFood(requestedLitres)
    local spec = self.spec_freeformFeedRing
    if not self.isServer or not spec.isActive then
        return 0
    end

    local available = math.max(self:getFillUnitFillLevel(spec.fillUnitIndex) or 0, 0)
    local amount = math.min(available, math.max(tonumber(requestedLitres) or 0, 0))
    if amount <= 0 then
        return 0
    end

    local fillType = self:getFillUnitFillType(spec.fillUnitIndex)
    local appliedDelta = self:addFillUnitFillLevel(self:getOwnerFarmId(), spec.fillUnitIndex, -amount, fillType, ToolType.UNDEFINED, nil)
    return math.abs(appliedDelta or 0)
end

function FreeformFeedRing:clearFreeformFeedRingFood()
    local spec = self.spec_freeformFeedRing
    if not self.isServer or spec == nil then
        return 0
    end

    local fillLevel = math.max(self:getFillUnitFillLevel(spec.fillUnitIndex) or 0, 0)
    if fillLevel <= 0.01 then
        return 0
    end

    local fillType = self:getFillUnitFillType(spec.fillUnitIndex)
    local appliedDelta = self:addFillUnitFillLevel(self:getOwnerFarmId(), spec.fillUnitIndex, -math.huge, fillType, ToolType.UNDEFINED, nil)
    local removed = math.abs(appliedDelta or 0)
    if removed > 0.01 then
        logInfo("Ring feeder deactivated; cleared %.0f l of stored feed", removed)
    end
    return removed
end

function FreeformFeedRing:getIsFillTypeAllowed(fillTypeIndex, extraAttributes)
    local spec = self.spec_freeformFeedRing
    if spec == nil or not self:getFillUnitAllowsFillType(spec.fillUnitIndex, fillTypeIndex) then
        return false
    end

    -- FillUnit changes the current fill type when a different material is added.
    -- A ring feeder should not silently discard its existing contents, so only
    -- accept a different bale type once the feeder is empty.
    local currentLevel = math.max(0, self:getFillUnitFillLevel(spec.fillUnitIndex) or 0)
    local currentFillType = self:getFillUnitFillType(spec.fillUnitIndex)
    return currentLevel <= 0.01 or currentFillType == nil or currentFillType == FillType.UNKNOWN or currentFillType == fillTypeIndex
end

function FreeformFeedRing:getIsToolTypeAllowed(toolType)
    return self.spec_freeformFeedRing ~= nil and toolType == ToolType.BALE
end

function FreeformFeedRing:addFillLevelFromTool(farmId, fillLevelDelta, fillTypeIndex, fillPositionData, toolType, extraAttributes)
    local spec = self.spec_freeformFeedRing
    if not spec.isActive then
        return 0
    end
    return self:addFillUnitFillLevel(farmId, spec.fillUnitIndex, fillLevelDelta, fillTypeIndex, toolType, fillPositionData)
end

function FreeformFeedRing:getFreeCapacity(fillTypeIndex, farmId, extraAttributes)
    local spec = self.spec_freeformFeedRing
    if spec == nil or not self:getIsFillTypeAllowed(fillTypeIndex, extraAttributes) then
        return 0
    end

    -- Keep the physical target discoverable while inactive so GIANTS trigger
    -- users that entered before activation do not cache it as unsupported. The
    -- authoritative transfer remains blocked by addFillLevelFromTool until the
    -- ring is linked to a pasture.
    return self:getFillUnitFreeCapacity(spec.fillUnitIndex)
end

function FreeformFeedRing:onWriteStream(streamId, connection)
    if not connection:getIsServer() then
        local spec = self.spec_freeformFeedRing
        streamWriteBool(streamId, spec.isActive == true)
        streamWriteInt32(streamId, spec.pastureKey or 0)
    end
end

function FreeformFeedRing:onReadStream(streamId, connection)
    if connection:getIsServer() then
        local isActive = streamReadBool(streamId)
        local pastureKey = streamReadInt32(streamId)
        self:setFreeformFeedRingActive(isActive, false, pastureKey)
    end
end

function FreeformFeedRing:saveToXMLFile(xmlFile, key, usedModNames)
    -- Vehicle already passes the specialization-specific save key here.
    xmlFile:setValue(key .. "#isActive", self.spec_freeformFeedRing.isActive == true)
end
