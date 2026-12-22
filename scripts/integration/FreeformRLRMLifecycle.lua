FreeformRLRMLifecycle = FreeformRLRMLifecycle or {}

FreeformRLRMLifecycle.MAX_ANIMALS = 65535
FreeformRLRMLifecycle.LOG_PREFIX = "[DerwenFieldPastures][RLRMLifecycle] "

local function fpRlLogInfo(text, ...)
    Logging.info(FreeformRLRMLifecycle.LOG_PREFIX .. tostring(text), ...)
end

local function fpRlLogWarning(text, ...)
    Logging.warning(FreeformRLRMLifecycle.LOG_PREFIX .. tostring(text), ...)
end

local function fpRlGetAnimalCount(animals)
    local count = 0
    for _, animal in ipairs(animals or {}) do
        local numAnimals = tonumber(animal ~= nil and animal.numAnimals or nil)
        if numAnimals == nil and animal ~= nil and type(animal.getNumAnimals) == "function" then
            local ok, value = pcall(animal.getNumAnimals, animal)
            if ok then numAnimals = tonumber(value) end
        end
        count = count + math.max(0, math.floor(numAnimals or 1))
    end
    return count
end

local function fpRlGetAnimalTypeIndex(animal)
    if animal == nil then return nil end
    local animalTypeIndex = tonumber(animal.animalTypeIndex)
    if animalTypeIndex ~= nil then return animalTypeIndex end
    local subTypeIndex = tonumber(animal.subTypeIndex)
    if subTypeIndex ~= nil and g_currentMission ~= nil and g_currentMission.animalSystem ~= nil then
        local ok, value = pcall(g_currentMission.animalSystem.getTypeIndexBySubTypeIndex, g_currentMission.animalSystem, subTypeIndex)
        if ok then return tonumber(value) end
    end
    return nil
end

local function fpRlIsRLRMAnimal(animal)
    return animal ~= nil
        and type(animal.onDayChanged) == "function"
        and type(animal.onPeriodChanged) == "function"
        and type(animal.getIdentifiers) == "function"
        and (animal.isIndividual == true or animal.uniqueId ~= nil)
end

local function fpRlGetAnimals(clusterSystem)
    if clusterSystem == nil then return {} end
    if type(clusterSystem.getAnimals) == "function" then
        local ok, animals = pcall(clusterSystem.getAnimals, clusterSystem)
        if ok and type(animals) == "table" then return animals end
    end
    return type(clusterSystem.animals) == "table" and clusterSystem.animals or {}
end

local function fpRlLocationText(session)
    if session == nil then return "unknown pasture" end
    if session.isPaddock == true or session.locationType == "paddock" then
        return string.format("paddock %s", tostring(session.paddockId or session.fieldId or "?"))
    end
    return string.format("field %s", tostring(session.fieldId or "?"))
end

local function fpRlPopulationSignature(animals)
    local parts = {}
    for _, animal in ipairs(animals or {}) do
        if fpRlIsRLRMAnimal(animal) then
            parts[#parts + 1] = table.concat({
                tostring(animal.farmId or ""),
                tostring(animal.uniqueId or ""),
                tostring(animal.subTypeIndex or ""),
                tostring(animal.age or ""),
                tostring(animal.gender or ""),
                tostring(animal.health or ""),
                tostring(animal.isPregnant == true),
                tostring(animal.reproduction or 0),
                tostring(animal.isParent == true),
                tostring(animal.isLactating == true),
                tostring(animal.monthsSinceLastBirth or 0)
            }, ":")
        end
    end
    table.sort(parts)
    return table.concat(parts, "|")
end

local function fpRlVisualSignature(animals)
    local parts = {}
    for _, animal in ipairs(animals or {}) do
        if fpRlIsRLRMAnimal(animal) then
            parts[#parts + 1] = table.concat({
                tostring(animal.farmId or ""),
                tostring(animal.uniqueId or ""),
                tostring(animal.subTypeIndex or ""),
                tostring(animal.age or ""),
                tostring(animal.numAnimals or 1)
            }, ":")
        end
    end
    table.sort(parts)
    return table.concat(parts, "|")
end

local function fpRlBiologySummary(animals)
    local result = {
        animals = 0,
        pregnant = 0,
        parents = 0,
        deaths = 0
    }
    for _, animal in ipairs(animals or {}) do
        if fpRlIsRLRMAnimal(animal) then
            result.animals = result.animals + 1
            if animal.isPregnant == true then result.pregnant = result.pregnant + 1 end
            if animal.isParent == true then result.parents = result.parents + 1 end
            if animal.isDead == true or tonumber(animal.numAnimals or 1) <= 0 then result.deaths = result.deaths + 1 end
        end
    end
    return result
end

-- RLRM flushes the whole storage system, even during a single species'
-- day change. Each grazing group numbers its husbandries from one, so
-- combine them by engine ID and share the actual per-animal slot tables.
-- Freeform rebuilds the visible population once, after the biology pass.
local function fpRlBindVisuals(session, animals)
    local view = {
        husbandryIdsToVisualAnimalCount = {},
        visualAnimalCount = 0,
        animalIdToCluster = {},
        husbandryIds = {},
        updateVisuals = function() end
    }
    local bindings, hidden = {}, {}
    for _, record in ipairs(session.nativeVisualHusbandries or {}) do
        local h = record.husbandry
        if record.containsRLRMAnimals and h and h.animalIdToCluster and h.husbandryIdsToVisualAnimalCount then
            for index, engineId in pairs(h.husbandryIds or {}) do
                local slots = h.animalIdToCluster[index]
                if type(slots) == "table" then
                    view.husbandryIds[engineId] = engineId
                    view.animalIdToCluster[engineId] = slots
                    local n = 0
                    for slot, animal in pairs(slots) do
                        n = n + 1
                        bindings[animal] = {h=h, slots=slots, slot=slot, engineId=engineId,
                            fullId=tostring(engineId) .. "-" .. tostring(slot)}
                    end
                    local count = h.husbandryIdsToVisualAnimalCount[engineId] or n
                    view.husbandryIdsToVisualAnimalCount[engineId] = count
                    view.visualAnimalCount = view.visualAnimalCount + count
                end
            end
        end
    end

    -- removeCluster calls the engine BEFORE consulting the count. Never
    -- let a stale ID from a trailer, reload or previous pen target a new occupant.
    for _, animal in ipairs(animals) do
        local id, binding = animal.idFull, bindings[animal]
        if fpRlIsRLRMAnimal(animal) and id and id ~= "0-0" and id ~= "1-1"
            and (not binding or id ~= binding.fullId) then
            hidden[animal] = id
            animal.idFull = "0-0"
        end
    end

    local function finish()
        for animal, id in pairs(hidden) do
            if animal.idFull == "0-0" then animal.idFull = id end
        end
        for animal, binding in pairs(bindings) do
            -- RLRM has already removed this engine animal and cleared its
            -- shared slot. Reconcile the owning group's counts and release
            -- only the old visual wrapper. Teardown will skip the empty slot.
            if binding.slots[binding.slot] == nil then
                local h = binding.h
                h.husbandryIdsToVisualAnimalCount[binding.engineId] = view.husbandryIdsToVisualAnimalCount[binding.engineId]
                h.visualAnimalCount = math.max(0, h.visualAnimalCount - 1)
                if animal.idFull == binding.fullId then
                    DerwenFieldPastures.resetTransientRLRMVisualBinding(animal, true)
                end
            end
        end
    end
    return view, finish
end

function FreeformRLRMLifecycle.createStorageOwner(farmId)
    local owner = {
        ownerFarmId = tonumber(farmId) or 0,
        isServer = g_server ~= nil,
        spec_husbandryAnimals = nil,
        spec_husbandryFood = nil,
        spec_husbandryMilk = nil,
        fpIsFreeformPastureOwner = true,
        fpMessages = {}
    }

    function owner:getName()
        return self.fpSession ~= nil
            and string.format("Freeform Pasture (%s)", fpRlLocationText(self.fpSession))
            or "Freeform Pasture Native Animal Storage"
    end

    function owner:getOwnerFarmId()
        return tonumber(self.ownerFarmId) or 0
    end

    function owner:getClusterSystem()
        return self.fpClusterSystem
    end

    function owner:getNumOfAnimals()
        return fpRlGetAnimalCount(fpRlGetAnimals(self.fpClusterSystem))
    end

    function owner:raiseActive() end
    function owner:updatedClusters() end
    function owner:updateVisualAnimals() end
    function owner:getHasUnreadRLMessages() return false end
    function owner:setHasUnreadRLMessages() end

    -- Freeform is not a registered RLRM husbandry in the menu, so retain biology
    -- messages only as lightweight diagnostics instead of trying to inject a fake
    -- placeable into RLRM's husbandry-message UI/network layer.
    function owner:addRLMessage(id, animal, args)
        self.fpMessages[#self.fpMessages + 1] = {
            id = id,
            animal = animal,
            args = args
        }
        if #self.fpMessages > 50 then table.remove(self.fpMessages, 1) end
    end

    return owner
end

function FreeformRLRMLifecycle.attachClusterSystem(clusterSystem, owner, farmId, session)
    if clusterSystem == nil then return nil end
    owner = owner or clusterSystem.owner
    if owner == nil or owner.fpIsFreeformPastureOwner ~= true then
        owner = FreeformRLRMLifecycle.createStorageOwner(farmId)
        clusterSystem.owner = owner
    end

    owner.ownerFarmId = tonumber(farmId) or tonumber(owner.ownerFarmId) or 0
    owner.fpClusterSystem = clusterSystem
    owner.fpSession = session or owner.fpSession
    owner.isServer = g_server ~= nil
    clusterSystem.owner = owner
    return owner
end

local function fpRlMakeClusterView(realSystem, owner, animalTypeIndex)
    local view = {
        fpRealSystem = realSystem,
        owner = owner,
        isServer = realSystem ~= nil and realSystem.isServer ~= false,
        animalTypeIndex = animalTypeIndex
    }

    local function filteredAnimals()
        local animals = {}
        for _, animal in ipairs(fpRlGetAnimals(realSystem)) do
            if fpRlIsRLRMAnimal(animal) and tonumber(fpRlGetAnimalTypeIndex(animal)) == tonumber(animalTypeIndex) then
                animals[#animals + 1] = animal
            end
        end
        return animals
    end

    function view:getAnimals() return filteredAnimals() end
    function view:getClusters() return filteredAnimals() end
    function view:getCluster(index) return filteredAnimals()[index] end
    function view:getPendingDelta()
        if realSystem ~= nil and type(realSystem.getPendingDelta) == "function" then
            return realSystem:getPendingDelta()
        end
        return 0, 0, 0
    end
    function view:addPendingAddCluster(cluster) return realSystem:addPendingAddCluster(cluster) end
    function view:addPendingRemoveCluster(cluster) return realSystem:addPendingRemoveCluster(cluster) end
    function view:updateNow() return realSystem:updateNow() end
    function view:setDirty() if type(realSystem.setDirty) == "function" then return realSystem:setDirty() end end
    function view:getClusterById(id)
        if type(realSystem.getClusterById) == "function" then return realSystem:getClusterById(id) end
        return nil
    end
    function view:updateIdMapping()
        if type(realSystem.updateIdMapping) == "function" then return realSystem:updateIdMapping() end
    end

    return view
end

local function fpRlMakeSpec(owner, clusterView, animalTypeIndex, visuals)
    local spec = {
        clusterSystem = clusterView,
        clusterHusbandry = visuals,
        animalTypeIndex = animalTypeIndex,
        maxNumAnimals = FreeformRLRMLifecycle.MAX_ANIMALS,
        minTemp = nil,
        rlOvercapWarnedThisTick = false
    }

    function spec:getNumOfAnimals()
        return fpRlGetAnimalCount(self.clusterSystem:getAnimals())
    end

    function spec:getOwnerFarmId()
        return owner:getOwnerFarmId()
    end

    function spec:updateVisualAnimals() end

    return spec
end

local function fpRlRestoreRealClusterBindings(realSystem)
    for _, animal in ipairs(fpRlGetAnimals(realSystem)) do
        if animal ~= nil and type(animal.setClusterSystem) == "function" then
            pcall(animal.setClusterSystem, animal, realSystem)
        elseif animal ~= nil then
            animal.clusterSystem = realSystem
        end
    end
end

local function fpRlPlaceableListAdd(owner)
    local placeableSystem = g_currentMission ~= nil and g_currentMission.placeableSystem or nil
    local placeables = placeableSystem ~= nil and placeableSystem.placeables or nil
    if type(placeables) ~= "table" then return nil end
    for _, placeable in ipairs(placeables) do
        if placeable == owner then return nil end
    end
    placeables[#placeables + 1] = owner
    return placeables
end

local function fpRlPlaceableListRemove(placeables, owner)
    if type(placeables) ~= "table" then return end
    for i = #placeables, 1, -1 do
        if placeables[i] == owner then
            table.remove(placeables, i)
            return
        end
    end
end

local function fpRlEventTargetsOwner(event, owner)
    if event == nil or owner == nil then return false end
    if type(event) == "table" then
        for _, value in pairs(event) do
            if value == owner then return true end
        end
        local animal = rawget(event, "animal")
        if type(animal) == "table" and animal.clusterSystem ~= nil and animal.clusterSystem.owner == owner then
            return true
        end
    end
    return false
end

local function fpRlWithSuppressedOwnerBroadcasts(owner, func)
    local server = g_server
    local messageCenter = g_messageCenter
    local originalBroadcast = server ~= nil and server.broadcastEvent or nil
    local originalPublish = messageCenter ~= nil and messageCenter.publish or nil
    local broadcastInstalled = false
    local publishInstalled = false

    if server ~= nil and type(originalBroadcast) == "function" then
        broadcastInstalled = pcall(function()
            server.broadcastEvent = function(serverSelf, event, ...)
                if fpRlEventTargetsOwner(event, owner) then
                    return
                end
                return originalBroadcast(serverSelf, event, ...)
            end
        end)

        if not broadcastInstalled and server.netIsRunning then
            return false, "Could not install Freeform RLRM network isolation on multiplayer server"
        end
    end

    -- RLRM's AnimalClusterSystem also publishes its owner through the global
    -- message centre. A real husbandry has registered listeners for that object;
    -- Freeform deliberately does not, so suppress only this lightweight owner's
    -- cluster-update publish while forwarding every unrelated message unchanged.
    if messageCenter ~= nil and type(originalPublish) == "function" then
        publishInstalled = pcall(function()
            messageCenter.publish = function(messageCenterSelf, messageType, ...)
                if messageType == AnimalClusterUpdateEvent then
                    for i = 1, select("#", ...) do
                        if select(i, ...) == owner then return end
                    end
                end
                return originalPublish(messageCenterSelf, messageType, ...)
            end
        end)
    end

    local results = {pcall(func)}

    if broadcastInstalled then server.broadcastEvent = originalBroadcast end
    if publishInstalled then messageCenter.publish = originalPublish end

    return results[1], results[2]
end

local function fpRlGetAnimalTypes(realSystem)
    local seen = {}
    local result = {}
    for _, animal in ipairs(fpRlGetAnimals(realSystem)) do
        if fpRlIsRLRMAnimal(animal) then
            local animalTypeIndex = fpRlGetAnimalTypeIndex(animal)
            if animalTypeIndex ~= nil and not seen[animalTypeIndex] then
                seen[animalTypeIndex] = true
                result[#result + 1] = animalTypeIndex
            end
        end
    end
    table.sort(result)
    return result
end

local function fpRlPrepareType(owner, realSystem, animalTypeIndex, visuals)
    local view = fpRlMakeClusterView(realSystem, owner, animalTypeIndex)
    local spec = fpRlMakeSpec(owner, view, animalTypeIndex, visuals)
    owner.spec_husbandryAnimals = spec
    owner.animalTypeIndex = animalTypeIndex

    if PlaceableHusbandryAnimals ~= nil and type(PlaceableHusbandryAnimals._flushPenDayChange) == "function" then
        owner._flushPenDayChange = PlaceableHusbandryAnimals._flushPenDayChange
    else
        owner._flushPenDayChange = function(_, localSpec, totalChildren, totalDeaths)
            if (tonumber(totalChildren) or 0) == 0 and (tonumber(totalDeaths) or 0) == 0 then return true end
            return pcall(localSpec.clusterSystem.updateNow, localSpec.clusterSystem)
        end
    end

    for _, animal in ipairs(view:getAnimals()) do
        if type(animal.setClusterSystem) == "function" then
            pcall(animal.setClusterSystem, animal, view)
        else
            animal.clusterSystem = view
        end
    end

    return view, spec
end

local function fpRlRefreshSessionFromSystem(manager, session, realSystem)
    local animals = fpRlGetAnimals(realSystem)
    session.storedClusters = animals
    session.clusterCount = #animals
    session.sheepCount = fpRlGetAnimalCount(animals)
    session.stockingDensity = session.sheepCount / math.max(0.01, tonumber(session.areaHa) or 1)
    session.containsRLRMAnimals = true
    if manager ~= nil and type(manager.refreshSessionSpeciesState) == "function" then
        manager:refreshSessionSpeciesState(session)
    end
    if manager ~= nil and type(manager.syncPastureWelfareSession) == "function" then
        manager:syncPastureWelfareSession(session, false)
    end
end

local function fpRlEnsureSessionClusterSystem(manager, session)
    local realSystem = session ~= nil and session.animalClusterSystem or nil
    if realSystem == nil and manager ~= nil and type(manager.createNativePastureClusterSystem) == "function" then
        realSystem = select(1, manager.createNativePastureClusterSystem(session.farmId, session.storedClusters or {}))
        session.animalClusterSystem = realSystem
    end
    if realSystem == nil then return nil, nil end
    local owner = FreeformRLRMLifecycle.attachClusterSystem(realSystem, realSystem.owner, session.farmId, session)
    return realSystem, owner
end

local function fpRlCanRun(manager, session)
    if g_server == nil or manager == nil or session == nil then return false end
    if session.isNetworkReplica == true then return false end
    if session.storedClusters == nil or #session.storedClusters == 0 then return false end

    -- Capability-detect the shared lifecycle surface rather than depending on
    -- RLRM's mod-local module table being visible in Freeform's Lua environment.
    -- RLRM installs its lifecycle implementation onto PlaceableHusbandryAnimals,
    -- while the individual Animal objects below prove that this session is RLRM.
    if PlaceableHusbandryAnimals == nil
        or type(PlaceableHusbandryAnimals.onDayChanged) ~= "function"
        or type(PlaceableHusbandryAnimals.onPeriodChanged) ~= "function" then
        return false
    end

    for _, animal in ipairs(session.storedClusters) do
        if fpRlIsRLRMAnimal(animal) then return true end
    end
    return false
end

local function fpRlRunSession(manager, session, phase)
    if not fpRlCanRun(manager, session) then return false end

    local realSystem, owner = fpRlEnsureSessionClusterSystem(manager, session)
    if realSystem == nil or owner == nil then
        fpRlLogWarning("Lifecycle %s skipped for %s: native AnimalClusterSystem unavailable", tostring(phase), fpRlLocationText(session))
        return false
    end

    local beforeAnimals = fpRlGetAnimals(realSystem)
    local beforeSignature = fpRlPopulationSignature(beforeAnimals)
    local beforeVisualSignature = fpRlVisualSignature(beforeAnimals)
    local before = fpRlBiologySummary(beforeAnimals)
    local visuals, finishVisuals = fpRlBindVisuals(session, beforeAnimals)
    local placeables = fpRlPlaceableListAdd(owner)
    local animalTypes = fpRlGetAnimalTypes(realSystem)
    local tickOk = true
    local tickError = nil

    local ok, err = fpRlWithSuppressedOwnerBroadcasts(owner, function()
        for _, animalTypeIndex in ipairs(animalTypes) do
            fpRlPrepareType(owner, realSystem, animalTypeIndex, visuals)
            if phase == "day" then
                PlaceableHusbandryAnimals.onDayChanged(owner)
            else
                PlaceableHusbandryAnimals.onPeriodChanged(owner)
            end

            -- Freeform's storage system is not in a Placeable update loop. Flush any
            -- dirty disease state left by the RLRM tick even when there was no birth/death.
            if type(realSystem.updateNow) == "function" then
                pcall(realSystem.updateNow, realSystem)
            end
            fpRlRestoreRealClusterBindings(realSystem)
        end
    end)

    if not ok then
        tickOk = false
        tickError = err
    end

    fpRlRestoreRealClusterBindings(realSystem)
    fpRlPlaceableListRemove(placeables, owner)
    owner.spec_husbandryAnimals = nil
    finishVisuals()

    if not tickOk then
        fpRlLogWarning("RLRM lifecycle %s failed for %s: %s", tostring(phase), fpRlLocationText(session), tostring(tickError))
        return false
    end

    fpRlRefreshSessionFromSystem(manager, session, realSystem)
    local afterAnimals = session.storedClusters
    local afterSignature = fpRlPopulationSignature(afterAnimals)
    local afterVisualSignature = fpRlVisualSignature(afterAnimals)
    local after = fpRlBiologySummary(afterAnimals)
    local populationDelta = after.animals - before.animals
    local pregnancyDelta = after.pregnant - before.pregnant

    if phase == "day" then
        fpRlLogInfo("DAY_CHANGED %s: animals=%d->%d pregnant=%d->%d parents=%d->%d populationDelta=%+d",
            fpRlLocationText(session), before.animals, after.animals,
            before.pregnant, after.pregnant, before.parents, after.parents, populationDelta)
    elseif beforeSignature ~= afterSignature or pregnancyDelta ~= 0 then
        fpRlLogInfo("PERIOD_CHANGED %s: animals=%d pregnant=%d->%d parents=%d->%d",
            fpRlLocationText(session), after.animals, before.pregnant, after.pregnant, before.parents, after.parents)
    end

    if beforeSignature ~= afterSignature and manager ~= nil and type(manager.broadcastLifecyclePopulation) == "function" then
        manager:broadcastLifecyclePopulation(session)
    end

    if beforeVisualSignature ~= afterVisualSignature
        and manager ~= nil and type(manager.refreshSessionAnimalVisuals) == "function" then
        manager:refreshSessionAnimalVisuals(session)
    end

    return true
end

local function fpRlGetDayKey()
    local environment = g_currentMission ~= nil and g_currentMission.environment or nil
    if environment == nil then return nil end
    return string.format("%s:%s:%s",
        tostring(environment.currentYear or "?"),
        tostring(environment.currentPeriod or "?"),
        tostring(environment.currentDayInPeriod or "?"))
end

local function fpRlGetPeriodKey()
    local environment = g_currentMission ~= nil and g_currentMission.environment or nil
    if environment == nil then return nil end
    return string.format("%s:%s",
        tostring(environment.currentYear or "?"),
        tostring(environment.currentPeriod or "?"))
end

local function fpRlRunAllSessionsOnce(manager, phase, key)
    if g_server == nil or manager == nil or manager.loaded ~= true then return end

    if phase == "day" then
        if key ~= nil and manager.fpRLRMLifecycleLastDayKey == key then return end
        manager.fpRLRMLifecycleLastDayKey = key
    else
        if key ~= nil and manager.fpRLRMLifecycleLastPeriodKey == key then return end
        manager.fpRLRMLifecycleLastPeriodKey = key
    end

    local sessionCount = 0
    for _, session in pairs(manager.sessions or {}) do
        if fpRlRunSession(manager, session, phase) then
            sessionCount = sessionCount + 1
        end
    end

    if sessionCount == 0 then
        fpRlLogInfo("%s received but no eligible RLRM Freeform session required processing (key=%s)",
            phase == "day" and "DAY_CHANGED" or "PERIOD_CHANGED", tostring(key))
    end
end

function FreeformRLRMLifecycle.onDayChanged(manager)
    fpRlRunAllSessionsOnce(manager, "day", fpRlGetDayKey())
end

function FreeformRLRMLifecycle.onPeriodChanged(manager)
    fpRlRunAllSessionsOnce(manager, "period", fpRlGetPeriodKey())
end

function FreeformRLRMLifecycle.onNativeHusbandryDayChanged(placeable)
    -- The engine's placeable lifecycle is the authoritative path that RLRM itself
    -- receives. Some time-skip paths do not publish MessageType.DAY_CHANGED, so
    -- use the proven husbandry callback as a second trigger and deduplicate by date.
    if placeable ~= nil and placeable.fpIsFreeformPastureOwner == true then return end
    local manager = DerwenFieldPastures
    fpRlRunAllSessionsOnce(manager, "day", fpRlGetDayKey())
end

function FreeformRLRMLifecycle.onNativeHusbandryPeriodChanged(placeable)
    if placeable ~= nil and placeable.fpIsFreeformPastureOwner == true then return end
    local manager = DerwenFieldPastures
    fpRlRunAllSessionsOnce(manager, "period", fpRlGetPeriodKey())
end

local function fpRlInstallNativeLifecycleHooks()
    if FreeformRLRMLifecycle.nativeHooksInstalled == true then return true end
    if Utils == nil or type(Utils.appendedFunction) ~= "function" or PlaceableHusbandryAnimals == nil then
        return false
    end
    if type(PlaceableHusbandryAnimals.onDayChanged) ~= "function"
        or type(PlaceableHusbandryAnimals.onPeriodChanged) ~= "function" then
        return false
    end

    PlaceableHusbandryAnimals.onDayChanged = Utils.appendedFunction(
        PlaceableHusbandryAnimals.onDayChanged,
        FreeformRLRMLifecycle.onNativeHusbandryDayChanged)
    PlaceableHusbandryAnimals.onPeriodChanged = Utils.appendedFunction(
        PlaceableHusbandryAnimals.onPeriodChanged,
        FreeformRLRMLifecycle.onNativeHusbandryPeriodChanged)

    FreeformRLRMLifecycle.nativeHooksInstalled = true
    return true
end

function FreeformRLRMLifecycle.onManagerLoad(manager)
    if manager == nil or manager.fpRLRMLifecycleSubscribed == true then return end

    local messageSubscribed = false
    if g_messageCenter ~= nil and MessageType ~= nil then
        if MessageType.DAY_CHANGED ~= nil then
            g_messageCenter:subscribe(MessageType.DAY_CHANGED, FreeformRLRMLifecycle.onDayChanged, manager)
            messageSubscribed = true
        end
        if MessageType.PERIOD_CHANGED ~= nil then
            g_messageCenter:subscribe(MessageType.PERIOD_CHANGED, FreeformRLRMLifecycle.onPeriodChanged, manager)
            messageSubscribed = true
        end
    end

    local nativeHooked = fpRlInstallNativeLifecycleHooks()
    manager.fpRLRMLifecycleSubscribed = messageSubscribed or nativeHooked
    manager.fpRLRMLifecycleLastDayKey = nil
    manager.fpRLRMLifecycleLastPeriodKey = nil

    fpRlLogInfo("RLRM lifecycle triggers ready: messageCenter=%s nativeHusbandryHook=%s (date-key dedupe active).",
        tostring(messageSubscribed), tostring(nativeHooked))
end

function FreeformRLRMLifecycle.onManagerDelete(manager)
    if manager == nil then return end
    if manager.fpRLRMLifecycleSubscribed == true and g_messageCenter ~= nil and type(g_messageCenter.unsubscribeAll) == "function" then
        g_messageCenter:unsubscribeAll(manager)
    end
    manager.fpRLRMLifecycleSubscribed = false
    manager.fpRLRMLifecycleLastDayKey = nil
    manager.fpRLRMLifecycleLastPeriodKey = nil
end

-- Lightweight population refresh for MP clients. Full RLRM biology remains on the
-- authoritative server Animal objects and is carried natively again when animals
-- enter an RLRM trailer/husbandry; this event keeps Freeform client visuals/counts
-- in lockstep without trying to network-serialize the non-node Freeform owner.
FreeformPasturesLifecyclePopulationEvent = {}
local FreeformPasturesLifecyclePopulationEvent_mt = Class(FreeformPasturesLifecyclePopulationEvent, Event)
InitEventClass(FreeformPasturesLifecyclePopulationEvent, "FreeformPasturesLifecyclePopulationEvent")

function FreeformPasturesLifecyclePopulationEvent.emptyNew()
    return Event.new(FreeformPasturesLifecyclePopulationEvent_mt)
end

function FreeformPasturesLifecyclePopulationEvent.new(session)
    local self = FreeformPasturesLifecyclePopulationEvent.emptyNew()
    self.fieldId = tonumber(session ~= nil and session.fieldId or 0) or 0
    self.sheepCount = tonumber(session ~= nil and session.sheepCount or 0) or 0
    self.clusterSnapshots = fpMpMakeClusterNetworkSnapshots ~= nil and fpMpMakeClusterNetworkSnapshots(session ~= nil and session.storedClusters or {}) or {}
    return self
end

function FreeformPasturesLifecyclePopulationEvent:readStream(streamId, connection)
    self.fieldId = streamReadInt32(streamId)
    self.sheepCount = streamReadUIntN(streamId, 16)
    self.clusterSnapshots = {}
    local count = streamReadUIntN(streamId, 16)
    for i = 1, count do
        self.clusterSnapshots[i] = fpMpReadClusterSnapshot(streamId)
    end
    self:run(connection)
end

function FreeformPasturesLifecyclePopulationEvent:writeStream(streamId, connection)
    streamWriteInt32(streamId, math.floor(self.fieldId or 0))
    streamWriteUIntN(streamId, math.max(0, math.min(65535, math.floor(self.sheepCount or 0))), 16)
    local snapshots = self.clusterSnapshots or {}
    streamWriteUIntN(streamId, math.min(65535, #snapshots), 16)
    for i = 1, math.min(65535, #snapshots) do
        fpMpWriteClusterSnapshot(streamId, snapshots[i])
    end
end

function FreeformPasturesLifecyclePopulationEvent:run(connection)
    if connection ~= nil and connection:getIsServer() and DerwenFieldPastures ~= nil then
        FreeformRLRMLifecycle.applyPopulationRefresh(DerwenFieldPastures, self)
    end
end

function FreeformRLRMLifecycle.applyPopulationRefresh(manager, event)
    local fieldId = tonumber(event ~= nil and event.fieldId or nil)
    local session = fieldId ~= nil and manager.sessions ~= nil and manager.sessions[fieldId] or nil
    if session == nil then return end

    local clusters = {}
    if fpMpMakeNetworkClusterProxy ~= nil then
        for index, snapshot in ipairs(event.clusterSnapshots or {}) do
            clusters[index] = fpMpMakeNetworkClusterProxy(snapshot, index)
        end
    end

    session.storedClusters = clusters
    session.clusterCount = #clusters
    session.sheepCount = tonumber(event.sheepCount) or fpRlGetAnimalCount(clusters)
    session.stockingDensity = session.sheepCount / math.max(0.01, tonumber(session.areaHa) or 1)
    if type(manager.refreshSessionSpeciesState) == "function" then manager:refreshSessionSpeciesState(session) end
    if type(manager.refreshSessionAnimalVisuals) == "function" then manager:refreshSessionAnimalVisuals(session) end
end
