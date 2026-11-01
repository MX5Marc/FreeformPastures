FreeformWaterTroughActivatable = {}
local FreeformWaterTroughActivatable_mt = Class(FreeformWaterTroughActivatable)

local function getText(key, fallback)
    if g_i18n ~= nil and g_i18n.getText ~= nil then
        local ok, value = pcall(g_i18n.getText, g_i18n, key)
        if ok and type(value) == "string" and value ~= "" and value ~= key then
            return value
        end
    end
    return fallback
end

function FreeformWaterTroughActivatable.new(vehicle)
    local self = setmetatable({}, FreeformWaterTroughActivatable_mt)
    self.vehicle = vehicle
    self.activateText = getText("fp_action_activate_water_trough", "Activate water trough")
    return self
end

function FreeformWaterTroughActivatable:getIsActivatable()
    local vehicle = self.vehicle
    if vehicle == nil or vehicle.rootNode == nil or vehicle.rootNode == 0 or vehicle.spec_freeformWaterTrough == nil then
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
    if vehicle.getIsFreeformWaterTroughPlayerInRange == nil or not vehicle:getIsFreeformWaterTroughPlayerInRange(g_localPlayer) then
        return false
    end
    if g_currentMission == nil or g_currentMission.accessHandler == nil or not g_currentMission.accessHandler:canPlayerAccess(vehicle) then
        return false
    end

    local spec = vehicle.spec_freeformWaterTrough
    if spec.isActive then
        self.activateText = getText("fp_action_deactivate_water_trough", "Deactivate water trough")
        return true
    end

    local manager = g_currentMission.DerwenFieldPastures
    if manager == nil or manager.getWaterTroughSessionAtPosition == nil then
        return false
    end
    local x, _, z = getWorldTranslation(vehicle.rootNode)
    if manager:getWaterTroughSessionAtPosition(x, z, vehicle:getOwnerFarmId()) == nil then
        return false
    end

    self.activateText = getText("fp_action_activate_water_trough", "Activate water trough")
    return true
end

function FreeformWaterTroughActivatable:getDistance(x, y, z)
    local vehicle = self.vehicle
    if vehicle == nil or vehicle.rootNode == nil or vehicle.rootNode == 0 or vehicle.spec_freeformWaterTrough == nil then
        return math.huge
    end
    local tx, ty, tz = getWorldTranslation(vehicle.rootNode)
    local distance = MathUtil.vector3Length(x - tx, y - ty, z - tz)
    if distance > (vehicle.spec_freeformWaterTrough.activationDistance or 3) then
        return math.huge
    end
    return distance
end

function FreeformWaterTroughActivatable:run()
    local vehicle = self.vehicle
    if vehicle == nil or vehicle.getFreeformWaterTroughIsActive == nil then
        return
    end
    if g_localPlayer == nil or vehicle.getIsFreeformWaterTroughPlayerInRange == nil or not vehicle:getIsFreeformWaterTroughPlayerInRange(g_localPlayer) then
        return
    end
    FreeformWaterTroughSetActiveEvent.sendEvent(vehicle, not vehicle:getFreeformWaterTroughIsActive())
end
