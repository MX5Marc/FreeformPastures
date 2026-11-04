FreeformRLRMUIBridge = FreeformRLRMUIBridge or {}

FreeformRLRMUIBridge.LOG_PREFIX = "[DerwenFieldPastures][RLRMUI] "
FreeformRLRMUIBridge.MAX_ANIMALS = 65535
FreeformRLRMUIBridge.proxies = FreeformRLRMUIBridge.proxies or {}
FreeformRLRMUIBridge.MOD_DIRECTORY = FreeformRLRMUIBridge.MOD_DIRECTORY or (g_currentModDirectory or "")
FreeformRLRMUIBridge.nativeEnumerationActive = false

local function fpUiInfo(text, ...)
    Logging.info(FreeformRLRMUIBridge.LOG_PREFIX .. tostring(text), ...)
end

local function fpUiWarning(text, ...)
    Logging.warning(FreeformRLRMUIBridge.LOG_PREFIX .. tostring(text), ...)
end

local function fpUiText(key, fallback)
    if g_i18n ~= nil and type(g_i18n.getText) == "function" then
        local ok, value = pcall(g_i18n.getText, g_i18n, key)
        if ok and value ~= nil and value ~= "" and value ~= key then
            return value
        end
    end
    return fallback or tostring(key or "")
end

local function fpUiClamp01(value)
    return math.max(0, math.min(1, tonumber(value) or 0))
end

local function fpUiFormatVolume(litres)
    local value = math.max(0, tonumber(litres) or 0)
    if g_i18n ~= nil and type(g_i18n.formatVolume) == "function" then
        local ok, text = pcall(g_i18n.formatVolume, g_i18n, value, 0)
        if ok and text ~= nil then return text end
    end
    return string.format("%.0f l", value)
end

local function fpUiBuildPastureDisplay(proxy)
    local manager = FreeformRLRMUIBridge.manager
    local session = proxy ~= nil and proxy.fpSession or nil
    if manager == nil or session == nil then return nil end

    if type(manager.ensureSessionFoodPools) == "function" then
        pcall(manager.ensureSessionFoodPools, manager, session)
    end

    local feedRing = { currentLitres = 0, capacityLitres = 0, ringCount = 0 }
    if type(manager.getFeedRingFoodSnapshot) == "function" then
        local ok, result = pcall(manager.getFeedRingFoodSnapshot, manager, session)
        if ok and type(result) == "table" then feedRing = result end
    end

    local water = { currentLitres = 0, capacityLitres = 0, troughCount = 0 }
    if type(manager.getWaterTroughSnapshot) == "function" then
        local ok, result = pcall(manager.getWaterTroughSnapshot, manager, session)
        if ok and type(result) == "table" then water = result end
    end

    local groundValue = math.max(0, tonumber(session.remainingGrassFeedLitres) or 0)
    local groundCapacity = math.max(0, tonumber(session.grassFeedLitres) or 0)
    local browseValue = math.max(0, tonumber(session.remainingBrowseFeedLitres) or 0)
    local browseCapacity = math.max(0, tonumber(session.browseFeedLitres) or 0)
    local ringValue = math.max(0, tonumber(feedRing.currentLitres) or 0)
    local ringCapacity = math.max(0, tonumber(feedRing.capacityLitres) or 0)
    local waterValue = math.max(0, tonumber(water.currentLitres) or 0)
    local waterCapacity = math.max(0, tonumber(water.capacityLitres) or 0)
    local waterCount = math.max(0, tonumber(water.troughCount) or 0)

    local animalTypeIndex = tonumber(proxy.fpAnimalTypeIndex)
    local isCow = AnimalType ~= nil and AnimalType.COW ~= nil
        and animalTypeIndex == tonumber(AnimalType.COW)
    local isAlpaca = type(manager.isAlpacaType) == "function" and manager:isAlpacaType(animalTypeIndex)
    local groundOnly = isCow or isAlpaca
    local demandUnknown = isAlpaca and (type(manager.hasVerifiedAlpacaDemand) ~= "function" or not manager:hasVerifiedAlpacaDemand(session))

    local mixed = false
    if type(manager.isMixedSpeciesSession) == "function" then
        local ok, value = pcall(manager.isMixedSpeciesSession, manager, session)
        mixed = ok and value == true
    end

    local foodPercent
    if groundOnly then
        foodPercent = groundCapacity > 0 and fpUiClamp01(groundValue / groundCapacity) or 0
    else
        foodPercent = fpUiClamp01((tonumber(session.feedPercent) or 0) / 100)
    end

    local relevantFood = groundOnly and groundValue or (groundValue + browseValue + ringValue)
    local isPaused = session.grazingPausedByGate == true
    local waterDemand = math.max(0, tonumber(session.dailyWaterDemandLitres) or 0)
    local waterUnavailable = waterDemand > 0 and (waterCount <= 0 or waterValue <= 0.01)

    local statusText
    if demandUnknown then
        statusText = "Native alpaca demand unavailable; paused"
    elseif isPaused then
        statusText = fpUiText("fp_hud_status_paused", "Paused")
    elseif relevantFood <= 0.01 then
        statusText = fpUiText("fp_hud_status_depleted", "Food depleted")
    elseif waterUnavailable then
        statusText = "Water unavailable"
    elseif mixed then
        statusText = "Mixed grazing"
    elseif isAlpaca then
        statusText = "Alpaca grazing"
    elseif isCow then
        statusText = "Cattle grazing"
    else
        statusText = fpUiText("fp_hud_status_grazing", "Grazing")
    end

    local strawStored = math.max(0, tonumber(session.strawLitres) or 0)
    local strawReserve = math.max(0, tonumber(session.strawBaleReserveLitres) or 0)
    local beddingAvailable = strawStored + strawReserve
    local beddingDemand = math.max(0, tonumber(session.dailyStrawDemandLitres) or 0)
    local beddingText = "None"
    if type(manager.getBeddingHudText) == "function" then
        local ok, value = pcall(manager.getBeddingHudText, manager, session)
        if ok and value ~= nil then beddingText = tostring(value) end
    end

    local gateVisible = session.isPaddock == true or session.locationType == "paddock"
    local gateSecure = session.gateSecure ~= false

    return {
        isCow = isCow,
        isAlpaca = isAlpaca,
        groundOnly = groundOnly,
        demandUnknown = demandUnknown,
        mixed = mixed,
        groundValue = groundValue,
        groundCapacity = groundCapacity,
        browseValue = browseValue,
        browseCapacity = browseCapacity,
        ringValue = ringValue,
        ringCapacity = ringCapacity,
        ringCount = math.max(0, tonumber(feedRing.ringCount) or 0),
        waterValue = waterValue,
        waterCapacity = waterCapacity,
        waterCount = waterCount,
        waterDemand = waterDemand,
        waterUnavailable = waterUnavailable,
        foodPercent = foodPercent,
        statusText = statusText,
        isPaused = isPaused,
        beddingAvailable = beddingAvailable,
        beddingDemand = beddingDemand,
        beddingText = beddingText,
        gateVisible = gateVisible,
        gateSecure = gateSecure
    }
end

local function fpUiIsRLRMAnimal(animal)
    return animal ~= nil
        and type(animal.getIdentifiers) == "function"
        and (animal.isIndividual == true or animal.uniqueId ~= nil)
end

local function fpUiGetAnimalTypeIndex(animal)
    if animal == nil then return nil end
    local animalTypeIndex = tonumber(animal.animalTypeIndex)
    if animalTypeIndex ~= nil then return animalTypeIndex end

    local subTypeIndex = tonumber(animal.subTypeIndex)
    local animalSystem = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    if subTypeIndex ~= nil and animalSystem ~= nil and type(animalSystem.getTypeIndexBySubTypeIndex) == "function" then
        local ok, value = pcall(animalSystem.getTypeIndexBySubTypeIndex, animalSystem, subTypeIndex)
        if ok then return tonumber(value) end
    end
    return nil
end

local function fpUiGetAnimalCount(animals)
    local count = 0
    for _, animal in ipairs(animals or {}) do
        local n = tonumber(animal ~= nil and animal.numAnimals or nil)
        if n == nil and animal ~= nil and type(animal.getNumAnimals) == "function" then
            local ok, value = pcall(animal.getNumAnimals, animal)
            if ok then n = tonumber(value) end
        end
        count = count + math.max(0, math.floor(n or 1))
    end
    return count
end

local function fpUiLocationKey(session)
    if session == nil then return "unknown" end
    local id = tonumber(session.fieldId)
    if session.isPaddock == true or session.locationType == "paddock" then
        id = tonumber(session.paddockId) or id
        return "paddock:" .. tostring(id or "?")
    end
    return "field:" .. tostring(id or "?")
end

local function fpUiLocationLabel(session)
    if session == nil then return "Freeform Pasture" end
    if session.isPaddock == true or session.locationType == "paddock" then
        local id = math.abs(tonumber(session.paddockId) or tonumber(session.fieldId) or 0)
        if id > 0 then return string.format("Freeform Pasture (Paddock %d)", id) end
        return "Freeform Pasture"
    end

    local fieldId = tonumber(session.fieldId)
    if fieldId ~= nil then return string.format("Freeform Pasture (Field %d)", fieldId) end
    return "Freeform Pasture"
end

local function fpUiAnimalTypeLabel(animalTypeIndex)
    if AnimalType ~= nil then
        if AnimalType.SHEEP ~= nil and tonumber(animalTypeIndex) == tonumber(AnimalType.SHEEP) then return "Sheep / Goats" end
        if AnimalType.COW ~= nil and tonumber(animalTypeIndex) == tonumber(AnimalType.COW) then return "Cattle" end
        if AnimalType.ALPACA ~= nil and tonumber(animalTypeIndex) == tonumber(AnimalType.ALPACA) then return "Alpacas" end
        if AnimalType.PIG ~= nil and tonumber(animalTypeIndex) == tonumber(AnimalType.PIG) then return "Pigs" end
        if AnimalType.HORSE ~= nil and tonumber(animalTypeIndex) == tonumber(AnimalType.HORSE) then return "Horses" end
        if AnimalType.CHICKEN ~= nil and tonumber(animalTypeIndex) == tonumber(AnimalType.CHICKEN) then return "Chickens" end
    end
    return string.format("Animals %s", tostring(animalTypeIndex or "?"))
end

local function fpUiFilteredAnimals(session, animalTypeIndex)
    local animals = {}
    for _, animal in ipairs(session ~= nil and session.storedClusters or {}) do
        if fpUiIsRLRMAnimal(animal)
            and tonumber(fpUiGetAnimalTypeIndex(animal)) == tonumber(animalTypeIndex) then
            animals[#animals + 1] = animal
        end
    end
    return animals
end

local function fpUiGetSessionAnimalTypes(session)
    local seen, result = {}, {}
    for _, animal in ipairs(session ~= nil and session.storedClusters or {}) do
        if fpUiIsRLRMAnimal(animal) then
            local animalTypeIndex = fpUiGetAnimalTypeIndex(animal)
            if animalTypeIndex ~= nil and not seen[animalTypeIndex] then
                seen[animalTypeIndex] = true
                result[#result + 1] = animalTypeIndex
            end
        end
    end
    table.sort(result)
    return result
end

local function fpUiProxyKey(session, animalTypeIndex)
    return table.concat({
        tostring(tonumber(session ~= nil and session.farmId) or 0),
        fpUiLocationKey(session),
        tostring(animalTypeIndex or "?")
    }, "|")
end

local function fpUiCreateProxy(session, animalTypeIndex)
    local proxy = {
        fpIsFreeformPastureUIProxy = true,
        fpSession = session,
        fpManager = FreeformRLRMUIBridge.manager,
        fpAssessmentSiteId = session ~= nil and session.assessmentSiteId or nil,
        fpAnimalTypeIndex = animalTypeIndex,
        ownerFarmId = tonumber(session ~= nil and session.farmId) or 0,
        isServer = g_server ~= nil,
        storeItem = {
            -- Menu-specific copy has transparent top padding so RLRM's fixed pen-icon
            -- viewport shows the full Freeform artwork instead of clipping its crest.
            imageFilename = FreeformRLRMUIBridge.MOD_DIRECTORY .. "icon_FreeformPastures_menu.dds"
        }
    }

    local sortHotspot = {}
    function sortHotspot:getWorldPosition()
        local activeSession = proxy.fpSession
        return tonumber(activeSession ~= nil and activeSession.originX) or 0,
            tonumber(activeSession ~= nil and activeSession.originZ) or 0
    end
    proxy.fpSortHotspot = sortHotspot

    local clusterView = {
        owner = proxy,
        maxNumAnimals = FreeformRLRMUIBridge.MAX_ANIMALS
    }

    function clusterView:getClusters()
        return fpUiFilteredAnimals(proxy.fpSession, proxy.fpAnimalTypeIndex)
    end

    function clusterView:getAnimals()
        return self:getClusters()
    end

    function clusterView:getCluster(index)
        return self:getClusters()[index]
    end

    proxy.spec_husbandryAnimals = clusterView

    function proxy:getName()
        return string.format("%s - %s", fpUiLocationLabel(self.fpSession), fpUiAnimalTypeLabel(self.fpAnimalTypeIndex))
    end

    function proxy:getOwnerFarmId()
        return tonumber(self.ownerFarmId) or 0
    end

    function proxy:getAnimalTypeIndex()
        return tonumber(self.fpAnimalTypeIndex)
    end

    function proxy:getClusters()
        return self.spec_husbandryAnimals:getClusters()
    end

    function proxy:getNumOfClusters()
        return #self:getClusters()
    end

    function proxy:getNumOfAnimals()
        return fpUiGetAnimalCount(self:getClusters())
    end

    function proxy:getMaxNumOfAnimals()
        return FreeformRLRMUIBridge.MAX_ANIMALS
    end

    -- GIANTS' Animals-frame sorter unconditionally dereferences the hotspot returned
    -- by getHotspot(). Expose a lightweight location object only while that frame is
    -- enumerating/sorting; outside that narrow window return nil so the normal
    -- "show on map" action never treats this presentation proxy as a real hotspot.
    function proxy:getHotspot(_index)
        if FreeformRLRMUIBridge.nativeEnumerationActive == true then
            return self.fpSortHotspot
        end
        return nil
    end

    -- Native Animals-frame presentation contract. These methods are deliberately
    -- read-only and derive their animal rows from the genuine RLRM Animal object.
    function proxy:getConditionInfos()
        local display = fpUiBuildPastureDisplay(self)
        if display == nil then return {} end

        local infos = {}

        -- RLRM provides five condition rows. Mirror the same live Freeform values
        -- shown in the in-world pasture HUD rather than fabricating GIANTS storage.
        if display.waterCount > 0 or display.waterDemand > 0 then
            local waterText = display.waterCount > 0
                and string.format("%s / %s", fpUiFormatVolume(display.waterValue), fpUiFormatVolume(display.waterCapacity))
                or "None"
            infos[#infos + 1] = {
                title = fpUiText("fp_hud_water_trough", "Water trough"),
                valueText = waterText,
                value = display.waterValue,
                ratio = display.waterCapacity > 0 and fpUiClamp01(display.waterValue / display.waterCapacity) or 0,
                disabled = display.waterCount <= 0
            }
        end

        if display.beddingAvailable > 0.01 or display.beddingDemand > 0.01 then
            local beddingRatio = 0
            if display.beddingAvailable > 0.01 then
                beddingRatio = display.beddingDemand > 0.01
                    and fpUiClamp01(display.beddingAvailable / display.beddingDemand)
                    or 1
            end
            infos[#infos + 1] = {
                title = fpUiText("fp_hud_straw_bedding", "Bedding"),
                valueText = display.beddingText,
                value = display.beddingAvailable,
                ratio = beddingRatio,
                disabled = false
            }
        end

        infos[#infos + 1] = {
            title = fpUiText("fp_hud_food_remaining", "Food remaining"),
            valueText = string.format("%.0f%%", display.foodPercent * 100),
            value = display.foodPercent * 100,
            ratio = display.foodPercent,
            disabled = false
        }

        local statusGood = not display.demandUnknown and not display.isPaused and not display.waterUnavailable
            and display.statusText ~= fpUiText("fp_hud_status_depleted", "Food depleted")
        infos[#infos + 1] = {
            title = fpUiText("fp_hud_status", "Status"),
            valueText = display.statusText,
            value = statusGood and 1 or 0,
            ratio = statusGood and 1 or 0,
            disabled = display.demandUnknown == true
        }

        if display.gateVisible then
            infos[#infos + 1] = {
                title = fpUiText("fp_hud_gate", "Gate"),
                valueText = display.gateSecure
                    and fpUiText("fp_hud_gate_secure", "Secure")
                    or fpUiText("fp_hud_gate_open", "Open"),
                value = display.gateSecure and 1 or 0,
                ratio = display.gateSecure and 1 or 0,
                disabled = false
            }
        end

        return infos
    end

    function proxy:getFoodInfos()
        local display = fpUiBuildPastureDisplay(self)
        if display == nil then return {} end

        local rows = {}
        local totalCapacity = 0

        local function addFoodRow(title, value, ownCapacity)
            value = math.max(0, tonumber(value) or 0)
            ownCapacity = math.max(0, tonumber(ownCapacity) or 0)
            rows[#rows + 1] = {
                title = title,
                value = value,
                ratio = ownCapacity > 0 and fpUiClamp01(value / ownCapacity) or 0,
                -- RLRM/GIANTS calculate the total-food bar from the common capacity
                -- field. Filled below once the complete Freeform pool is known.
                capacity = 0,
                ignoreCapacity = false
            }
            totalCapacity = totalCapacity + ownCapacity
        end

        addFoodRow(fpUiText("fp_hud_grass_food", "Ground forage"),
            display.groundValue, display.groundCapacity)

        -- Sheep/goats can browse and use the physical ring feeder. Cattle currently
        -- consume ground forage only, including when sharing a mixed pasture.
        if not display.groundOnly then
            if display.browseCapacity > 0.01 or display.browseValue > 0.01 then
                addFoodRow(fpUiText("fp_hud_browse_food", "Browse"),
                    display.browseValue, display.browseCapacity)
            end
            if display.ringCount > 0 or display.ringCapacity > 0.01 or display.ringValue > 0.01 then
                addFoodRow(fpUiText("fp_hud_ring_feed", "Ring feeder"),
                    display.ringValue, display.ringCapacity)
            end
        end

        local totalValue = 0
        for _, row in ipairs(rows) do totalValue = totalValue + (tonumber(row.value) or 0) end
        local sharedCapacity = totalCapacity
        if sharedCapacity <= 0 and totalValue > 0 then sharedCapacity = totalValue end
        for _, row in ipairs(rows) do row.capacity = sharedCapacity end

        return rows
    end

    function proxy:getAnimalInfos(animal)
        local infos = {}
        if animal ~= nil and type(animal.addInfos) == "function" then
            local ok, err = pcall(animal.addInfos, animal, infos)
            if not ok then
                fpUiWarning("Native Animals menu could not build info rows for animal %s: %s",
                    tostring(animal.uniqueId), tostring(err))
            end
        end
        return infos
    end

    function proxy:getAnimalDescription(animal)
        if animal == nil or g_currentMission == nil or g_currentMission.animalSystem == nil then return "" end
        local subTypeIndex = nil
        if type(animal.getSubTypeIndex) == "function" then
            local ok, value = pcall(animal.getSubTypeIndex, animal)
            if ok then subTypeIndex = value end
        else
            subTypeIndex = animal.subTypeIndex
        end
        local age = tonumber(animal.age) or 0
        if type(animal.getAge) == "function" then
            local ok, value = pcall(animal.getAge, animal)
            if ok and tonumber(value) ~= nil then age = tonumber(value) end
        end
        if subTypeIndex ~= nil and type(g_currentMission.animalSystem.getVisualByAge) == "function" then
            local ok, visual = pcall(g_currentMission.animalSystem.getVisualByAge,
                g_currentMission.animalSystem, subTypeIndex, age)
            if ok and visual ~= nil and visual.store ~= nil then
                return visual.store.description or ""
            end
        end
        return ""
    end

    function proxy:raiseActive() end

    return proxy
end

local function fpUiGetProxy(session, animalTypeIndex)
    local key = fpUiProxyKey(session, animalTypeIndex)
    local proxy = FreeformRLRMUIBridge.proxies[key]
    if proxy == nil then
        proxy = fpUiCreateProxy(session, animalTypeIndex)
        FreeformRLRMUIBridge.proxies[key] = proxy
    else
        proxy.fpSession = session
        proxy.fpAssessmentSiteId = session ~= nil and session.assessmentSiteId or nil
        proxy.fpAnimalTypeIndex = animalTypeIndex
        proxy.ownerFarmId = tonumber(session ~= nil and session.farmId) or 0
        proxy.isServer = g_server ~= nil
    end
    return proxy
end

function FreeformRLRMUIBridge.getInfoProxiesForFarm(manager, farmId)
    local result = {}
    if manager == nil or farmId == nil or tonumber(farmId) == 0 then return result end

    local liveKeys = {}
    for _, session in pairs(manager.sessions or {}) do
        if session ~= nil
            and tonumber(session.farmId) == tonumber(farmId)
            and type(session.storedClusters) == "table"
            and #session.storedClusters > 0 then
            for _, animalTypeIndex in ipairs(fpUiGetSessionAnimalTypes(session)) do
                local key = fpUiProxyKey(session, animalTypeIndex)
                local proxy = fpUiGetProxy(session, animalTypeIndex)
                proxy.fpManager = manager
                proxy.fpAssessmentSiteId = session.assessmentSiteId
                liveKeys[key] = true
                result[#result + 1] = proxy
            end
        end
    end

    for key, proxy in pairs(FreeformRLRMUIBridge.proxies) do
        if proxy ~= nil and tonumber(proxy.ownerFarmId) == tonumber(farmId) and not liveKeys[key] then
            FreeformRLRMUIBridge.proxies[key] = nil
        end
    end

    table.sort(result, function(a, b)
        return tostring(a:getName()) < tostring(b:getName())
    end)
    return result
end

local function fpUiWithInfoEnumeration(manager, func, frame, ...)
    if RLAnimalQuery == nil or type(RLAnimalQuery.listHusbandriesForFarm) ~= "function" then
        return func(frame, ...)
    end

    local originalList = RLAnimalQuery.listHusbandriesForFarm
    RLAnimalQuery.listHusbandriesForFarm = function(farmId)
        local result = originalList(farmId) or {}
        local proxies = FreeformRLRMUIBridge.getInfoProxiesForFarm(manager, farmId)
        for _, proxy in ipairs(proxies) do
            result[#result + 1] = proxy
        end
        table.sort(result, function(a, b)
            local nameA = (a ~= nil and type(a.getName) == "function" and a:getName()) or ""
            local nameB = (b ~= nil and type(b.getName) == "function" and b:getName()) or ""
            return tostring(nameA) < tostring(nameB)
        end)
        return result
    end

    local ok, result = pcall(func, frame, ...)
    RLAnimalQuery.listHusbandriesForFarm = originalList
    if not ok then error(result) end
    return result
end

local function fpUiWithNativeAnimalsEnumeration(manager, func, frame, ...)
    local mission = g_currentMission
    local husbandrySystem = mission ~= nil and mission.husbandrySystem or nil
    if husbandrySystem == nil or type(husbandrySystem.getPlaceablesByFarm) ~= "function" then
        return func(frame, ...)
    end

    local originalGetPlaceables = husbandrySystem.getPlaceablesByFarm
    local args = {...}
    local injectedNames = {}

    husbandrySystem.getPlaceablesByFarm = function(system, farmId, ...)
        local native = originalGetPlaceables(system, farmId, ...) or {}
        local merged = {}
        for _, placeable in ipairs(native) do
            merged[#merged + 1] = placeable
        end

        local proxies = FreeformRLRMUIBridge.getInfoProxiesForFarm(manager, farmId)
        for _, proxy in ipairs(proxies) do
            merged[#merged + 1] = proxy
            injectedNames[#injectedNames + 1] = proxy:getName()
        end
        return merged
    end

    FreeformRLRMUIBridge.nativeEnumerationActive = true
    local ok, err = pcall(function()
        func(frame, unpack(args))
    end)
    FreeformRLRMUIBridge.nativeEnumerationActive = false
    husbandrySystem.getPlaceablesByFarm = originalGetPlaceables

    if ok then
        if #injectedNames > 0 and FreeformRLRMUIBridge.nativeEnumerationLogged ~= true then
            FreeformRLRMUIBridge.nativeEnumerationLogged = true
            fpUiInfo("Native ESC Animals menu exposed %d Freeform view(s): %s",
                #injectedNames, table.concat(injectedNames, "; "))
        end
        return
    end

    -- A presentation adapter must never make the base Animals page unusable. If a
    -- future GIANTS/RLRM update expects another husbandry method, restore the real
    -- system immediately and rebuild the native list without Freeform entries.
    fpUiWarning("Native Animals menu Freeform enumeration failed; restored GIANTS-only list: %s", tostring(err))
    return func(frame, unpack(args))
end

local function fpUiIsSelectedProxy(frame)
    return frame ~= nil
        and frame.selectedHusbandry ~= nil
        and frame.selectedHusbandry.fpIsFreeformPastureUIProxy == true
end

local function fpUiSetReadOnlyButtons(frame)
    if frame == nil then return end
    local buttons = {}
    if frame.backButtonInfo ~= nil then buttons[#buttons + 1] = frame.backButtonInfo end
    if frame.filterButtonInfo ~= nil and type(frame.sortedHusbandries) == "table" and #frame.sortedHusbandries > 0 then
        buttons[#buttons + 1] = frame.filterButtonInfo
    end
    if frame.cycleFilterButtonInfo ~= nil and frame.farmId ~= nil and frame.farmId ~= 0 then
        buttons[#buttons + 1] = frame.cycleFilterButtonInfo
    end
    frame.menuButtonInfo = buttons
    if type(frame.setMenuButtonInfoDirty) == "function" then frame:setMenuButtonInfoDirty() end
end

local function fpUiInstallMutationGuard(methodName)
    if RLMenuInfoFrame == nil then return false end
    local original = RLMenuInfoFrame[methodName]
    if type(original) ~= "function" then return false end

    FreeformRLRMUIBridge.originalMutationMethods = FreeformRLRMUIBridge.originalMutationMethods or {}
    if FreeformRLRMUIBridge.originalMutationMethods[methodName] ~= nil then return true end

    local wrapper = function(frame, ...)
        if fpUiIsSelectedProxy(frame) then
            fpUiInfo("Ignored RLRM Info action '%s' for Freeform read-only proxy '%s'", tostring(methodName), tostring(frame.selectedHusbandry:getName()))
            return
        end
        return original(frame, ...)
    end
    FreeformRLRMUIBridge.originalMutationMethods[methodName] = original
    FreeformRLRMUIBridge.mutationWrappers = FreeformRLRMUIBridge.mutationWrappers or {}
    FreeformRLRMUIBridge.mutationWrappers[methodName] = wrapper
    RLMenuInfoFrame[methodName] = wrapper
    return true
end

function FreeformRLRMUIBridge.tryInstall(manager)
    if FreeformRLRMUIBridge.installed == true then return true end
    if manager == nil then return false end

    -- The native GIANTS Animals frame is a shared game class and is safe to use as
    -- the capability check. RLRM's RLMenuInfoFrame / RLAnimalQuery live in RLRM's
    -- mod environment and are not reliable cross-mod globals, so they must NEVER
    -- gate installation of the native ESC -> Animals bridge.
    if InGameMenuAnimalsFrame == nil or type(InGameMenuAnimalsFrame.updateHusbandries) ~= "function" then
        return false
    end

    FreeformRLRMUIBridge.manager = manager
    FreeformRLRMUIBridge.originalNativeUpdateHusbandries = InGameMenuAnimalsFrame.updateHusbandries
    FreeformRLRMUIBridge.nativeUpdateHusbandriesWrapper = function(frame, ...)
        return fpUiWithNativeAnimalsEnumeration(FreeformRLRMUIBridge.manager,
            FreeformRLRMUIBridge.originalNativeUpdateHusbandries, frame, ...)
    end
    InGameMenuAnimalsFrame.updateHusbandries = FreeformRLRMUIBridge.nativeUpdateHusbandriesWrapper

    -- Optional RLRM standalone Info-menu bridge. These symbols may not be exported
    -- across the RLRM mod environment. If they are visible we adapt them too; if not,
    -- the native Animals-page integration remains fully installed and functional.
    local rlInfoInstalled = false
    if RLMenuInfoFrame ~= nil and RLAnimalQuery ~= nil
        and type(RLMenuInfoFrame.refreshHusbandries) == "function"
        and type(RLMenuInfoFrame.updateButtonVisibility) == "function"
        and type(RLAnimalQuery.listHusbandriesForFarm) == "function" then

        FreeformRLRMUIBridge.originalRefreshHusbandries = RLMenuInfoFrame.refreshHusbandries
        FreeformRLRMUIBridge.originalUpdateButtonVisibility = RLMenuInfoFrame.updateButtonVisibility

        FreeformRLRMUIBridge.refreshHusbandriesWrapper = function(frame, ...)
            return fpUiWithInfoEnumeration(FreeformRLRMUIBridge.manager,
                FreeformRLRMUIBridge.originalRefreshHusbandries, frame, ...)
        end

        FreeformRLRMUIBridge.updateButtonVisibilityWrapper = function(frame, ...)
            local result = FreeformRLRMUIBridge.originalUpdateButtonVisibility(frame, ...)
            if fpUiIsSelectedProxy(frame) then fpUiSetReadOnlyButtons(frame) end
            return result
        end

        RLMenuInfoFrame.refreshHusbandries = FreeformRLRMUIBridge.refreshHusbandriesWrapper
        RLMenuInfoFrame.updateButtonVisibility = FreeformRLRMUIBridge.updateButtonVisibilityWrapper

        local guardedMethods = {
            "onClickMark",
            "onClickMonitor",
            "onClickRename",
            "onRenameDone",
            "onClickDiseases",
            "onClickCastrate",
            "onClickInseminate"
        }
        for _, methodName in ipairs(guardedMethods) do
            fpUiInstallMutationGuard(methodName)
        end
        rlInfoInstalled = true
    end

    FreeformRLRMUIBridge.installed = true
    FreeformRLRMUIBridge.rlInfoInstalled = rlInfoInstalled
    manager.fpRLRMUIBridgePending = false

    if rlInfoInstalled then
        fpUiInfo("Animal menu bridges installed: native ESC Animals + RLRM Info expose read-only species-filtered Freeform proxies")
    else
        fpUiInfo("Native ESC Animals bridge installed; RLRM standalone Info symbols are not exported cross-mod (native bridge remains active)")
    end
    return true
end

function FreeformRLRMUIBridge.onManagerLoad(manager)
    FreeformRLRMUIBridge.manager = manager
    FreeformRLRMUIBridge.proxies = {}
    FreeformRLRMUIBridge.nativeEnumerationLogged = false
    manager.fpRLRMUIBridgePending = not FreeformRLRMUIBridge.tryInstall(manager)
    manager.fpRLRMUIBridgeRetryTimer = 0
    if manager.fpRLRMUIBridgePending then
        fpUiInfo("Animal menu bridges waiting for GIANTS/RLRM menu services to become available")
    end
end

function FreeformRLRMUIBridge.update(manager, dt)
    if manager == nil or manager.fpRLRMUIBridgePending ~= true then return end
    manager.fpRLRMUIBridgeRetryTimer = (manager.fpRLRMUIBridgeRetryTimer or 0) + (dt or 0)
    if manager.fpRLRMUIBridgeRetryTimer < 1000 then return end
    manager.fpRLRMUIBridgeRetryTimer = 0
    if FreeformRLRMUIBridge.tryInstall(manager) then
        manager.fpRLRMUIBridgePending = false
    end
end

function FreeformRLRMUIBridge.onManagerDelete(manager)
    if FreeformRLRMUIBridge.installed == true and InGameMenuAnimalsFrame ~= nil then
        if InGameMenuAnimalsFrame.updateHusbandries == FreeformRLRMUIBridge.nativeUpdateHusbandriesWrapper then
            InGameMenuAnimalsFrame.updateHusbandries = FreeformRLRMUIBridge.originalNativeUpdateHusbandries
        end
    end

    if FreeformRLRMUIBridge.installed == true and RLMenuInfoFrame ~= nil then
        if RLMenuInfoFrame.refreshHusbandries == FreeformRLRMUIBridge.refreshHusbandriesWrapper then
            RLMenuInfoFrame.refreshHusbandries = FreeformRLRMUIBridge.originalRefreshHusbandries
        end
        if RLMenuInfoFrame.updateButtonVisibility == FreeformRLRMUIBridge.updateButtonVisibilityWrapper then
            RLMenuInfoFrame.updateButtonVisibility = FreeformRLRMUIBridge.originalUpdateButtonVisibility
        end
        for methodName, wrapper in pairs(FreeformRLRMUIBridge.mutationWrappers or {}) do
            if RLMenuInfoFrame[methodName] == wrapper then
                RLMenuInfoFrame[methodName] = FreeformRLRMUIBridge.originalMutationMethods[methodName]
            end
        end
    end

    FreeformRLRMUIBridge.installed = false
    FreeformRLRMUIBridge.manager = nil
    FreeformRLRMUIBridge.proxies = {}
    FreeformRLRMUIBridge.nativeEnumerationActive = false
    FreeformRLRMUIBridge.nativeEnumerationLogged = false
    FreeformRLRMUIBridge.originalNativeUpdateHusbandries = nil
    FreeformRLRMUIBridge.nativeUpdateHusbandriesWrapper = nil
    FreeformRLRMUIBridge.originalRefreshHusbandries = nil
    FreeformRLRMUIBridge.originalUpdateButtonVisibility = nil
    FreeformRLRMUIBridge.refreshHusbandriesWrapper = nil
    FreeformRLRMUIBridge.updateButtonVisibilityWrapper = nil
    FreeformRLRMUIBridge.originalMutationMethods = {}
    FreeformRLRMUIBridge.mutationWrappers = {}
    if manager ~= nil then
        manager.fpRLRMUIBridgePending = false
        manager.fpRLRMUIBridgeRetryTimer = 0
    end
end
