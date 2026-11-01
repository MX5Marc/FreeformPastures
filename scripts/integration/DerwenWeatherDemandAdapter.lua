-- Internal test adapter. The Derwen architecture assigns final weather-driven
-- food/water demand ownership to Pasture Welfare; this module keeps the test
-- calculation isolated so it can later move behind the Welfare/provider layer
-- without changing Freeform's resource-consumption code.
DerwenWeatherDemandAdapter = DerwenWeatherDemandAdapter or {}

DerwenWeatherDemandAdapter.VERSION = "0.1.0"
DerwenWeatherDemandAdapter.DEFAULT_RAIN_RATE_MM_H = 8

function DerwenWeatherDemandAdapter:clamp(value, minimum, maximum)
    value = tonumber(value) or minimum
    return math.max(minimum, math.min(maximum, value))
end

function DerwenWeatherDemandAdapter:interpolateCurve(value, points)
    value = tonumber(value) or 0
    if type(points) ~= "table" or #points == 0 then
        return 1
    end
    if value <= points[1][1] then
        return points[1][2]
    end
    for index = 2, #points do
        local previous = points[index - 1]
        local current = points[index]
        if value <= current[1] then
            local span = current[1] - previous[1]
            if math.abs(span) < 0.000001 then
                return current[2]
            end
            local alpha = self:clamp((value - previous[1]) / span, 0, 1)
            return previous[2] + (current[2] - previous[2]) * alpha
        end
    end
    return points[#points][2]
end

function DerwenWeatherDemandAdapter:getCurrentTemperatureC()
    local mission = g_currentMission
    local weather = mission ~= nil and mission.environment ~= nil and mission.environment.weather or nil
    if weather ~= nil and type(weather.getCurrentTemperature) == "function" then
        local ok, value = pcall(weather.getCurrentTemperature, weather)
        if ok and tonumber(value) ~= nil then
            return tonumber(value), "GIANTS weather"
        end
    end
    return 15, "fallback"
end

function DerwenWeatherDemandAdapter:getRwsmPrecipitationState()
    if g_modIsLoaded == nil or g_modIsLoaded["FS25_RealisticWaterSoilManagement"] ~= true then
        return nil
    end
    local bridge = g_currentMission ~= nil and g_currentMission.rwsmVmtBridge or nil
    if type(bridge) ~= "table" or type(bridge.getPrecipitationState) ~= "function" then
        return nil
    end

    local ok, state = pcall(bridge.getPrecipitationState)
    if not ok or type(state) ~= "table" then
        ok, state = pcall(bridge.getPrecipitationState, bridge)
    end
    if not ok or type(state) ~= "table" then
        return nil
    end

    local rate = tonumber(state.rateMMH)
    if rate == nil or rate ~= rate or rate < 0 or rate > 1000 then
        return nil
    end

    return {
        source = "RWSM",
        sourceDetail = "rwsmVmtBridge.getPrecipitationState",
        label = string.lower(tostring(state.label or "dry")),
        rateMMH = rate,
        surfaceWetness01 = self:clamp(tonumber(state.tireWetness01) or 0, 0, 1),
        bridgeVersion = tostring(bridge.version or "unknown"),
        authoritative = true
    }
end

function DerwenWeatherDemandAdapter:getGiantsPrecipitationState()
    local mission = g_currentMission
    local weather = mission ~= nil and mission.environment ~= nil and mission.environment.weather or nil
    if weather == nil then
        return {
            source = "none",
            sourceDetail = "unavailable",
            label = "dry",
            rateMMH = 0,
            surfaceWetness01 = 0,
            authoritative = false
        }
    end

    local rainScale = 0
    if type(weather.getRainFallScale) == "function" then
        local ok, value = pcall(weather.getRainFallScale, weather)
        if ok and tonumber(value) ~= nil then
            rainScale = self:clamp(tonumber(value), 0, 1)
        end
    end

    local recent = true
    if type(weather.getTimeSinceLastRain) == "function" then
        local ok, value = pcall(weather.getTimeSinceLastRain, weather)
        if ok and tonumber(value) ~= nil then
            recent = tonumber(value) < 30
        end
    end

    local wetness = rainScale > 0.1 and recent and rainScale or 0
    return {
        source = "GIANTS",
        sourceDetail = "environment.weather",
        label = wetness > 0 and "rain" or "dry",
        rateMMH = wetness * self.DEFAULT_RAIN_RATE_MM_H,
        surfaceWetness01 = wetness,
        authoritative = false
    }
end

function DerwenWeatherDemandAdapter:getPrecipitationState()
    return self:getRwsmPrecipitationState() or self:getGiantsPrecipitationState()
end

function DerwenWeatherDemandAdapter:getDemandSnapshot()
    local temperature, temperatureSource = self:getCurrentTemperatureC()
    local precipitation = self:getPrecipitationState()

    -- Gameplay calibration around the native animal requirement. Cold raises
    -- maintenance feed demand; high heat suppresses voluntary intake modestly.
    local foodTemperatureMultiplier = self:interpolateCurve(temperature, {
        {-10, 1.28}, {-5, 1.20}, {0, 1.10}, {5, 1.05},
        {10, 1.00}, {20, 1.00}, {25, 0.95}, {30, 0.90}, {35, 0.85}
    })

    -- Drinking-water demand reacts more strongly to heat. Wet forage reduces
    -- trough demand only; it never removes the requirement for available water.
    local waterTemperatureMultiplier = self:interpolateCurve(temperature, {
        {-10, 0.75}, {5, 0.80}, {10, 0.90}, {15, 1.00},
        {20, 1.10}, {25, 1.25}, {30, 1.50}, {35, 1.75}
    })

    local wetness = self:clamp(precipitation.surfaceWetness01 or 0, 0, 1)
    local label = tostring(precipitation.label or "dry")
    local liquid = label == "rain" or label == "thunder"
    if label == "snow" or label == "hail" then
        -- Frozen precipitation is not treated as wet forage/drinking-water input.
        wetness = 0
    elseif liquid and wetness <= 0 then
        wetness = self:clamp((tonumber(precipitation.rateMMH) or 0) / self.DEFAULT_RAIN_RATE_MM_H, 0, 1)
    end
    local wetForageMultiplier = 1 - 0.20 * wetness

    return {
        temperatureC = temperature,
        temperatureSource = temperatureSource,
        foodMultiplier = self:clamp(foodTemperatureMultiplier, 0.80, 1.30),
        waterTemperatureMultiplier = self:clamp(waterTemperatureMultiplier, 0.70, 1.80),
        wetForageMultiplier = self:clamp(wetForageMultiplier, 0.80, 1.00),
        waterMultiplier = self:clamp(waterTemperatureMultiplier * wetForageMultiplier, 0.60, 1.80),
        precipitationSource = precipitation.source,
        precipitationSourceDetail = precipitation.sourceDetail,
        precipitationLabel = label,
        precipitationRateMMH = tonumber(precipitation.rateMMH) or 0,
        surfaceWetness01 = wetness,
        rwsmBridgeVersion = precipitation.bridgeVersion
    }
end
