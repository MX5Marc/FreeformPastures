FreeformWaterTroughSetActiveEvent = {}
local FreeformWaterTroughSetActiveEvent_mt = Class(FreeformWaterTroughSetActiveEvent, Event)

InitEventClass(FreeformWaterTroughSetActiveEvent, "FreeformWaterTroughSetActiveEvent")

function FreeformWaterTroughSetActiveEvent.emptyNew()
    return Event.new(FreeformWaterTroughSetActiveEvent_mt)
end

function FreeformWaterTroughSetActiveEvent.new(vehicle, isActive, pastureKey)
    local self = FreeformWaterTroughSetActiveEvent.emptyNew()
    self.vehicle = vehicle
    self.isActive = isActive == true
    self.pastureKey = tonumber(pastureKey) or 0
    return self
end

function FreeformWaterTroughSetActiveEvent:readStream(streamId, connection)
    self.vehicle = NetworkUtil.readNodeObject(streamId)
    self.isActive = streamReadBool(streamId)
    self.pastureKey = streamReadInt32(streamId)
    self:run(connection)
end

function FreeformWaterTroughSetActiveEvent:writeStream(streamId, connection)
    NetworkUtil.writeNodeObject(streamId, self.vehicle)
    streamWriteBool(streamId, self.isActive)
    streamWriteInt32(streamId, self.pastureKey or 0)
end

function FreeformWaterTroughSetActiveEvent:run(connection)
    if self.vehicle == nil or self.vehicle.setFreeformWaterTroughActive == nil then
        return
    end

    if connection:getIsServer() then
        self.vehicle:setFreeformWaterTroughActive(self.isActive, false, self.pastureKey)
        return
    end

    local player = nil
    if g_currentMission ~= nil then
        if g_currentMission.getPlayerByConnection ~= nil then
            player = g_currentMission:getPlayerByConnection(connection)
        elseif g_currentMission.connectionsToPlayer ~= nil then
            player = g_currentMission.connectionsToPlayer[connection]
        end
    end
    if player == nil or self.vehicle.getIsFreeformWaterTroughPlayerInRange == nil or not self.vehicle:getIsFreeformWaterTroughPlayerInRange(player) then
        return
    end
    if player.getIsInVehicle ~= nil and player:getIsInVehicle() then
        return
    end
    if g_currentMission.accessHandler ~= nil and not g_currentMission.accessHandler:canPlayerAccess(self.vehicle, player) then
        return
    end

    local success = self.vehicle:setFreeformWaterTroughActive(self.isActive, false, nil)
    local spec = self.vehicle.spec_freeformWaterTrough
    local actualActive = success == true and spec ~= nil and spec.isActive == true
    local actualKey = actualActive and (spec.pastureKey or 0) or 0
    g_server:broadcastEvent(FreeformWaterTroughSetActiveEvent.new(self.vehicle, actualActive, actualKey), nil, nil, self.vehicle)
end

function FreeformWaterTroughSetActiveEvent.broadcastState(vehicle)
    if g_server == nil or vehicle == nil or vehicle.spec_freeformWaterTrough == nil then
        return
    end
    local spec = vehicle.spec_freeformWaterTrough
    g_server:broadcastEvent(FreeformWaterTroughSetActiveEvent.new(vehicle, spec.isActive == true, spec.pastureKey or 0), nil, nil, vehicle)
end

function FreeformWaterTroughSetActiveEvent.sendEvent(vehicle, isActive)
    if vehicle == nil then
        return
    end
    if g_server ~= nil then
        if g_localPlayer == nil or vehicle.getIsFreeformWaterTroughPlayerInRange == nil or not vehicle:getIsFreeformWaterTroughPlayerInRange(g_localPlayer) then
            return
        end
        vehicle:setFreeformWaterTroughActive(isActive, false, nil)
        FreeformWaterTroughSetActiveEvent.broadcastState(vehicle)
    elseif g_client ~= nil then
        g_client:getServerConnection():sendEvent(FreeformWaterTroughSetActiveEvent.new(vehicle, isActive, 0))
    end
end
