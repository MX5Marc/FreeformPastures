-- Freeform Pastures Derwen Farming integration provider.
-- Read contracts expose copied runtime facts; the transfer endpoint delegates
-- server-authoritative cluster mutations to Freeform Pastures' existing herding
-- lifecycle and adds reversible staged exports for transaction clients.

local MOD_ID = "FS25_FreeformPastures"
local MOD_VERSION = tostring(DerwenFieldPastures ~= nil and DerwenFieldPastures.VERSION or "unknown")

local function asNumber(value, fallback)
    local result = tonumber(value)
    if result == nil then
        return fallback
    end
    return result
end

local function getPointXZ(point)
    if type(point) ~= "table" then
        return nil, nil
    end
    return tonumber(point.x or point[1]), tonumber(point.z or point[2] or point[3])
end

local function copyPolygon(polygon)
    local result = {}
    for _, point in ipairs(polygon or {}) do
        local x, z = getPointXZ(point)
        if x ~= nil and z ~= nil then
            result[#result + 1] = {x = x, z = z}
        end
    end
    return result
end

local function pointInPolygon(x, z, polygon)
    if x == nil or z == nil or polygon == nil or #polygon < 3 then
        return false
    end

    local inside = false
    local previousIndex = #polygon
    for index = 1, #polygon do
        local currentX, currentZ = getPointXZ(polygon[index])
        local previousX, previousZ = getPointXZ(polygon[previousIndex])
        if currentX ~= nil and currentZ ~= nil and previousX ~= nil and previousZ ~= nil then
            local crosses = ((currentZ > z) ~= (previousZ > z))
            if crosses then
                local denominator = previousZ - currentZ
                if math.abs(denominator) < 0.000001 then
                    denominator = denominator < 0 and -0.000001 or 0.000001
                end
                local intersectionX = (previousX - currentX) * (z - currentZ) / denominator + currentX
                if x < intersectionX then
                    inside = not inside
                end
            end
        end
        previousIndex = index
    end
    return inside
end

local function getAreaId(session)
    local farmId = math.max(0, math.floor(asNumber(session ~= nil and session.farmId, 0)))
    if session ~= nil and (session.isPaddock == true or session.locationType == "paddock" or asNumber(session.fieldId, 0) < 0) then
        local paddockId = math.floor(math.abs(asNumber(session.paddockId, session.fieldId or 0)))
        return string.format("freeform:%d:paddock:%d", farmId, paddockId)
    end
    return string.format("freeform:%d:field:%d", farmId, math.floor(asNumber(session ~= nil and session.fieldId, 0)))
end

local function getManager()
    if DerwenFieldPastures ~= nil then
        return DerwenFieldPastures
    end
    if g_currentMission ~= nil then
        return g_currentMission.DerwenFieldPastures
    end
    return nil
end

local function buildAreaSnapshot(session)
    if type(session) ~= "table" then
        return nil
    end

    local isPaddock = session.isPaddock == true or session.locationType == "paddock" or asNumber(session.fieldId, 0) < 0
    return {
        areaId = getAreaId(session),
        providerId = "FreeformPastures",
        locationType = isPaddock and "paddock" or "field",
        fieldId = asNumber(session.fieldId, 0),
        paddockId = isPaddock and math.abs(asNumber(session.paddockId, session.fieldId or 0)) or nil,
        farmId = math.max(0, math.floor(asNumber(session.farmId, 0))),
        areaHa = math.max(0, asNumber(session.areaHa, 0)),
        totalAreaSqm = math.max(0, asNumber(session.totalAreaSqm, 0)),
        forageAreaSqm = math.max(0, asNumber(session.forageAreaSqm, 0)),
        originX = asNumber(session.originX, 0),
        originY = asNumber(session.originY, 0),
        originZ = asNumber(session.originZ, 0),
        searchRadius = math.max(0, asNumber(session.searchRadius, 25)),
        polygon = copyPolygon(session.polygon),
        gateSecure = session.gateSecure ~= false,
        grazingPaused = session.grazingPausedByGate == true,
        animalCount = math.max(0, math.floor(asNumber(session.sheepCount, 0))),
        fruitTypeIndex = asNumber(session.fruitTypeIndex, 0),
        fruitName = tostring(session.fruitName or "UNKNOWN"),
        active = true
    }
end

local function findSession(context)
    local manager = getManager()
    if manager == nil or type(manager.sessions) ~= "table" then
        return nil
    end
    context = context or {}

    if type(context.session) == "table" then
        return context.session
    end

    local requestedAreaId = context.areaId ~= nil and tostring(context.areaId) or nil
    local requestedFieldId = tonumber(context.fieldId)
    local requestedPaddockId = tonumber(context.paddockId)

    for _, session in pairs(manager.sessions) do
        if session ~= nil then
            if requestedAreaId ~= nil and getAreaId(session) == requestedAreaId then
                return session
            end
            if requestedFieldId ~= nil and tonumber(session.fieldId) == requestedFieldId then
                return session
            end
            if requestedPaddockId ~= nil and tonumber(session.paddockId) == requestedPaddockId then
                return session
            end
        end
    end

    local x = tonumber(context.worldX or context.x)
    local z = tonumber(context.worldZ or context.z)
    if x ~= nil and z ~= nil then
        for _, session in pairs(manager.sessions) do
            if session ~= nil then
                if session.polygon ~= nil and #session.polygon >= 3 and pointInPolygon(x, z, session.polygon) then
                    return session
                end
                local dx = x - asNumber(session.originX, 0)
                local dz = z - asNumber(session.originZ, 0)
                local radius = math.max(1, asNumber(session.searchRadius, 25))
                if dx * dx + dz * dz <= radius * radius then
                    return session
                end
            end
        end
    end

    return nil
end

local geometryProvider = {}

function geometryProvider:isAvailable(context)
    local manager = getManager()
    return manager ~= nil and manager.loaded == true
end

function geometryProvider:getAreas(context)
    local manager = getManager()
    local result = {}
    if manager ~= nil and type(manager.sessions) == "table" then
        for _, session in pairs(manager.sessions) do
            local snapshot = buildAreaSnapshot(session)
            if snapshot ~= nil then
                result[#result + 1] = snapshot
            end
        end
        table.sort(result, function(left, right)
            return tostring(left.areaId) < tostring(right.areaId)
        end)
    end
    return result
end

function geometryProvider:getAreaById(context)
    return buildAreaSnapshot(findSession(context))
end

function geometryProvider:getAreaAtWorldPosition(context)
    return buildAreaSnapshot(findSession(context))
end

function geometryProvider:getEntryPosition(context)
    local session = findSession(context)
    if session == nil then
        return nil
    end
    return {
        x = asNumber(session.originX, 0),
        y = asNumber(session.originY, 0),
        z = asNumber(session.originZ, 0)
    }
end

function geometryProvider:containsWorldPosition(context)
    return findSession(context) ~= nil
end

local swardProvider = {}

function swardProvider:isAvailable(context)
    return geometryProvider:isAvailable(context)
end

function swardProvider:getSwardState(context)
    local session = findSession(context)
    if session == nil then
        return nil
    end

    local total = math.max(0, asNumber(session.totalFeedLitres, 0))
    local remaining = math.max(0, asNumber(session.remainingFeedLitres, 0))
    local grassTotal = math.max(0, asNumber(session.grassFeedLitres, total))
    local grassRemaining = math.max(0, asNumber(session.remainingGrassFeedLitres, remaining))
    local browseTotal = math.max(0, asNumber(session.browseFeedLitres, 0))
    local browseRemaining = math.max(0, asNumber(session.remainingBrowseFeedLitres, 0))

    return {
        areaId = getAreaId(session),
        providerId = "FreeformPastures",
        fruitTypeIndex = asNumber(session.fruitTypeIndex, 0),
        fruitName = tostring(session.fruitName or "UNKNOWN"),
        totalFoodLitres = total,
        remainingFoodLitres = remaining,
        residualSwardRatio = total > 0 and math.max(0, math.min(1, remaining / total)) or 0,
        grassCapacityLitres = grassTotal,
        grassRemainingLitres = grassRemaining,
        browseCapacityLitres = browseTotal,
        browseRemainingLitres = browseRemaining,
        seasonalGrassAvailability = asNumber(session.seasonalGrassAvailability, nil),
        seasonalBrowseAvailability = asNumber(session.seasonalBrowseAvailability, nil),
        grazingPaused = session.grazingPausedByGate == true,
        gateSecure = session.gateSecure ~= false,
        animalCount = math.max(0, math.floor(asNumber(session.sheepCount, 0)))
    }
end

function swardProvider:getAvailableFood(context)
    local state = self:getSwardState(context)
    return state ~= nil and state.remainingFoodLitres or nil
end

function swardProvider:getBrowseState(context)
    local state = self:getSwardState(context)
    if state == nil then
        return nil
    end
    return {
        areaId = state.areaId,
        capacityLitres = state.browseCapacityLitres,
        remainingLitres = state.browseRemainingLitres,
        seasonalAvailability = state.seasonalBrowseAvailability
    }
end


-- Common grazing-area/destination contract. The bridge-facing descriptor is
-- intentionally opaque to consumers; the public fields provide stable area
-- identity and destination facts while the existing provider-specific transfer
-- code continues to own session creation and animal mutation.

local transferProvider = {}

local function transferClusterCount(cluster)
    if cluster == nil then return 0 end
    if type(cluster.getNumAnimals) == "function" then
        local ok, value = pcall(cluster.getNumAnimals, cluster)
        if ok and value ~= nil then return math.max(0, math.floor(tonumber(value) or 0)) end
    end
    return math.max(0, math.floor(tonumber(cluster.numAnimals) or (cluster.isIndividual == true and 1 or 0)))
end

local function setTransferClusterCount(cluster, targetCount)
    if cluster == nil then return false end
    targetCount = math.max(0, math.floor(tonumber(targetCount) or 0))
    local currentCount = transferClusterCount(cluster)
    if type(cluster.changeNumAnimals) == "function" then
        cluster:changeNumAnimals(targetCount - currentCount)
        return transferClusterCount(cluster) == targetCount
    end
    cluster.numAnimals = targetCount
    return true
end

local function copyTransferClusterList(source)
    local result = {}
    for _, cluster in ipairs(source or {}) do result[#result + 1] = cluster end
    return result
end

local function buildTransferAdapter(manager, area)
    if manager == nil or type(area) ~= "table" then return nil end
    local descriptor = area.bridgeDescriptor or area.descriptor
    if type(descriptor) ~= "table" then return nil end
    local session = descriptor.session
    local key = descriptor.key or (session ~= nil and session.fieldId) or area.sourceId
    if key == nil then return nil end
    descriptor.transferProviderId = descriptor.transferProviderId or area.transferProviderId or "FreeformPastures.transfer"
    return {
        __derwenHerdingAdapter = true,
        id = tostring(area.areaId or string.format("FreeformPastures:%s", tostring(key))),
        areaId = area.areaId,
        providerId = "FreeformPastures",
        provider = manager,
        key = key,
        descriptor = descriptor,
        session = descriptor.session,
        template = descriptor.template,
        farmId = tonumber(descriptor.farmId or area.farmId or (session ~= nil and session.farmId)) or 0,
        animalTypeIndex = tonumber(descriptor.animalTypeIndex or area.animalTypeIndex),
        transferProviderId = "FreeformPastures.transfer",
        touched = false,
        newSession = false
    }
end

local function snapshotTransferSession(manager, adapter, session)
    local counts = {}
    for _, cluster in ipairs(session.storedClusters or {}) do
        counts[#counts + 1] = {cluster = cluster, count = transferClusterCount(cluster)}
    end
    return {
        manager = manager,
        adapter = adapter,
        session = session,
        storedClusters = copyTransferClusterList(session.storedClusters),
        counts = counts,
        storedAnimalType = session.storedAnimalType,
        clusterCount = session.clusterCount,
        sheepCount = session.sheepCount,
        stockingDensity = session.stockingDensity,
        containsRLRMAnimals = session.containsRLRMAnimals,
        lastGrazingGameTime = session.lastGrazingGameTime,
        lastGrazingMissionTime = session.lastGrazingMissionTime,
        managerHadSession = manager.sessions ~= nil and manager.sessions[session.fieldId] == session,
        welfareDeferred = session.herdingBridgeWelfareDeferred,
        adapterSession = adapter.session,
        adapterTemplate = adapter.template,
        adapterKey = adapter.key,
        adapterNewSession = adapter.newSession,
        descriptorSession = adapter.descriptor ~= nil and adapter.descriptor.session or nil,
        descriptorTemplate = adapter.descriptor ~= nil and adapter.descriptor.template or nil
    }
end

local function restoreStagedTransferExport(token)
    if type(token) ~= "table" or token.stageExport ~= true or type(token.snapshot) ~= "table" then
        return false, "staged export token is invalid"
    end
    local snapshot = token.snapshot
    local manager = snapshot.manager
    local adapter = snapshot.adapter
    local session = snapshot.session
    if manager == nil or adapter == nil or session == nil then return false, "staged export snapshot is incomplete" end

    for _, countState in ipairs(snapshot.counts or {}) do
        setTransferClusterCount(countState.cluster, countState.count)
    end
    session.storedClusters = copyTransferClusterList(snapshot.storedClusters)
    session.storedAnimalType = snapshot.storedAnimalType
    session.clusterCount = snapshot.clusterCount
    session.sheepCount = snapshot.sheepCount
    session.stockingDensity = snapshot.stockingDensity
    session.containsRLRMAnimals = snapshot.containsRLRMAnimals
    session.lastGrazingGameTime = snapshot.lastGrazingGameTime
    session.lastGrazingMissionTime = snapshot.lastGrazingMissionTime
    session.herdingBridgeWelfareDeferred = snapshot.welfareDeferred

    if manager.sessions ~= nil then
        if snapshot.managerHadSession then manager.sessions[session.fieldId] = session else manager.sessions[session.fieldId] = nil end
    end

    adapter.session = session
    adapter.template = nil
    adapter.key = snapshot.adapterKey
    adapter.newSession = snapshot.adapterNewSession
    if adapter.descriptor ~= nil then
        adapter.descriptor.session = session
        adapter.descriptor.template = nil
    end

    if type(manager.finalizeHerdingAdapter) == "function" then
        local ok, result = pcall(manager.finalizeHerdingAdapter, manager, adapter)
        if not ok or result == false then return false, tostring(result or "source restoration finalisation failed") end
    end
    return {session = session, adapter = adapter, restored = true}
end

function transferProvider:isAvailable(context)
    local manager = getManager()
    return manager ~= nil and manager.loaded == true
end

function transferProvider:supports(context)
    if context ~= nil and context.diagnostic == true then return true end
    local animalTypeIndex = context ~= nil and tonumber(context.animalTypeIndex) or nil
    if animalTypeIndex == nil or AnimalType == nil or AnimalType.SHEEP == nil then return true end
    return animalTypeIndex == tonumber(AnimalType.SHEEP), "Freeform Pastures transfer endpoint accepts sheep/goat clusters only"
end

function transferProvider:getAreaClusters(context)
    context = context or {}
    local area = context.sourceArea or context.destinationArea or (context.metadata ~= nil and (context.metadata.sourceArea or context.metadata.destinationArea))
    local descriptor = type(area) == "table" and (area.bridgeDescriptor or area.descriptor) or nil
    local session = descriptor ~= nil and descriptor.session or nil
    return copyTransferClusterList(session ~= nil and session.storedClusters or {})
end

function transferProvider:stageExport(context)
    local manager = getManager()
    if g_server == nil then return false, "only the server may stage pasture exports" end
    if manager == nil then return false, "export endpoint unavailable" end
    context = context or {}

    local area = context.sourceArea or (context.metadata ~= nil and context.metadata.sourceArea)
    local adapter = context.sourceAdapter or buildTransferAdapter(manager, area)
    local session = adapter ~= nil and (adapter.session or (adapter.descriptor ~= nil and adapter.descriptor.session)) or nil
    local requests = context.requests or context.clusterRequests
    if adapter == nil or adapter.provider ~= manager then return false, "source grazing-area adapter is unavailable" end
    if session == nil or type(session.storedClusters) ~= "table" or #session.storedClusters == 0 then return false, "source grazing area has no stored clusters" end
    if type(requests) ~= "table" or #requests == 0 then return false, "source export contains no cluster requests" end
    if context.farmId ~= nil and tonumber(session.farmId) ~= tonumber(context.farmId) then return false, "source grazing area belongs to another farm" end

    local byId = {}
    for _, cluster in ipairs(session.storedClusters) do byId[tonumber(cluster.id)] = cluster end
    local aggregated = {}
    local order = {}
    for _, request in ipairs(requests) do
        local clusterId = tonumber(request.clusterId or request.id)
        local amount = math.max(0, math.floor(tonumber(request.numAnimals or request.count) or 0))
        if clusterId == nil or amount <= 0 then return false, "cluster request is invalid" end
        if aggregated[clusterId] == nil then order[#order + 1] = clusterId; aggregated[clusterId] = 0 end
        aggregated[clusterId] = aggregated[clusterId] + amount
    end
    for _, clusterId in ipairs(order) do
        local cluster = byId[clusterId]
        if cluster == nil then return false, string.format("cluster %s is no longer present in the source area", tostring(clusterId)) end
        if transferClusterCount(cluster) < aggregated[clusterId] then return false, string.format("cluster %s does not contain enough animals", tostring(clusterId)) end
    end

    local token = {
        stageExport = true,
        adapter = adapter,
        snapshot = snapshotTransferSession(manager, adapter, session),
        clusters = {},
        context = context,
        fullRemoval = false
    }

    local removeSet = {}
    for _, clusterId in ipairs(order) do
        local cluster = byId[clusterId]
        local amount = aggregated[clusterId]
        local currentCount = transferClusterCount(cluster)
        if amount == currentCount then
            removeSet[cluster] = true
            token.clusters[#token.clusters + 1] = cluster
        else
            if type(cluster.clone) ~= "function" then
                restoreStagedTransferExport(token)
                return false, string.format("cluster %s cannot be split safely", tostring(clusterId))
            end
            local staged = cluster:clone()
            if not setTransferClusterCount(staged, amount) or not setTransferClusterCount(cluster, currentCount - amount) then
                restoreStagedTransferExport(token)
                return false, string.format("cluster %s could not be staged safely", tostring(clusterId))
            end
            token.clusters[#token.clusters + 1] = staged
        end
    end

    local remaining = {}
    for _, cluster in ipairs(session.storedClusters) do
        if not removeSet[cluster] and transferClusterCount(cluster) > 0 then remaining[#remaining + 1] = cluster end
    end
    session.storedClusters = remaining
    token.fullRemoval = #remaining == 0

    if token.fullRemoval then
        if type(manager.detachHerdingSession) ~= "function" then
            restoreStagedTransferExport(token)
            return false, "source detach endpoint unavailable"
        end
        local ok, result = pcall(manager.detachHerdingSession, manager, session, adapter)
        if not ok or result == false then
            restoreStagedTransferExport(token)
            return false, tostring(result or "source grazing area could not be detached")
        end
        adapter.originTemplate = session
        adapter.template = session
        adapter.session = nil
        if adapter.descriptor ~= nil then
            adapter.descriptor.session = nil
            adapter.descriptor.template = session
        end
    else
        adapter.session = session
        if adapter.descriptor ~= nil then adapter.descriptor.session = session end
        local ok, result = pcall(manager.finalizeHerdingAdapter, manager, adapter)
        if not ok or result == false then
            restoreStagedTransferExport(token)
            return false, tostring(result or "source grazing area could not be updated")
        end
    end

    return token
end

function transferProvider:prepareExport(context)
    local manager = getManager()
    if manager == nil or type(manager.prepareHerdingTransferExport) ~= "function" then return false, "export endpoint unavailable" end
    if context ~= nil and type(context.sourcePreparedToken) == "table" then return context.sourcePreparedToken end
    return manager:prepareHerdingTransferExport(context ~= nil and context.sourceAdapter or nil, context ~= nil and context.clusters or nil, context)
end

function transferProvider:commitExport(context, token, destinationCommitToken)
    local manager = getManager()
    if manager == nil then return false, "export commit endpoint unavailable" end
    if type(token) == "table" and token.stageExport == true then
        if token.fullRemoval and type(manager.finalizeHerdingOrigin) == "function" then
            local ok, result = pcall(manager.finalizeHerdingOrigin, manager, token.adapter)
            if not ok or result == false then return false, tostring(result or "source finalisation failed") end
        end
        return {committed = true, adapter = token.adapter, staged = true}
    end
    if type(manager.commitHerdingTransferExport) ~= "function" then return false, "export commit endpoint unavailable" end
    return manager:commitHerdingTransferExport(token, context, destinationCommitToken)
end

function transferProvider:rollbackExport(context, token, reason)
    local manager = getManager()
    if manager == nil then return false, "export rollback endpoint unavailable" end
    if type(token) == "table" and token.stageExport == true then return restoreStagedTransferExport(token) end
    if type(manager.rollbackHerdingTransferExport) ~= "function" then return false, "export rollback endpoint unavailable" end
    return manager:rollbackHerdingTransferExport(token, context, reason)
end

function transferProvider:prepareImport(context)
    local manager = getManager()
    if manager == nil or type(manager.prepareHerdingTransferImport) ~= "function" then return false, "import endpoint unavailable" end
    context = context or {}
    local area = context.destinationArea or (context.metadata ~= nil and context.metadata.destinationArea)
    local adapter = context.destinationAdapter or buildTransferAdapter(manager, area)
    return manager:prepareHerdingTransferImport(adapter, context.clusters, context)
end

function transferProvider:commitImport(context, token)
    local manager = getManager()
    if manager == nil or type(manager.commitHerdingTransferImport) ~= "function" then return false, "import commit endpoint unavailable" end
    return manager:commitHerdingTransferImport(token, context)
end

function transferProvider:rollbackImport(context, token, commitToken, reason)
    local manager = getManager()
    if manager == nil or type(manager.rollbackHerdingTransferImport) ~= "function" then return false, "import rollback endpoint unavailable" end
    return manager:rollbackHerdingTransferImport(token, context, commitToken, reason)
end

local grazingAreaProvider = {}


local function buildHerdingDescriptorForSession(manager, session)
    if manager == nil or session == nil then
        return nil
    end

    local animalTypeIndex = nil
    if type(manager.getHerdingAnimalTypeIndex) == "function" then
        animalTypeIndex = manager:getHerdingAnimalTypeIndex(session)
    end

    return {
        key = session.fieldId,
        session = session,
        farmId = session.farmId,
        animalTypeIndex = animalTypeIndex,
        originX = session.originX,
        originY = session.originY,
        originZ = session.originZ,
        kind = session.isPaddock == true and "paddock" or "field"
    }
end

local function buildCommonAreaSnapshot(descriptor)
    if type(descriptor) ~= "table" then
        return nil
    end

    local session = descriptor.session
    local farmId = math.max(0, math.floor(asNumber(descriptor.farmId or (session ~= nil and session.farmId), 0)))
    local kind = tostring(descriptor.kind or (session ~= nil and (session.isPaddock == true and "paddock" or "field")) or "unknown")
    local areaId = nil

    if session ~= nil then
        areaId = getAreaId(session)
    elseif kind == "field" and descriptor.fieldId ~= nil then
        areaId = string.format("freeform:%d:field:%d", farmId, math.floor(asNumber(descriptor.fieldId, 0)))
    else
        areaId = string.format("freeform:%d:pending:%s", farmId, tostring(descriptor.key or "unknown"))
    end

    local animalCount = math.max(0, math.floor(asNumber(session ~= nil and session.sheepCount, 0)))
    return {
        areaId = areaId,
        providerId = "FreeformPastures.area",
        sourceType = "FREEFORM_PASTURE",
        sourceId = descriptor.key or (session ~= nil and session.fieldId) or descriptor.fieldId,
        farmId = farmId,
        locationType = kind,
        active = session ~= nil,
        destinationState = session ~= nil and "active" or "available",
        hasAnimals = animalCount > 0,
        animalCount = animalCount,
        animalTypeIndex = asNumber(descriptor.animalTypeIndex, nil),
        originX = asNumber(descriptor.originX or (session ~= nil and session.originX), 0),
        originY = asNumber(descriptor.originY or (session ~= nil and session.originY), 0),
        originZ = asNumber(descriptor.originZ or (session ~= nil and session.originZ), 0),
        canAcceptAnimals = true,
        bridgeProviderId = "FreeformPastures",
        transferProviderId = "FreeformPastures.transfer",
        bridgeDescriptor = descriptor
    }
end

function grazingAreaProvider:isAvailable(context)
    local manager = getManager()
    return manager ~= nil and manager.loaded == true
end

function grazingAreaProvider:supports(context)
    local animalTypeIndex = context ~= nil and tonumber(context.animalTypeIndex) or nil
    if animalTypeIndex == nil or AnimalType == nil or AnimalType.SHEEP == nil then
        return true
    end
    return animalTypeIndex == tonumber(AnimalType.SHEEP), "Freeform Pastures accepts sheep/goat clusters only"
end

function grazingAreaProvider:getAreas(context)
    local manager = getManager()
    local result = {}
    if manager == nil or type(manager.getHerdingSessions) ~= "function" then
        return result
    end

    local farmId = context ~= nil and tonumber(context.farmId) or nil
    local animalTypeIndex = context ~= nil and tonumber(context.animalTypeIndex) or nil
    local sessions = manager:getHerdingSessions(farmId, animalTypeIndex) or {}
    for _, session in ipairs(sessions) do
        local snapshot = buildCommonAreaSnapshot(buildHerdingDescriptorForSession(manager, session))
        if snapshot ~= nil then
            result[#result + 1] = snapshot
        end
    end
    table.sort(result, function(left, right)
        return tostring(left.areaId) < tostring(right.areaId)
    end)
    return result
end

function grazingAreaProvider:getAreaAtWorldPosition(context)
    local manager = getManager()
    if manager == nil or type(manager.getHerdingSessionAtPosition) ~= "function" then
        return nil
    end

    context = context or {}
    local session = manager:getHerdingSessionAtPosition(
        tonumber(context.worldX or context.x),
        tonumber(context.worldZ or context.z),
        tonumber(context.farmId),
        tonumber(context.animalTypeIndex)
    )
    return buildCommonAreaSnapshot(buildHerdingDescriptorForSession(manager, session))
end

function grazingAreaProvider:getDestinationAtWorldPosition(context)
    local manager = getManager()
    if manager == nil or type(manager.getHerdingDestinationDescriptor) ~= "function" then
        return nil
    end

    context = context or {}
    local descriptor = manager:getHerdingDestinationDescriptor(
        tonumber(context.worldX or context.x),
        tonumber(context.worldZ or context.z),
        tonumber(context.farmId),
        tonumber(context.animalTypeIndex),
        {
            -- The grazing.area contract is read-only discovery. Contract probes
            -- must not create warning notifications or warning-log floods while
            -- an input action continuously checks the player's position.
            silent = context.silent ~= false,
            consumer = context.consumer
        }
    )
    return buildCommonAreaSnapshot(descriptor)
end

function grazingAreaProvider:containsWorldPosition(context)
    return self:getAreaAtWorldPosition(context) ~= nil
end

if g_derwenFarming ~= nil then
    g_derwenFarming:registerMod(MOD_ID, MOD_VERSION, {
        displayName = "Freeform Pastures",
        integrationStage = "transferTransactionV2"
    })
    g_derwenFarming:registerCapabilityOwner("pasture.geometry.freeform", MOD_ID, 1, {
        description = "Read-only active Freeform pasture geometry and entry facts"
    })
    g_derwenFarming:registerCapabilityOwner("sward.freeform", MOD_ID, 1, {
        description = "Read-only Freeform forage and browse state"
    })
    g_derwenFarming:registerCapabilityOwner("grazing.area", "DerwenFarming", 1, {
        description = "Common read-only grazing-area and destination discovery contract", multiProvider = true
    })
    g_derwenFarming:registerCapabilityOwner("animal.transfer.endpoint", "DerwenFarming", 2, {
        description = "Server-authoritative transactional animal-cluster transfer endpoints", multiProvider = true
    })
    g_derwenFarming:registerProvider({
        capability = "pasture.geometry.freeform",
        providerId = "FreeformPastures.geometry",
        ownerMod = MOD_ID,
        providerVersion = MOD_VERSION,
        contractVersion = 1,
        priority = 100,
        implementation = geometryProvider,
        metadata = {readOnly = true, serverMutation = false}
    })
    g_derwenFarming:registerProvider({
        capability = "sward.freeform",
        providerId = "FreeformPastures.sward",
        ownerMod = MOD_ID,
        providerVersion = MOD_VERSION,
        contractVersion = 1,
        priority = 100,
        implementation = swardProvider,
        metadata = {readOnly = true, serverMutation = false}
    })
    g_derwenFarming:registerProvider({
        capability = "animal.transfer.endpoint",
        providerId = "FreeformPastures.transfer",
        ownerMod = MOD_ID,
        providerVersion = MOD_VERSION,
        contractVersion = 2,
        priority = 100,
        implementation = transferProvider,
        metadata = {serverMutation = true, transactional = true, stagedExport = true, bridgeProviderId = "FreeformPastures"}
    })
    g_derwenFarming:registerProvider({
        capability = "grazing.area",
        providerId = "FreeformPastures.area",
        ownerMod = MOD_ID,
        providerVersion = MOD_VERSION,
        contractVersion = 1,
        priority = 100,
        implementation = grazingAreaProvider,
        metadata = {readOnly = true, serverMutation = false, bridgeDiscovery = true, bridgeProviderId = "FreeformPastures"}
    })
end
