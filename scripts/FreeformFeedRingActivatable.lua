FreeformFeedRingActivatable = {}
local FreeformFeedRingActivatable_mt = Class(FreeformFeedRingActivatable)

local function getText(key, fallback)
    if g_i18n ~= nil and g_i18n.getText ~= nil then
        local ok, value = pcall(g_i18n.getText, g_i18n, key)
        if ok and type(value) == "string" and value ~= "" and value ~= key then
            return value
        end
    end
    return fallback
end

function FreeformFeedRingActivatable.new(vehicle)
    local self = setmetatable({}, FreeformFeedRingActivatable_mt)
    self.vehicle = vehicle
    self.activateText = getText("fp_action_activate_feed_ring", "Activate feed ring")
    return self
end

function FreeformFeedRingActivatable:getIsActivatable()
    local vehicle = self.vehicle
    if vehicle == nil or vehicle.rootNode == nil or vehicle.rootNode == 0 or vehicle.spec_freeformFeedRing == nil then
        return false
    end

    if g_gui ~= nil and g_gui.currentGui ~= nil then
        return false
    end
    if g_localPlayer == nil then
        return false
    end
    if g_localPlayer.getIsInVehicle ~= nil and g_localPlayer:getIsInVehicle() then
        return false
    end
    if vehicle.getIsFreeformFeedRingPlayerInRange == nil or not vehicle:getIsFreeformFeedRingPlayerInRange(g_localPlayer) then
        return false
    end
    if g_currentMission == nil or g_currentMission.accessHandler == nil or not g_currentMission.accessHandler:canPlayerAccess(vehicle) then
        return false
    end

    local spec = vehicle.spec_freeformFeedRing
    if spec.isActive then
        self.activateText = getText("fp_action_deactivate_feed_ring", "Deactivate feed ring")
        return true
    end

    local manager = g_currentMission.DerwenFieldPastures
    if manager == nil or manager.getFeedRingSessionAtPosition == nil then
        return false
    end

    local x, _, z = getWorldTranslation(vehicle.rootNode)
    local farmId = vehicle:getOwnerFarmId()
    local session = manager:getFeedRingSessionAtPosition(x, z, farmId)
    if session == nil then
        return false
    end

    self.activateText = getText("fp_action_activate_feed_ring", "Activate feed ring")
    return true
end

function FreeformFeedRingActivatable:getDistance(x, y, z)
    local vehicle = self.vehicle
    if vehicle == nil or vehicle.rootNode == nil or vehicle.rootNode == 0 or vehicle.spec_freeformFeedRing == nil then
        return math.huge
    end

    local tx, ty, tz = getWorldTranslation(vehicle.rootNode)
    local distance = MathUtil.vector3Length(x - tx, y - ty, z - tz)
    if distance > (vehicle.spec_freeformFeedRing.activationDistance or 3) then
        return math.huge
    end
    return distance
end

function FreeformFeedRingActivatable:run()
    local vehicle = self.vehicle
    if vehicle == nil or vehicle.getFreeformFeedRingIsActive == nil then
        return
    end
    if g_localPlayer == nil or vehicle.getIsFreeformFeedRingPlayerInRange == nil or not vehicle:getIsFreeformFeedRingPlayerInRange(g_localPlayer) then
        return
    end

    FreeformFeedRingSetActiveEvent.sendEvent(vehicle, not vehicle:getFreeformFeedRingIsActive())
end
