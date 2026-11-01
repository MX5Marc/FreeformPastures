FreeformFeedRingSetActiveEvent = {}
local FreeformFeedRingSetActiveEvent_mt = Class(FreeformFeedRingSetActiveEvent, Event)

InitEventClass(FreeformFeedRingSetActiveEvent, "FreeformFeedRingSetActiveEvent")

function FreeformFeedRingSetActiveEvent.emptyNew()
    return Event.new(FreeformFeedRingSetActiveEvent_mt)
end

function FreeformFeedRingSetActiveEvent.new(vehicle, isActive, pastureKey)
    local self = FreeformFeedRingSetActiveEvent.emptyNew()
    self.vehicle = vehicle
    self.isActive = isActive == true
    self.pastureKey = tonumber(pastureKey) or 0
    return self
end

function FreeformFeedRingSetActiveEvent:readStream(streamId, connection)
    self.vehicle = NetworkUtil.readNodeObject(streamId)
    self.isActive = streamReadBool(streamId)
    self.pastureKey = streamReadInt32(streamId)
    self:run(connection)
end

function FreeformFeedRingSetActiveEvent:writeStream(streamId, connection)
    NetworkUtil.writeNodeObject(streamId, self.vehicle)
    streamWriteBool(streamId, self.isActive)
    streamWriteInt32(streamId, self.pastureKey or 0)
end

function FreeformFeedRingSetActiveEvent:run(connection)
    if self.vehicle == nil or self.vehicle.setFreeformFeedRingActive == nil then
        return
    end

    if connection:getIsServer() then
        self.vehicle:setFreeformFeedRingActive(self.isActive, false, self.pastureKey)
        return
    end

    -- Manual activation/deactivation is a close-range interaction. Validate it
    -- again on the authoritative server so a stale activatable, lagged client
    -- or crafted event cannot operate a feeder from elsewhere on the map.
    local player = nil
    if g_currentMission ~= nil then
        if g_currentMission.getPlayerByConnection ~= nil then
            player = g_currentMission:getPlayerByConnection(connection)
        elseif g_currentMission.connectionsToPlayer ~= nil then
            player = g_currentMission.connectionsToPlayer[connection]
        end
    end
    if player == nil or self.vehicle.getIsFreeformFeedRingPlayerInRange == nil or not self.vehicle:getIsFreeformFeedRingPlayerInRange(player) then
        return
    end
    if player.getIsInVehicle ~= nil and player:getIsInVehicle() then
        return
    end
    if g_currentMission.accessHandler ~= nil and not g_currentMission.accessHandler:canPlayerAccess(self.vehicle, player) then
        return
    end

    local success = self.vehicle:setFreeformFeedRingActive(self.isActive, false, nil)
    local spec = self.vehicle.spec_freeformFeedRing
    local actualActive = success == true and spec ~= nil and spec.isActive == true
    local actualKey = actualActive and (spec.pastureKey or 0) or 0
    -- The requesting client does not apply the state optimistically, so send
    -- the authoritative result back to every client, including the requester.
    g_server:broadcastEvent(FreeformFeedRingSetActiveEvent.new(self.vehicle, actualActive, actualKey), nil, nil, self.vehicle)
end

function FreeformFeedRingSetActiveEvent.broadcastState(vehicle)
    if g_server == nil or vehicle == nil or vehicle.spec_freeformFeedRing == nil then
        return
    end
    local spec = vehicle.spec_freeformFeedRing
    g_server:broadcastEvent(FreeformFeedRingSetActiveEvent.new(vehicle, spec.isActive == true, spec.pastureKey or 0), nil, nil, vehicle)
end

function FreeformFeedRingSetActiveEvent.sendEvent(vehicle, isActive)
    if vehicle == nil then
        return
    end

    if g_server ~= nil then
        if g_localPlayer == nil or vehicle.getIsFreeformFeedRingPlayerInRange == nil or not vehicle:getIsFreeformFeedRingPlayerInRange(g_localPlayer) then
            return
        end
        vehicle:setFreeformFeedRingActive(isActive, false, nil)
        FreeformFeedRingSetActiveEvent.broadcastState(vehicle)
    elseif g_client ~= nil then
        g_client:getServerConnection():sendEvent(FreeformFeedRingSetActiveEvent.new(vehicle, isActive, 0))
    end
end
