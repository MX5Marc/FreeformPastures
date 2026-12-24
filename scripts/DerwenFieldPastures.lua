DerwenFieldPastures = DerwenFieldPastures or {}

DerwenFieldPastures.MOD_NAME = "FS25_FreeformPastures"
DerwenFieldPastures.VERSION = "1.1.0.6"
DerwenFieldPastures.transferProviderId = "FreeformPastures.transfer"
DerwenFieldPastures.DEBUG = false
DerwenFieldPastures.GRAZE_INTERVAL_MS = 10000
DerwenFieldPastures.STATUS_INTERVAL_MS = 60000
DerwenFieldPastures.STRAW_BALE_SCAN_INTERVAL_MS = 10000
DerwenFieldPastures.STRAW_BLOWER_PATCH_INTERVAL_MS = 1000
-- Applied straw is treated as a pasture-level usable bedding reserve. The
-- native/RLRM straw curve supplies the base bedding wear rate; environment
-- changes how quickly that usable reserve becomes wet, dirty or spent.
DerwenFieldPastures.BEDDING_WETNESS_WEAR_MAX = 1.50
DerwenFieldPastures.BEDDING_POOR_CONDITION_WEAR_MAX = 0.75
DerwenFieldPastures.BEDDING_SHELTER_WEAR_REDUCTION_MAX = 0.25
DerwenFieldPastures.BEDDING_MAX_WEAR_MULTIPLIER = 3.00
DerwenFieldPastures.BEDDING_FULL_BENEFIT_DAYS = 2.00
DerwenFieldPastures.BEDDING_POACHING_MITIGATION_MAX = 0.15
DerwenFieldPastures.BEDDING_SHELTER_BONUS_MAX = 0.15
DerwenFieldPastures.BASE_FEED_L_PER_HA = 120000
DerwenFieldPastures.SHEEP_FEED_L_PER_HOUR = 2.0
DerwenFieldPastures.SHEEP_DAILY_INTAKE_L = 100
DerwenFieldPastures.FORAGE_YIELD_MODEL_VERSION = 3
DerwenFieldPastures.DEFAULT_SHEEP_COUNT = 12
DerwenFieldPastures.DAMAGE_SHEEP_PER_POINT = 6
DerwenFieldPastures.SEARCH_ATTEMPTS = 40
DerwenFieldPastures.SEARCH_RADIUS = 75
DerwenFieldPastures.DAMAGE_HALF_SIZE = 0.65
DerwenFieldPastures.VISUAL_SHEEP_PER_GROUP = 1
DerwenFieldPastures.MAX_VISUAL_SHEEP = 25
DerwenFieldPastures.SHEEP_VISUAL_SCALE = 1.0
DerwenFieldPastures.SHEEP_VISUAL_MOVE_SPEED = 0.42
DerwenFieldPastures.SHEEP_VISUAL_TARGET_REACHED_DISTANCE = 0.35
DerwenFieldPastures.SHEEP_VISUAL_MIN_PAUSE_MS = 7000
DerwenFieldPastures.SHEEP_VISUAL_MAX_PAUSE_MS = 18000
DerwenFieldPastures.SHEEP_VISUAL_MIN_WALK_DISTANCE = 2.0
DerwenFieldPastures.SHEEP_VISUAL_MAX_WALK_DISTANCE = 8.0
DerwenFieldPastures.SHEEP_VISUAL_WALK_CHANCE = 0.38
DerwenFieldPastures.visualTemplateNode = nil
DerwenFieldPastures.visualTemplateSource = nil
DerwenFieldPastures.visualTemplateInfo = nil
DerwenFieldPastures.visualAnimationDebug = false
DerwenFieldPastures.visualTemplateCache = {}
DerwenFieldPastures.ENABLE_ANIMATED_VISUAL_SHEEP = true
DerwenFieldPastures.NATIVE_VISUAL_ANIMAL_CAP = 25
DerwenFieldPastures.actionEventIds = {}
DerwenFieldPastures.animalTypeSelectorActionEventIds = {}
DerwenFieldPastures.selectedLoadAnimalTypeIndex = nil
DerwenFieldPastures.selectedLoadTrailerNode = nil
DerwenFieldPastures.selectedLoadSessionKey = nil
DerwenFieldPastures.lastActionMode = nil
DerwenFieldPastures.ACTION_TEXT_UNLOAD = "Unload animals to pasture"
DerwenFieldPastures.ACTION_TEXT_LOAD = "Load animals into trailer"
DerwenFieldPastures.ACTION_TEXT_PADDOCK_SCAN = "Unload animals into fenced paddock"
DerwenFieldPastures.PADDOCK_MIN_FORAGE_RATIO = 0
DerwenFieldPastures.PADDOCK_MIN_OWNED_RATIO = 0.95
DerwenFieldPastures.PADDOCK_GATE_CHECK_INTERVAL_MS = 1000
DerwenFieldPastures.PADDOCK_GATE_BOUNDARY_TOLERANCE = 6.0
DerwenFieldPastures.PADDOCK_NAV_INSET = 0.75
DerwenFieldPastures.VEGETATION_SCAN_VERSION = 3
DerwenFieldPastures.Vegetation = DerwenFieldPastures.Vegetation or {}
DerwenFieldPastures.VEGETATION_TREE_CANOPY_AREA_SQM = 140
DerwenFieldPastures.VEGETATION_TREE_SHELTER_WEIGHT = 0.90
DerwenFieldPastures.VEGETATION_TREE_WINDBREAK_MAX = 0.25
DerwenFieldPastures.VEGETATION_TREE_WINDBREAK_FULL_DENSITY_PER_HA = 30
DerwenFieldPastures.VEGETATION_BUSH_SHELTER_WEIGHT = 0.70
DerwenFieldPastures.VEGETATION_MAX_BUSH_LAYERS = 32
DerwenFieldPastures.VEGETATION_BUSH_BROWSE_L_PER_SQM = 3.0
DerwenFieldPastures.VEGETATION_TREE_BROWSE_L_PER_TREE = 75
DerwenFieldPastures.VEGETATION_TREE_BROWSE_MAX_L_PER_HA = 750
DerwenFieldPastures.VEGETATION_TREE_BROWSE_MAX_SHARE = 0.20
DerwenFieldPastures.VEGETATION_MIN_BUSH_RATIO = 0.005
DerwenFieldPastures.VEGETATION_BUSH_DEPLETION_MAX_PATCHES_PER_TICK = 4
DerwenFieldPastures.VEGETATION_BUSH_DEPLETION_PATCH_SCALE = 0.90
DerwenFieldPastures.VEGETATION_BUSH_VISUAL_DEPLETION_FACTOR = 0.50
DerwenFieldPastures.VEGETATION_DEPLETABLE_BUSH_KEYWORDS = {
    "DECOBUSH", "SHRUB", "BRAMBLE", "UNDERGROWTH", "FORESTPLANT",
    "SCRUB", "THICKET", "GORSE", "HEATHER", "BLACKBERRY", "RASPBERRY",
    "BLUEBERRY", "SALMONBERRY"
}
DerwenFieldPastures.VEGETATION_NONDEPLETABLE_BUSH_KEYWORDS = {
    "HEDGE"
}
DerwenFieldPastures.SHEEP_BROWSE_PREFERENCE = 0.20
DerwenFieldPastures.GOAT_BROWSE_PREFERENCE = 0.75
DerwenFieldPastures.GRASS_MONTHLY_AVAILABILITY = {
    0.20, 0.25, 0.45, 0.75, 1.00, 1.00,
    0.90, 0.82, 0.70, 0.50, 0.30, 0.20
}
DerwenFieldPastures.BUSH_BROWSE_MONTHLY_AVAILABILITY = {
    0.45, 0.50, 0.65, 0.85, 1.00, 1.00,
    0.95, 0.90, 0.80, 0.65, 0.50, 0.45
}
DerwenFieldPastures.TREE_BROWSE_MONTHLY_AVAILABILITY = {
    0.20, 0.25, 0.45, 0.70, 0.95, 1.00,
    0.95, 0.85, 0.65, 0.40, 0.25, 0.20
}
DerwenFieldPastures.MONTH_NAMES = {
    "January", "February", "March", "April", "May", "June",
    "July", "August", "September", "October", "November", "December"
}
DerwenFieldPastures.VEGETATION_BUSH_LAYER_CANDIDATES = {
    "decoBush", "decoBushEU", "decoBushUS", "decoBushAS", "bush", "bush01",
    "shrubGeneric", "paintable_shrubGeneric", "forestPlants", "forestPlant",
    "undergrowth", "bramble", "blackberry", "blackberryBush", "raspberryBush",
    "blueberryBush", "salmonBerryBush", "rhododendron", "gorse", "heather", "hedge"
}
DerwenFieldPastures.VEGETATION_BUSH_KEYWORDS = {
    "DECOBUSH", "BUSH", "SHRUB", "BRAMBLE", "UNDERGROWTH", "FORESTPLANT",
    "SCRUB", "THICKET", "GORSE", "HEATHER", "HEDGE", "HOLLY", "IVY",
    "BLACKBERRY", "RASPBERRY", "BLUEBERRY", "SALMONBERRY", "RHODODENDRON"
}

DerwenFieldPastures.ALLOWED_CROPS = {
    GRASS = {
        mode = "grass",
        feedLitresPerHa = 120000,
        minimumFeedLitres = 100,
        label = "planted grass",
        visualDamageMode = "wheel",
        allowWeeding = true
    },
    MEADOW = {
        mode = "paddock",
        feedLitresPerHa = 120000,
        minimumFeedLitres = 100,
        label = "meadow pasture",
        visualDamageMode = "wheel",
        allowWeeding = false
    },
    ALFALFA = {
        mode = "forageLegume",
        feedLitresPerHa = 140000,
        minimumFeedLitres = 100,
        label = "alfalfa",
        visualDamageMode = "wheel",
        allowWeeding = true
    },
    LUCERNE = {
        mode = "forageLegume",
        feedLitresPerHa = 140000,
        minimumFeedLitres = 100,
        label = "lucerne",
        visualDamageMode = "wheel",
        allowWeeding = true
    },
    LUZERNE = {
        mode = "forageLegume",
        feedLitresPerHa = 140000,
        minimumFeedLitres = 100,
        label = "lucerne",
        visualDamageMode = "wheel",
        allowWeeding = true
    }
}
DerwenFieldPastures.FERTILITY_PATCH_REQUIREMENT = 12
DerwenFieldPastures.FERTILITY_APPLICATION_POINTS = 36
DerwenFieldPastures.FERTILITY_APPLICATION_HALF_SIZE = 1.25
DerwenFieldPastures.FERTILITY_REPEAT_PATCH_INTERVAL = 36
DerwenFieldPastures.WEEDING_HALF_SIZE = 1.4
DerwenFieldPastures.DEFAULT_BENEFIT_MULTIPLIER = 1
DerwenFieldPastures.BENEFIT_SETTING_VALUES = { 1, 2, 4 }
DerwenFieldPastures.benefitMultiplier = DerwenFieldPastures.DEFAULT_BENEFIT_MULTIPLIER
DerwenFieldPastures.benefitSettingState = 1
DerwenFieldPastures.settingsElement = nil
DerwenFieldPastures.settingsHeader = nil
DerwenFieldPastures.settingsHooksInstalled = false
DerwenFieldPastures.settingsInitialised = false
DerwenFieldPastures.MS_PER_GAME_DAY = 86400000

DerwenFieldPastures.sessions = {}
DerwenFieldPastures.loaded = false
DerwenFieldPastures.statusTimer = 0
DerwenFieldPastures.persistenceLoadPending = false
DerwenFieldPastures.persistenceLoadRetryTimer = 0
DerwenFieldPastures.runtimeFencePlaceables = DerwenFieldPastures.runtimeFencePlaceables or setmetatable({}, { __mode = "k" })
DerwenFieldPastures.transferRequestPending = false
DerwenFieldPastures.transferRequestTimer = 0
DerwenFieldPastures.pendingTransferRequestId = nil
DerwenFieldPastures.nextTransferRequestId = 0
DerwenFieldPastures.serverTransferLocks = DerwenFieldPastures.serverTransferLocks or setmetatable({}, { __mode = "k" })
DerwenFieldPastures.networkSyncPending = false
DerwenFieldPastures.networkSyncTimer = 0
DerwenFieldPastures.requestFarmIdOverride = nil
DerwenFieldPastures.infoHudBox = nil
DerwenFieldPastures.infoHudProviders = DerwenFieldPastures.infoHudProviders or {}
DerwenFieldPastures.feedRingsBySessionKey = DerwenFieldPastures.feedRingsBySessionKey or {}
DerwenFieldPastures.waterTroughsBySessionKey = DerwenFieldPastures.waterTroughsBySessionKey or {}


local sessionContainsRLRMAnimals
local fpPaddockInstallRuntimeFenceHooks
local function logInfo(text, ...)
    Logging.info("[DerwenFieldPastures] " .. tostring(text), ...)
end

local function logWarning(text, ...)
    Logging.warning("[DerwenFieldPastures] " .. tostring(text), ...)
end

local function showPlayerMessage(text, kind)
    local message = tostring(text or "")
    if message == "" then
        return
    end

    if g_currentMission ~= nil and g_currentMission.addIngameNotification ~= nil then
        local notificationType = kind
        if notificationType == nil and FSBaseMission ~= nil then
            notificationType = FSBaseMission.INGAME_NOTIFICATION_INFO or FSBaseMission.INGAME_NOTIFICATION_OK
        end
        if notificationType == nil then
            notificationType = 0
        end

        local ok = pcall(g_currentMission.addIngameNotification, g_currentMission, notificationType, message)
        if ok then
            return
        end
    end

    logInfo("%s", message)
end

local function showInfoMessage(text)
    local notificationType = nil
    if FSBaseMission ~= nil then
        notificationType = FSBaseMission.INGAME_NOTIFICATION_INFO or FSBaseMission.INGAME_NOTIFICATION_OK
    end
    showPlayerMessage(text, notificationType)
end

local function showWarningMessage(text)
    local notificationType = nil
    if FSBaseMission ~= nil then
        notificationType = FSBaseMission.INGAME_NOTIFICATION_WARNING or FSBaseMission.INGAME_NOTIFICATION_INFO or FSBaseMission.INGAME_NOTIFICATION_OK
    end
    showPlayerMessage(text, notificationType)
end

local FEED_STATUS_THRESHOLDS = { 75, 50, 25, 10 }

local function showFeedStatusIfNeeded(session)
    if session == nil or session.fieldId == nil or session.feedPercent == nil then
        return
    end

    session.feedStatusMessages = session.feedStatusMessages or {}
    local pct = tonumber(session.feedPercent) or 0

    for _, threshold in ipairs(FEED_STATUS_THRESHOLDS) do
        if pct <= threshold and session.feedStatusMessages[threshold] ~= true then
            session.feedStatusMessages[threshold] = true
            local location = session.isPaddock == true and string.format("paddock %s", tostring(session.paddockId or math.abs(tonumber(session.fieldId)
                or 0))) or string.format("field %s", tostring(session.fieldId))
            showInfoMessage(string.format("Freeform Pastures: grazing feed in %s is below %d%%.", location, threshold))
            return
        end
    end
end

local function dbg(text, ...)
    if DerwenFieldPastures.DEBUG then
        Logging.info("[DerwenFieldPastures DEBUG] " .. tostring(text), ...)
    end
end

local function setActionEventVisible(eventId, active, text)
    if g_inputBinding == nil or eventId == nil then
        return
    end

    g_inputBinding:setActionEventActive(eventId, active == true)
    g_inputBinding:setActionEventTextVisibility(eventId, active == true)

    if active and text ~= nil then
        g_inputBinding:setActionEventText(eventId, text)
        g_inputBinding:setActionEventTextPriority(eventId, GS_PRIO_VERY_HIGH)
    end
end

local function registerFieldGrazingActionEvent(listener, callback)
    if g_inputBinding == nil or InputAction == nil or InputAction.DerwenFieldPasturesAction == nil then
        return nil
    end

    local _, eventId = g_inputBinding:registerActionEvent(InputAction.DerwenFieldPasturesAction, listener, callback, false, true, false, true, nil, false)

    if eventId ~= nil then
        setActionEventVisible(eventId, false, DerwenFieldPastures.ACTION_TEXT_UNLOAD)
        table.insert(DerwenFieldPastures.actionEventIds, eventId)
    end

    return eventId
end

local function parseNumber(value, fallback)
    local n = tonumber(value)
    if n == nil then
        return fallback
    end
    return n
end

local function toNumber(value, fallback)
    local n = tonumber(value)
    if n == nil then
        return fallback
    end
    return n
end

local function normaliseBenefitMultiplier(value)
    local n = tonumber(value) or DerwenFieldPastures.DEFAULT_BENEFIT_MULTIPLIER or 1
    if n >= 4 then
        return 4
    elseif n >= 2 then
        return 2
    end
    return 1
end

local function getBenefitMultiplier()
    DerwenFieldPastures.benefitMultiplier = normaliseBenefitMultiplier(DerwenFieldPastures.benefitMultiplier)
    return DerwenFieldPastures.benefitMultiplier
end

local function getBenefitStateFromMultiplier(value)
    local n = normaliseBenefitMultiplier(value)
    if n >= 4 then
        return 3
    elseif n >= 2 then
        return 2
    end
    return 1
end

local function getBenefitSettingText()
    local state = getBenefitStateFromMultiplier(getBenefitMultiplier())
    if state == 3 then
        return "Quadruple"
    elseif state == 2 then
        return "Double"
    end
    return "Normal"
end

local function setBenefitSettingState(state)
    local index = math.floor(tonumber(state) or 1)
    index = math.max(1, math.min(3, index))
    DerwenFieldPastures.benefitSettingState = index
    DerwenFieldPastures.benefitMultiplier = DerwenFieldPastures.BENEFIT_SETTING_VALUES[index] or DerwenFieldPastures.DEFAULT_BENEFIT_MULTIPLIER
    return DerwenFieldPastures.benefitMultiplier
end

local function setBenefitMultiplier(value)
    DerwenFieldPastures.benefitMultiplier = normaliseBenefitMultiplier(value)
    DerwenFieldPastures.benefitSettingState = getBenefitStateFromMultiplier(DerwenFieldPastures.benefitMultiplier)
    return DerwenFieldPastures.benefitMultiplier
end


local function getSavegameDirectory()
    if g_currentMission == nil or g_currentMission.missionInfo == nil then
        return nil
    end
    return g_currentMission.missionInfo.savegameDirectory
end

local function getSettingsFilename()
    local savegameDirectory = getSavegameDirectory()
    if savegameDirectory == nil or savegameDirectory == "" then
        return nil
    end
    return savegameDirectory .. "/fieldPasturesSettings.xml"
end

local function saveFieldPasturesSettings()
    if g_server == nil or XMLFile == nil or XMLFile.create == nil then
        return false
    end

    local filename = getSettingsFilename()
    if filename == nil then
        return false
    end

    local xmlFile = XMLFile.create("fieldPasturesSettings", filename, "fieldPasturesSettings")
    if xmlFile == nil then
        return false
    end

    xmlFile:setInt("fieldPasturesSettings#version", 1)
    xmlFile:setInt("fieldPasturesSettings.fieldBenefit#state", getBenefitStateFromMultiplier(getBenefitMultiplier()))
    xmlFile:setFloat("fieldPasturesSettings.fieldBenefit#multiplier", getBenefitMultiplier())
    local saved = xmlFile:save(false, true)
    xmlFile:delete()
    return saved == true
end

local function loadFieldPasturesSettings()
    local filename = getSettingsFilename()
    if filename == nil then
        setBenefitMultiplier(DerwenFieldPastures.benefitMultiplier or DerwenFieldPastures.DEFAULT_BENEFIT_MULTIPLIER)
        return false
    end

    local xmlFile = XMLFile.loadIfExists("fieldPasturesSettings", filename)
    if xmlFile == nil then
        setBenefitMultiplier(DerwenFieldPastures.benefitMultiplier or DerwenFieldPastures.DEFAULT_BENEFIT_MULTIPLIER)
        return false
    end

    local state = xmlFile:getInt("fieldPasturesSettings.fieldBenefit#state")
    local multiplier = xmlFile:getFloat("fieldPasturesSettings.fieldBenefit#multiplier")
    xmlFile:delete()

    if state ~= nil then
        setBenefitSettingState(state)
    else
        setBenefitMultiplier(multiplier or DerwenFieldPastures.DEFAULT_BENEFIT_MULTIPLIER)
    end

    return true
end

local function onFieldPasturesSettingChanged(_, state, button)
    if button == nil then
        button = state
    end

    if button == nil or button.id ~= "fps_fieldBenefit" then
        return
    end

    setBenefitSettingState(state)
    saveFieldPasturesSettings()
end

local function initialiseFieldPasturesSettingsMenu()
    if DerwenFieldPastures.settingsInitialised then
        return
    end

    if g_inGameMenu == nil or g_inGameMenu.pageSettings == nil then
        return
    end

    local settingsPage = g_inGameMenu.pageSettings
    local scrollPanel = settingsPage.gameSettingsLayout
    if scrollPanel == nil or scrollPanel.elements == nil then
        return
    end

    local sectionHeader = nil
    local multiOptionElement = nil

    for _, element in pairs(scrollPanel.elements) do
        if element.name == "sectionHeader" and sectionHeader == nil then
            sectionHeader = element
        end

        if element.typeName == "Bitmap" and element.elements ~= nil and element.elements[1] ~= nil and element.elements[1].typeName == "MultiTextOption" and multiOptionElement == nil then
            multiOptionElement = element
        end

        if sectionHeader ~= nil and multiOptionElement ~= nil then
            break
        end
    end

    if sectionHeader == nil or multiOptionElement == nil then
        return
    end

    local header = sectionHeader:clone(scrollPanel)
    header.id = nil
    header:setText(g_i18n:getText("fp_settings_header"))

    local option = multiOptionElement:clone(scrollPanel)
    option.id = nil

    for _, element in pairs(option.elements) do
        if element.typeName == "Text" then
            element.id = nil
            element:setText(g_i18n:getText("fp_settings_fieldBenefit_label"))
        elseif element.typeName == "MultiTextOption" then
            element.id = "fps_fieldBenefit"
            element:setTexts({
                g_i18n:getText("fp_settings_fieldBenefit_normal"),
                g_i18n:getText("fp_settings_fieldBenefit_double"),
                g_i18n:getText("fp_settings_fieldBenefit_quadruple")
            })
            element:setState(getBenefitStateFromMultiplier(getBenefitMultiplier()))
            if element.elements ~= nil and element.elements[1] ~= nil then
                element.elements[1]:setText(g_i18n:getText("fp_settings_fieldBenefit_tooltip"))
            end
            element.onClickCallback = onFieldPasturesSettingChanged
            DerwenFieldPastures.settingsElement = element
        end
    end

    DerwenFieldPastures.settingsHeader = header
    DerwenFieldPastures.settingsInitialised = DerwenFieldPastures.settingsElement ~= nil
end

local function updateFieldPasturesSettingsMenuState()
    initialiseFieldPasturesSettingsMenu()

    if DerwenFieldPastures.settingsElement ~= nil then
        DerwenFieldPastures.settingsElement:setState(getBenefitStateFromMultiplier(getBenefitMultiplier()), false)
        local isAdmin = g_currentMission == nil or g_currentMission.isMasterUser or g_server ~= nil
        DerwenFieldPastures.settingsElement:setDisabled(not isAdmin)
    end
end

local function installFieldPasturesSettingsHooks()
    if DerwenFieldPastures.settingsHooksInstalled or InGameMenuSettingsFrame == nil then
        return
    end

    local function onFrameOpen()
        updateFieldPasturesSettingsMenuState()
    end

    local function onFrameClose()
        saveFieldPasturesSettings()
    end

    InGameMenuSettingsFrame.onFrameOpen = Utils.appendedFunction(InGameMenuSettingsFrame.onFrameOpen, onFrameOpen)
    InGameMenuSettingsFrame.onFrameClose = Utils.appendedFunction(InGameMenuSettingsFrame.onFrameClose, onFrameClose)
    DerwenFieldPastures.settingsHooksInstalled = true
end

local function randomFloat(minValue, maxValue)
    minValue = tonumber(minValue) or 0
    maxValue = tonumber(maxValue) or minValue
    return minValue + math.random() * (maxValue - minValue)
end

local function shallowCopy(source)
    local copy = {}
    if source ~= nil then
        for key, value in pairs(source) do
            copy[key] = value
        end
    end
    return copy
end

local function isMapReadyForFieldQueries()
    if g_currentMission == nil then
        return false
    end

    if g_currentMission.terrainRootNode == nil or g_currentMission.terrainRootNode == 0 then
        return false
    end

    return g_fieldManager ~= nil and g_farmlandManager ~= nil
end

local function getPlayerOrVehiclePosition()
    local vehicleCandidates = {}
    local seenVehicles = {}

    local function addVehicleCandidate(vehicle, source)
        if vehicle ~= nil and not seenVehicles[vehicle] then
            seenVehicles[vehicle] = true
            vehicleCandidates[#vehicleCandidates + 1] = { vehicle = vehicle, source = source }
        end
    end

    if g_currentMission ~= nil then
        addVehicleCandidate(g_currentMission.controlledVehicle, "g_currentMission.controlledVehicle")

        local missionPlayer = g_currentMission.player
        if missionPlayer ~= nil then
            if missionPlayer.getCurrentVehicle ~= nil then
                local ok, vehicle = pcall(missionPlayer.getCurrentVehicle, missionPlayer)
                if ok then
                    addVehicleCandidate(vehicle, "g_currentMission.player:getCurrentVehicle")
                end
            end
            addVehicleCandidate(missionPlayer.currentVehicle, "g_currentMission.player.currentVehicle")
            addVehicleCandidate(missionPlayer.controlledVehicle, "g_currentMission.player.controlledVehicle")
        end
    end

    if g_localPlayer ~= nil then
        if g_localPlayer.getCurrentVehicle ~= nil then
            local ok, vehicle = pcall(g_localPlayer.getCurrentVehicle, g_localPlayer)
            if ok then
                addVehicleCandidate(vehicle, "g_localPlayer:getCurrentVehicle")
            end
        end
        addVehicleCandidate(g_localPlayer.currentVehicle, "g_localPlayer.currentVehicle")
        addVehicleCandidate(g_localPlayer.controlledVehicle, "g_localPlayer.controlledVehicle")
    end

    for _, candidate in ipairs(vehicleCandidates) do
        local vehicle = candidate.vehicle
        if vehicle.rootNode ~= nil and vehicle.rootNode ~= 0 then
            local ok, x, y, z = pcall(getWorldTranslation, vehicle.rootNode)
            if ok and x ~= nil and z ~= nil then
                return x, y, z, candidate.source
            end
        end
    end

    -- getPosition is more reliable than the hidden character root while seated in a vehicle.
    if g_localPlayer ~= nil and g_localPlayer.getPosition ~= nil then
        local ok, x, y, z = pcall(g_localPlayer.getPosition, g_localPlayer)
        if ok and x ~= nil and z ~= nil then
            return x, y, z, "g_localPlayer:getPosition"
        end
    end

    if g_localPlayer ~= nil then
        local nodes = {
            { node = g_localPlayer.rootNode, source = "g_localPlayer.rootNode" },
            { node = g_localPlayer.playerNode, source = "g_localPlayer.playerNode" },
            { node = g_localPlayer.graphicsRootNode, source = "g_localPlayer.graphicsRootNode" }
        }
        for _, candidate in ipairs(nodes) do
            if candidate.node ~= nil and candidate.node ~= 0 then
                local ok, x, y, z = pcall(getWorldTranslation, candidate.node)
                if ok and x ~= nil and z ~= nil then
                    return x, y, z, candidate.source
                end
            end
        end
    end

    return nil, nil, nil, "unknown"
end

local function getCurrentFarmId()
    if DerwenFieldPastures.requestFarmIdOverride ~= nil then
        return tonumber(DerwenFieldPastures.requestFarmIdOverride)
    end

    if g_localPlayer ~= nil and g_localPlayer.farmId ~= nil then
        return g_localPlayer.farmId
    end

    if g_currentMission ~= nil then
        if g_currentMission.getFarmId ~= nil then
            local ok, farmId = pcall(g_currentMission.getFarmId, g_currentMission)
            if ok and farmId ~= nil then
                return farmId
            end
        end

        if g_currentMission.player ~= nil and g_currentMission.player.farmId ~= nil then
            return g_currentMission.player.farmId
        end

        if g_currentMission.missionInfo ~= nil and g_currentMission.missionInfo.farmId ~= nil then
            return g_currentMission.missionInfo.farmId
        end

        if g_currentMission.missionDynamicInfo ~= nil and g_currentMission.missionDynamicInfo.isMultiplayer == false and FarmManager ~= nil then
            return FarmManager.SINGLEPLAYER_FARM_ID
        end
    end

    return nil
end

local function getOwnerFarmIdAtWorldPosition(x, z)
    if g_farmlandManager == nil then
        return nil
    end

    if g_farmlandManager.getOwnerIdAtWorldPosition ~= nil then
        return g_farmlandManager:getOwnerIdAtWorldPosition(x, z)
    end

    if g_farmlandManager.getFarmlandIdAtWorldPosition ~= nil and g_farmlandManager.getFarmlandOwner ~= nil then
        local farmlandId = g_farmlandManager:getFarmlandIdAtWorldPosition(x, z)
        if farmlandId ~= nil then
            return g_farmlandManager:getFarmlandOwner(farmlandId)
        end
    end

    if g_farmlandManager.getFarmlandAtWorldPosition ~= nil then
        local farmland = g_farmlandManager:getFarmlandAtWorldPosition(x, z)
        if farmland ~= nil then
            return farmland.farmId
        end
    end

    return nil
end

-- Use the GIANTS farmland-access route as the single authority for whether a
-- farm may agriculturally use this position. Compatibility mods such as RFF
-- can extend this native permission without Freeform Pastures / Golden Hoof
-- needing to know about or duplicate their tenancy state.
local function hasFarmAgriculturalAuthority(x, z, farmId)
    farmId = tonumber(farmId)
    if farmId == nil or farmId <= 0 or x == nil or z == nil then
        return false, nil
    end

    local ownerFarmId = getOwnerFarmIdAtWorldPosition(x, z)
    if ownerFarmId ~= nil and FarmlandManager ~= nil and ownerFarmId == FarmlandManager.NO_OWNER_FARM_ID then
        ownerFarmId = nil
    end

    if tonumber(ownerFarmId) == farmId then
        return true, ownerFarmId
    end

    if g_farmlandManager ~= nil and g_farmlandManager.getCanAccessLandAtWorldPosition ~= nil then
        local ok, allowed = pcall(g_farmlandManager.getCanAccessLandAtWorldPosition, g_farmlandManager, farmId, x, z)
        if ok and allowed == true then
            return true, ownerFarmId
        end
    end

    return false, ownerFarmId
end

local function getFieldObjectAtWorldPosition(x, z)
    if x == nil or z == nil or not isMapReadyForFieldQueries() then
        return nil
    end

    if FSDensityMapUtil ~= nil and FSDensityMapUtil.getIsFieldAtWorldPos ~= nil then
        local ok, isField = pcall(FSDensityMapUtil.getIsFieldAtWorldPos, x, z)
        if not ok then
            return nil
        end
        if not isField then
            return nil
        end
    end

    local farmland = nil
    if g_farmlandManager.getFarmlandAtWorldPosition ~= nil then
        local ok, result = pcall(g_farmlandManager.getFarmlandAtWorldPosition, g_farmlandManager, x, z)
        if ok then
            farmland = result
        else
            return nil
        end
    end

    if farmland ~= nil and farmland.getId ~= nil and g_fieldManager.getFieldById ~= nil then
        local okId, farmlandId = pcall(farmland.getId, farmland)
        if okId and farmlandId ~= nil then
            local okField, field = pcall(g_fieldManager.getFieldById, g_fieldManager, farmlandId)
            if okField then
                return field
            end
        end
    end

    return nil
end

local function getFieldId(field)
    if field == nil then return nil end
    if field.getId ~= nil then return field:getId() end
    return field.id
end

local function getAreaHa(field)
    if field == nil then return nil end
    if field.getAreaHa ~= nil then return field:getAreaHa() end
    return field.areaHa
end

local function getFruitInfoAtWorldPosition(x, z)
    local fruitTypeIndex = nil
    local growthState = nil
    local fruitName = "UNKNOWN"

    if FSDensityMapUtil ~= nil and FSDensityMapUtil.getFruitTypeIndexAtWorldPos ~= nil then
        local ok, index, state = pcall(FSDensityMapUtil.getFruitTypeIndexAtWorldPos, x, z)
        if ok then
            fruitTypeIndex = index
            growthState = state
        end
    end

    local fruitIsUnknown = fruitTypeIndex == nil
    if not fruitIsUnknown and FruitType ~= nil and FruitType.UNKNOWN ~= nil then
        fruitIsUnknown = fruitTypeIndex == FruitType.UNKNOWN
    end

    if fruitIsUnknown then
        local field = getFieldObjectAtWorldPosition(x, z)
        if field ~= nil and field.getFieldState ~= nil then
            local ok, fieldState = pcall(field.getFieldState, field)
            if ok and fieldState ~= nil and fieldState.isValid ~= false then
                local fieldFruitTypeIndex = fieldState.fruitTypeIndex
                local fieldFruitIsUnknown = fieldFruitTypeIndex == nil
                if not fieldFruitIsUnknown and FruitType ~= nil and FruitType.UNKNOWN ~= nil then
                    fieldFruitIsUnknown = fieldFruitTypeIndex == FruitType.UNKNOWN
                end

                if not fieldFruitIsUnknown then
                    fruitTypeIndex = fieldFruitTypeIndex
                    growthState = fieldState.growthState
                end
            end
        end
    end

    if fruitTypeIndex ~= nil and g_fruitTypeManager ~= nil and g_fruitTypeManager.getFruitTypeByIndex ~= nil then
        local ft = g_fruitTypeManager:getFruitTypeByIndex(fruitTypeIndex)
        if ft ~= nil then
            fruitName = ft.name or ft.fillTypeName or fruitName
        end
    end

    fruitName = string.upper(tostring(fruitName or "UNKNOWN"))
    return fruitTypeIndex, fruitName, growthState
end

local function getCurrentSeasonPeriod()
    if g_currentMission ~= nil and g_currentMission.environment ~= nil then
        local env = g_currentMission.environment
        if env.currentPeriod ~= nil then return tonumber(env.currentPeriod) end
        if env.getCurrentPeriod ~= nil then
            local ok, period = pcall(env.getCurrentPeriod, env)
            if ok then return tonumber(period) end
        end
    end
    return nil
end

function DerwenFieldPastures:getSeasonalCalendarState()
    local environment = g_currentMission ~= nil and g_currentMission.environment or nil
    if environment == nil then
        return 1, 0, 1
    end

    local period = tonumber(environment.currentPeriod)
    if period == nil and environment.getCurrentPeriod ~= nil then
        local ok, value = pcall(environment.getCurrentPeriod, environment)
        if ok then
            period = tonumber(value)
        end
    end
    local seasonPeriod = ((math.floor(period or 1) - 1) % 12) + 1
    -- GIANTS seasonal periods are March=1 through February=12. Convert that
    -- into a January=1 through December=12 index for the monthly forage tables.
    local calendarMonth = ((seasonPeriod + 1) % 12) + 1

    local missionInfo = g_currentMission ~= nil and g_currentMission.missionInfo or nil
    local daysPerPeriod = tonumber(environment.daysPerPeriod)
        or tonumber(environment.plannedDaysPerPeriod)
        or tonumber(missionInfo ~= nil and missionInfo.plannedDaysPerPeriod or nil)
        or tonumber(missionInfo ~= nil and missionInfo.daysPerPeriod or nil)
        or 1
    daysPerPeriod = math.max(1, math.floor(daysPerPeriod + 0.5))

    local dayInPeriod = tonumber(environment.currentDayInPeriod)
        or tonumber(environment.dayInPeriod)
    if dayInPeriod ~= nil then
        dayInPeriod = math.max(0, math.min(daysPerPeriod - 1, math.floor(dayInPeriod) - 1))
    else
        local currentDay = tonumber(environment.currentDay)
        if currentDay ~= nil and currentDay >= 1 and currentDay <= daysPerPeriod then
            dayInPeriod = math.floor(currentDay) - 1
        else
            local monotonicDay = tonumber(environment.currentMonotonicDay) or currentDay or 1
            dayInPeriod = (math.max(1, math.floor(monotonicDay)) - 1) % daysPerPeriod
        end
    end

    local dayProgress = math.max(0, math.min(0.999999, (tonumber(environment.dayTime) or 0) / self.MS_PER_GAME_DAY))
    local periodProgress = math.max(0, math.min(0.999999, (dayInPeriod + dayProgress) / daysPerPeriod))
    return calendarMonth, periodProgress, daysPerPeriod, seasonPeriod
end

function DerwenFieldPastures:getInterpolatedMonthlyAvailability(values, period, progress)
    if type(values) ~= "table" or #values < 12 then
        return 1
    end
    period = ((math.floor(tonumber(period) or 1) - 1) % 12) + 1
    progress = math.max(0, math.min(1, tonumber(progress) or 0))
    local nextPeriod = period == 12 and 1 or period + 1
    local currentValue = tonumber(values[period]) or 1
    local nextValue = tonumber(values[nextPeriod]) or currentValue
    return currentValue + ((nextValue - currentValue) * progress)
end

function DerwenFieldPastures:getSeasonalAvailability(session)
    local period, progress, daysPerPeriod, seasonPeriod = self:getSeasonalCalendarState()
    local grassFactor = self:getInterpolatedMonthlyAvailability(self.GRASS_MONTHLY_AVAILABILITY, period, progress)
    local bushFactor = self:getInterpolatedMonthlyAvailability(self.BUSH_BROWSE_MONTHLY_AVAILABILITY, period, progress)
    local treeFactor = self:getInterpolatedMonthlyAvailability(self.TREE_BROWSE_MONTHLY_AVAILABILITY, period, progress)

    local baseBrowse = math.max(0, tonumber(session ~= nil and session.baseBrowseFeedLitres or 0) or 0)
    local profile = session ~= nil and session.vegetationProfile or nil
    local bushBase = math.max(0, tonumber(profile ~= nil and profile.bushBrowseCapacityLitres or 0) or 0)
    local treeBase = math.max(0, tonumber(profile ~= nil and profile.treeBrowseCapacityLitres or 0) or 0)
    local identifiedBrowse = bushBase + treeBase
    local seasonalBrowse = 0
    if identifiedBrowse > 0 then
        seasonalBrowse = bushBase * bushFactor + treeBase * treeFactor
        if baseBrowse > 0 and math.abs(identifiedBrowse - baseBrowse) > 0.01 then
            seasonalBrowse = seasonalBrowse * (baseBrowse / identifiedBrowse)
        end
    else
        seasonalBrowse = baseBrowse * bushFactor
    end

    local browseFactor = baseBrowse > 0 and math.max(0, math.min(1, seasonalBrowse / baseBrowse)) or bushFactor
    return {
        period = period,
        seasonPeriod = seasonPeriod,
        progress = progress,
        daysPerPeriod = daysPerPeriod,
        grassFactor = grassFactor,
        bushFactor = bushFactor,
        treeFactor = treeFactor,
        browseFactor = browseFactor,
        seasonalBrowseBaseLitres = math.max(0, seasonalBrowse)
    }
end

function DerwenFieldPastures:applySeasonalAvailability(session, initialise)
    if session == nil then
        return
    end

    self:ensureSessionFoodPools(session)
    local seasonal = self:getSeasonalAvailability(session)
    local welfareFactor = math.max(0.10, math.min(1, tonumber(session.spwCapacityFactor) or 1))
    if session.spwCapacityApplied ~= true then
        welfareFactor = 1
    end

    local newGrassCapacity = math.max(0, (tonumber(session.baseGrassFeedLitres) or 0) * seasonal.grassFactor * welfareFactor)
    local newBrowseCapacity = math.max(0, seasonal.seasonalBrowseBaseLitres * welfareFactor)
    local oldGrassCapacity = math.max(0, tonumber(session.seasonalGrassCapacityLitres) or tonumber(session.grassFeedLitres) or newGrassCapacity)
    local oldBrowseCapacity = math.max(0, tonumber(session.seasonalBrowseCapacityLitres) or tonumber(session.browseFeedLitres) or newBrowseCapacity)
    local grassRemaining = math.max(0, tonumber(session.remainingGrassFeedLitres) or 0)
    local browseRemaining = math.max(0, tonumber(session.remainingBrowseFeedLitres) or 0)

    local firstApplication = initialise == true or session.seasonalAvailabilityInitialised ~= true
    if firstApplication then
        grassRemaining = math.max(0, newGrassCapacity - math.max(0, tonumber(session.totalConsumedGrassLitres) or 0))
        browseRemaining = math.max(0, newBrowseCapacity - math.max(0, tonumber(session.totalConsumedBrowseLitres) or 0))
    else
        local grassDelta = newGrassCapacity - oldGrassCapacity
        local browseDelta = newBrowseCapacity - oldBrowseCapacity
        if grassDelta > 0 then
            grassRemaining = math.min(newGrassCapacity, grassRemaining + grassDelta)
        else
            grassRemaining = math.min(grassRemaining, newGrassCapacity)
        end
        if browseDelta > 0 then
            browseRemaining = math.min(newBrowseCapacity, browseRemaining + browseDelta)
        else
            browseRemaining = math.min(browseRemaining, newBrowseCapacity)
        end
    end

    local previousPeriod = tonumber(session.seasonalPeriod)
    session.seasonalAvailabilityInitialised = true
    session.seasonalGrassCapacityLitres = newGrassCapacity
    session.seasonalBrowseCapacityLitres = newBrowseCapacity
    session.seasonalGrassFactor = seasonal.grassFactor
    session.seasonalBrowseFactor = seasonal.browseFactor
    session.seasonalBushFactor = seasonal.bushFactor
    session.seasonalTreeFactor = seasonal.treeFactor
    session.seasonalPeriod = seasonal.period
    session.seasonalSeasonPeriod = seasonal.seasonPeriod
    session.seasonalPeriodProgress = seasonal.progress
    session.seasonalDaysPerPeriod = seasonal.daysPerPeriod
    session.grassFeedLitres = newGrassCapacity
    session.browseFeedLitres = newBrowseCapacity
    session.remainingGrassFeedLitres = grassRemaining
    session.remainingBrowseFeedLitres = browseRemaining
    session.totalFeedLitres = newGrassCapacity + newBrowseCapacity
    session.remainingFeedLitres = grassRemaining + browseRemaining
    session.feedPercent = session.totalFeedLitres > 0 and (session.remainingFeedLitres / session.totalFeedLitres) * 100 or 0

    if previousPeriod ~= nil and previousPeriod ~= seasonal.period then
        local monthName = self.MONTH_NAMES[seasonal.period] or tostring(seasonal.period)
        dbg("Seasonal forage advanced to %s (season period %d, %d day(s)/month): grass=%.0f%% browse=%.0f%% field=%s", monthName, seasonal.seasonPeriod or 0,
            seasonal.daysPerPeriod, seasonal.grassFactor * 100, seasonal.browseFactor * 100, tostring(session.fieldId))
    end
end

local function getGrazingRuleForFruit(fruitName)
    fruitName = string.upper(tostring(fruitName or ""))
    return DerwenFieldPastures.ALLOWED_CROPS[fruitName]
end

local function getIsAlfalfaFruitName(fruitName)
    local name = string.upper(tostring(fruitName or ""))
    return name == "ALFALFA" or name == "LUCERNE" or name == "LUZERNE"
end

local function getIsPaddockForageFruitName(fruitName)
    local name = string.upper(tostring(fruitName or ""))
    return name == "GRASS" or name == "MEADOW" or getIsAlfalfaFruitName(name)
end

local function getFruitTypeDesc(fruitTypeIndex)
    if fruitTypeIndex == nil or g_fruitTypeManager == nil or g_fruitTypeManager.getFruitTypeByIndex == nil then
        return nil
    end

    local ok, fruitTypeDesc = pcall(g_fruitTypeManager.getFruitTypeByIndex, g_fruitTypeManager, fruitTypeIndex)
    if ok then
        return fruitTypeDesc
    end
    return nil
end

local function getGrowthStateName(fruitTypeIndex, growthState)
    local fruitTypeDesc = getFruitTypeDesc(fruitTypeIndex)
    local state = tonumber(growthState)
    if fruitTypeDesc ~= nil and state ~= nil and fruitTypeDesc.growthStateToName ~= nil then
        return fruitTypeDesc.growthStateToName[state] or tostring(state)
    end
    return tostring(growthState)
end

local function getIsCutFruitState(fruitTypeIndex, growthState)
    local fruitTypeDesc = getFruitTypeDesc(fruitTypeIndex)
    local state = tonumber(growthState)
    if fruitTypeDesc == nil or state == nil then
        return false
    end

    if fruitTypeDesc.getIsCut ~= nil then
        local ok, result = pcall(fruitTypeDesc.getIsCut, fruitTypeDesc, state)
        if ok then
            return result == true
        end
    end

    if fruitTypeDesc.cutStates ~= nil and fruitTypeDesc.cutStates[state] == true then
        return true
    end

    return tonumber(fruitTypeDesc.cutState) == state
end

local function getForageFeedMultiplier(fruitTypeIndex, growthState)
    local fruitTypeDesc = getFruitTypeDesc(fruitTypeIndex)
    local state = tonumber(growthState)
    if state == nil then
        return 0.25
    end

    if getIsCutFruitState(fruitTypeIndex, state) then
        return 0.15
    end

    if fruitTypeDesc ~= nil and fruitTypeDesc.getIsHarvestReady ~= nil then
        local ok, result = pcall(fruitTypeDesc.getIsHarvestReady, fruitTypeDesc, state)
        if ok and result == true then
            return 1.0
        end
    end

    local matureState = nil
    if fruitTypeDesc ~= nil then
        matureState = tonumber(fruitTypeDesc.minHarvestingGrowthState) or tonumber(fruitTypeDesc.maxHarvestingGrowthState)
    end
    matureState = math.max(1, matureState or 3)

    if state <= 0 then
        return 0.10
    end

    local ratio = math.max(0, math.min(1, state / matureState))
    return math.max(0.15, math.min(0.95, 0.10 + 0.85 * math.pow(ratio, 1.6)))
end

local function getGrazingCropFeedPerHa(fruitName, fruitTypeIndex, growthState)
    local rule = getGrazingRuleForFruit(fruitName)
    if rule == nil then
        return DerwenFieldPastures.BASE_FEED_L_PER_HA, 1
    end

    local multiplier = 1
    if rule.mode == "grass" or rule.mode == "forageLegume" then
        multiplier = getForageFeedMultiplier(fruitTypeIndex, growthState)
    end

    return math.max(0, (tonumber(rule.feedLitresPerHa) or DerwenFieldPastures.BASE_FEED_L_PER_HA) * multiplier), multiplier
end

local function validateGrazingWindow(fruitName, growthState, fruitTypeIndex)
    local rule = getGrazingRuleForFruit(fruitName)
    if rule == nil then
        return false, string.format("%s is not suitable for Freeform Pastures. This mod supports planted grass and alfalfa/lucerne fields.", tostring(fruitName or "This crop"))
    end

    if rule.mode == "grass" or rule.mode == "forageLegume" then
        return true, nil
    end

    return false, string.format("%s does not have a supported Freeform Pastures grazing rule.", tostring(rule.label or fruitName))
end

local function getCurrentGrazingWindowText(fruitName, growthState, fruitTypeIndex)
    local allowed, reason = validateGrazingWindow(fruitName, growthState, fruitTypeIndex)
    if allowed then
        return "valid", nil
    end
    return "not valid now", reason
end

local function getFieldAtPlayer()
    local x, y, z, source = getPlayerOrVehiclePosition()
    if x == nil then
        return nil, nil, nil, nil, source
    end

    local field = getFieldObjectAtWorldPosition(x, z)
    return field, x, y, z, source
end

local function getFieldIdAtPosition(x, z)
    return getFieldId(getFieldObjectAtWorldPosition(x, z))
end

local function getIsSameField(x, z, fieldId)
    if x == nil or z == nil or fieldId == nil or not isMapReadyForFieldQueries() then
        return false
    end

    local ok, id = pcall(getFieldIdAtPosition, x, z)
    return ok and id ~= nil and tonumber(id) == tonumber(fieldId)
end

local function isPaddockSession(session)
    return session ~= nil and (session.isPaddock == true or session.locationType == "paddock")
end

local function getSessionLocationText(session)
    if isPaddockSession(session) then
        return string.format("paddock %s", tostring(session.paddockId or math.abs(tonumber(session.fieldId) or 0)))
    end
    return string.format("field %s", tostring(session ~= nil and session.fieldId or "?"))
end

local function pointInSessionPolygon(x, z, polygon)
    if x == nil or z == nil or polygon == nil or #polygon < 3 then
        return false
    end

    local inside = false
    local j = #polygon
    for i = 1, #polygon do
        local xi = tonumber(polygon[i].x)
        local zi = tonumber(polygon[i].z)
        local xj = tonumber(polygon[j].x)
        local zj = tonumber(polygon[j].z)
        if xi ~= nil and zi ~= nil and xj ~= nil and zj ~= nil then
            local crosses = ((zi > z) ~= (zj > z))
            if crosses then
                local denom = zj - zi
                if math.abs(denom) < 0.000001 then
                    denom = denom < 0 and -0.000001 or 0.000001
                end
                local boundaryX = (xj - xi) * (z - zi) / denom + xi
                if x < boundaryX then
                    inside = not inside
                end
            end
        end
        j = i
    end
    return inside
end

local function getSessionPolygonBounds(session)
    if session == nil or session.polygon == nil or #session.polygon < 3 then
        return nil
    end
    if session.polygonBounds ~= nil then
        return session.polygonBounds
    end

    local minX, maxX = math.huge, -math.huge
    local minZ, maxZ = math.huge, -math.huge
    for _, point in ipairs(session.polygon) do
        if point.x ~= nil and point.z ~= nil then
            minX = math.min(minX, point.x)
            maxX = math.max(maxX, point.x)
            minZ = math.min(minZ, point.z)
            maxZ = math.max(maxZ, point.z)
        end
    end
    if minX == math.huge then
        return nil
    end
    session.polygonBounds = { minX = minX, maxX = maxX, minZ = minZ, maxZ = maxZ }
    return session.polygonBounds
end

local function getIsPointInSession(session, x, z)
    if isPaddockSession(session) then
        return pointInSessionPolygon(x, z, session.polygon)
    end
    return getIsSameField(x, z, session ~= nil and session.fieldId or nil)
end


-- Active ring feeders are deliberately maintained as a separate supplemental
-- food pool.  They contribute to nutrition but do not change the pasture's
-- natural grass/browse capacities used by Pasture Welfare.
function DerwenFieldPastures:getFeedRingSessionKey(session)
    return session ~= nil and (tonumber(session.fieldId) or tonumber(session.paddockId)) or nil
end

function DerwenFieldPastures:feedRingFarmMatches(session, farmId)
    local requestedFarmId = tonumber(farmId) or 0
    local sessionFarmId = tonumber(session ~= nil and session.farmId or 0) or 0
    if requestedFarmId <= 0 then
        return true
    end
    return sessionFarmId == requestedFarmId
end

function DerwenFieldPastures:getFeedRingSessionAtPosition(x, z, farmId)
    x = tonumber(x)
    z = tonumber(z)
    if x == nil or z == nil then
        return nil
    end

    local bestSession = nil
    local bestScore = math.huge
    for _, session in pairs(self.sessions or {}) do
        if session ~= nil and (tonumber(session.sheepCount) or 0) > 0 and self:feedRingFarmMatches(session, farmId) and getIsPointInSession(session, x, z) then
            -- Prefer an explicitly fenced paddock when a field and paddock overlap;
            -- otherwise prefer the smaller active grazing area.
            local score = math.max(0.001, tonumber(session.areaHa) or 99999)
            if isPaddockSession(session) then
                score = score - 100000
            end
            if bestSession == nil or score < bestScore then
                bestSession = session
                bestScore = score
            end
        end
    end
    return bestSession
end

function DerwenFieldPastures:isFeedRingLinkValid(ring, pastureKey, x, z, farmId)
    local key = tonumber(pastureKey)
    local session = key ~= nil and (self.sessions or {})[key] or nil
    if session == nil or (tonumber(session.sheepCount) or 0) <= 0 or not self:feedRingFarmMatches(session, farmId) then
        return false
    end
    return getIsPointInSession(session, tonumber(x), tonumber(z))
end

-- The native animal navmesh is baked when the temporary visual husbandry is
-- created. The feed ring deliberately leaves the navmesh open so native FOOD
-- places remain usable. The water trough may carry a dedicated
-- ANIMAL_NAV_MESH_BLOCKING shape, so trough registration/movement can require
-- a new bake before native animals route around that physical obstacle. Requests are client-side
-- visual/navigation work and are debounced in update() so several related
-- registration changes result in a single rebuild.

function DerwenFieldPastures:requestNativeAnimalNavMeshRefresh(pastureKey, reason)
    if g_client == nil then
        return false
    end

    local key = tonumber(pastureKey)
    local session = key ~= nil and (self.sessions or {})[key] or nil
    if session == nil or session.storedClusters == nil or #session.storedClusters == 0 then
        return false
    end

    session.nativeNavMeshRefreshPending = true
    session.nativeNavMeshRefreshTimer = 0
    session.nativeNavMeshRefreshReason = tostring(reason or "pasture obstacle change")
    return true
end

function DerwenFieldPastures:registerFeedRing(ring, pastureKey)
    local key = tonumber(pastureKey)
    if ring == nil or key == nil or (self.sessions or {})[key] == nil then
        return false
    end

    self.feedRingsBySessionKey = self.feedRingsBySessionKey or {}
    local bucket = self.feedRingsBySessionKey[key]
    if bucket == nil then
        bucket = setmetatable({}, { __mode = "k" })
        self.feedRingsBySessionKey[key] = bucket
    end
    bucket[ring] = true
    return true
end

function DerwenFieldPastures:unregisterFeedRing(ring, pastureKey)
    if ring == nil then
        return
    end
    self.feedRingsBySessionKey = self.feedRingsBySessionKey or {}

    local key = tonumber(pastureKey)
    if key ~= nil then
        local bucket = self.feedRingsBySessionKey[key]
        if bucket ~= nil then
            local wasRegistered = bucket[ring] == true
            bucket[ring] = nil
            if next(bucket) == nil then
                self.feedRingsBySessionKey[key] = nil
            end
            if wasRegistered then
                self:setNativeEquipmentFeedingPlacesUnavailable(key, ring, "food")
                            end
        end
        return
    end

    for sessionKey, bucket in pairs(self.feedRingsBySessionKey) do
        local wasRegistered = bucket[ring] == true
        bucket[ring] = nil
        if next(bucket) == nil then
            self.feedRingsBySessionKey[sessionKey] = nil
        end
        if wasRegistered then
            self:setNativeEquipmentFeedingPlacesUnavailable(sessionKey, ring, "food")
                    end
    end
end

function DerwenFieldPastures:getFeedRingFoodSnapshot(session)
    local snapshot = { currentLitres = 0, capacityLitres = 0, ringCount = 0 }
    local key = self:getFeedRingSessionKey(session)
    local bucket = key ~= nil and (self.feedRingsBySessionKey or {})[key] or nil
    if bucket == nil then
        return snapshot
    end

    for ring in pairs(bucket) do
        local valid = ring ~= nil
            and ring.getFreeformFeedRingIsActive ~= nil
            and ring:getFreeformFeedRingIsActive()
            and ring.spec_freeformFeedRing ~= nil
            and tonumber(ring.spec_freeformFeedRing.pastureKey) == tonumber(key)
        if valid then
            snapshot.ringCount = snapshot.ringCount + 1
            if ring.getFreeformFoodAvailable ~= nil then
                snapshot.currentLitres = snapshot.currentLitres + math.max(0, tonumber(ring:getFreeformFoodAvailable()) or 0)
            end
            if ring.getFreeformFoodCapacity ~= nil then
                snapshot.capacityLitres = snapshot.capacityLitres + math.max(0, tonumber(ring:getFreeformFoodCapacity()) or 0)
            end
        else
            bucket[ring] = nil
        end
    end

    if next(bucket) == nil then
        self.feedRingsBySessionKey[key] = nil
    end
    return snapshot
end

function DerwenFieldPastures:consumeFeedRingFood(session, requestedLitres)
    if g_server == nil then
        return 0
    end

    local requested = math.max(0, tonumber(requestedLitres) or 0)
    if requested <= 0 then
        return 0
    end

    local key = self:getFeedRingSessionKey(session)
    local bucket = key ~= nil and (self.feedRingsBySessionKey or {})[key] or nil
    if bucket == nil then
        return 0
    end

    -- Treat every active ring in the pasture as one physical resource pool, but
    -- distribute each consumption tick across the individual containers in
    -- proportion to the amount currently stored in each one. This avoids the
    -- previous first-match behaviour where one ring drained completely before
    -- the next was touched, while preserving each ring's real FillUnit state.
    local rings = {}
    local totalAvailable = 0
    for ring in pairs(bucket) do
        local valid = ring ~= nil
            and ring.getFreeformFeedRingIsActive ~= nil
            and ring:getFreeformFeedRingIsActive()
            and ring.getFreeformFoodAvailable ~= nil
            and ring.consumeFreeformFood ~= nil
            and ring.spec_freeformFeedRing ~= nil
            and tonumber(ring.spec_freeformFeedRing.pastureKey) == tonumber(key)
        if valid then
            local available = math.max(0, tonumber(ring:getFreeformFoodAvailable()) or 0)
            if available > 0 then
                rings[#rings + 1] = { resource = ring, available = available }
                totalAvailable = totalAvailable + available
            end
        else
            bucket[ring] = nil
        end
    end

    if next(bucket) == nil then
        self.feedRingsBySessionKey[key] = nil
    end
    if totalAvailable <= 0 or #rings == 0 then
        return 0
    end

    local target = math.min(requested, totalAvailable)
    local consumed = 0
    for index, entry in ipairs(rings) do
        local share
        if index == #rings then
            -- Give the final ring the tiny floating-point remainder so the
            -- distributed shares sum exactly to the requested pool draw.
            share = math.max(0, target - consumed)
        else
            share = target * (entry.available / totalAvailable)
        end
        share = math.min(share, entry.available)
        if share > 0 then
            local amount = math.max(0, tonumber(entry.resource:consumeFreeformFood(share)) or 0)
            consumed = consumed + math.min(amount, share)
        end
    end

    return consumed
end


-- Active water troughs are a separate physical resource pool. They do not
-- modify natural forage or Sheep Pasture Welfare state; they simply expose
-- stored WATER to the grazing-session consumption loop.
function DerwenFieldPastures:getWaterTroughSessionAtPosition(x, z, farmId)
    return self:getFeedRingSessionAtPosition(x, z, farmId)
end

function DerwenFieldPastures:isWaterTroughLinkValid(trough, pastureKey, x, z, farmId)
    return self:isFeedRingLinkValid(trough, pastureKey, x, z, farmId)
end

function DerwenFieldPastures:registerWaterTrough(trough, pastureKey)
    local key = tonumber(pastureKey)
    if trough == nil or key == nil or (self.sessions or {})[key] == nil then
        return false
    end
    self.waterTroughsBySessionKey = self.waterTroughsBySessionKey or {}
    local bucket = self.waterTroughsBySessionKey[key]
    if bucket == nil then
        bucket = setmetatable({}, { __mode = "k" })
        self.waterTroughsBySessionKey[key] = bucket
    end
    bucket[trough] = true
    self:requestNativeAnimalNavMeshRefresh(key, "water trough registered")
    return true
end

function DerwenFieldPastures:unregisterWaterTrough(trough, pastureKey)
    if trough == nil then return end
    self.waterTroughsBySessionKey = self.waterTroughsBySessionKey or {}
    local key = tonumber(pastureKey)
    if key ~= nil then
        local bucket = self.waterTroughsBySessionKey[key]
        if bucket ~= nil then
            local wasRegistered = bucket[trough] == true
            bucket[trough] = nil
            if next(bucket) == nil then self.waterTroughsBySessionKey[key] = nil end
            if wasRegistered then
                self:requestNativeAnimalNavMeshRefresh(key, "water trough unregistered or moved")
            end
        end
        return
    end
    for sessionKey, bucket in pairs(self.waterTroughsBySessionKey) do
        local wasRegistered = bucket[trough] == true
        bucket[trough] = nil
        if next(bucket) == nil then self.waterTroughsBySessionKey[sessionKey] = nil end
        if wasRegistered then
            self:requestNativeAnimalNavMeshRefresh(sessionKey, "water trough unregistered or moved")
        end
    end
end

function DerwenFieldPastures:getWaterTroughSnapshot(session)
    local snapshot = { currentLitres = 0, capacityLitres = 0, troughCount = 0 }
    local key = self:getFeedRingSessionKey(session)
    local bucket = key ~= nil and (self.waterTroughsBySessionKey or {})[key] or nil
    if bucket == nil then return snapshot end

    for trough in pairs(bucket) do
        local valid = trough ~= nil
            and trough.getFreeformWaterTroughIsActive ~= nil
            and trough:getFreeformWaterTroughIsActive()
            and trough.spec_freeformWaterTrough ~= nil
            and tonumber(trough.spec_freeformWaterTrough.pastureKey) == tonumber(key)
        if valid then
            snapshot.troughCount = snapshot.troughCount + 1
            if trough.getFreeformWaterAvailable ~= nil then
                snapshot.currentLitres = snapshot.currentLitres + math.max(0, tonumber(trough:getFreeformWaterAvailable()) or 0)
            end
            if trough.getFreeformWaterCapacity ~= nil then
                snapshot.capacityLitres = snapshot.capacityLitres + math.max(0, tonumber(trough:getFreeformWaterCapacity()) or 0)
            end
        else
            bucket[trough] = nil
        end
    end
    if next(bucket) == nil then self.waterTroughsBySessionKey[key] = nil end
    return snapshot
end

function DerwenFieldPastures:consumeWaterTroughWater(session, requestedLitres)
    if g_server == nil then return 0 end
    local requested = math.max(0, tonumber(requestedLitres) or 0)
    if requested <= 0 then return 0 end
    local key = self:getFeedRingSessionKey(session)
    local bucket = key ~= nil and (self.waterTroughsBySessionKey or {})[key] or nil
    if bucket == nil then return 0 end

    -- As with feed rings, every active trough contributes to one pasture-wide
    -- pool while retaining its own FillUnit. Draw proportionally from each
    -- trough's current water level so distributed troughs visibly drain
    -- together instead of one being exhausted before another is used.
    local troughs = {}
    local totalAvailable = 0
    for trough in pairs(bucket) do
        local valid = trough ~= nil
            and trough.getFreeformWaterTroughIsActive ~= nil
            and trough:getFreeformWaterTroughIsActive()
            and trough.getFreeformWaterAvailable ~= nil
            and trough.consumeFreeformWater ~= nil
            and trough.spec_freeformWaterTrough ~= nil
            and tonumber(trough.spec_freeformWaterTrough.pastureKey) == tonumber(key)
        if valid then
            local available = math.max(0, tonumber(trough:getFreeformWaterAvailable()) or 0)
            if available > 0 then
                troughs[#troughs + 1] = { resource = trough, available = available }
                totalAvailable = totalAvailable + available
            end
        else
            bucket[trough] = nil
        end
    end

    if next(bucket) == nil then self.waterTroughsBySessionKey[key] = nil end
    if totalAvailable <= 0 or #troughs == 0 then return 0 end

    local target = math.min(requested, totalAvailable)
    local consumed = 0
    for index, entry in ipairs(troughs) do
        local share
        if index == #troughs then
            share = math.max(0, target - consumed)
        else
            share = target * (entry.available / totalAvailable)
        end
        share = math.min(share, entry.available)
        if share > 0 then
            local amount = math.max(0, tonumber(entry.resource:consumeFreeformWater(share)) or 0)
            consumed = consumed + math.min(amount, share)
        end
    end

    return consumed
end


function DerwenFieldPastures:setNativeEquipmentFeedingPlacesUnavailable(pastureKey, equipment, kind)
    if g_client == nil or updateFeedingPlace == nil or equipment == nil then
        return false
    end
    local key = tonumber(pastureKey)
    local session = key ~= nil and (self.sessions or {})[key] or nil
    if session == nil or session.nativeVisualHusbandries == nil then
        return false
    end

    local changed = false
    for _, record in ipairs(session.nativeVisualHusbandries) do
        local maps = record.freeformFeedingPlaces
        local places = maps ~= nil and maps[kind] ~= nil and maps[kind][equipment] or nil
        if places ~= nil and record.husbandryId ~= nil then
            for _, place in ipairs(places) do
                if place.placeIndex ~= nil then
                    pcall(updateFeedingPlace, record.husbandryId, place.placeIndex, 0)
                    changed = true
                end
            end
        end
    end
    return changed
end

function DerwenFieldPastures:updateNativeEquipmentFeedingPlaces(pastureKey, equipment, kind, reason)
    if g_client == nil or equipment == nil or addFeedingPlace == nil or updateFeedingPlace == nil then
        return false
    end

    local key = tonumber(pastureKey)
    local session = key ~= nil and (self.sessions or {})[key] or nil
    if session == nil or session.nativeVisualHusbandries == nil or not session.usingNativeVisuals then
        return false
    end

    local nodes = nil
    local feedingType = nil
    local level = 0

    if kind == "food" then
        if equipment.getFreeformFeedPlaceNodes ~= nil then
            nodes = equipment:getFreeformFeedPlaceNodes()
        end
        if AnimalHusbandryFeedingType ~= nil then
            feedingType = AnimalHusbandryFeedingType.FOOD
        end
        if equipment.getFreeformFeedRingIsActive ~= nil and equipment:getFreeformFeedRingIsActive() and equipment.getFreeformFoodAvailable ~= nil then
            level = math.max(0, tonumber(equipment:getFreeformFoodAvailable()) or 0)
        end
    elseif kind == "water" then
        if equipment.getFreeformWaterPlaceNodes ~= nil then
            nodes = equipment:getFreeformWaterPlaceNodes()
        end
        if AnimalHusbandryFeedingType ~= nil then
            feedingType = AnimalHusbandryFeedingType.WATER
        end
        if equipment.getFreeformWaterTroughIsActive ~= nil and equipment:getFreeformWaterTroughIsActive() and equipment.getFreeformWaterAvailable ~= nil then
            level = math.max(0, tonumber(equipment:getFreeformWaterAvailable()) or 0)
        end
    end

    if nodes == nil or #nodes == 0 or feedingType == nil then
        return false
    end

    local anyRegistered = false
    for _, record in ipairs(session.nativeVisualHusbandries) do
        if record.husbandryId ~= nil and record.husbandryId ~= 0 then
            record.freeformFeedingPlaces = record.freeformFeedingPlaces or {
                food = setmetatable({}, {__mode = "k"}),
                water = setmetatable({}, {__mode = "k"})
            }
            record.freeformFeedingPlaces[kind] = record.freeformFeedingPlaces[kind] or setmetatable({}, {__mode = "k"})
            local places = record.freeformFeedingPlaces[kind][equipment]

            if places == nil then
                places = {}
                record.freeformFeedingPlaces[kind][equipment] = places

                for sourceIndex, node in ipairs(nodes) do
                    local ok, placeIndex, isAccessible = pcall(addFeedingPlace, record.husbandryId, node, 0, feedingType)
                    local accessible = ok and isAccessible == true and placeIndex ~= nil

                    logInfo(
                        "Native %s place %02d for %s type=%s accessible=%s placeIndex=%s reason=%s",
                        string.upper(tostring(kind)),
                        sourceIndex,
                        getSessionLocationText(session),
                        tostring(record.animalTypeName or "unknown"),
                        tostring(accessible),
                        tostring(placeIndex),
                        tostring(reason or "registration")
                    )

                    if accessible then
                        table.insert(places, {
                            sourceIndex = sourceIndex,
                            node = node,
                            placeIndex = placeIndex
                        })
                        anyRegistered = true
                    end
                end
            elseif #places > 0 then
                anyRegistered = true
            end

            for _, place in ipairs(places) do
                if place.placeIndex ~= nil then
                    pcall(updateFeedingPlace, record.husbandryId, place.placeIndex, level)
                end
            end
        end
    end

    return anyRegistered
end

function DerwenFieldPastures:updateNativeFeedingPlacesForSession(session, reason)
    if g_client == nil or session == nil then
        return false
    end

    local key = self:getFeedRingSessionKey(session)
    if key == nil then
        return false
    end

    local updated = false
    local feedBucket = (self.feedRingsBySessionKey or {})[key]
    if feedBucket ~= nil then
        for ring in pairs(feedBucket) do
            if ring ~= nil and ring.getFreeformFeedRingIsActive ~= nil and ring:getFreeformFeedRingIsActive() then
                updated = self:updateNativeEquipmentFeedingPlaces(key, ring, "food", reason) or updated
            end
        end
    end


    return updated
end


local function getSessionSearchRadius(session)
    local savedRadius = toNumber(session ~= nil and session.searchRadius or nil, DerwenFieldPastures.SEARCH_RADIUS)
    local areaHa = toNumber(session ~= nil and session.areaHa or nil, 1)
    local areaRadius = math.sqrt(math.max(0.1, areaHa) * 10000) * 0.70
    return math.max(savedRadius, math.max(35, math.min(160, areaRadius)))
end

local function getRandomPointInSession(session)
    if session == nil or not isMapReadyForFieldQueries() then return nil, nil end

    local originX = toNumber(session.originX, nil)
    local originZ = toNumber(session.originZ, nil)
    if originX == nil or originZ == nil then
        return nil, nil
    end

    if isPaddockSession(session) then
        local bounds = getSessionPolygonBounds(session)
        if bounds == nil then
            return nil, nil
        end

        for _ = 1, DerwenFieldPastures.SEARCH_ATTEMPTS * 3 do
            local x = bounds.minX + math.random() * math.max(0.01, bounds.maxX - bounds.minX)
            local z = bounds.minZ + math.random() * math.max(0.01, bounds.maxZ - bounds.minZ)
            if pointInSessionPolygon(x, z, session.polygon) then
                return x, z
            end
        end

        if pointInSessionPolygon(originX, originZ, session.polygon) then
            return originX, originZ
        end
        return nil, nil
    end

    local fieldId = toNumber(session.fieldId, nil)
    if fieldId == nil then
        return nil, nil
    end

    local maxRadius = getSessionSearchRadius(session)
    for _ = 1, DerwenFieldPastures.SEARCH_ATTEMPTS do
        local angle = math.random() * math.pi * 2
        local radius = math.sqrt(math.random()) * maxRadius
        local x = originX + math.sin(angle) * radius
        local z = originZ + math.cos(angle) * radius

        if getIsSameField(x, z, fieldId) then
            return x, z
        end
    end

    local fallbackRadii = { maxRadius * 0.65, maxRadius * 0.4, DerwenFieldPastures.SEARCH_RADIUS }
    for _, fallbackRadius in ipairs(fallbackRadii) do
        for _ = 1, DerwenFieldPastures.SEARCH_ATTEMPTS do
            local angle = math.random() * math.pi * 2
            local radius = math.sqrt(math.random()) * fallbackRadius
            local x = originX + math.sin(angle) * radius
            local z = originZ + math.cos(angle) * radius

            if getIsSameField(x, z, fieldId) then
                return x, z
            end
        end
    end

    if getIsSameField(originX, originZ, fieldId) then
        return originX, originZ
    end

    return nil, nil
end

local function damageCropAt(x, z, halfSize)
    if not isMapReadyForFieldQueries() then
        return false, "map not ready"
    end

    if FSDensityMapUtil == nil or FSDensityMapUtil.updateWheelDestructionArea == nil then
        return false, "updateWheelDestructionArea missing"
    end

    halfSize = halfSize or DerwenFieldPastures.DAMAGE_HALF_SIZE
    local ok, err = pcall(FSDensityMapUtil.updateWheelDestructionArea,
        x - halfSize, z - halfSize,
        x + halfSize, z - halfSize,
        x - halfSize, z + halfSize
    )

    if not ok then
        return false, tostring(err)
    end

    return true, nil
end


local function applyWeedingAt(x, z, halfSize)
    halfSize = halfSize or DerwenFieldPastures.WEEDING_HALF_SIZE
    local args = { x - halfSize, z - halfSize, x + halfSize, z - halfSize, x - halfSize, z + halfSize }

    if FSDensityMapUtil ~= nil and FSDensityMapUtil.updateWeederArea ~= nil then
        local weederArgs = { unpack(args) }
        table.insert(weederArgs, false)
        local ok, changedArea = pcall(FSDensityMapUtil.updateWeederArea, unpack(weederArgs))
        if ok and (tonumber(changedArea) or 0) > 0 then
            return true, tonumber(changedArea) or 0
        end
    end

    local function getWeedState(px, pz)
        if g_currentMission == nil or g_currentMission.weedSystem == nil or getDensityAtWorldPos == nil then
            return 0
        end

        local weedMapId, weedFirstChannel, weedNumChannels = g_currentMission.weedSystem:getDensityMapData()
        if weedMapId == nil or weedFirstChannel == nil or weedNumChannels == nil then
            return 0
        end

        local y = 0
        if getTerrainHeightAtWorldPos ~= nil and g_terrainNode ~= nil then
            y = getTerrainHeightAtWorldPos(g_terrainNode, px, 0, pz)
        end

        local densityBits = getDensityAtWorldPos(weedMapId, px, y, pz)
        if densityBits == nil then
            return 0
        end

        if bit32 ~= nil and bit32.band ~= nil and bit32.rshift ~= nil then
            return bit32.band(bit32.rshift(densityBits, weedFirstChannel), 2 ^ weedNumChannels - 1)
        end

        return math.floor(densityBits / (2 ^ weedFirstChannel)) % (2 ^ weedNumChannels)
    end

    local offsets = {
        { 0, 0 },
        { -halfSize * 0.6, -halfSize * 0.6 },
        { halfSize * 0.6, -halfSize * 0.6 },
        { -halfSize * 0.6, halfSize * 0.6 },
        { halfSize * 0.6, halfSize * 0.6 }
    }

    local hasWeeds = false
    for _, offset in ipairs(offsets) do
        if getWeedState(x + offset[1], z + offset[2]) > 0 then
            hasWeeds = true
            break
        end
    end

    if hasWeeds and FSDensityMapUtil ~= nil and FSDensityMapUtil.removeWeedArea ~= nil then
        local ok = pcall(FSDensityMapUtil.removeWeedArea, unpack(args))
        if ok then
            return true, 1
        end
    end

    return false, 0
end

local function applyFertilizerAt(x, z, halfSize)
    halfSize = halfSize or DerwenFieldPastures.FERTILITY_APPLICATION_HALF_SIZE

    if g_currentMission == nil or g_currentMission.fieldGroundSystem == nil or g_terrainNode == nil then
        return false, 0, 0
    end

    local fieldGroundSystem = g_currentMission.fieldGroundSystem
    local sprayLevelMapId, sprayLevelFirstChannel, sprayLevelNumChannels = fieldGroundSystem:getDensityMapData(FieldDensityMap.SPRAY_LEVEL)
    local sprayTypeMapId, sprayTypeFirstChannel, sprayTypeNumChannels = fieldGroundSystem:getDensityMapData(FieldDensityMap.SPRAY_TYPE)
    local groundTypeMapId, groundTypeFirstChannel, groundTypeNumChannels = fieldGroundSystem:getDensityMapData(FieldDensityMap.GROUND_TYPE)

    if sprayLevelMapId == nil or sprayTypeMapId == nil or groundTypeMapId == nil then
        return false, 0, 0
    end

    local sprayLevelMax = fieldGroundSystem:getMaxValue(FieldDensityMap.SPRAY_LEVEL) or 1
    local fertilizerSprayType = nil
    if FieldSprayType ~= nil and FieldSprayType.getValueByType ~= nil and FieldSprayType.FERTILIZER ~= nil then
        fertilizerSprayType = FieldSprayType.getValueByType(FieldSprayType.FERTILIZER)
    end

    if fertilizerSprayType == nil then
        fertilizerSprayType = 1
    end

    local sprayLevelModifier = DensityMapModifier.new(sprayLevelMapId, sprayLevelFirstChannel, sprayLevelNumChannels, g_terrainNode)
    local sprayTypeModifier = DensityMapModifier.new(sprayTypeMapId, sprayTypeFirstChannel, sprayTypeNumChannels, g_terrainNode)
    local fieldFilter = DensityMapFilter.new(groundTypeMapId, groundTypeFirstChannel, groundTypeNumChannels)
    local sprayLevelFilter = DensityMapFilter.new(sprayLevelMapId, sprayLevelFirstChannel, sprayLevelNumChannels)

    fieldFilter:setValueCompareParams(DensityValueCompareType.GREATER, 0)
    sprayLevelFilter:setValueCompareParams(DensityValueCompareType.BETWEEN, 0, math.max(0, sprayLevelMax - 1))

    local x1, z1 = x - halfSize, z - halfSize
    local x2, z2 = x + halfSize, z - halfSize
    local x3, z3 = x - halfSize, z + halfSize

    sprayLevelModifier:setParallelogramWorldCoords(x1, z1, x2, z2, x3, z3, DensityCoordType.POINT_POINT_POINT)
    sprayTypeModifier:setParallelogramWorldCoords(x1, z1, x2, z2, x3, z3, DensityCoordType.POINT_POINT_POINT)

    local ok, r1, r2, r3, r4 = pcall(function()
        sprayTypeModifier:executeSet(fertilizerSprayType, sprayLevelFilter, fieldFilter)
        local a, b, c, d = sprayLevelModifier:executeAddWithStats(1, sprayLevelFilter, fieldFilter)
        return a, b, c, d
    end)

    if not ok then
        dbg("Fertiliser density update failed at %.1f %.1f: %s", x or 0, z or 0, tostring(r1))
        return false, 0, 0
    end

    local changed = tonumber(r3) or tonumber(r2) or 0
    local total = tonumber(r4) or 0
    dbg("Fertiliser direct density update at %.1f %.1f changed=%s total=%s", x or 0, z or 0, tostring(changed), tostring(total))
    return changed > 0, changed, total
end

local getVisualSheepPositionForDamage

local function applyGrazingFertilityBenefit(session)
    if session == nil then
        return false
    end

    local sheepCount = math.max(1, math.floor(toNumber(session.sheepCount, 1)))
    local benefitMultiplier = getBenefitMultiplier()
    local maxAttempts = math.max(1, math.floor(DerwenFieldPastures.FERTILITY_APPLICATION_POINTS * benefitMultiplier))
    local attempts = math.max(1, math.min(maxAttempts, math.ceil(sheepCount * 0.4 * benefitMultiplier)))

    local densityPatches = 0
    local changedPixels = 0
    local totalPixels = 0

    for i = 1, attempts do
        local x, z = getVisualSheepPositionForDamage(session, i)
        if i > sheepCount then
            local randomX, randomZ = getRandomPointInSession(session)
            if randomX ~= nil and randomZ ~= nil then
                x, z = randomX, randomZ
            end
        end

        if x ~= nil and z ~= nil then
            local ok, changed, total = applyFertilizerAt(x, z, DerwenFieldPastures.FERTILITY_APPLICATION_HALF_SIZE)
            if ok then
                densityPatches = densityPatches + 1
                changedPixels = changedPixels + (tonumber(changed) or 0)
                totalPixels = totalPixels + (tonumber(total) or 0)
            end
        end
    end

    session.fertilityPatches = (session.fertilityPatches or 0) + densityPatches
    session.fertilityAttempts = (session.fertilityAttempts or 0) + attempts
    session.fertilityChangedPixels = (session.fertilityChangedPixels or 0) + changedPixels
    session.fertilityTotalPixels = (session.fertilityTotalPixels or 0) + totalPixels

    if densityPatches > 0 and changedPixels > 0 then
        session.fertilityAttempted = true
        session.fertilityApplied = true
        logInfo("Sheep grazing has added field fertility on field %s. densityPatches=%d/%d changedPixels=%d benefit=%s totals: fertPatches=%d.",
            tostring(session.fieldId), densityPatches, attempts, changedPixels, getBenefitSettingText(), session.fertilityPatches or 0)
        if session.fertilityMessageShown ~= true then
            session.fertilityMessageShown = true
            showInfoMessage(string.format("Freeform Pastures: sheep grazing has improved field fertility on field %s.", tostring(session.fieldId)))
        end
        return true
    end

    session.fertilityAttempted = false
    dbg("Sheep grazing reached a fertility interval on field %s, but no field fertility could be applied yet. Field Pastures will retry after more grazing activity.", tostring(session.fieldId))
    return false
end

local function getTerrainYAtWorldPosition(x, z, fallbackY)
    if g_currentMission ~= nil and g_currentMission.terrainRootNode ~= nil and getTerrainHeightAtWorldPos ~= nil then
        local ok, y = pcall(getTerrainHeightAtWorldPos, g_currentMission.terrainRootNode, x, 0, z)
        if ok and y ~= nil then
            return y
        end
    end

    return fallbackY or 0
end

local function getYawFromDirection(dx, dz)
    if math.atan2 ~= nil then
        return math.atan2(dx, dz)
    end

    if dz == nil or math.abs(dz) < 0.0001 then
        if dx ~= nil and dx < 0 then
            return -math.pi * 0.5
        end
        return math.pi * 0.5
    end

    local yaw = math.atan(dx / dz)
    if dz < 0 then
        yaw = yaw + math.pi
    end
    return yaw
end

local function getSheepAnimalTypeFromSystem()
    local animalSystem = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    if animalSystem == nil then
        return nil
    end

    if AnimalType ~= nil and AnimalType.SHEEP ~= nil and animalSystem.getTypeByIndex ~= nil then
        local ok, animalType = pcall(animalSystem.getTypeByIndex, animalSystem, AnimalType.SHEEP)
        if ok and animalType ~= nil and animalType.configFilename ~= nil then
            return animalType
        end
    end

    if animalSystem.types ~= nil then
        for _, animalType in pairs(animalSystem.types) do
            local text = string.upper(tostring(animalType.name or animalType.groupTitle or animalType.title or ""))
            if string.find(text, "SHEEP") ~= nil and animalType.configFilename ~= nil then
                return animalType
            end
        end
    end

    return nil
end

local function getAnimalTypeFromCluster(cluster)
    local animalSystem = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    if animalSystem == nil or cluster == nil or cluster.subTypeIndex == nil then
        return getSheepAnimalTypeFromSystem()
    end

    if animalSystem.getSubTypeByIndex ~= nil then
        local okSubType, subType = pcall(animalSystem.getSubTypeByIndex, animalSystem, cluster.subTypeIndex)
        if okSubType and subType ~= nil and subType.typeIndex ~= nil and animalSystem.types ~= nil then
            local animalType = animalSystem.types[subType.typeIndex]
            if animalType ~= nil and animalType.configFilename ~= nil then
                return animalType
            end
        end
    end

    if animalSystem.getTypeIndexBySubTypeIndex ~= nil and animalSystem.getTypeByIndex ~= nil then
        local okIndex, animalTypeIndex = pcall(animalSystem.getTypeIndexBySubTypeIndex, animalSystem, cluster.subTypeIndex)
        if okIndex and animalTypeIndex ~= nil then
            local okType, animalType = pcall(animalSystem.getTypeByIndex, animalSystem, animalTypeIndex)
            if okType and animalType ~= nil and animalType.configFilename ~= nil then
                return animalType
            end
        end
    end

    return getSheepAnimalTypeFromSystem()
end



local function getAnimalTypeIndexFromCluster(cluster, fallbackAnimalType)
    local animalSystem = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    if animalSystem == nil then
        return fallbackAnimalType ~= nil and fallbackAnimalType.index or nil
    end

    local subTypeIndex = nil
    if cluster ~= nil then
        subTypeIndex = cluster.subTypeIndex
        if subTypeIndex == nil and type(cluster.getSubTypeIndex) == "function" then
            local ok, result = pcall(cluster.getSubTypeIndex, cluster)
            if ok then
                subTypeIndex = result
            end
        end
    end

    if subTypeIndex ~= nil and animalSystem.getSubTypeByIndex ~= nil then
        local ok, subType = pcall(animalSystem.getSubTypeByIndex, animalSystem, subTypeIndex)
        if ok and subType ~= nil and subType.typeIndex ~= nil then
            return subType.typeIndex
        end
    end

    if subTypeIndex ~= nil and animalSystem.getTypeIndexBySubTypeIndex ~= nil then
        local ok, typeIndex = pcall(animalSystem.getTypeIndexBySubTypeIndex, animalSystem, subTypeIndex)
        if ok and typeIndex ~= nil then
            return typeIndex
        end
    end

    if fallbackAnimalType ~= nil then
        if fallbackAnimalType.index ~= nil then
            return fallbackAnimalType.index
        end
        if animalSystem.types ~= nil then
            for typeIndex, animalType in pairs(animalSystem.types) do
                if animalType == fallbackAnimalType then
                    return typeIndex
                end
            end
        end
    end

    return AnimalType ~= nil and AnimalType.SHEEP or nil
end

-- ALPACA is registered dynamically by the DLC/map, never a fixed numeric index.
function DerwenFieldPastures:getAlpacaTypeIndex()
    local system = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    if system ~= nil and type(system.getTypeIndexByName) == "function" then
        local ok, index = pcall(system.getTypeIndexByName, system, "ALPACA")
        if ok then return tonumber(index) end
        return nil
    end
    return AnimalType ~= nil and tonumber(AnimalType.ALPACA) or nil
end

function DerwenFieldPastures:isAlpacaType(animalTypeIndex)
    local alpaca = self:getAlpacaTypeIndex()
    return alpaca ~= nil and tonumber(animalTypeIndex) == alpaca
end

function DerwenFieldPastures:hasVerifiedAlpacaDemand(session)
    if session == nil or session.alpacaDemandAvailable ~= true then return false end
    for _, key in ipairs({"dailyFoodDemandLitres", "dailyWaterDemandLitres"}) do
        local value = tonumber(session[key])
        if value == nil or value ~= value or value <= 0 or value >= math.huge then return false end
    end
    return true
end

function DerwenFieldPastures:isAlpacaSession(session)
    return session ~= nil and self:isAlpacaType(self:getSessionAnimalTypeIndex(session))
end

function DerwenFieldPastures:isSupportedPastureAnimalTypeIndex(animalTypeIndex)
    animalTypeIndex = tonumber(animalTypeIndex)
    if animalTypeIndex == nil or AnimalType == nil then
        return false
    end
    if AnimalType.SHEEP ~= nil and animalTypeIndex == tonumber(AnimalType.SHEEP) then
        return true
    end
    if AnimalType.COW ~= nil and animalTypeIndex == tonumber(AnimalType.COW) then
        return true
    end
    return self:isAlpacaType(animalTypeIndex)
end

function DerwenFieldPastures:getClusterAnimalTypeIndex(cluster)
    if cluster == nil then return nil end
    local animalType = getAnimalTypeFromCluster(cluster)
    return getAnimalTypeIndexFromCluster(cluster, animalType) or (animalType ~= nil and animalType.typeIndex or nil)
end

function DerwenFieldPastures:getSessionSpeciesCounts(session)
    local sheepCount = 0
    local cattleCount = 0
    local alpacaCount = 0
    local totalCount = 0
    local otherCount = 0
    for _, cluster in ipairs(session ~= nil and session.storedClusters or {}) do
        local count = 1
        if cluster ~= nil and cluster.getNumAnimals ~= nil then
            local okCount, value = pcall(cluster.getNumAnimals, cluster)
            if okCount and tonumber(value) ~= nil then count = math.max(0, tonumber(value)) end
        elseif cluster ~= nil and tonumber(cluster.numAnimals) ~= nil then
            count = math.max(0, tonumber(cluster.numAnimals))
        end
        local typeIndex = self:getClusterAnimalTypeIndex(cluster)
        totalCount = totalCount + count
        if AnimalType ~= nil and AnimalType.SHEEP ~= nil and tonumber(typeIndex) == tonumber(AnimalType.SHEEP) then
            sheepCount = sheepCount + count
        elseif AnimalType ~= nil and AnimalType.COW ~= nil and tonumber(typeIndex) == tonumber(AnimalType.COW) then
            cattleCount = cattleCount + count
        elseif self:isAlpacaType(typeIndex) then
            alpacaCount = alpacaCount + count
        else
            otherCount = otherCount + count
        end
    end
    return sheepCount, cattleCount, totalCount, otherCount, alpacaCount
end

function DerwenFieldPastures:refreshSessionSpeciesState(session)
    if session == nil then return 0, 0, 0 end
    local sheepCount, cattleCount, totalCount, otherCount, alpacaCount = self:getSessionSpeciesCounts(session)
    session.alpacaAnimalCount = alpacaCount
    session.sheepAnimalCount = sheepCount
    session.cattleAnimalCount = cattleCount
    session.sheepCount = totalCount -- legacy/network field: total animals in the pasture
    session.isMixedSpecies = (sheepCount > 0 and cattleCount > 0)
        or (alpacaCount > 0 and totalCount ~= alpacaCount)

    if session.isMixedSpecies then
        session.animalTypeIndex = nil
        session.storedAnimalType = nil
    elseif alpacaCount > 0 then
        session.animalTypeIndex = self:getAlpacaTypeIndex()
        for _, cluster in ipairs(session.storedClusters or {}) do
            if self:isAlpacaType(self:getClusterAnimalTypeIndex(cluster)) then
                session.storedAnimalType = getAnimalTypeFromCluster(cluster)
                break
            end
        end
    elseif cattleCount > 0 and AnimalType ~= nil and AnimalType.COW ~= nil then
        session.animalTypeIndex = AnimalType.COW
        for _, cluster in ipairs(session.storedClusters or {}) do
            if tonumber(self:getClusterAnimalTypeIndex(cluster)) == tonumber(AnimalType.COW) then
                session.storedAnimalType = getAnimalTypeFromCluster(cluster)
                break
            end
        end
    elseif sheepCount > 0 and AnimalType ~= nil and AnimalType.SHEEP ~= nil then
        session.animalTypeIndex = AnimalType.SHEEP
        for _, cluster in ipairs(session.storedClusters or {}) do
            if tonumber(self:getClusterAnimalTypeIndex(cluster)) == tonumber(AnimalType.SHEEP) then
                session.storedAnimalType = getAnimalTypeFromCluster(cluster)
                break
            end
        end
    else
        session.animalTypeIndex = nil
        session.storedAnimalType = nil
    end
    return sheepCount, cattleCount, totalCount
end

function DerwenFieldPastures:isMixedSpeciesSession(session)
    if session == nil then return false end
    if session.isMixedSpecies ~= nil then return session.isMixedSpecies == true end
    local sheepCount, cattleCount, totalCount, _, alpacaCount = self:getSessionSpeciesCounts(session)
    session.isMixedSpecies = (sheepCount > 0 and cattleCount > 0)
        or (alpacaCount > 0 and totalCount ~= alpacaCount)
    return session.isMixedSpecies
end

function DerwenFieldPastures:getSessionAnimalTypeIndex(session)
    if session == nil then return nil end
    if self:isMixedSpeciesSession(session) then return nil end
    if session.animalTypeIndex ~= nil then return tonumber(session.animalTypeIndex) end
    self:refreshSessionSpeciesState(session)
    return session.animalTypeIndex ~= nil and tonumber(session.animalTypeIndex) or nil
end

function DerwenFieldPastures:isCowSession(session)
    if AnimalType == nil or AnimalType.COW == nil or self:isMixedSpeciesSession(session) then return false end
    return tonumber(self:getSessionAnimalTypeIndex(session)) == tonumber(AnimalType.COW)
end

function DerwenFieldPastures:getAnimalLabelForType(animalTypeIndex, count)
    if self:isAlpacaType(animalTypeIndex) then return tonumber(count) == 1 and "alpaca" or "alpacas" end
    animalTypeIndex = tonumber(animalTypeIndex)
    count = math.max(0, math.floor(tonumber(count) or 0))
    if AnimalType ~= nil and AnimalType.COW ~= nil and animalTypeIndex == tonumber(AnimalType.COW) then
        return "cattle"
    end
    if AnimalType ~= nil and AnimalType.SHEEP ~= nil and animalTypeIndex == tonumber(AnimalType.SHEEP) then
        return "sheep/goats"
    end
    return count == 1 and "animal" or "animals"
end

function DerwenFieldPastures:getSessionAnimalLabel(session, count)
    if self:isMixedSpeciesSession(session) then return "mixed livestock" end
    return self:getAnimalLabelForType(self:getSessionAnimalTypeIndex(session), count)
end

function DerwenFieldPastures:getClusterListAnimalTypeIndex(clusters)
    if type(clusters) ~= "table" or #clusters == 0 then return nil, "No animal clusters were supplied" end
    local animalTypeIndex = nil
    for _, cluster in ipairs(clusters) do
        local clusterTypeIndex = self:getClusterAnimalTypeIndex(cluster)
        if clusterTypeIndex == nil then
            return nil, "An animal type could not be resolved from the trailer"
        end
        if not self:isSupportedPastureAnimalTypeIndex(clusterTypeIndex) then
            return nil, string.format("Animal type %s is not supported by Freeform Pastures", tostring(clusterTypeIndex))
        end
        if animalTypeIndex == nil then
            animalTypeIndex = clusterTypeIndex
        elseif tonumber(animalTypeIndex) ~= tonumber(clusterTypeIndex) then
            return nil, "Mixed animal types in one trailer transfer are not supported yet"
        end
    end
    return animalTypeIndex, nil
end

local function createNativeVisualPlaceableProxy(animalTypeIndex, ownerFarmId)
    local proxy = {
        fpIsFreeformPastureVisualProxy = true,
        animalTypeIndex = animalTypeIndex,
        ownerFarmId = tonumber(ownerFarmId) or 0,
        spec_husbandryAnimals = {
            clusterSystem = {
                updateIdMapping = function() end
            }
        }
    }

    function proxy:getAnimalTypeIndex()
        return self.animalTypeIndex or (AnimalType ~= nil and AnimalType.SHEEP or 1)
    end

    -- Once the temporary native visual husbandry is registered with the mission
    -- HusbandrySystem, GIANTS treats its placeable proxy like a normal husbandry
    -- for player targeting/access checks.  AccessHandler therefore requires the
    -- standard ownership interface while the animal info HUD is visible.
    function proxy:getOwnerFarmId()
        return tonumber(self.ownerFarmId) or 0
    end

    -- PlayerInputComponent asks every registered animal husbandry whether the
    -- targeted animal can be ridden.  This lightweight Freeform visual proxy is
    -- not a full PlaceableHusbandryAnimals specialization, so provide the native
    -- interface explicitly.  Sheep/goats and cattle are not rideable; revisit
    -- this when horse support is introduced rather than faking horse behaviour.
    function proxy:getAnimalSupportsRiding(clusterId)
        return false
    end

    return proxy
end

local function resolveRelativeFilename(filename, primaryDirectory, fallbackDirectory)
    if filename == nil or filename == "" then
        return nil
    end

    local candidates = {}
    local primaryCandidate = Utils.getFilename(filename, primaryDirectory or "")
    table.insert(candidates, primaryCandidate)
    if fallbackDirectory ~= nil and fallbackDirectory ~= "" then
        local fallbackCandidate = Utils.getFilename(filename, fallbackDirectory)
        table.insert(candidates, fallbackCandidate)
    end

    for _, candidate in ipairs(candidates) do
        if candidate ~= nil and candidate ~= "" and (fileExists == nil or fileExists(candidate)) then
            return candidate
        end
    end

    return candidates[1]
end

local function getNodeByIndex(root, index)
    if root == nil or root == 0 or index == nil or index == "" then
        return nil
    end

    local safeIndex = tostring(index):gsub(">", "|")
    if I3DUtil ~= nil and I3DUtil.indexToObject ~= nil then
        local ok, node = pcall(I3DUtil.indexToObject, root, safeIndex)
        if ok and node ~= nil and node ~= 0 then
            return node
        end
    end

    local numericIndex = tonumber(safeIndex)
    if numericIndex ~= nil and getNumOfChildren ~= nil and getChildAt ~= nil then
        if numericIndex >= 0 and numericIndex < getNumOfChildren(root) then
            return getChildAt(root, numericIndex)
        end
    end

    return nil
end

local function setVisibilityRecursive(node, visible)
    if node == nil or node == 0 then
        return
    end

    pcall(setVisibility, node, visible)

    if getNumOfChildren == nil or getChildAt == nil then
        return
    end

    local okCount, childCount = pcall(getNumOfChildren, node)
    if not okCount or childCount == nil then
        return
    end

    for i = 0, childCount - 1 do
        local okChild, child = pcall(getChildAt, node, i)
        if okChild and child ~= nil and child ~= 0 then
            setVisibilityRecursive(child, visible)
        end
    end
end

local EXTRA_SHEEP_BREED_TEXTURE_INDEX = {
    TEXEL = 1,
    SUFFOLK = 2,
    BLUE_FACED_LEICESTER = 3,
    BLACKFACE = 4,
    BLACK_FACE = 4,
    JACOB = 5,
    CHEVIOT = 6,
    BELCLARE = 7,
    KERRY_HILL = 8,
    KERRYHILL = 8,
    BORDER_LEICESTER = 9,
    NORFOLK = 10,
    NORFOLK_HORN = 10,
    EASYCARE = 11,
    DORSET = 12,
    DORSET_HORN = 12
}

local function getClusterBreedTextureIndex(cluster)
    if cluster == nil or cluster.subTypeIndex == nil or g_currentMission == nil or g_currentMission.animalSystem == nil then
        return nil
    end

    local subType = nil
    if g_currentMission.animalSystem.getSubTypeByIndex ~= nil then
        local ok, result = pcall(g_currentMission.animalSystem.getSubTypeByIndex, g_currentMission.animalSystem, cluster.subTypeIndex)
        if ok then
            subType = result
        end
    end

    if subType == nil then
        return nil
    end

    local parts = {
        subType.breed,
        subType.subType,
        subType.name,
        subType.fillTypeName,
        subType.title,
        subType.storeName,
        subType.displayName
    }

    for _, value in ipairs(parts) do
        local text = string.upper(tostring(value or "")):gsub("[^A-Z0-9]+", "_")
        if EXTRA_SHEEP_BREED_TEXTURE_INDEX[text] ~= nil then
            return EXTRA_SHEEP_BREED_TEXTURE_INDEX[text], text
        end

        for key, index in pairs(EXTRA_SHEEP_BREED_TEXTURE_INDEX) do
            if string.find(text, key, 1, true) ~= nil then
                return index, text
            end
        end
    end

    return nil
end

local function readVisualTextureTile(configXml, selectedKey, cluster)
    if configXml == nil or selectedKey == nil then
        return nil
    end

    local textureCount = 0
    while configXml:hasProperty(string.format("%s.assets.texture(%d)", selectedKey, textureCount)) do
        textureCount = textureCount + 1
    end

    if textureCount <= 0 then
        return nil
    end

    local textureIndex = 0
    local breedTextureIndex, breedText = getClusterBreedTextureIndex(cluster)
    if breedTextureIndex ~= nil and textureCount > 1 then
        textureIndex = math.max(0, math.min(textureCount - 1, breedTextureIndex - 1))
    end

    local textureKey = string.format("%s.assets.texture(%d)", selectedKey, textureIndex)
    local tileU = configXml:getInt(textureKey .. "#tileUIndex", 0)
    local tileV = configXml:getInt(textureKey .. "#tileVIndex", 0)
    local numU = math.max(1, configXml:getInt(textureKey .. "#numTilesU", 1))
    local numV = math.max(1, configXml:getInt(textureKey .. "#numTilesV", 1))

    return {
        x = 1 / numU,
        y = 1 / numV,
        z = tileU / numU,
        w = tileV / numV,
        textureIndex = textureIndex,
        textureCount = textureCount,
        breed = breedText,
        tileU = tileU,
        tileV = tileV,
        numU = numU,
        numV = numV
    }
end

local function applyVisualTextureTile(node, visualInfo)
    if node == nil or node == 0 or visualInfo == nil or visualInfo.textureTile == nil then
        return false
    end

    local tile = visualInfo.textureTile
    local targetNode = getNodeByIndex(node, visualInfo.meshIndex) or node

    if I3DUtil ~= nil and I3DUtil.setShaderParameterRec ~= nil then
        local okAtlas = pcall(I3DUtil.setShaderParameterRec, targetNode, "atlasInvSizeAndOffsetUV", tile.x, tile.y, tile.z, tile.w, false)
        pcall(I3DUtil.setShaderParameterRec, targetNode, "mirrorScaleAndOffsetUV", 1, 1, 0, 0, false)
        pcall(I3DUtil.setShaderParameterRec, targetNode, "dirt", 0, nil, nil, nil)
        return okAtlas
    end

    if setShaderParameter ~= nil then
        local okAtlas = pcall(setShaderParameter, targetNode, "atlasInvSizeAndOffsetUV", tile.x, tile.y, tile.z, tile.w, false)
        pcall(setShaderParameter, targetNode, "mirrorScaleAndOffsetUV", 1, 1, 0, 0, false)
        pcall(setShaderParameter, targetNode, "dirt", 0, nil, nil, nil)
        return okAtlas
    end

    return false
end

local function getClusterSubType(cluster)
    if cluster == nil or cluster.subTypeIndex == nil or g_currentMission == nil or g_currentMission.animalSystem == nil then
        return nil
    end

    local animalSystem = g_currentMission.animalSystem
    if animalSystem.getSubTypeByIndex ~= nil then
        local ok, subType = pcall(animalSystem.getSubTypeByIndex, animalSystem, cluster.subTypeIndex)
        if ok then
            return subType
        end
    end

    if animalSystem.subTypes ~= nil then
        return animalSystem.subTypes[cluster.subTypeIndex]
    end

    return nil
end

local function getClusterSubTypeName(cluster)
    local subType = getClusterSubType(cluster)
    if subType == nil then
        return "unknown"
    end

    return tostring(subType.name or subType.fillTypeName or subType.title or subType.displayName or subType.subType or "unknown")
end

local function getVisualTextureTileFromVisual(visual)
    if visual == nil or visual.visualAnimal == nil or visual.visualAnimal.variations == nil then
        return nil
    end

    local variation = visual.visualAnimal.variations[1]
    if variation == nil then
        return nil
    end

    local numU = math.max(1, tonumber(variation.numTilesU) or 1)
    local numV = math.max(1, tonumber(variation.numTilesV) or 1)
    local tileU = tonumber(variation.tileUIndex) or 0
    local tileV = tonumber(variation.tileVIndex) or 0

    return {
        x = 1 / numU,
        y = 1 / numV,
        z = tileU / numU,
        w = tileV / numV,
        textureIndex = 0,
        textureCount = #visual.visualAnimal.variations,
        breed = "animalSystem",
        tileU = tileU,
        tileV = tileV,
        numU = numU,
        numV = numV
    }
end

local function getClusterVisualData(cluster)
    if cluster == nil or cluster.subTypeIndex == nil or g_currentMission == nil or g_currentMission.animalSystem == nil then
        return nil
    end

    local animalSystem = g_currentMission.animalSystem
    local age = 0
    if cluster.getAge ~= nil then
        local okAge, result = pcall(cluster.getAge, cluster)
        if okAge and result ~= nil then
            age = result
        end
    elseif cluster.age ~= nil then
        age = cluster.age
    end

    local visual = nil
    if animalSystem.getVisualByAge ~= nil then
        local okVisual, result = pcall(animalSystem.getVisualByAge, animalSystem, cluster.subTypeIndex, age)
        if okVisual then
            visual = result
        end
    end

    if visual == nil then
        return nil
    end

    local visualAnimal = visual.visualAnimal or {}
    local tile = getVisualTextureTileFromVisual(visual)
    local numAnimals = 1
    if getClusterAnimalCount ~= nil then
        numAnimals = getClusterAnimalCount(cluster)
    else
        numAnimals = tonumber(cluster.numAnimals) or 1
    end

    return {
        clusterId = cluster.id,
        subTypeIndex = cluster.subTypeIndex,
        subTypeName = getClusterSubTypeName(cluster),
        age = age,
        numAnimals = numAnimals,
        visualAnimalIndex = visual.visualAnimalIndex,
        minAge = visual.minAge,
        filename = visualAnimal.filename,
        filenamePosed = visualAnimal.filenamePosed,
        variationCount = visualAnimal.variations ~= nil and #visualAnimal.variations or 0,
        textureTile = tile,
        animalTypeName = getAnimalTypeFromCluster(cluster) ~= nil and getAnimalTypeFromCluster(cluster).name or nil,
        animalConfigFilename = getAnimalTypeFromCluster(cluster) ~= nil and getAnimalTypeFromCluster(cluster).configFilename or nil
    }
end

local function normaliseVisualPath(path)
    return tostring(path or ""):gsub("\\", "/")
end

local function resolveExistingVisualModelPath(path)
    local source = normaliseVisualPath(path)
    if source == "" then
        return source
    end

    if fileExists == nil or fileExists(source) then
        return source
    end

    local basename = source:match("([^/]+)$")
    if basename == nil or basename == "" then
        return source
    end

    local candidates = {}

    local rlRoot = source:match("^(.*FS25_RealisticLivestockRM/)" )
    if rlRoot ~= nil then
        -- RLRM animal XML can expose visual filenames relative to its animal config
        -- (for example holstein/cattleHolstein.i3d). Once AnimalSystem expands that
        -- relative path against the mod root, the resulting path may not itself exist.
        -- Preserve the breed-relative tail before falling back to basename-only paths.
        local rlRelative = source:match("^.*FS25_RealisticLivestockRM/(.+)$")
        if rlRelative ~= nil and rlRelative ~= "" then
            table.insert(candidates, rlRoot .. "animals/domesticated/sheep/" .. rlRelative)
            table.insert(candidates, rlRoot .. "animals/domesticated/cow/" .. rlRelative)
            table.insert(candidates, rlRoot .. "animals/domesticated/pigs/" .. rlRelative)

            -- Basegame cattle visuals referenced by RLRM retain the same breed-relative
            -- layout under dataS. Prefer the live model so normal animal animation can
            -- still be attached by the existing visual-template path.
            table.insert(candidates, "dataS/character/animals/domesticated/cow/" .. rlRelative)
            table.insert(candidates, "dataS/character/animals/domesticated/sheep/" .. rlRelative)
            table.insert(candidates, "dataS/character/animals/domesticated/pig/" .. rlRelative)
        end

        table.insert(candidates, rlRoot .. "animals/domesticated/sheep/" .. basename)
        table.insert(candidates, rlRoot .. "animals/domesticated/cow/" .. basename)
        table.insert(candidates, rlRoot .. "animals/domesticated/pigs/" .. basename)
    end

    local sheepBreedRoot = source:match("^(.*FS25_SheepBreedsRLRM/)" )
    if sheepBreedRoot ~= nil then
        table.insert(candidates, sheepBreedRoot .. "animals/domesticated/sheep/" .. basename)
    end

    for _, candidate in ipairs(candidates) do
        if candidate ~= nil and candidate ~= "" and (fileExists == nil or fileExists(candidate)) then
            return candidate
        end
    end

    return source
end

local function canApplyClusterVisualTileToTemplate(visualData, templateInfo)
    if visualData == nil or visualData.textureTile == nil or templateInfo == nil then
        return false
    end

    local templateSource = normaliseVisualPath(templateInfo.source)
    local filename = normaliseVisualPath(visualData.filename)
    local filenamePosed = normaliseVisualPath(visualData.filenamePosed)

    if filename ~= "" and templateSource ~= "" and templateSource == filename then
        return true
    end

    if filenamePosed ~= "" and templateSource ~= "" and string.find(filenamePosed, "sheepEwe", 1, true) ~= nil and string.find(templateSource, "sheepEwe", 1, true) ~= nil then
        return true
    end

    return false
end

local function logClusterVisualDiagnostics(session)
    if session == nil or session.storedClusters == nil then
        return
    end

    dbg(("Visual continuity diagnostic: %d stored cluster(s), sheep=%d. Field visuals use the authoritative native GIANTS/RLRM route; no "
        .. "substitute/manual animal renderer is available."), #session.storedClusters, session.sheepCount or 0)

    for i, cluster in ipairs(session.storedClusters) do
        local visualData = getClusterVisualData(cluster)
        if visualData ~= nil then
            local tile = visualData.textureTile
            if tile ~= nil then
                dbg("Visual continuity cluster %d: id=%s subType=%s(%s) age=%s animals=%s visualIndex=%s model=%s posed=%s textures=%s tile=%s,%s atlas=%.3f %.3f %.3f %.3f",
                    i, tostring(visualData.clusterId), tostring(visualData.subTypeName), tostring(visualData.subTypeIndex), tostring(visualData.age),
                    tostring(visualData.numAnimals), tostring(visualData.visualAnimalIndex), tostring(visualData.filename), tostring(visualData.filenamePosed),
                    tostring(visualData.variationCount), tostring(tile.tileU), tostring(tile.tileV), tile.x or 1, tile.y or 1, tile.z or 0, tile.w or 0)
            else
                dbg("Visual continuity cluster %d: id=%s subType=%s(%s) age=%s animals=%s visualIndex=%s model=%s posed=%s textures=%s", i,
                    tostring(visualData.clusterId), tostring(visualData.subTypeName), tostring(visualData.subTypeIndex), tostring(visualData.age),
                    tostring(visualData.numAnimals), tostring(visualData.visualAnimalIndex), tostring(visualData.filename), tostring(visualData.filenamePosed),
                    tostring(visualData.variationCount))
            end
        else
            dbg("Visual continuity cluster %d: %s visualData=unavailable", i, getClusterDebugText ~= nil and getClusterDebugText(cluster) or tostring(cluster))
        end
    end
end

local function getVisualDataForVisualIndex(session, visualIndex)
    if session == nil or session.storedClusters == nil or #session.storedClusters == 0 then
        return nil
    end

    local total = 0
    for _, cluster in ipairs(session.storedClusters) do
        local count = 1
        if getClusterAnimalCount ~= nil then
            count = getClusterAnimalCount(cluster)
        else
            count = tonumber(cluster.numAnimals) or 1
        end
        total = total + math.max(0, count)
    end

    if total <= 0 then
        return getClusterVisualData(session.storedClusters[1])
    end

    local target = ((visualIndex - 1) % total) + 1
    local running = 0
    for _, cluster in ipairs(session.storedClusters) do
        local count = 1
        if getClusterAnimalCount ~= nil then
            count = getClusterAnimalCount(cluster)
        else
            count = tonumber(cluster.numAnimals) or 1
        end
        running = running + math.max(0, count)
        if target <= running then
            return getClusterVisualData(cluster)
        end
    end

    return getClusterVisualData(session.storedClusters[1])
end

local function addUniqueClipCandidate(target, clip)
    if clip == nil or clip == "" then
        return
    end

    for _, existing in ipairs(target) do
        if existing == clip then
            return
        end
    end

    table.insert(target, clip)
end

local function collectAnimationClipCandidates(animationXmlFilename)
    local candidates = {
        idle = {"idle1", "idle", "graze1", "graze"},
        walk = {"walk1", "walk", "walk2"},
        graze = {"graze1", "graze", "eat1", "eat", "idle1", "idle"}
    }

    if animationXmlFilename == nil or animationXmlFilename == "" or XMLFile == nil then
        return candidates
    end

    local xmlFile = XMLFile.load("DerwenFieldPasturesAnimationXML", animationXmlFilename)
    if xmlFile == nil then
        return candidates
    end

    local found = { idle = {}, walk = {}, graze = {} }

    if xmlFile.iterate ~= nil then
        xmlFile:iterate("animation.states.state", function(_, stateKey)
            local stateId = string.lower(tostring(xmlFile:getString(stateKey .. "#id") or ""))
            xmlFile:iterate(stateKey .. ".animation", function(_, animKey)
                local animId = string.lower(tostring(xmlFile:getString(animKey .. "#id") or ""))
                local target = nil

                if stateId == "walk" or animId == "walk" or string.find(stateId, "walk") ~= nil or string.find(animId, "walk") ~= nil then
                    target = found.walk
                elseif stateId == "graze" or animId == "graze" or string.find(stateId, "graze") ~= nil or string.find(animId,
                    "graze") ~= nil or string.find(stateId, "eat") ~= nil or string.find(animId, "eat") ~= nil or string.find(stateId, "chew") ~= nil or string.find(animId, "chew") ~= nil then
                    target = found.graze
                elseif stateId == "idle" or animId == "idle" or string.find(stateId, "idle") ~= nil or string.find(animId, "idle") ~= nil or string.find(stateId,
                    "rest") ~= nil or string.find(animId, "rest") ~= nil then
                    target = found.idle
                end

                if target ~= nil then
                    addUniqueClipCandidate(target, xmlFile:getString(animKey .. "#clip"))
                    addUniqueClipCandidate(target, xmlFile:getString(animKey .. "#clipLeft"))
                    addUniqueClipCandidate(target, xmlFile:getString(animKey .. "#clipRight"))
                end
            end)
        end)
    end

    xmlFile:delete()

    for key, list in pairs(found) do
        for i = #list, 1, -1 do
            addUniqueClipCandidate(candidates[key], list[i])
            table.insert(candidates[key], 1, list[i])
        end
    end

    return candidates
end

local function resolveLocomotionAnimationXml(locomotionFilename, visualDirectory, fallbackDirectory)
    if locomotionFilename == nil or locomotionFilename == "" or XMLFile == nil then
        return nil
    end

    local fullLocomotion = resolveRelativeFilename(locomotionFilename, visualDirectory, fallbackDirectory)
    if fullLocomotion == nil or fullLocomotion == "" then
        return nil
    end

    local locomotionXml = XMLFile.load("DerwenFieldPasturesLocomotionXML", fullLocomotion)
    if locomotionXml == nil then
        return nil
    end

    local animationFilename = locomotionXml:getString("locomotion.animation#filename")
    locomotionXml:delete()

    if animationFilename == nil or animationFilename == "" then
        return nil
    end

    local splitPath = string.split(fullLocomotion, "/")
    local locomotionDirectory = ""
    if splitPath ~= nil and #splitPath > 1 then
        locomotionDirectory = table.concat(splitPath, "/", 1, #splitPath - 1) .. "/"
    end

    return resolveRelativeFilename(animationFilename, locomotionDirectory, fallbackDirectory or visualDirectory)
end

local tuneAnimationClipCandidatesForVisual

local function tryAttachAnimalAnimation(node, visualInfo)
    if node == nil or node == 0 or visualInfo == nil then
        return false
    end

    if not DerwenFieldPastures.ENABLE_ANIMATED_VISUAL_SHEEP then
        visualInfo.animationReady = false
        visualInfo.animationDisabled = true
        dbg("Animated visual sheep attachment is disabled for this safety build; using breed visual model only.")
        return false
    end

    if visualInfo.animationFilename == nil or visualInfo.animationFilename == "" then
        dbg("No animal animation filename found for sheep visual source %s", tostring(visualInfo.source))
        return false
    end

    if cloneAnimCharacterSet == nil or getAnimCharacterSet == nil then
        dbg("Animal animation API not available; using non-animated visual sheep.")
        return false
    end

    local okLoad, animationI3D = pcall(loadI3DFile, visualInfo.animationFilename, false, false, false)
    if not okLoad or animationI3D == nil or animationI3D == 0 then
        logWarning("Could not load sheep animation source: %s", tostring(visualInfo.animationFilename))
        return false
    end

    local skeletonIndex = visualInfo.skeletonIndex or "0"
    local sourceSkeleton = getNodeByIndex(animationI3D, skeletonIndex)
    local targetSkeleton = getNodeByIndex(node, skeletonIndex)
    local cloned = false
    local useSkeleton = false

    if sourceSkeleton ~= nil and sourceSkeleton ~= 0 and targetSkeleton ~= nil and targetSkeleton ~= 0 then
        local sourceSkin = getNumOfChildren(sourceSkeleton) > 0 and getChildAt(sourceSkeleton, 0) or nil
        local targetSkin = getNumOfChildren(targetSkeleton) > 0 and getChildAt(targetSkeleton, 0) or nil

        if sourceSkin ~= nil and targetSkin ~= nil then
            local okClone, result = pcall(cloneAnimCharacterSet, sourceSkin, targetSkin)
            cloned = okClone and result == true
        end

        if not cloned then
            local okClone, result = pcall(cloneAnimCharacterSet, sourceSkeleton, targetSkeleton)
            cloned = okClone and result == true
            useSkeleton = cloned
        end
    end

    delete(animationI3D)

    if not cloned then
        logWarning("Could not attach sheep animation set from %s", tostring(visualInfo.animationFilename))
        return false
    end

    visualInfo.animationUsesSkeleton = useSkeleton
    visualInfo.animationReady = true
    visualInfo.clipCandidates = collectAnimationClipCandidates(visualInfo.animationXmlFilename)
    tuneAnimationClipCandidatesForVisual(visualInfo)

    if DerwenFieldPastures.visualAnimationDebug then
        dbg("Attached sheep animation source=%s animation=%s locomotionAnimation=%s useSkeleton=%s", tostring(visualInfo.source),
            tostring(visualInfo.animationFilename), tostring(visualInfo.animationXmlFilename), tostring(useSkeleton))
    end

    return true
end

local function normalizeVisualSheepNodeForAnimation(node, visualInfo)
    if node == nil or node == 0 or visualInfo == nil then
        return
    end

    local skeletonIndex = visualInfo.skeletonIndex
    local meshIndex = visualInfo.meshIndex
    if skeletonIndex == nil or meshIndex == nil or tostring(skeletonIndex) == "0" then
        return
    end

    if createTransformGroup == nil or link == nil or delete == nil then
        return
    end

    local skeletonNode = getNodeByIndex(node, skeletonIndex)
    local meshNode = getNodeByIndex(node, meshIndex)
    if skeletonNode == nil or skeletonNode == 0 or meshNode == nil or meshNode == 0 then
        return
    end

    local okTmp, tmp = pcall(createTransformGroup, "_fp_anim_norm_tmp")
    if not okTmp or tmp == nil or tmp == 0 then
        return
    end

    pcall(link, getRootNode(), tmp)
    pcall(link, tmp, meshNode)
    pcall(link, node, meshNode)
    pcall(delete, tmp)
end

local function getAnimationSetForVisual(node, visualInfo)
    if node == nil or node == 0 or visualInfo == nil or getAnimCharacterSet == nil then
        return nil
    end

    normalizeVisualSheepNodeForAnimation(node, visualInfo)

    local skeleton = getNodeByIndex(node, visualInfo.skeletonIndex or "0")
    if skeleton == nil or skeleton == 0 then
        return nil
    end

    local skin = getNumOfChildren(skeleton) > 0 and getChildAt(skeleton, 0) or nil
    local animNode = visualInfo.animationUsesSkeleton and skeleton or skin
    if animNode == nil or animNode == 0 then
        animNode = skeleton
    end

    local ok, animationSet = pcall(getAnimCharacterSet, animNode)
    if ok and animationSet ~= nil and animationSet ~= 0 then
        return animationSet
    end

    return nil
end

local function pickAnimationClip(animationSet, candidates)
    if animationSet == nil or getAnimClipIndex == nil or candidates == nil then
        return nil, nil
    end

    for _, clipName in ipairs(candidates) do
        local ok, clipIndex = pcall(getAnimClipIndex, animationSet, clipName)
        if ok and type(clipIndex) == "number" and clipIndex >= 0 then
            return clipName, clipIndex
        end
    end

    return nil, nil
end


local function getVisualSourceLower(sheepOrInfo)
    if sheepOrInfo == nil then
        return ""
    end
    local info = sheepOrInfo.visualInfo or sheepOrInfo
    return string.lower(tostring(info.source or info.clusterVisualSource or ""))
end

local function isYoungOrGoatVisual(sheepOrInfo)
    local source = getVisualSourceLower(sheepOrInfo)
    return string.find(source, "sheeplamb", 1, true) ~= nil or string.find(source, "goat", 1, true) ~= nil
end

local function prioritiseClipCandidates(target, preferred)
    if target == nil or preferred == nil then
        return
    end
    local existing = {}
    for _, clip in ipairs(target) do
        existing[clip] = true
    end
    for i = #preferred, 1, -1 do
        local clip = preferred[i]
        if clip ~= nil and clip ~= "" then
            if not existing[clip] then
                table.insert(target, 1, clip)
                existing[clip] = true
            else
                for index = #target, 1, -1 do
                    if target[index] == clip then
                        table.remove(target, index)
                    end
                end
                table.insert(target, 1, clip)
            end
        end
    end
end

tuneAnimationClipCandidatesForVisual = function(visualInfo)
    if visualInfo == nil or visualInfo.clipCandidates == nil then
        return
    end
    local source = getVisualSourceLower(visualInfo)
    if string.find(source, "sheeplambbaby", 1, true) ~= nil then
        prioritiseClipCandidates(visualInfo.clipCandidates.idle, {"idle1", "idle2", "idle"})
        prioritiseClipCandidates(visualInfo.clipCandidates.graze, {"idle1", "idle2", "idle"})
        prioritiseClipCandidates(visualInfo.clipCandidates.walk, {"walk2", "walk1", "walk"})
    elseif string.find(source, "sheeplamb", 1, true) ~= nil then
        prioritiseClipCandidates(visualInfo.clipCandidates.idle, {"idle1", "idle2", "idle"})
        prioritiseClipCandidates(visualInfo.clipCandidates.graze, {"idle1", "idle2", "idle"})
        prioritiseClipCandidates(visualInfo.clipCandidates.walk, {"walk1", "walk2", "walk"})
    elseif string.find(source, "goatbaby", 1, true) ~= nil then
        prioritiseClipCandidates(visualInfo.clipCandidates.idle, {"idle1", "idle2", "idle"})
        prioritiseClipCandidates(visualInfo.clipCandidates.graze, {"idle1", "idle2", "idle"})
        prioritiseClipCandidates(visualInfo.clipCandidates.walk, {"walk2", "walk1", "walk"})
    elseif string.find(source, "goatkid", 1, true) ~= nil then
        prioritiseClipCandidates(visualInfo.clipCandidates.idle, {"idle1", "idle2", "idle"})
        prioritiseClipCandidates(visualInfo.clipCandidates.graze, {"idle1", "idle2", "idle"})
        prioritiseClipCandidates(visualInfo.clipCandidates.walk, {"walk1", "walk2", "walk"})
    elseif string.find(source, "goat", 1, true) ~= nil then
        prioritiseClipCandidates(visualInfo.clipCandidates.idle, {"idle1", "idle2", "idle"})
        prioritiseClipCandidates(visualInfo.clipCandidates.graze, {"idle1", "idle2", "idle"})
        prioritiseClipCandidates(visualInfo.clipCandidates.walk, {"walk1", "walk2", "walk"})
    end
end

local function playVisualSheepAnimation(sheep, state)
    if sheep ~= nil and state == "graze" and isYoungOrGoatVisual(sheep) then
        state = "idle"
    end

    if sheep == nil or sheep.animationSet == nil then
        return false
    end

    if sheep.animState == state and sheep.animClip ~= nil then
        return true
    end

    local visualInfo = sheep.visualInfo or DerwenFieldPastures.visualTemplateInfo
    if visualInfo == nil or visualInfo.clipCandidates == nil then
        return false
    end

    local candidates = visualInfo.clipCandidates[state] or visualInfo.clipCandidates.idle
    local clipName, clipIndex = pickAnimationClip(sheep.animationSet, candidates)
    if clipIndex == nil then
        if DerwenFieldPastures.visualAnimationDebug then
            dbg("No valid sheep animation clip for state=%s candidates=%d", tostring(state), candidates ~= nil and #candidates or 0)
        end
        return false
    end

    local animationSet = sheep.animationSet
    pcall(disableAnimTrack, animationSet, 0)
    pcall(assignAnimTrackClip, animationSet, 0, clipIndex)
    pcall(setAnimTrackLoopState, animationSet, 0, true)
    pcall(setAnimTrackBlendWeight, animationSet, 0, 1)
    pcall(enableAnimTrack, animationSet, 0)

    local speed = sheep.grazeAnimSpeed or 0.75
    if state == "walk" then
        speed = sheep.walkAnimSpeed or 0.85
    elseif state == "idle" then
        speed = sheep.idleAnimSpeed or 0.7
    end
    pcall(setAnimTrackSpeedScale, animationSet, 0, speed)

    sheep.animState = state
    sheep.animClip = clipName

    if DerwenFieldPastures.visualAnimationDebug then
        dbg("Playing sheep animation state=%s clip=%s index=%s speed=%.2f", tostring(state), tostring(clipName), tostring(clipIndex), speed)
    end

    return true
end
local function tryLoadVisualFromAnimalType(animalType, cluster)
    if animalType == nil or animalType.configFilename == nil or XMLFile == nil then
        return nil, nil
    end

    local configXml = XMLFile.load("DerwenFieldPasturesVisualXML", animalType.configFilename)
    if configXml == nil then
        return nil, nil
    end

    local splitPath = string.split(animalType.configFilename, "/")
    local directory = ""
    if splitPath ~= nil and #splitPath > 1 then
        directory = table.concat(splitPath, "/", 1, #splitPath - 1) .. "/"
    end

    local selectedFilename = nil
    local selectedIndex = nil
    local selectedKey = nil
    local selectedScore = -999999
    local clusterAge = cluster ~= nil and cluster.age or nil

    if configXml.iterate ~= nil then
        configXml:iterate("animalHusbandry.animals.animal", function(index, key)
            local filename = configXml:getString(key .. ".assets#filename")
            local posedFilename = configXml:getString(key .. ".assets#filenamePosed")
            local candidateText = string.lower(tostring(filename or "") .. " " .. tostring(posedFilename or "") .. " " .. tostring(configXml:getString(key .. "#name") or ""))
            local score = index or 0

            if filename ~= nil and filename ~= "" then
                score = score + 100
            end

            if string.find(candidateText, "adult") ~= nil or string.find(candidateText, "ewe") ~= nil then
                score = score + 80
            end

            if string.find(candidateText, "ram") ~= nil or string.find(candidateText, "sheep") ~= nil then
                score = score + 25
            end

            if string.find(candidateText, "lamb") ~= nil or string.find(candidateText, "sleep") ~= nil or string.find(candidateText, "baby") ~= nil then
                score = score - 120
            end

            local minAge = configXml:getFloat(key .. "#minAge") or configXml:getFloat(key .. "#ageMin")
            local maxAge = configXml:getFloat(key .. "#maxAge") or configXml:getFloat(key .. "#ageMax")
            if clusterAge ~= nil and minAge ~= nil and maxAge ~= nil and clusterAge >= minAge and clusterAge <= maxAge then
                score = score + 120
            end

            if filename ~= nil and filename ~= "" and score > selectedScore then
                selectedFilename = filename
                selectedIndex = index
                selectedKey = key
                selectedScore = score
            end
        end)
    end

    if selectedKey == nil then
        if configXml:hasProperty("animalHusbandry.animals.animal(1)") then
            selectedKey = "animalHusbandry.animals.animal(1)"
        else
            selectedKey = "animalHusbandry.animals.animal(0)"
        end
        selectedFilename = configXml:getString(selectedKey .. ".assets#filename")
    end

    if selectedFilename == nil or selectedFilename == "" then
        configXml:delete()
        return nil, nil
    end

    local fullFilename = resolveRelativeFilename(selectedFilename, directory)
    local node = nil
    local ok, result = pcall(loadI3DFile, fullFilename, false, false, false)
    local visualInfo = nil

    if ok and result ~= nil and result ~= 0 then
        node = result
        local animationFilename = resolveRelativeFilename(configXml:getString(selectedKey .. ".assets#animation"), directory)
        local locomotionFilename = configXml:getString(selectedKey .. ".locomotion#filename")
        local animationXmlFilename = resolveLocomotionAnimationXml(locomotionFilename, directory)
        visualInfo = {
            source = fullFilename,
            animalConfig = animalType.configFilename,
            visualAnimalIndex = selectedIndex,
            visualKey = selectedKey,
            animationFilename = animationFilename,
            locomotionFilename = locomotionFilename,
            animationXmlFilename = animationXmlFilename,
            skeletonIndex = configXml:getString(selectedKey .. ".assets#skeletonIndex", "0"),
            meshIndex = configXml:getString(selectedKey .. ".assets#meshIndex"),
            shaderIndex = configXml:getString(selectedKey .. ".assets#shaderIndex"),
            textureTile = readVisualTextureTile(configXml, selectedKey, cluster)
        }
        applyVisualTextureTile(node, visualInfo)
        tryAttachAnimalAnimation(node, visualInfo)
        if visualInfo.textureTile ~= nil then
            dbg("Selected sheep visual animal index %s from config: %s texture=%d/%d tile=%d,%d atlas=%.3f %.3f %.3f %.3f breed=%s",
                tostring(selectedIndex), tostring(fullFilename), (visualInfo.textureTile.textureIndex or 0) + 1, visualInfo.textureTile.textureCount or 1,
                visualInfo.textureTile.tileU or 0, visualInfo.textureTile.tileV or 0, visualInfo.textureTile.x or 1, visualInfo.textureTile.y or 1,
                visualInfo.textureTile.z or 0, visualInfo.textureTile.w or 0, tostring(visualInfo.textureTile.breed or "default"))
        else
            dbg("Selected sheep visual animal index %s from config: %s", tostring(selectedIndex), tostring(fullFilename))
        end
    else
        logWarning("Failed to load selected sheep visual animal index %s from config: %s", tostring(selectedIndex), tostring(fullFilename))
    end

    configXml:delete()

    DerwenFieldPastures.visualTemplateInfo = visualInfo
    return node, fullFilename
end

local function tryLoadBasegameAnimatedSheepTemplate()
    if XMLFile == nil or loadI3DFile == nil or cloneAnimCharacterSet == nil or getAnimCharacterSet == nil then
        return nil, nil, nil
    end

    local configCandidates = {
        "dataS/character/animals/domesticated/sheep/animals.xml",
        "$dataS/character/animals/domesticated/sheep/animals.xml"
    }

    local configFilename = nil
    local configXml = nil
    for _, filename in ipairs(configCandidates) do
        local ok, xml = pcall(XMLFile.load, "DerwenFieldPasturesBaseSheepXML", filename)
        if ok and xml ~= nil then
            configFilename = filename
            configXml = xml
            break
        end
    end

    if configXml == nil then
        return nil, nil, nil
    end

    local splitPath = string.split(configFilename, "/")
    local directory = ""
    if splitPath ~= nil and #splitPath > 1 then
        directory = table.concat(splitPath, "/", 1, #splitPath - 1) .. "/"
    end

    local selectedKey = nil
    local selectedIndex = nil
    local selectedScore = -999999
    local preferredBasegameVisualIndex = 3

    configXml:iterate("animalHusbandry.animals.animal", function(index, key)
        local filename = configXml:getString(key .. ".assets#filename")
        local posedFilename = configXml:getString(key .. ".assets#filenamePosed")
        local name = configXml:getString(key .. "#name") or ""
        local visualIndex = configXml:getInt(key .. "#visualAnimalIndex", index)
        local text = string.lower(tostring(filename or "") .. " " .. tostring(posedFilename or "") .. " " .. tostring(name))
        local score = 0

        if filename ~= nil and filename ~= "" then score = score + 100 end
        if string.find(text, "ewe") ~= nil then score = score + 150 end
        if string.find(text, "adult") ~= nil then score = score + 100 end
        if string.find(text, "sheep") ~= nil then score = score + 25 end
        if string.find(text, "posed") ~= nil then score = score - 10 end
        if string.find(text, "lamb") ~= nil or string.find(text, "baby") ~= nil or string.find(text, "sleep") ~= nil then score = score - 250 end
        if string.find(text, "ram") ~= nil then score = score - 60 end

        if visualIndex == preferredBasegameVisualIndex then
            score = score + 10000
        end

        if filename ~= nil and filename ~= "" and score > selectedScore then
            selectedKey = key
            selectedIndex = visualIndex
            selectedScore = score
        end
    end)

    if selectedKey == nil then
        configXml:delete()
        return nil, nil, nil
    end

    local modelFilename = resolveRelativeFilename(configXml:getString(selectedKey .. ".assets#filename"), directory)
    local animationFilename = resolveRelativeFilename(configXml:getString(selectedKey .. ".assets#animation"), directory)
    local locomotionFilename = configXml:getString(selectedKey .. ".locomotion#filename")
    local animationXmlFilename = resolveLocomotionAnimationXml(locomotionFilename, directory)
    local skeletonIndex = configXml:getString(selectedKey .. ".assets#skeletonIndex", "0")
    local meshIndex = configXml:getString(selectedKey .. ".assets#meshIndex")
    local shaderIndex = configXml:getString(selectedKey .. ".assets#shaderIndex")
    local textureTile = readVisualTextureTile(configXml, selectedKey, nil)

    if modelFilename == nil or animationFilename == nil then
        configXml:delete()
        return nil, nil, nil
    end

    local okAnim, animationI3D = pcall(loadI3DFile, animationFilename, false, false, false)
    local okModel, modelI3D = pcall(loadI3DFile, modelFilename, false, false, false)

    if not okAnim or animationI3D == nil or animationI3D == 0 or not okModel or modelI3D == nil or modelI3D == 0 then
        if animationI3D ~= nil and animationI3D ~= 0 then delete(animationI3D) end
        if modelI3D ~= nil and modelI3D ~= 0 then delete(modelI3D) end
        configXml:delete()
        return nil, nil, nil
    end

    link(getRootNode(), modelI3D)
    setVisibility(modelI3D, false)

    local sourceSkeleton = getNodeByIndex(animationI3D, skeletonIndex)
    local targetSkeleton = getNodeByIndex(modelI3D, skeletonIndex)
    local cloned = false
    local useSkeleton = false

    if sourceSkeleton ~= nil and sourceSkeleton ~= 0 and targetSkeleton ~= nil and targetSkeleton ~= 0 then
        local sourceSkin = getNumOfChildren(sourceSkeleton) > 0 and getChildAt(sourceSkeleton, 0) or nil
        local targetSkin = getNumOfChildren(targetSkeleton) > 0 and getChildAt(targetSkeleton, 0) or nil

        if sourceSkin ~= nil and targetSkin ~= nil then
            local okClone, result = pcall(cloneAnimCharacterSet, sourceSkin, targetSkin)
            cloned = okClone and result == true
        end

        if not cloned then
            local okClone, result = pcall(cloneAnimCharacterSet, sourceSkeleton, targetSkeleton)
            cloned = okClone and result == true
            useSkeleton = cloned
        end
    end

    delete(animationI3D)

    local visualInfo = {
        source = modelFilename,
        animalConfig = configFilename,
        visualAnimalIndex = selectedIndex,
        visualKey = selectedKey,
        animationFilename = animationFilename,
        locomotionFilename = locomotionFilename,
        animationXmlFilename = animationXmlFilename,
        skeletonIndex = skeletonIndex,
        meshIndex = meshIndex,
        shaderIndex = shaderIndex,
        textureTile = textureTile,
        animationUsesSkeleton = useSkeleton,
        animationReady = cloned,
        animationDisabled = not cloned,
        basegameVisual = true,
        clipCandidates = cloned and collectAnimationClipCandidates(animationXmlFilename) or nil
    }

    applyVisualTextureTile(modelI3D, visualInfo)

    if cloned then
        dbg("Loaded basegame animated sheep visual template: %s animation=%s visualIndex=%s useSkeleton=%s clips idle=%d graze=%d walk=%d",
            tostring(modelFilename), tostring(animationFilename), tostring(selectedIndex), tostring(useSkeleton), visualInfo.clipCandidates ~= nil
            and #visualInfo.clipCandidates.idle or 0, visualInfo.clipCandidates ~= nil and #visualInfo.clipCandidates.graze or 0,
            visualInfo.clipCandidates ~= nil and #visualInfo.clipCandidates.walk or 0)
    else
        logWarning("Loaded basegame sheep visual template, but could not clone animation set from %s", tostring(animationFilename))
    end

    configXml:delete()
    return modelI3D, modelFilename, visualInfo
end

local function ensureSheepVisualTemplate(cluster)
    if DerwenFieldPastures.visualTemplateNode ~= nil and DerwenFieldPastures.visualTemplateNode ~= 0 then
        return DerwenFieldPastures.visualTemplateNode
    end

    local node, source, visualInfo = tryLoadBasegameAnimatedSheepTemplate()

    if node == nil or node == 0 then
        local basegameCandidates = {
            "dataS/character/animals/domesticated/sheep/ewe/sheepEwe.i3d",
            "$dataS/character/animals/domesticated/sheep/ewe/sheepEwe.i3d"
        }

        for _, filename in ipairs(basegameCandidates) do
            local ok, result = pcall(loadI3DFile, filename, false, false, false)
            if ok and result ~= nil and result ~= 0 then
                node = result
                source = filename
                visualInfo = {
                    source = source,
                    animationReady = false,
                    animationDisabled = true,
                    basegameVisual = true
                }
                break
            end
        end
    end

    if node ~= nil and node ~= 0 then
        if getParent ~= nil and getParent(node) == 0 then
            link(getRootNode(), node)
        end
        setVisibility(node, false)
        DerwenFieldPastures.visualTemplateNode = node
        DerwenFieldPastures.visualTemplateSource = source
        DerwenFieldPastures.visualTemplateInfo = visualInfo
        if visualInfo ~= nil and visualInfo.animationReady then
            dbg("Field Pastures sheep animation source ready; visual sheep will use animated clips where available.")
        else
            dbg("Loaded basegame sheep visual template: %s", tostring(source))
            dbg("Field Pastures sheep animation source not available yet; visual movement will still continue.")
        end
        return node
    end

    logWarning("Could not load the basegame sheep visual template.")
    return nil
end


local function getDirectoryFromFilename(filename)
    if filename == nil or filename == "" then
        return ""
    end

    local normalised = tostring(filename):gsub("\\", "/")
    local parts = string.split(normalised, "/")
    if parts ~= nil and #parts > 1 then
        return table.concat(parts, "/", 1, #parts - 1) .. "/"
    end

    return ""
end

local function enrichVisualInfoFromAnimalConfig(visualData, visualInfo)
    if visualData == nil or visualInfo == nil or visualData.animalConfigFilename == nil or visualData.visualAnimalIndex == nil or XMLFile == nil then
        return visualInfo
    end

    local configFilename = visualData.animalConfigFilename
    local configXml = XMLFile.load("DerwenFieldPasturesClusterAnimalConfig", configFilename)
    if configXml == nil then
        return visualInfo
    end

    local directory = getDirectoryFromFilename(configFilename)
    local selectedKey = nil
    local explicitSelectedKey = nil
    local ordinal = 0
    local targetVisualIndex = tonumber(visualData.visualAnimalIndex)

    if configXml.iterate ~= nil then
        configXml:iterate("animalHusbandry.animals.animal", function(_, key)
            ordinal = ordinal + 1

            -- GIANTS AnimalSystem builds animalType.animals by inserting these
            -- entries in XML order. visualAnimalIndex therefore addresses this
            -- one-based ordered array; an #index attribute is not required.
            if targetVisualIndex ~= nil and ordinal == targetVisualIndex and selectedKey == nil then
                selectedKey = key
            end

            -- Retain compatibility with animal packs that explicitly publish an
            -- index attribute. If present, that explicit mapping wins.
            local explicitIndex = configXml:getInt(key .. "#index")
            if targetVisualIndex ~= nil and explicitIndex ~= nil and explicitIndex == targetVisualIndex then
                explicitSelectedKey = key
            end
        end)
    end

    if explicitSelectedKey ~= nil then
        selectedKey = explicitSelectedKey
    end

    if selectedKey ~= nil then
        local animationFilename = resolveRelativeFilename(configXml:getString(selectedKey .. ".assets#animation"), directory)
        local locomotionFilename = configXml:getString(selectedKey .. ".locomotion#filename")
        local animationXmlFilename = resolveLocomotionAnimationXml(locomotionFilename, directory)

        visualInfo.animalConfig = configFilename
        visualInfo.visualKey = selectedKey
        visualInfo.animationFilename = animationFilename
        visualInfo.locomotionFilename = locomotionFilename
        visualInfo.animationXmlFilename = animationXmlFilename
        visualInfo.skeletonIndex = configXml:getString(selectedKey .. ".assets#skeletonIndex", "0")
        visualInfo.meshIndex = configXml:getString(selectedKey .. ".assets#meshIndex")
        visualInfo.shaderIndex = configXml:getString(selectedKey .. ".assets#shaderIndex")
    end

    configXml:delete()
    return visualInfo
end


local function applyKnownBasegameAnimationFallback(visualData, visualInfo)
    if visualData == nil or visualInfo == nil then
        return visualInfo
    end

    local source = normaliseVisualPath(visualData.filename)
    local lower = string.lower(source)
    local animationFilename = nil
    local locomotionFilename = nil
    local animationXmlFilename = nil

    if string.find(lower, "sheeplambbaby", 1, true) ~= nil then
        animationFilename = "dataS/character/animals/domesticated/sheep/animations/young/sheepLambBabyAnimations.i3d"
        locomotionFilename = "dataS/character/animals/domesticated/sheep/locomotion.xml"
        animationXmlFilename = "dataS/character/animals/domesticated/sheep/animation.xml"
    elseif string.find(lower, "sheeplamb", 1, true) ~= nil then
        animationFilename = "dataS/character/animals/domesticated/sheep/animations/young/sheepLambAnimations.i3d"
        locomotionFilename = "dataS/character/animals/domesticated/sheep/locomotion.xml"
        animationXmlFilename = "dataS/character/animals/domesticated/sheep/animation.xml"
    elseif string.find(lower, "goatbaby", 1, true) ~= nil then
        animationFilename = "dataS/character/animals/domesticated/goat/animations/young/goatBabyAnimations.i3d"
        locomotionFilename = "dataS/character/animals/domesticated/goat/locomotionBaby.xml"
        animationXmlFilename = "dataS/character/animals/domesticated/goat/animation.xml"
    elseif string.find(lower, "goatkid", 1, true) ~= nil then
        animationFilename = "dataS/character/animals/domesticated/goat/animations/young/goatKidAnimations.i3d"
        locomotionFilename = "dataS/character/animals/domesticated/goat/locomotionKid.xml"
        animationXmlFilename = "dataS/character/animals/domesticated/goat/animation.xml"
    elseif string.find(lower, "/goat/goat.i3d", 1, true) ~= nil or string.find(lower, "goat/goat.i3d", 1, true) ~= nil then
        animationFilename = "dataS/character/animals/domesticated/goat/animations/adult/goatAnimations.i3d"
        locomotionFilename = "dataS/character/animals/domesticated/goat/locomotion.xml"
        animationXmlFilename = "dataS/character/animals/domesticated/goat/animation.xml"
    end

    if animationFilename ~= nil and (visualInfo.animationFilename == nil or visualInfo.animationFilename == "") then
        visualInfo.animationFilename = animationFilename
    end
    if locomotionFilename ~= nil and (visualInfo.locomotionFilename == nil or visualInfo.locomotionFilename == "") then
        visualInfo.locomotionFilename = locomotionFilename
    end
    if animationXmlFilename ~= nil and (visualInfo.animationXmlFilename == nil or visualInfo.animationXmlFilename == "") then
        visualInfo.animationXmlFilename = animationXmlFilename
    end

    if visualInfo.skeletonIndex == nil then visualInfo.skeletonIndex = "0" end
    if visualInfo.meshIndex == nil then visualInfo.meshIndex = "1" end
    if visualInfo.shaderIndex == nil then visualInfo.shaderIndex = "1|0" end

    return visualInfo
end

local function getClusterVisualTemplate(visualData)
    if visualData == nil then
        local node = ensureSheepVisualTemplate(nil)
        return node, DerwenFieldPastures.visualTemplateInfo, true
    end

    local filename = normaliseVisualPath(visualData.filename)
    local filenamePosed = normaliseVisualPath(visualData.filenamePosed)

    if filename ~= "" and string.find(filename, "sheepEwe", 1, true) ~= nil then
        local node = ensureSheepVisualTemplate(nil)
        local info = DerwenFieldPastures.visualTemplateInfo
        if info ~= nil then
            info = shallowCopy(info)
            info.textureTile = visualData.textureTile
            info.clusterVisualSource = visualData.filename
            info.clusterVisualAnimalIndex = visualData.visualAnimalIndex
        end
        return node, info, true
    end

    local rawSource = filename ~= "" and visualData.filename or visualData.filenamePosed
    local source = resolveExistingVisualModelPath(rawSource)

    -- Some external animal systems return a model path expanded against the mod
    -- root even though the animal config referenced it relative to its own folder.
    -- If the expanded path does not exist, reconstruct that config-relative path
    -- before giving up. This keeps the resolver generic for RLRM and breed packs.
    if source ~= nil and source ~= "" and fileExists ~= nil and not fileExists(source) and visualData.animalConfigFilename ~= nil then
        local configDirectory = getDirectoryFromFilename(visualData.animalConfigFilename)
        local modRelative = normaliseVisualPath(rawSource):match("^.*FS25_[^/]+/(.+)$")
        if configDirectory ~= nil and configDirectory ~= "" and modRelative ~= nil and modRelative ~= "" then
            local configRelativeCandidate = configDirectory .. modRelative
            if fileExists(configRelativeCandidate) then
                source = configRelativeCandidate
            end
        end
    end

    -- A posed model is still a species-correct visual and is preferable to an ewe
    -- if an external pack exposes no loadable live model for its selected visual.
    if source ~= nil and source ~= "" and fileExists ~= nil and not fileExists(source) and filenamePosed ~= "" then
        local posedSource = resolveExistingVisualModelPath(visualData.filenamePosed)
        if posedSource ~= nil and posedSource ~= "" and fileExists(posedSource) then
            source = posedSource
        end
    end

    if source == nil or source == "" then
        local node = ensureSheepVisualTemplate(nil)
        return node, DerwenFieldPastures.visualTemplateInfo, true
    end

    DerwenFieldPastures.visualTemplateCache = DerwenFieldPastures.visualTemplateCache or {}
    local cached = DerwenFieldPastures.visualTemplateCache[source]
    if cached ~= nil and cached.node ~= nil and cached.node ~= 0 then
        local info = shallowCopy(cached.info or {})
        info.textureTile = visualData.textureTile
        info.clusterVisualSource = visualData.filename
        info.clusterVisualAnimalIndex = visualData.visualAnimalIndex
        return cached.node, info, info.animationReady == true
    end

    local ok, node = pcall(loadI3DFile, source, false, false, false)
    if not ok or node == nil or node == 0 then
        logWarning("Could not load cluster visual model '%s'; falling back to basegame animated ewe visual.", tostring(source))
        local fallback = ensureSheepVisualTemplate(nil)
        return fallback, DerwenFieldPastures.visualTemplateInfo, true
    end

    if getParent ~= nil and getParent(node) == 0 then
        link(getRootNode(), node)
    end
    -- Hide only the cached template root so child visibility states from the animal model are preserved.
    -- Some live animal i3ds contain helper/static parts that must stay hidden once animation is attached.
    setVisibility(node, false)

    local info = {
        source = source,
        animalConfig = visualData.animalConfigFilename or "animalSystem",
        visualAnimalIndex = visualData.visualAnimalIndex,
        textureTile = visualData.textureTile,
        animationReady = false,
        animationDisabled = true,
        basegameVisual = true,
        staticClusterVisual = true,
        clusterVisualSource = visualData.filename,
        clusterVisualAnimalIndex = visualData.visualAnimalIndex
    }

    enrichVisualInfoFromAnimalConfig(visualData, info)
    applyKnownBasegameAnimationFallback(visualData, info)
    applyVisualTextureTile(node, info)
    if info.animationFilename ~= nil and info.animationFilename ~= "" then
        tryAttachAnimalAnimation(node, info)
    end

    if string.upper(tostring(visualData.animalTypeName or "")) == "COW" then
        DerwenFieldPastures.cattleVisualDiagnostics = DerwenFieldPastures.cattleVisualDiagnostics or {}
        local diagnosticKey = tostring(source) .. ":" .. tostring(visualData.visualAnimalIndex)
        if not DerwenFieldPastures.cattleVisualDiagnostics[diagnosticKey] then
            DerwenFieldPastures.cattleVisualDiagnostics[diagnosticKey] = true
            local lowerSource = string.lower(tostring(source or ""))
            local modelKind = string.find(lowerSource, "_posed.i3d", 1, true) ~= nil and "posed" or "live"
            logInfo("Cattle visual mapping: source='%s' kind=%s visualIndex=%s key=%s animation='%s' locomotion='%s' animationXml='%s' skeleton=%s mesh=%s animated=%s",
                tostring(source), tostring(modelKind), tostring(visualData.visualAnimalIndex), tostring(info.visualKey),
                tostring(info.animationFilename), tostring(info.locomotionFilename), tostring(info.animationXmlFilename),
                tostring(info.skeletonIndex), tostring(info.meshIndex), tostring(info.animationReady == true))
        end
    end

    DerwenFieldPastures.visualTemplateCache[source] = { node = node, info = shallowCopy(info) }

    dbg("Loaded cluster visual template: %s visualIndex=%s subType=%s age=%s animated=%s", tostring(source), tostring(visualData.visualAnimalIndex),
        tostring(visualData.subTypeName), tostring(visualData.age), tostring(info.animationReady == true))
    return node, shallowCopy(info), info.animationReady == true
end


function DerwenFieldPastures.resetTransientRLRMVisualBinding(animal, deleteCurrentVisual)
    if animal == nil or type(animal.createVisual) ~= "function" or type(animal.deleteVisual) ~= "function" then
        return false
    end

    -- RLRM uses id/idFull/visualAnimalIndex only as an engine-husbandry visual
    -- binding. Persistent animal identity remains farmId + uniqueId and all
    -- biology/genetics stay on the authoritative Animal object. Temporary
    -- Freeform husbandries must therefore return this binding to RLRM's neutral
    -- state before the same animal can create a fresh live visual elsewhere.
    if deleteCurrentVisual == true and animal.visualAnimal ~= nil then
        pcall(animal.deleteVisual, animal)
    end
    animal.id = "0-0"
    animal.idFull = "0-0"
    animal.visualAnimalIndex = nil
    return true
end

function DerwenFieldPastures.resetSessionRLRMVisualBindings(session, reason)
    if session == nil or session.storedClusters == nil then
        return 0
    end
    local resetCount = 0
    for _, animal in ipairs(session.storedClusters) do
        if DerwenFieldPastures.resetTransientRLRMVisualBinding(animal, true) then
            resetCount = resetCount + 1
        end
    end
    if resetCount > 0 then
        dbg("Reset %d transient RLRM visual binding(s) for %s before %s.", resetCount, getSessionLocationText(session), tostring(reason or "native visual rebuild"))
    end
    return resetCount
end

local function deleteNativeFieldHusbandries(session)
    if session == nil or session.nativeVisualHusbandries == nil then
        return
    end

    for _, record in ipairs(session.nativeVisualHusbandries) do
        if record.husbandry ~= nil then
            local husbandry = record.husbandry

            if record.containsRLRMAnimals == true and type(husbandry.animalIdToCluster) == "table" then
                -- RLRM deleteHusbandry() deletes every visual still present in its
                -- mapping, even if the authoritative animal has already moved to a
                -- destination trailer/husbandry. Release only bindings that still
                -- point at this temporary Freeform engine husbandry, then clear the
                -- mapping so teardown cannot delete a newly-created destination visual.
                for husbandryIndex, animalIds in pairs(husbandry.animalIdToCluster) do
                    if type(animalIds) == "table" then
                        local engineHusbandryId = husbandry.husbandryIds ~= nil and husbandry.husbandryIds[husbandryIndex] or husbandry.husbandryId
                        for animalId, animal in pairs(animalIds) do
                            if engineHusbandryId ~= nil and engineHusbandryId ~= 0 and removeHusbandryAnimal ~= nil then
                                pcall(removeHusbandryAnimal, engineHusbandryId, animalId)
                            end

                            if animal ~= nil then
                                local expectedFullId = engineHusbandryId ~= nil and tostring(engineHusbandryId) .. "-" .. tostring(animalId) or nil
                                local expectedShortId = tostring(husbandryIndex) .. "-" .. tostring(animalId)
                                local currentFullId = tostring(animal.idFull or "")
                                local stillBoundHere
                                if expectedFullId ~= nil and currentFullId ~= "" and currentFullId ~= "0-0" then
                                    stillBoundHere = currentFullId == expectedFullId
                                else
                                    stillBoundHere = tostring(animal.id or "") == expectedShortId
                                end
                                if stillBoundHere then
                                    DerwenFieldPastures.resetTransientRLRMVisualBinding(animal, true)
                                end
                            end
                        end
                    end
                end
                husbandry.animalIdToCluster = {}
                husbandry.visualAnimalCount = 0
                if type(husbandry.husbandryIdsToVisualAnimalCount) == "table" then
                    for husbandryId, _ in pairs(husbandry.husbandryIdsToVisualAnimalCount) do
                        husbandry.husbandryIdsToVisualAnimalCount[husbandryId] = 0
                    end
                end
            else
                -- Basegame/non-RLRM wrappers can use their normal empty/update path.
                if husbandry.setClusters ~= nil then
                    pcall(husbandry.setClusters, husbandry, {})
                end
                if husbandry.updateVisuals ~= nil then
                    pcall(husbandry.updateVisuals, husbandry)
                end
                if husbandry.update ~= nil then
                    pcall(husbandry.update, husbandry, 0)
                end
            end

            if g_currentMission ~= nil and g_currentMission.husbandrySystem ~= nil and g_currentMission.husbandrySystem.removeClusterHusbandry ~= nil then
                pcall(g_currentMission.husbandrySystem.removeClusterHusbandry, g_currentMission.husbandrySystem, husbandry)
            end
            pcall(husbandry.delete, husbandry)
        end
        if record.navMesh ~= nil and record.navMesh ~= 0 then
            pcall(delete, record.navMesh)
        end
        if record.rootNode ~= nil and record.rootNode ~= 0 and record.rootNode ~= getRootNode() then
            pcall(delete, record.rootNode)
        end
    end

    session.nativeVisualHusbandries = nil
    session.usingNativeVisuals = false
    session.nativeVisualAnimalCount = 0
end

local function getNativeAnimalCollisionMask()
    if CollisionMask ~= nil then
        if g_currentMission ~= nil and g_currentMission.missionDynamicInfo ~= nil and g_currentMission.missionDynamicInfo.isMultiplayer and CollisionMask.ANIMAL_MULTIPLAYER ~= nil then
            return CollisionMask.ANIMAL_MULTIPLAYER
        end
        if CollisionMask.ANIMAL_SINGLEPLAYER ~= nil then
            return CollisionMask.ANIMAL_SINGLEPLAYER
        end
    end
    return 255
end

local function getNativeNavBuildMask()
    local mask = 0
    if CollisionFlag ~= nil then
        if CollisionFlag.TREE ~= nil then
            mask = mask + CollisionFlag.TREE
        end
        if CollisionFlag.ANIMAL_NAV_MESH_BLOCKING ~= nil then
            mask = mask + CollisionFlag.ANIMAL_NAV_MESH_BLOCKING
        end
    end
    if mask == 0 then
        mask = 255
    end
    return mask
end

local function getTerrainYSafe(x, z, fallbackY)
    local ok, y = pcall(getTerrainYAtWorldPosition, x, z, fallbackY or 0)
    if ok and y ~= nil then
        return y
    end
    return fallbackY or 0
end

local function buildNativeFieldContour(session)
    if session == nil then
        return nil
    end

    if isPaddockSession(session) and session.polygon ~= nil and #session.polygon >= 3 then
        local centreX, centreZ = 0, 0
        for _, point in ipairs(session.polygon) do
            centreX = centreX + point.x
            centreZ = centreZ + point.z
        end
        centreX = centreX / #session.polygon
        centreZ = centreZ / #session.polygon

        local contour = {}
        local inset = math.max(0, tonumber(DerwenFieldPastures.PADDOCK_NAV_INSET) or 0.75)
        for _, point in ipairs(session.polygon) do
            local dx = centreX - point.x
            local dz = centreZ - point.z
            local dist = math.sqrt(dx * dx + dz * dz)
            local x, z = point.x, point.z
            if dist > 0.001 then
                local move = math.min(inset, dist * 0.20)
                x = x + dx / dist * move
                z = z + dz / dist * move
            end
            contour[#contour + 1] = x
            contour[#contour + 1] = getTerrainYSafe(x, z, tonumber(session.originY) or 0)
            contour[#contour + 1] = z
        end

        dbg("Native GIANTS paddock nav contour built: paddock=%s vertices=%d area=%.1f", tostring(session.paddockId or session.fieldId), #session.polygon, tonumber(session.areaHa or 0) * 10000)
        return contour
    end

    if session.originX == nil or session.originZ == nil or session.fieldId == nil then
        return nil
    end

    local fieldId = tonumber(session.fieldId)
    local originX = tonumber(session.originX)
    local originZ = tonumber(session.originZ)
    local originY = tonumber(session.originY) or 0
    if fieldId == nil or originX == nil or originZ == nil then
        return nil
    end

    local radius = math.max(35, math.min(170, getSessionSearchRadius(session)))
    local spacing = math.max(6, math.min(12, radius / 7))
    local samples = {}
    local sumX, sumZ, sampleCount = 0, 0, 0

    for gx = -radius, radius, spacing do
        for gz = -radius, radius, spacing do
            local x = originX + gx
            local z = originZ + gz
            if getIsSameField(x, z, fieldId) then
                samples[#samples + 1] = { x = x, z = z }
                sumX = sumX + x
                sumZ = sumZ + z
                sampleCount = sampleCount + 1
            end
        end
    end

    local centreX = originX
    local centreZ = originZ
    if sampleCount > 0 then
        centreX = sumX / sampleCount
        centreZ = sumZ / sampleCount
    end

    if not getIsSameField(centreX, centreZ, fieldId) then
        local fallbackX, fallbackZ = getRandomPointInSession(session)
        if fallbackX ~= nil and fallbackZ ~= nil and getIsSameField(fallbackX, fallbackZ, fieldId) then
            centreX = fallbackX
            centreZ = fallbackZ
        elseif getIsSameField(originX, originZ, fieldId) then
            centreX = originX
            centreZ = originZ
        elseif samples[1] ~= nil then
            centreX = samples[1].x
            centreZ = samples[1].z
        else
            return nil
        end
    end

    local contour = {}
    local segments = 32
    local minEdgeDistance = 4
    local maxProbe = radius

    for i = 1, segments do
        local angle = ((i - 1) / segments) * math.pi * 2
        local dirX = math.sin(angle)
        local dirZ = math.cos(angle)
        local lastValidX = centreX
        local lastValidZ = centreZ
        local foundEdge = false

        local step = 3
        local dist = step
        while dist <= maxProbe do
            local x = centreX + dirX * dist
            local z = centreZ + dirZ * dist
            if getIsSameField(x, z, fieldId) then
                lastValidX = x
                lastValidZ = z
                foundEdge = true
                dist = dist + step
            else
                break
            end
        end

        if foundEdge then
            local edgeDist = MathUtil.vector2Length(lastValidX - centreX, lastValidZ - centreZ)
            local shrink = math.max(minEdgeDistance, edgeDist * 0.90)
            local x = centreX + dirX * shrink
            local z = centreZ + dirZ * shrink

            if not getIsSameField(x, z, fieldId) then
                x = lastValidX
                z = lastValidZ
                for _ = 1, 8 do
                    x = centreX + (x - centreX) * 0.85
                    z = centreZ + (z - centreZ) * 0.85
                    if getIsSameField(x, z, fieldId) then
                        break
                    end
                end
            end

            if getIsSameField(x, z, fieldId) then
                contour[#contour + 1] = x
                contour[#contour + 1] = getTerrainYSafe(x, z, originY)
                contour[#contour + 1] = z
            end
        end
    end

    if #contour < 9 then
        local halfSize = math.min(18, math.max(8, radius * 0.18))
        local points = {
            {-halfSize, -halfSize},
            { halfSize, -halfSize},
            { halfSize,  halfSize},
            {-halfSize,  halfSize}
        }
        contour = {}
        for _, point in ipairs(points) do
            local x = centreX + point[1]
            local z = centreZ + point[2]
            if not getIsSameField(x, z, fieldId) then
                x = centreX + point[1] * 0.35
                z = centreZ + point[2] * 0.35
            end
            contour[#contour + 1] = x
            contour[#contour + 1] = getTerrainYSafe(x, z, originY)
            contour[#contour + 1] = z
        end
    end

    dbg("Native GIANTS field nav contour built: field=%s samples=%d vertices=%d centre=%.1f,%.1f radius=%.1f", tostring(session.fieldId), sampleCount,
        math.floor(#contour / 3), centreX, centreZ, radius)
    return contour
end

function DerwenFieldPastures:rebuildNativeAnimalNavMeshesInPlace(session, reason)
    if session == nil or session.nativeVisualHusbandries == nil or not session.usingNativeVisuals then
        return false, "no live native visual husbandry"
    end
    if buildNavMeshFromContour == nil then
        return false, "GIANTS navmesh rebuild API unavailable"
    end

    local terrainNode = g_terrainNode or (g_currentMission ~= nil and g_currentMission.terrainRootNode or nil)
    local contour = buildNativeFieldContour(session)
    if terrainNode == nil or contour == nil or #contour < 9 then
        return false, "missing terrain or pasture contour"
    end

    local rebuilt = 0
    local failed = 0
    for _, record in ipairs(session.nativeVisualHusbandries) do
        local navMesh = record.navMesh
        if navMesh ~= nil and navMesh ~= 0 and entityExists(navMesh) then
            local attrs = record.navMeshAgentAttributes or {}
            local agentHeight = attrs.height or 1.6
            local agentRadius = attrs.radius or 0.1
            local agentClimb = attrs.maxClimbMeters or 0.9
            local agentSlope = attrs.maxSlope or 0.7853981633974483

            local okBuild, buildResult = pcall(
                buildNavMeshFromContour,
                navMesh,
                contour,
                terrainNode,
                getNativeNavBuildMask(),
                0.25,
                0.2,
                agentHeight,
                agentRadius,
                agentClimb,
                agentSlope,
                25,
                25,
                50,
                1
            )

            if okBuild and buildResult then
                rebuilt = rebuilt + 1
            else
                failed = failed + 1
                logWarning(
                    "In-place native navmesh rebuild failed for %s type=%s after %s; preserving the existing live animal husbandry.",
                    getSessionLocationText(session),
                    tostring(record.animalTypeName or "unknown"),
                    tostring(reason or "pasture obstacle change")
                )
            end
        else
            failed = failed + 1
        end
    end

    if rebuilt > 0 then
        return true, string.format("%d navmesh(es) rebuilt in place, %d failed", rebuilt, failed)
    end
    return false, "no native navmesh could be rebuilt"
end


local function getNativeTypeKey(animalType)
    if animalType == nil then
        return nil
    end
    return tostring(animalType.name or animalType.typeName or animalType.title or animalType.configFilename or "ANIMAL")
end

local function getClusterAnimalCount(cluster)
    if cluster == nil then
        return 0
    end

    if type(cluster.getNumAnimals) == "function" then
        local ok, result = pcall(cluster.getNumAnimals, cluster)
        if ok and result ~= nil then
            return tonumber(result) or 1
        end
    end

    if cluster.isIndividual == true then
        return 1
    end

    return tonumber(cluster.numAnimals or cluster.numAnimalsTotal or cluster.numAnimalsLoaded or cluster.count or 1) or 1
end

local function createNativeFieldHusbandries(session)
    if session == nil or session.storedClusters == nil or #session.storedClusters == 0 then
        return false
    end
    if AnimalClusterHusbandry == nil or createAnimalHusbandry == nil or createNavMesh == nil or buildNavMeshFromContour == nil then
        dbg("Native GIANTS animal husbandry visual API unavailable; native visuals will be retried.")
        return false
    end

    local terrainNode = g_terrainNode or (g_currentMission ~= nil and g_currentMission.terrainRootNode or nil)
    if terrainNode == nil then
        dbg("Native GIANTS animal husbandry visual API has no terrain node; native visuals will be retried.")
        return false
    end

    deleteNativeFieldHusbandries(session)
    if session.containsRLRMAnimals == true or sessionContainsRLRMAnimals(session) then
        DerwenFieldPastures.resetSessionRLRMVisualBindings(session, "RLRM native Freeform visual wrapper creation")
    end

    local groupsByType = {}
    for _, cluster in ipairs(session.storedClusters) do
        local animalType = getAnimalTypeFromCluster(cluster)
        local key = getNativeTypeKey(animalType)
        if key ~= nil and animalType ~= nil and animalType.configFilename ~= nil then
            local group = groupsByType[key]
            if group == nil then
                group = {
                    key = key,
                    animalType = animalType,
                    animalTypeIndex = getAnimalTypeIndexFromCluster(cluster, animalType),
                    animalTypeName = animalType.name or key,
                    configFilename = animalType.configFilename,
                    clusters = {},
                    animalCount = 0
                }
                groupsByType[key] = group
            end
            if group.animalTypeIndex == nil then
                group.animalTypeIndex = getAnimalTypeIndexFromCluster(cluster, animalType)
            end
            table.insert(group.clusters, cluster)
            group.animalCount = group.animalCount + getClusterAnimalCount(cluster)
        else
            logWarning("Native visual group skipped cluster %s because animal type/config could not be resolved.", tostring(cluster ~= nil and cluster.id or "nil"))
        end
    end

    session.nativeVisualHusbandries = {}
    local contour = buildNativeFieldContour(session)
    if contour == nil or #contour < 9 then
        return false
    end

    local createdGroups = 0
    local totalVisuals = 0

    for _, group in pairs(groupsByType) do
        local rootNode = createTransformGroup ~= nil and createTransformGroup(string.format("FieldPasturesNativeVisualRoot_%s_%s", tostring(session.fieldId), tostring(group.key))) or nil
        if rootNode ~= nil and rootNode ~= 0 then
            link(getRootNode(), rootNode)
        else
            rootNode = getRootNode()
        end

        local navMesh = createNavMesh(string.format("FieldPasturesNativeNavMesh_%s_%s", tostring(session.fieldId), tostring(group.key)))
        if navMesh ~= nil and navMesh ~= 0 then
            link(rootNode, navMesh)
            local attrs = group.animalType.navMeshAgentAttributes or {}
            local agentHeight = attrs.height or 1.6
            local agentRadius = attrs.radius or 0.1
            local agentClimb = attrs.maxClimbMeters or 0.9
            local agentSlope = attrs.maxSlope or 0.7853981633974483
            local okBuild, buildResult = pcall(buildNavMeshFromContour, navMesh, contour, terrainNode, getNativeNavBuildMask(), 0.25, 0.2,
                agentHeight, agentRadius, agentClimb, agentSlope, 25, 25, 50, 1)
            local surfaceArea = 0
            if okBuild and buildResult then
                local okArea, area = pcall(getNavMeshSurfaceArea, navMesh)
                if okArea and area ~= nil then
                    surfaceArea = area
                end
            end

            if okBuild and buildResult and surfaceArea > 0 then
                local logicalAnimalCount = group.animalCount or 1
                local maxVisualAnimals = math.max(1, math.min(DerwenFieldPastures.NATIVE_VISUAL_ANIMAL_CAP or 25, logicalAnimalCount))
                local visualPlaceableProxy = createNativeVisualPlaceableProxy(group.animalTypeIndex, session.farmId)
                local husbandry = AnimalClusterHusbandry.new(visualPlaceableProxy, group.animalTypeName, maxVisualAnimals)
                local okCreate, husbandryId = pcall(husbandry.create, husbandry, group.configFilename, navMesh, 10, getNativeAnimalCollisionMask())
                if okCreate and husbandryId ~= nil and husbandryId ~= 0 then
                    if g_currentMission ~= nil and g_currentMission.husbandrySystem ~= nil and g_currentMission.husbandrySystem.addClusterHusbandry ~= nil then
                        pcall(g_currentMission.husbandrySystem.addClusterHusbandry, g_currentMission.husbandrySystem, husbandry)
                    end

                    pcall(husbandry.setClusters, husbandry, group.clusters)
                    table.insert(session.nativeVisualHusbandries, {
                        husbandry = husbandry,
                        husbandryId = husbandryId,
                        navMesh = navMesh,
                        rootNode = rootNode,
                        animalTypeName = group.animalTypeName,
                        clusters = group.clusters,
                        animalCount = logicalAnimalCount,
                        visualAnimalCount = maxVisualAnimals,
                        navMeshAgentAttributes = group.animalType.navMeshAgentAttributes or {},
                        containsRLRMAnimals = session.containsRLRMAnimals == true or sessionContainsRLRMAnimals(session),
                        visualValidationMs = 0,
                        visualValidationComplete = false
                    })
                    createdGroups = createdGroups + 1
                    totalVisuals = totalVisuals + maxVisualAnimals
                    if logicalAnimalCount > maxVisualAnimals then
                        dbg(("Native GIANTS visual husbandry created: field=%s type=%s clusters=%d animals=%d visuals=%d navArea=%.1f. Visual "
                            .. "count capped to avoid GIANTS husbandry limit."), tostring(session.fieldId), tostring(group.animalTypeName),
                            #group.clusters, logicalAnimalCount, maxVisualAnimals, surfaceArea)
                    else
                        dbg("Native GIANTS visual husbandry created: field=%s type=%s clusters=%d animals=%d visuals=%d navArea=%.1f",
                            tostring(session.fieldId), tostring(group.animalTypeName), #group.clusters, logicalAnimalCount, maxVisualAnimals, surfaceArea)
                    end
                else
                    logWarning("Native GIANTS visual husbandry failed for type=%s; legacy/manual fallback is disabled in native-only test mode and the native route will be retried.",
                        tostring(group.animalTypeName))
                    pcall(husbandry.delete, husbandry)
                    pcall(delete, navMesh)
                    if rootNode ~= getRootNode() then pcall(delete, rootNode) end
                end
            else
                logWarning("Native GIANTS visual nav mesh failed for type=%s; ok=%s result=%s area=%.1f", tostring(group.animalTypeName), tostring(okBuild), tostring(buildResult), surfaceArea)
                pcall(delete, navMesh)
                if rootNode ~= getRootNode() then pcall(delete, rootNode) end
            end
        end
    end

    if createdGroups > 0 then
        session.usingNativeVisuals = true
        session.nativeVisualAnimalCount = totalVisuals
        session.visualSheepNodes = {}
        session.visualSheep = {}
        session.visualSheepCount = totalVisuals
        dbg("Native GIANTS field visuals active: field=%s groups=%d visibleAnimals=%d logicalAnimals=%d. Manual cloned visual movement disabled for this session.",
            tostring(session.fieldId), createdGroups, totalVisuals, session.sheepCount or totalVisuals)
        local pastureManager = g_currentMission ~= nil and g_currentMission.DerwenFieldPastures or nil
        if pastureManager ~= nil and pastureManager.updateNativeFeedingPlacesForSession ~= nil then
            pastureManager:updateNativeFeedingPlacesForSession(session, "native husbandry created")
        end
        return true
    end

    deleteNativeFieldHusbandries(session)
    return false
end

local function updateNativeFieldHusbandries(session, dtMs)
    if session == nil or session.nativeVisualHusbandries == nil then
        return
    end

    local requestManualFallback = false

    for _, record in ipairs(session.nativeVisualHusbandries) do
        if record.husbandry ~= nil then
            local okUpdate, updateErr = pcall(record.husbandry.update, record.husbandry, dtMs or 0)
            if not okUpdate then
                logWarning("Native animal visual update failed for field=%s type=%s: %s", tostring(session.fieldId), tostring(record.animalTypeName), tostring(updateErr))
            end

            if record.containsRLRMAnimals and not record.visualValidationComplete then
                record.visualValidationMs = (record.visualValidationMs or 0) + (dtMs or 0)
                if record.visualValidationMs >= 250 then
                    local actualVisuals = 0
                    if record.husbandry.animalIdToCluster ~= nil then
                        for _, _ in pairs(record.husbandry.animalIdToCluster) do
                            actualVisuals = actualVisuals + 1
                        end
                    end

                    if actualVisuals > 0 then
                        record.visualValidationComplete = true
                        dbg("Validated native RLRM visuals: field=%s type=%s actual=%d expected=%d", tostring(session.fieldId), tostring(record.animalTypeName),
                            actualVisuals, tonumber(record.visualAnimalCount) or 0)
                    elseif (tonumber(record.visualAnimalCount) or 0) > 0 then
                        requestManualFallback = true
                    end
                end
            end
        end
    end

    if requestManualFallback then
        session.nativeVisualFallbackRequested = true
    end
end

local function getNativeVisualAnimalPosition(session, fallbackIndex)
    if session == nil or session.nativeVisualHusbandries == nil then
        return nil, nil
    end

    local candidates = {}
    for _, record in ipairs(session.nativeVisualHusbandries) do
        if record.husbandry ~= nil and record.husbandry.animalIdToCluster ~= nil and record.husbandry.getAnimalPosition ~= nil then
            for _, value in pairs(record.husbandry.animalIdToCluster) do
                if value ~= nil then
                    if value.id ~= nil then
                        table.insert(candidates, { husbandry = record.husbandry, clusterId = value.id })
                    elseif type(value) == "table" then
                        for _, animal in pairs(value) do
                            if animal ~= nil then
                                local clusterId = animal.id
                                if clusterId == nil and animal.farmId ~= nil and animal.uniqueId ~= nil then
                                    clusterId = tostring(animal.farmId) .. " " .. tostring(animal.uniqueId)
                                end
                                if clusterId ~= nil then
                                    table.insert(candidates, { husbandry = record.husbandry, clusterId = clusterId })
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    if #candidates == 0 then
        return nil, nil
    end

    local startIndex = math.random(1, #candidates)
    if fallbackIndex ~= nil then
        startIndex = ((math.max(1, math.floor(tonumber(fallbackIndex) or 1)) - 1) % #candidates) + 1
    end

    for offset = 0, #candidates - 1 do
        local candidate = candidates[((startIndex + offset - 1) % #candidates) + 1]
        local ok, x, y, z = pcall(candidate.husbandry.getAnimalPosition, candidate.husbandry, candidate.clusterId)
        if ok and x ~= nil and z ~= nil then
            return x, z
        end
    end

    return nil, nil
end

local function deleteVisualSheep(session)
    if session == nil then
        return
    end

    deleteNativeFieldHusbandries(session)

    if session.visualSheepNodes ~= nil then
        for _, node in ipairs(session.visualSheepNodes) do
            if node ~= nil and node ~= 0 then
                delete(node)
            end
        end
    end

    session.visualSheepNodes = nil
    session.visualSheep = nil
    session.visualSheepCount = 0
end

local function placeVisualNodeInField(session, node)
    if session == nil or node == nil or node == 0 then
        return false
    end

    local x, z = getRandomPointInSession(session)
    if x == nil then
        return false
    end

    local y = getTerrainYAtWorldPosition(x, z, toNumber(session.originY, 0))
    setTranslation(node, x, y, z)
    setRotation(node, 0, math.random() * math.pi * 2, 0)
    setScale(node, DerwenFieldPastures.SHEEP_VISUAL_SCALE, DerwenFieldPastures.SHEEP_VISUAL_SCALE, DerwenFieldPastures.SHEEP_VISUAL_SCALE)
    return true
end

local function assignVisualSheepTarget(session, sheep)
    if session == nil or sheep == nil then
        return false
    end

    if math.random() > DerwenFieldPastures.SHEEP_VISUAL_WALK_CHANCE then
        sheep.targetX = nil
        sheep.targetZ = nil
        sheep.pauseMs = math.random(DerwenFieldPastures.SHEEP_VISUAL_MIN_PAUSE_MS, DerwenFieldPastures.SHEEP_VISUAL_MAX_PAUSE_MS)
        playVisualSheepAnimation(sheep, "graze")
        return true
    end

    local currentX, _, currentZ = nil, nil, nil
    if sheep.node ~= nil and sheep.node ~= 0 then
        currentX, _, currentZ = getWorldTranslation(sheep.node)
    end

    if currentX ~= nil and currentZ ~= nil then
        for _ = 1, DerwenFieldPastures.SEARCH_ATTEMPTS do
            local angle = math.random() * math.pi * 2
            local radius = randomFloat(DerwenFieldPastures.SHEEP_VISUAL_MIN_WALK_DISTANCE, DerwenFieldPastures.SHEEP_VISUAL_MAX_WALK_DISTANCE)
            local x = currentX + math.sin(angle) * radius
            local z = currentZ + math.cos(angle) * radius
            if getIsPointInSession(session, x, z) then
                sheep.targetX = x
                sheep.targetZ = z
                sheep.pauseMs = 0
                sheep.speed = DerwenFieldPastures.SHEEP_VISUAL_MOVE_SPEED * randomFloat(0.80, 1.20)
                sheep.walkAnimSpeed = randomFloat(0.78, 1.02)
                return true
            end
        end
    end

    local x, z = getRandomPointInSession(session)
    if x == nil then
        return false
    end

    sheep.targetX = x
    sheep.targetZ = z
    sheep.pauseMs = 0
    sheep.speed = DerwenFieldPastures.SHEEP_VISUAL_MOVE_SPEED * randomFloat(0.80, 1.20)
    sheep.walkAnimSpeed = randomFloat(0.78, 1.02)
    return true
end
local function canUseNativeVisualHusbandryForSession(session)
    local realisticLivestockLoaded = g_modIsLoaded ~= nil
        and (g_modIsLoaded["FS25_RealisticLivestock"] == true or g_modIsLoaded["FS25_RealisticLivestockRM"] == true)
    if not realisticLivestockLoaded then return true end

    for _, storedCluster in ipairs(session ~= nil and session.storedClusters or {}) do
        if type(storedCluster.createVisual) ~= "function" or type(storedCluster.deleteVisual) ~= "function" then
            return false
        end
    end
    return true
end

local function spawnVisualSheep(session, cluster)
    if session == nil or not isMapReadyForFieldQueries() then
        return false
    end

    deleteVisualSheep(session)

    local containsRLRMAnimals = session.containsRLRMAnimals == true or sessionContainsRLRMAnimals(session)
    local nativeVisualContractAvailable = canUseNativeVisualHusbandryForSession(session)
    if not nativeVisualContractAvailable then
        if session.nativeVisualContractFailureLogged ~= true then
            session.nativeVisualContractFailureLogged = true
            logWarning(("Stored pasture animals in %s do not expose the native GIANTS/RLRM visual lifecycle. Freeform Pastures no longer provides a "
                .. "substitute/manual animal renderer; the native route will be retried."), getSessionLocationText(session))
        end
        return false
    end

    if createNativeFieldHusbandries(session) then
        if containsRLRMAnimals then
            logInfo(("RLRM-compatible animal session detected in %s; using the authoritative RLRM native visual wrapper so individual breed, age, "
                .. "variation and ear-tag visuals are preserved."), getSessionLocationText(session))
        end
        return true
    end

    if session.nativeVisualFailureLogged ~= true then
        session.nativeVisualFailureLogged = true
        logWarning("Native GIANTS/RLRM animal visuals are unavailable for %s. Freeform Pastures will retry the native route; no substitute/manual animal will be rendered.",
            getSessionLocationText(session))
    end
    return false
end

local function updateVisualSheepMovement(session, dtMs)
    if session == nil or session.visualSheep == nil then
        return
    end

    local dtSeconds = (dtMs or 0) / 1000
    if dtSeconds <= 0 then
        return
    end

    for _, sheep in ipairs(session.visualSheep) do
        local node = sheep.node
        if node ~= nil and node ~= 0 then
            if sheep.canMoveVisual == false then
                sheep.targetX = nil
                sheep.targetZ = nil
                sheep.pauseMs = math.max(1000, sheep.pauseMs or DerwenFieldPastures.SHEEP_VISUAL_MAX_PAUSE_MS)
            elseif sheep.pauseMs ~= nil and sheep.pauseMs > 0 then
                sheep.pauseMs = math.max(0, sheep.pauseMs - (dtMs or 0))
                if sheep.pauseMs <= 0 then
                    assignVisualSheepTarget(session, sheep)
                else
                    playVisualSheepAnimation(sheep, "graze")
                end
            end

            if sheep.targetX ~= nil and sheep.targetZ ~= nil then
                local x, y, z = getWorldTranslation(node)
                local dx = sheep.targetX - x
                local dz = sheep.targetZ - z
                local dist = math.sqrt(dx * dx + dz * dz)

                if dist <= DerwenFieldPastures.SHEEP_VISUAL_TARGET_REACHED_DISTANCE then
                    sheep.targetX = nil
                    sheep.targetZ = nil
                    sheep.pauseMs = math.random(DerwenFieldPastures.SHEEP_VISUAL_MIN_PAUSE_MS, DerwenFieldPastures.SHEEP_VISUAL_MAX_PAUSE_MS)
                    playVisualSheepAnimation(sheep, "graze")
                elseif dist > 0.001 then
                    local step = math.min(dist, (sheep.speed or DerwenFieldPastures.SHEEP_VISUAL_MOVE_SPEED) * dtSeconds)
                    local nx = x + (dx / dist) * step
                    local nz = z + (dz / dist) * step

                    if getIsPointInSession(session, nx, nz) then
                        local ny = getTerrainYAtWorldPosition(nx, nz, y)
                        local yaw = getYawFromDirection(dx, dz)
                        setTranslation(node, nx, ny, nz)
                        setRotation(node, 0, yaw, 0)
                        playVisualSheepAnimation(sheep, "walk")
                    else
                        sheep.targetX = nil
                        sheep.targetZ = nil
                        sheep.pauseMs = math.random(DerwenFieldPastures.SHEEP_VISUAL_MIN_PAUSE_MS, DerwenFieldPastures.SHEEP_VISUAL_MAX_PAUSE_MS)
                        playVisualSheepAnimation(sheep, "graze")
                    end
                end
            end
        end
    end
end

local function refreshVisualSheepTargets(session)
    if session == nil or session.visualSheep == nil then
        return
    end

    for _, sheep in ipairs(session.visualSheep) do
        if sheep.targetX == nil and (sheep.pauseMs == nil or sheep.pauseMs <= 0) then
            assignVisualSheepTarget(session, sheep)
        end
    end
end

function getVisualSheepPositionForDamage(session, fallbackIndex)
    local nativeX, nativeZ = getNativeVisualAnimalPosition(session, fallbackIndex)
    if nativeX ~= nil and nativeZ ~= nil then
        return nativeX, nativeZ
    end

    if session ~= nil and session.visualSheep ~= nil and #session.visualSheep > 0 then
        local idx = math.random(1, #session.visualSheep)
        local sheep = session.visualSheep[idx]
        if sheep ~= nil and sheep.node ~= nil and sheep.node ~= 0 then
            local x, _, z = getWorldTranslation(sheep.node)
            return x, z
        end
    end

    return getRandomPointInSession(session)
end

local function isOwnedByCurrentFarm(x, z)
    local currentFarmId = getCurrentFarmId()
    local authorised, ownerFarmId = hasFarmAgriculturalAuthority(x, z, currentFarmId)
    return authorised, ownerFarmId, currentFarmId
end

local function formatPct(value)
    return string.format("%.1f%%", math.max(0, math.min(100, value or 0)))
end

local function getSafeMissionTime()
    if g_currentMission ~= nil and g_currentMission.time ~= nil then
        return g_currentMission.time
    end

    if g_time ~= nil then
        return g_time
    end

    return 0
end

-- Use the environment clock so feed and health follow accelerated game time and sleeping.
local function getFieldPasturesGameTime()
    local environment = g_currentMission ~= nil and g_currentMission.environment or nil
    if environment == nil then
        return nil
    end

    local day = tonumber(environment.currentMonotonicDay)
    if day == nil then
        day = tonumber(environment.currentDay)
    end
    local dayTime = tonumber(environment.dayTime)

    if day == nil or dayTime == nil then
        return nil
    end

    return day * DerwenFieldPastures.MS_PER_GAME_DAY + math.max(0, dayTime)
end

local function getFieldPasturesDayIndex(missionTime)
    local environment = g_currentMission ~= nil and g_currentMission.environment or nil
    if environment ~= nil then
        local day = tonumber(environment.currentMonotonicDay)
        if day == nil then
            day = tonumber(environment.currentDay)
        end
        if day ~= nil then
            return math.floor(math.max(0, day))
        end
    end

    missionTime = tonumber(missionTime) or getSafeMissionTime()
    return math.floor(math.max(0, missionTime) / DerwenFieldPastures.MS_PER_GAME_DAY)
end

local function getGrazingElapsedHours(session, intervalMs)
    local gameTime = getFieldPasturesGameTime()
    if gameTime ~= nil then
        local elapsedMs = 0
        if session ~= nil then
            local last = tonumber(session.lastGrazingGameTime)
            if last ~= nil and gameTime >= last then
                elapsedMs = math.max(0, gameTime - last)
            end
            session.lastGrazingGameTime = gameTime
        end
        return elapsedMs / 3600000
    end

    local now = getSafeMissionTime()
    local elapsedMs = tonumber(intervalMs) or DerwenFieldPastures.GRAZE_INTERVAL_MS
    if session ~= nil and now ~= nil and now > 0 then
        local last = tonumber(session.lastGrazingMissionTime)
        if last ~= nil and last > 0 and now >= last then
            elapsedMs = math.max(0, now - last)
        end
        session.lastGrazingMissionTime = now
    end

    if elapsedMs < 0 then
        elapsedMs = 0
    end
    return elapsedMs / 3600000
end


function DerwenFieldPastures.getGrazingAnimalAuthority(cluster)
    if cluster == nil then
        return "unknown"
    end

    -- RLRM individual animals expose genetics plus the individual weight/health
    -- lifecycle. Basegame AnimalClusters do not expose the genetics table.
    if type(cluster.genetics) == "table" and cluster.uniqueId ~= nil and type(cluster.updateWeight) == "function" then
        return "RLRM"
    end

    return "GIANTS"
end

function DerwenFieldPastures.getGrazingAnimalSubType(cluster)
    if cluster == nil then
        return nil
    end

    if type(cluster.getSubType) == "function" then
        local ok, subType = pcall(cluster.getSubType, cluster)
        if ok and type(subType) == "table" then
            return subType
        end
    end

    if type(cluster.subType) == "table" then
        return cluster.subType
    end

    return nil
end

function DerwenFieldPastures.getGrazingAnimalSubTypeName(cluster)
    local subType = DerwenFieldPastures.getGrazingAnimalSubType(cluster)
    if subType ~= nil then
        return tostring(subType.name or subType.type or subType.subType or "UNKNOWN")
    end

    if cluster ~= nil and cluster.subType ~= nil and type(cluster.subType) ~= "table" then
        return tostring(cluster.subType)
    end

    return "UNKNOWN"
end

function DerwenFieldPastures.getGrazingAnimalHealthFactor(cluster)
    if cluster == nil then
        return nil
    end

    if type(cluster.getHealthFactor) == "function" then
        local ok, value = pcall(cluster.getHealthFactor, cluster)
        value = ok and tonumber(value) or nil
        if value ~= nil then
            return math.max(0, math.min(1, value))
        end
    end

    local health = tonumber(cluster.health)
    if health ~= nil then
        if health > 1 then
            health = health / 100
        end
        return math.max(0, math.min(1, health))
    end

    return nil
end

function DerwenFieldPastures.getGrazingAnimalWeightKg(cluster)
    if cluster == nil then
        return nil
    end

    local weight = tonumber(cluster.weight)
    if weight ~= nil then
        return math.max(0, weight)
    end

    if type(cluster.getWeight) == "function" then
        local ok, value = pcall(cluster.getWeight, cluster)
        value = ok and tonumber(value) or nil
        if value ~= nil then
            return math.max(0, value)
        end
    end

    return nil
end

function DerwenFieldPastures.getGrazingAnimalGeneticProductivity(cluster)
    if cluster ~= nil and type(cluster.genetics) == "table" then
        return tonumber(cluster.genetics.productivity)
    end
    return nil
end

function DerwenFieldPastures.getGrazingAnimalHealthThreshold(cluster)
    local subType = DerwenFieldPastures.getGrazingAnimalSubType(cluster)
    if subType ~= nil then
        return tonumber(subType.healthThresholdFactor)
    end
    return nil
end

function DerwenFieldPastures.getGrazingAnimalCount(cluster)
    if cluster == nil then
        return 0
    end
    return math.max(0, tonumber(cluster.numAnimals) or 1)
end

function DerwenFieldPastures.getGrazingAnimalPalletOutput(cluster)
    if cluster == nil or type(cluster.getOutput) ~= "function" then
        return nil
    end

    -- RLRM owns the per-animal output calculation. Freeform only reads the
    -- already-calculated value; it never writes genetics, output or pallet state.
    if DerwenFieldPastures.getGrazingAnimalAuthority(cluster) ~= "RLRM" then
        return nil
    end

    local ok, output = pcall(cluster.getOutput, cluster, "pallets")
    output = ok and tonumber(output) or nil
    if output == nil then
        return nil
    end

    local subType = DerwenFieldPastures.getGrazingAnimalSubType(cluster)
    local pallets = subType ~= nil and type(subType.output) == "table" and subType.output.pallets or nil
    if pallets == nil then
        return nil
    end

    local fillTypeIndex = tonumber(pallets.fillType)
    local fillTypeName = nil
    if fillTypeIndex ~= nil and g_fillTypeManager ~= nil and g_fillTypeManager.getFillTypeNameByIndex ~= nil then
        local nameOk, resolvedName = pcall(g_fillTypeManager.getFillTypeNameByIndex, g_fillTypeManager, fillTypeIndex)
        if nameOk and resolvedName ~= nil then
            fillTypeName = tostring(resolvedName)
        end
    end

    fillTypeName = fillTypeName or (fillTypeIndex ~= nil and tostring(fillTypeIndex) or "PALLETS")
    return math.max(0, output), fillTypeIndex, fillTypeName
end

function DerwenFieldPastures.captureGrazingProductionSnapshot(session, animalFactor)
    local snapshot = {
        authority = "none",
        animalCount = 0,
        outputAnimalCount = 0,
        animalFactor = math.max(0, math.min(1, tonumber(animalFactor) or 1)),
        byFillType = {},
        animals = {}
    }

    if session == nil or type(session.storedClusters) ~= "table" then
        return snapshot
    end

    local rlrmAnimals = 0
    for index, cluster in ipairs(session.storedClusters) do
        local count = DerwenFieldPastures.getGrazingAnimalCount(cluster)
        snapshot.animalCount = snapshot.animalCount + count
        if DerwenFieldPastures.getGrazingAnimalAuthority(cluster) == "RLRM" then
            rlrmAnimals = rlrmAnimals + count
        end

        local rawRate, fillTypeIndex, fillTypeName = DerwenFieldPastures.getGrazingAnimalPalletOutput(cluster)
        if rawRate ~= nil then
            local key = fillTypeIndex ~= nil and tostring(fillTypeIndex) or tostring(fillTypeName)
            local row = snapshot.byFillType[key]
            if row == nil then
                row = {
                    fillTypeIndex = fillTypeIndex,
                    fillTypeName = fillTypeName,
                    rawLitresPerHour = 0,
                    effectiveLitresPerHour = 0,
                    animalCount = 0
                }
                snapshot.byFillType[key] = row
            end

            local weightedRawRate = rawRate * count
            row.rawLitresPerHour = row.rawLitresPerHour + weightedRawRate
            row.effectiveLitresPerHour = row.effectiveLitresPerHour + weightedRawRate * snapshot.animalFactor
            row.animalCount = row.animalCount + count
            snapshot.outputAnimalCount = snapshot.outputAnimalCount + count

            snapshot.animals[#snapshot.animals + 1] = {
                index = index,
                count = count,
                subTypeName = DerwenFieldPastures.getGrazingAnimalSubTypeName(cluster),
                fillTypeName = fillTypeName,
                rawLitresPerHour = rawRate,
                geneticProductivity = DerwenFieldPastures.getGrazingAnimalGeneticProductivity(cluster)
            }
        end
    end

    if rlrmAnimals > 0 then
        snapshot.authority = "RLRM"
    end

    return snapshot
end

function DerwenFieldPastures:processVirtualProductionValidation(session, elapsedHours, animalFactor)
    if session == nil then
        return
    end

    elapsedHours = math.max(0, tonumber(elapsedHours) or 0)
    if elapsedHours <= 0 then
        return
    end

    local snapshot = DerwenFieldPastures.captureGrazingProductionSnapshot(session, animalFactor)
    session.lastProductionSnapshot = snapshot
    session.virtualProductionByFillType = session.virtualProductionByFillType or {}
    session.virtualProductionElapsedHours = math.max(0, tonumber(session.virtualProductionElapsedHours) or 0) + elapsedHours

    for key, row in pairs(snapshot.byFillType) do
        local accumulator = session.virtualProductionByFillType[key]
        if accumulator == nil then
            accumulator = {
                fillTypeIndex = row.fillTypeIndex,
                fillTypeName = row.fillTypeName,
                litres = 0
            }
            session.virtualProductionByFillType[key] = accumulator
        end
        accumulator.fillTypeIndex = row.fillTypeIndex
        accumulator.fillTypeName = row.fillTypeName
        accumulator.litres = math.max(0, tonumber(accumulator.litres) or 0) + row.effectiveLitresPerHour * elapsedHours
    end
end

function DerwenFieldPastures.captureGrazingAnimalOutcomeSnapshot(session)
    local snapshot = {
        animalCount = 0,
        rlrmCount = 0,
        giantsCount = 0,
        healthWeighted = 0,
        healthCount = 0,
        weightWeighted = 0,
        weightCount = 0,
        productivityWeighted = 0,
        productivityCount = 0,
        thresholdWeighted = 0,
        thresholdCount = 0
    }

    if session == nil or type(session.storedClusters) ~= "table" then
        snapshot.authority = "none"
        return snapshot
    end

    for _, cluster in ipairs(session.storedClusters) do
        local count = DerwenFieldPastures.getGrazingAnimalCount(cluster)
        if count > 0 then
            snapshot.animalCount = snapshot.animalCount + count

            local authority = DerwenFieldPastures.getGrazingAnimalAuthority(cluster)
            if authority == "RLRM" then
                snapshot.rlrmCount = snapshot.rlrmCount + count
            elseif authority == "GIANTS" then
                snapshot.giantsCount = snapshot.giantsCount + count
            end

            local health = DerwenFieldPastures.getGrazingAnimalHealthFactor(cluster)
            if health ~= nil then
                snapshot.healthWeighted = snapshot.healthWeighted + health * count
                snapshot.healthCount = snapshot.healthCount + count
            end

            local weight = DerwenFieldPastures.getGrazingAnimalWeightKg(cluster)
            if weight ~= nil then
                snapshot.weightWeighted = snapshot.weightWeighted + weight * count
                snapshot.weightCount = snapshot.weightCount + count
            end

            local productivity = DerwenFieldPastures.getGrazingAnimalGeneticProductivity(cluster)
            if productivity ~= nil then
                snapshot.productivityWeighted = snapshot.productivityWeighted + productivity * count
                snapshot.productivityCount = snapshot.productivityCount + count
            end

            local threshold = DerwenFieldPastures.getGrazingAnimalHealthThreshold(cluster)
            if threshold ~= nil then
                snapshot.thresholdWeighted = snapshot.thresholdWeighted + threshold * count
                snapshot.thresholdCount = snapshot.thresholdCount + count
            end
        end
    end

    if snapshot.rlrmCount > 0 and snapshot.giantsCount == 0 then
        snapshot.authority = "RLRM"
    elseif snapshot.giantsCount > 0 and snapshot.rlrmCount == 0 then
        snapshot.authority = "GIANTS"
    elseif snapshot.rlrmCount > 0 and snapshot.giantsCount > 0 then
        snapshot.authority = "mixed"
    else
        snapshot.authority = "unknown"
    end

    if snapshot.healthCount > 0 then
        snapshot.averageHealth = snapshot.healthWeighted / snapshot.healthCount
    end
    if snapshot.weightCount > 0 then
        snapshot.averageWeightKg = snapshot.weightWeighted / snapshot.weightCount
    end
    if snapshot.productivityCount > 0 then
        snapshot.averageGeneticProductivity = snapshot.productivityWeighted / snapshot.productivityCount
    end
    if snapshot.thresholdCount > 0 then
        snapshot.averageHealthThreshold = snapshot.thresholdWeighted / snapshot.thresholdCount
    end

    return snapshot
end

local function updateGrazingAnimalHealth(session, animalFactor, elapsedHours)
    if g_server == nil or session == nil or session.storedClusters == nil or #session.storedClusters == 0 then
        return 0, 0
    end

    elapsedHours = math.max(0, tonumber(elapsedHours) or 0)
    if elapsedHours <= 0 then
        return 0, 0
    end

    animalFactor = math.max(0, math.min(1, tonumber(animalFactor) or 0))

    local pendingHours = math.max(0, tonumber(session.healthPendingHours) or 0) + elapsedHours
    local pendingFactorHours = math.max(0, tonumber(session.healthPendingFactorHours) or 0) + animalFactor * elapsedHours
    local updateCount = math.floor(pendingHours + 0.000001)

    if updateCount <= 0 then
        session.healthPendingHours = pendingHours
        session.healthPendingFactorHours = pendingFactorHours
        session.lastNutritionFoodFactor = animalFactor
        session.pendingAnimalFactor = pendingHours > 0 and math.max(0, math.min(1, pendingFactorHours / pendingHours)) or animalFactor
        return 0, 0
    end

    local averageAnimalFactor = math.max(0, math.min(1, pendingFactorHours / math.max(0.000001, pendingHours)))
    local maximumCatchupUpdates = 168
    if updateCount > maximumCatchupUpdates then
        if session.healthCatchupWarningShown ~= true then
            session.healthCatchupWarningShown = true
            logWarning("%s has more than %d pending animal-health hours. Freeform Pastures will process them over several updates.", getSessionLocationText(session), maximumCatchupUpdates)
        end
        updateCount = maximumCatchupUpdates
    else
        session.healthCatchupWarningShown = false
    end

    local successfulUpdates = 0
    local failedUpdates = 0
    local missingMethod = false
    local beforeSnapshot = DerwenFieldPastures.captureGrazingAnimalOutcomeSnapshot(session)

    for _ = 1, updateCount do
        for _, cluster in ipairs(session.storedClusters) do
            if cluster ~= nil and type(cluster.updateHealth) == "function" then
                local ok, err = pcall(cluster.updateHealth, cluster, averageAnimalFactor)
                if ok then
                    successfulUpdates = successfulUpdates + 1
                else
                    failedUpdates = failedUpdates + 1
                    if session.healthUpdateWarningShown ~= true then
                        session.healthUpdateWarningShown = true
                        logWarning("Could not update grazing animal health in %s: %s", getSessionLocationText(session), tostring(err))
                    end
                end
            else
                missingMethod = true
            end
        end
    end

    local afterSnapshot = DerwenFieldPastures.captureGrazingAnimalOutcomeSnapshot(session)
    session.lastAnimalAuthority = afterSnapshot.authority or beforeSnapshot.authority or "unknown"
    session.lastHealthBeforeFactor = beforeSnapshot.averageHealth
    session.lastHealthAfterFactor = afterSnapshot.averageHealth
    session.lastHealthDeltaFactor = (afterSnapshot.averageHealth ~= nil and beforeSnapshot.averageHealth ~= nil) and (afterSnapshot.averageHealth - beforeSnapshot.averageHealth) or nil
    session.lastWeightBeforeKg = beforeSnapshot.averageWeightKg
    session.lastWeightAfterKg = afterSnapshot.averageWeightKg
    session.lastWeightDeltaKg = (afterSnapshot.averageWeightKg ~= nil and beforeSnapshot.averageWeightKg ~= nil) and (afterSnapshot.averageWeightKg - beforeSnapshot.averageWeightKg) or nil
    session.lastAverageHealthThreshold = afterSnapshot.averageHealthThreshold or beforeSnapshot.averageHealthThreshold
    session.lastAverageGeneticProductivity = afterSnapshot.averageGeneticProductivity or beforeSnapshot.averageGeneticProductivity

    if missingMethod and session.healthMethodMissingWarningShown ~= true then
        session.healthMethodMissingWarningShown = true
        logWarning("One or more stored animal clusters in %s do not expose updateHealth(foodFactor); their health cannot be changed while grazing.", getSessionLocationText(session))
    end

    session.healthPendingHours = math.max(0, pendingHours - updateCount)
    session.healthPendingFactorHours = math.max(0, pendingFactorHours - averageAnimalFactor * updateCount)
    session.pendingAnimalFactor = session.healthPendingHours > 0 and math.max(0, math.min(1, session.healthPendingFactorHours / session.healthPendingHours)) or nil
    session.lastNutritionFoodFactor = averageAnimalFactor
    session.lastAppliedAnimalFactor = averageAnimalFactor
    session.healthUpdateCount = (tonumber(session.healthUpdateCount) or 0) + updateCount

    dbg("Animal factor location=%s hours=%d factor=%.3f authority=%s clusterUpdates=%d failed=%d health=%.1f%%->%.1f%% weight=%.2fkg->%.2fkg pending=%.3fh",
        getSessionLocationText(session), updateCount, averageAnimalFactor, tostring(session.lastAnimalAuthority or "unknown"), successfulUpdates,
        failedUpdates, (tonumber(session.lastHealthBeforeFactor) or 0) * 100, (tonumber(session.lastHealthAfterFactor) or 0) * 100,
        tonumber(session.lastWeightBeforeKg) or 0, tonumber(session.lastWeightAfterKg) or 0, session.healthPendingHours or 0)
    return successfulUpdates, failedUpdates
end

local function seedRandomSafe()
    local seed = getSafeMissionTime()

    if seed == nil or seed == 0 then
        seed = 12345
    end

    math.randomseed(math.floor(seed))
end


local getAnimalCountFromClusters
local getClusterDebugText

local function xmlSetValueSafe(xmlFile, key, value)
    if xmlFile == nil or key == nil then
        return false
    end

    if type(xmlFile) == "table" and xmlFile.setValue ~= nil then
        local ok = pcall(xmlFile.setValue, xmlFile, key, value)
        if ok then return true end
    end

    if type(xmlFile) == "table" then
        local ok = false
        if type(value) == "number" then
            if math.floor(value) == value and xmlFile.setInt ~= nil then
                ok = pcall(xmlFile.setInt, xmlFile, key, value)
            elseif xmlFile.setFloat ~= nil then
                ok = pcall(xmlFile.setFloat, xmlFile, key, value)
            elseif xmlFile.setString ~= nil then
                ok = pcall(xmlFile.setString, xmlFile, key, tostring(value))
            end
        elseif type(value) == "boolean" then
            if xmlFile.setBool ~= nil then
                ok = pcall(xmlFile.setBool, xmlFile, key, value)
            elseif xmlFile.setString ~= nil then
                ok = pcall(xmlFile.setString, xmlFile, key, tostring(value))
            end
        else
            if xmlFile.setString ~= nil then
                ok = pcall(xmlFile.setString, xmlFile, key, tostring(value))
            end
        end

        if ok then return true end
    end

    if type(xmlFile) == "number" then
        if type(value) == "number" then
            if math.floor(value) == value and setXMLInt ~= nil then
                pcall(setXMLInt, xmlFile, key, value)
                return true
            elseif setXMLFloat ~= nil then
                pcall(setXMLFloat, xmlFile, key, value)
                return true
            end
        elseif type(value) == "boolean" and setXMLBool ~= nil then
            pcall(setXMLBool, xmlFile, key, value)
            return true
        elseif setXMLString ~= nil then
            pcall(setXMLString, xmlFile, key, tostring(value))
            return true
        end
    end

    return false
end

local function xmlGetValueSafe(xmlFile, key, fallback)
    if xmlFile == nil or key == nil then
        return fallback
    end

    if type(xmlFile) == "table" and xmlFile.getValue ~= nil then
        local ok, value = pcall(xmlFile.getValue, xmlFile, key, fallback)
        if ok and value ~= nil then
            return value
        end
    end

    if type(xmlFile) == "table" then
        local fn = nil
        if type(fallback) == "number" then
            fn = math.floor(fallback) == fallback and xmlFile.getInt or xmlFile.getFloat
        elseif type(fallback) == "boolean" then
            fn = xmlFile.getBool
        else
            fn = xmlFile.getString
        end

        if fn ~= nil then
            local ok, value = pcall(fn, xmlFile, key, fallback)
            if ok and value ~= nil then
                return value
            end
        end
    end

    if type(xmlFile) == "number" then
        local fn = nil
        if type(fallback) == "number" then
            fn = math.floor(fallback) == fallback and getXMLInt or getXMLFloat
        elseif type(fallback) == "boolean" then
            fn = getXMLBool
        else
            fn = getXMLString
        end

        if fn ~= nil then
            local ok, value = pcall(fn, xmlFile, key)
            if ok and value ~= nil then
                return value
            end
        end
    end

    return fallback
end




local fieldPasturesXMLSchema = nil

local function getFieldPasturesXMLSchema()
    if fieldPasturesXMLSchema ~= nil then
        return fieldPasturesXMLSchema
    end
    if XMLSchema == nil or XMLSchema.new == nil or XMLValueType == nil then
        return nil
    end

    local schema = XMLSchema.new("fieldPasturesPersistence")
    local function reg(valueType, path)
        schema:register(valueType, path, "Freeform Pastures persistence value")
    end

    reg(XMLValueType.STRING, "fieldPastures#version")
    reg(XMLValueType.INT, "fieldPastures#sessionCount")
    reg(XMLValueType.INT, "fieldPastures#assessmentSiteSerial")
    reg(XMLValueType.FLOAT, "fieldPastures#benefitMultiplier")

    local base = "fieldPastures.session(?)"
    local stringFields = {
        "locationType", "fruitName", "spwProfileId", "assessmentSiteId",
        "vegetationBushLayers", "vegetationUnresolvedBushLayers", "sourceTrailerName"
    }
    local intFields = {
        "fieldId", "paddockId", "syntheticClosure", "farmId", "sheepCount",
        "fruitTypeIndex", "vegetationScanVersion", "forageYieldModelVersion", "bushPatchesDepleted", "nextBushDepletionIndex",
        "seasonalAvailabilityInitialised", "seasonalPeriod", "spwCapacityApplied",
        "vegetationTreeCount", "vegetationTreeOverlapCount", "vegetationTreeManagerCount",
        "vegetationBushSamples", "vegetationInsideSamples", "vegetationSampleStep",
        "dailyIntakeDayIndex", "dailyWaterDayIndex", "dailyStrawDayIndex", "healthUpdateCount", "damagePatches", "fertilityApplied",
        "fertilityAttempted", "fertilityPatches", "weedPatches", "growthState",
        "polygonCount", "clusterCount", "nativeAnimalStorage"
    }
    local floatFields = {
        "totalAreaSqm", "forageAreaSqm", "forageRatio", "ownedRatio", "gateGapDistance",
        "areaHa", "originX", "originY", "originZ", "searchRadius", "baseTotalFeedLitres",
        "totalFeedLitres", "remainingFeedLitres", "baseGrassFeedLitres", "grassFeedLitres",
        "remainingGrassFeedLitres", "baseBrowseFeedLitres", "browseFeedLitres",
        "remainingBrowseFeedLitres", "totalConsumedGrassLitres", "totalConsumedBrowseLitres",
        "totalConsumedBushBrowseLitres", "bushDepletionCreditLitres", "seasonalGrassCapacityLitres",
        "seasonalBrowseCapacityLitres", "spwCapacityFactor", "spwCondition", "spwWetness",
        "spwPoaching", "spwWelfare", "spwShelter", "vegetationTreeDensityPerHa",
        "vegetationTreeCoverage", "vegetationCanopyAreaSqm", "vegetationBushRatio",
        "vegetationBushAreaSqm", "vegetationEffectiveBushRatio", "vegetationBrowseBushAreaSqm",
        "vegetationBushBrowseCapacityLitres", "vegetationTreeBrowseCapacityLitres",
        "vegetationTotalBrowseCapacityLitres", "vegetationShelterScore", "vegetationSurveyedAt",
        "feedPercent", "dailyIntakeUsedLitres", "dailySheepIntakeUsedLitres", "dailyCattleIntakeUsedLitres", "totalConsumedLitres", "dailyWaterUsedLitres",
            "totalWaterConsumedLitres", "strawLitres", "dailyStrawDemandLitres", "dailyStrawUsedLitres", "totalStrawUsedLitres", "totalStrawAddedLitres",
            "lastStrawSupplyFactor", "healthPendingHours",
        "healthPendingFactorHours", "grazingBenefitProgress", "nextFertilityBenefitProgress", "createdAt"
    }
    for _, name in ipairs(stringFields) do reg(XMLValueType.STRING, base .. "#" .. name) end
    for _, name in ipairs(intFields) do reg(XMLValueType.INT, base .. "#" .. name) end
    for _, name in ipairs(floatFields) do reg(XMLValueType.FLOAT, base .. "#" .. name) end

    reg(XMLValueType.FLOAT, base .. ".point(?)#x")
    reg(XMLValueType.FLOAT, base .. ".point(?)#z")

    local function registerAnimalRecordSchema(animal)
    local animalStringFields = {
        "className", "subType", "gender", "id", "idFull", "farmId", "motherId", "fatherId", "name", "breed"
    }
    local animalIntFields = {
        "isRLRMIndividual", "age", "monthsSinceLastBirth", "numAnimals", "variation",
        "subTypeIndex", "isParent", "isPregnant", "isLactating", "recentlyBoughtByAI",
        "isCastrated", "canBeSold"
    }
    local animalFloatFields = {"health", "reproduction", "weight", "fitness", "dirt", "riding"}
    for _, name in ipairs(animalStringFields) do reg(XMLValueType.STRING, animal .. "#" .. name) end
    for _, name in ipairs(animalIntFields) do
        local valueType = (name == "isParent" or name == "isPregnant" or name == "isLactating" or name == "recentlyBoughtByAI" or name == "isCastrated"
            or name == "canBeSold") and XMLValueType.BOOL or XMLValueType.INT
        reg(valueType, animal .. "#" .. name)
    end
    for _, name in ipairs(animalFloatFields) do reg(XMLValueType.FLOAT, animal .. "#" .. name) end

    reg(XMLValueType.STRING, animal .. ".marks.mark(?)#key")
    reg(XMLValueType.BOOL, animal .. ".marks.mark(?)#active")
    reg(XMLValueType.STRING, animal .. ".children.child(?)#uniqueId")
    reg(XMLValueType.STRING, animal .. ".children.child(?)#farmId")

    for _, gene in ipairs({"metabolism", "quality", "health", "fertility", "productivity"}) do
        reg(XMLValueType.FLOAT, animal .. ".genetics#" .. gene)
        reg(XMLValueType.FLOAT, animal .. ".impregnatedBy#" .. gene)
        reg(XMLValueType.FLOAT, animal .. ".insemination.genetics#" .. gene)
        reg(XMLValueType.FLOAT, animal .. ".pregnancy.pregnancies.pregnancy(?).genetics#" .. gene)
    end
    reg(XMLValueType.STRING, animal .. ".impregnatedBy#uniqueId")

    for _, name in ipairs({"day", "month", "year", "country", "lastAgeMonth"}) do
        reg(XMLValueType.INT, animal .. ".birthday#" .. name)
    end
    reg(XMLValueType.BOOL, animal .. ".monitor#active")
    reg(XMLValueType.BOOL, animal .. ".monitor#removed")

    for _, name in ipairs({"day", "month", "year", "duration"}) do
        reg(XMLValueType.INT, animal .. ".pregnancy#" .. name)
    end
    local unborn = animal .. ".pregnancy.pregnancies.pregnancy(?)"
    reg(XMLValueType.FLOAT, unborn .. "#health")
    reg(XMLValueType.STRING, unborn .. "#gender")
    reg(XMLValueType.STRING, unborn .. "#subType")
    reg(XMLValueType.STRING, unborn .. "#motherId")
    reg(XMLValueType.STRING, unborn .. "#fatherId")

    reg(XMLValueType.INT, animal .. ".insemination#country")
    reg(XMLValueType.STRING, animal .. ".insemination#farmId")
    reg(XMLValueType.STRING, animal .. ".insemination#uniqueId")
    reg(XMLValueType.STRING, animal .. ".insemination#name")
    reg(XMLValueType.INT, animal .. ".insemination#subTypeIndex")
    reg(XMLValueType.FLOAT, animal .. ".insemination#success")

    -- Common disease fields used by RLRM. Additional disease-specific values can be
    -- added here without changing the pasture file format.
    local disease = animal .. ".diseases.disease(?)"
    reg(XMLValueType.STRING, disease .. "#title")
    reg(XMLValueType.INT, disease .. "#day")
    reg(XMLValueType.INT, disease .. "#month")
    reg(XMLValueType.INT, disease .. "#year")
    reg(XMLValueType.FLOAT, disease .. "#duration")
    reg(XMLValueType.FLOAT, disease .. "#severity")

    end

    registerAnimalRecordSchema(base .. ".cluster(?)")
    registerAnimalRecordSchema(base .. ".animal(?)")

    FreeformRecovery.register(reg)
    fieldPasturesXMLSchema = schema
    return schema
end

DerwenFieldPastures.recoverySchema = getFieldPasturesXMLSchema
local getClustersFromTrailer

function DerwenFieldPastures.getNativeClusterSystemAnimals(clusterSystem)
    if clusterSystem == nil then return {} end
    if clusterSystem.getAnimals ~= nil then
        local ok, animals = pcall(clusterSystem.getAnimals, clusterSystem)
        if ok and type(animals) == "table" then return animals end
    end
    if type(clusterSystem.animals) == "table" then return clusterSystem.animals end
    if type(clusterSystem.clusters) == "table" then return clusterSystem.clusters end
    return {}
end

function DerwenFieldPastures.createNativePastureClusterSystem(farmId, clusters)
    if AnimalClusterSystem == nil or AnimalClusterSystem.new == nil then
        return nil, "GIANTS AnimalClusterSystem is unavailable"
    end
    local owner
    if FreeformRLRMLifecycle ~= nil and type(FreeformRLRMLifecycle.createStorageOwner) == "function" then
        owner = FreeformRLRMLifecycle.createStorageOwner(farmId)
    else
        owner = {
            ownerFarmId = tonumber(farmId) or 0,
            spec_husbandryAnimals = nil,
            spec_husbandryFood = nil,
            getName = function() return "Freeform Pasture Native Animal Storage" end,
            getOwnerFarmId = function(self) return tonumber(self.ownerFarmId) or 0 end,
            raiseActive = function() end
        }
    end
    local ok, clusterSystem = pcall(AnimalClusterSystem.new, true, owner)
    if not ok or clusterSystem == nil then
        return nil, tostring(clusterSystem or "AnimalClusterSystem.new failed")
    end
    if FreeformRLRMLifecycle ~= nil and type(FreeformRLRMLifecycle.attachClusterSystem) == "function" then
        FreeformRLRMLifecycle.attachClusterSystem(clusterSystem, owner, farmId)
    end

    clusters = clusters or {}
    if type(clusterSystem.animals) == "table" then
        clusterSystem.animals = clusters
        for _, animal in ipairs(clusters) do
            if animal ~= nil and animal.setClusterSystem ~= nil then pcall(animal.setClusterSystem, animal, clusterSystem) end
        end
        if clusterSystem.updateIdMapping ~= nil then pcall(clusterSystem.updateIdMapping, clusterSystem) end
    elseif #clusters > 0 and clusterSystem.addPendingAddCluster ~= nil and clusterSystem.updateNow ~= nil then
        for _, cluster in ipairs(clusters) do pcall(clusterSystem.addPendingAddCluster, clusterSystem, cluster) end
        pcall(clusterSystem.updateNow, clusterSystem)
    elseif type(clusterSystem.clusters) == "table" then
        clusterSystem.clusters = clusters
    end
    return clusterSystem, nil
end


local function isRLRMIndividualAnimal(cluster)
    if cluster == nil then
        return false
    end

    -- RLRM's live trailer animals are still exposed through the GIANTS
    -- AnimalCluster interface. They are distinguished by individual identity
    -- fields rather than by a different public class name. In particular,
    -- current RLRM builds expose idFull on the live object even though their
    -- savegame format writes the shorter numeric id.
    if cluster.isIndividual == true
        or cluster.uniqueId ~= nil
        or cluster.idFull ~= nil
        or cluster.genetics ~= nil
        or type(cluster.getIdentifiers) == "function" then
        return true
    end

    -- Additional conservative signature for RLRM individual records. A
    -- basegame cluster does not carry these identity/biology fields together.
    return tonumber(cluster.numAnimals or 0) == 1
        and cluster.farmId ~= nil
        and cluster.variation ~= nil
        and cluster.weight ~= nil
        and cluster.gender ~= nil
end

sessionContainsRLRMAnimals = function(session)
    if session == nil or session.storedClusters == nil then
        return false
    end
    for _, cluster in ipairs(session.storedClusters) do
        if isRLRMIndividualAnimal(cluster) then
            return true
        end
    end
    return false
end

function DerwenFieldPastures:returnSessionToSourceTrailer(session, reason)
    if g_server == nil then
        return false, 0, "Server only"
    end
    if session == nil then
        return false, 0, "No session"
    end

    if session.storedClusters == nil or #session.storedClusters == 0 then
        return false, 0, "No stored clusters"
    end

    local trailer = session.sourceTrailer
    local beforeClusters, clusterSystem = getClustersFromTrailer(trailer)
    if trailer == nil or clusterSystem == nil or clusterSystem.addPendingAddCluster == nil or clusterSystem.updateNow == nil then
        logWarning("Save-safety could not return field %s sheep: source trailer or compatible cluster system is missing. The pasture session has been retained.", tostring(session.fieldId))
        return false, 0, "Source trailer cluster system missing"
    end

    local animalCount = getAnimalCountFromClusters(session.storedClusters)
    local beforeCount = getAnimalCountFromClusters(beforeClusters)
    local queued = true
    local queuedCount = 0
    for i, cluster in ipairs(session.storedClusters) do
        dbg("Save-safety queueing cluster %d from field %s to source trailer '%s': %s", i, tostring(session.fieldId), tostring(session.sourceTrailerName
            or trailer.getName ~= nil and trailer:getName() or trailer.xmlFilename), getClusterDebugText(cluster))
        local okQueue = pcall(clusterSystem.addPendingAddCluster, clusterSystem, cluster)
        if not okQueue then
            queued = false
            break
        end
        queuedCount = queuedCount + 1
    end

    local updated = queuedCount == 0 or pcall(clusterSystem.updateNow, clusterSystem)
    local afterClusters = getClustersFromTrailer(trailer)
    local afterCount = getAnimalCountFromClusters(afterClusters)
    if not queued or not updated or afterCount < beforeCount + animalCount then
        logWarning("Save-safety failed to place field %s animals into trailer cluster system: before=%d expectedAfter=%d actualAfter=%d queued=%d. The pasture session has been retained.",
            tostring(session.fieldId), beforeCount, beforeCount + animalCount, afterCount, queuedCount)
        return false, 0, "Trailer cluster verification failed"
    end

    self:endPastureWelfareSession(session)
    deleteVisualSheep(session)
    self.sessions[session.fieldId] = nil
    if self.broadcastSessionStop ~= nil then
        self:broadcastSessionStop(session.fieldId)
    end
    logInfo("Save-safety verified %d sheep in the source trailer cluster system for field %s before %s; grazing session cleared.", animalCount, tostring(session.fieldId), tostring(reason or "save"))
    return true, animalCount, nil
end

function DerwenFieldPastures:runSaveSafety(reason)
    local returnedAnimals = 0
    local returnedSessions = 0
    local failedSessions = 0
    local ids = {}

    for fieldId, _ in pairs(self.sessions) do
        table.insert(ids, fieldId)
    end

    for _, fieldId in ipairs(ids) do
        local session = self.sessions[fieldId]
        if session ~= nil and session.storedClusters ~= nil and #session.storedClusters > 0 then
            local ok, animals = self:returnSessionToSourceTrailer(session, reason)
            if ok then
                returnedSessions = returnedSessions + 1
                returnedAnimals = returnedAnimals + (animals or 0)
            else
                failedSessions = failedSessions + 1
            end
        end
    end

    return returnedSessions, returnedAnimals, failedSessions
end

function DerwenFieldPastures:runRLRMSaveSafety(reason)
    local returnedAnimals = 0
    local returnedSessions = 0
    local failedSessions = 0
    local ids = {}

    for fieldId, session in pairs(self.sessions) do
        if sessionContainsRLRMAnimals(session) then
            table.insert(ids, fieldId)
        end
    end

    for _, fieldId in ipairs(ids) do
        local session = self.sessions[fieldId]
        if session ~= nil and session.storedClusters ~= nil and #session.storedClusters > 0 then
            local ok, animals = self:returnSessionToSourceTrailer(session, reason or "RLRM save safety")
            if ok then
                returnedSessions = returnedSessions + 1
                returnedAnimals = returnedAnimals + (animals or 0)
            else
                failedSessions = failedSessions + 1
            end
        end
    end

    return returnedSessions, returnedAnimals, failedSessions
end


local function getClusterSubTypeName(cluster)
    if cluster == nil or cluster.subTypeIndex == nil or g_currentMission == nil or g_currentMission.animalSystem == nil then
        return nil
    end

    local ok, subType = pcall(g_currentMission.animalSystem.getSubTypeByIndex, g_currentMission.animalSystem, cluster.subTypeIndex)
    if ok and subType ~= nil then
        return subType.name
    end

    return nil
end

local function saveClusterToXML(xmlFile, key, cluster)
    if xmlFile == nil or key == nil or cluster == nil then
        return false
    end

    local className = "AnimalCluster"
    if ClassUtil ~= nil and ClassUtil.getClassNameByObject ~= nil then
        local ok, name = pcall(ClassUtil.getClassNameByObject, cluster)
        if ok and name ~= nil and name ~= "" then
            className = name
        end
    end

    xmlSetValueSafe(xmlFile, key .. "#className", className)
    xmlSetValueSafe(xmlFile, key .. "#isRLRMIndividual", isRLRMIndividualAnimal(cluster) and 1 or 0)

    local subTypeName = getClusterSubTypeName(cluster)
    if subTypeName ~= nil then
        xmlSetValueSafe(xmlFile, key .. "#subType", subTypeName)
    end
    if cluster.idFull ~= nil then
        xmlSetValueSafe(xmlFile, key .. "#idFull", tostring(cluster.idFull))
    end

    -- The custom persistence file now uses the XMLFile object API. RLRM's individual
    -- Animal:saveToXMLFile implementation writes identity, genetics, pregnancy,
    -- birthday, marks, diseases and visual variation directly into the pasture save.
    if type(xmlFile) ~= "number" and cluster.saveToXMLFile ~= nil then
        local ok, err = pcall(cluster.saveToXMLFile, cluster, xmlFile, key)
        if ok then
            if isRLRMIndividualAnimal(cluster) then
                dbg("Saved complete RLRM individual at %s id=%s idFull=%s subtype=%s", tostring(key), tostring(cluster.id), tostring(cluster.idFull), tostring(subTypeName))
            end
            return true
        end
        logWarning("Could not save animal cluster via saveToXMLFile at %s: %s", tostring(key), tostring(err))
    end

    xmlSetValueSafe(xmlFile, key .. "#numAnimals", cluster.numAnimals or 1)
    xmlSetValueSafe(xmlFile, key .. "#subTypeIndex", cluster.subTypeIndex or 0)
    xmlSetValueSafe(xmlFile, key .. "#age", cluster.age or 0)
    xmlSetValueSafe(xmlFile, key .. "#health", cluster.health or 0)
    xmlSetValueSafe(xmlFile, key .. "#fitness", cluster.fitness or 0)
    if cluster.id ~= nil then xmlSetValueSafe(xmlFile, key .. "#id", cluster.id) end
    if cluster.gender ~= nil then xmlSetValueSafe(xmlFile, key .. "#gender", cluster.gender) end
    if cluster.breed ~= nil then xmlSetValueSafe(xmlFile, key .. "#breed", cluster.breed) end
    return true
end

local function loadClusterFromXML(xmlFile, key)
    if xmlFile == nil or key == nil then
        return nil
    end

    local className = xmlGetValueSafe(xmlFile, key .. "#className", "AnimalCluster")
    local isRLRMSavedAnimal = toNumber(xmlGetValueSafe(xmlFile, key .. "#isRLRMIndividual", 0), 0) == 1

    if isRLRMSavedAnimal and type(xmlFile) ~= "number" then
        local animal = nil
        local loadError = nil

        -- Current RLRM exposes the native static loader through AnimalPersistence.
        -- It is initialised after Freeform Pastures' loadMap callback, so the
        -- complete pasture file is deliberately loaded later once this module
        -- and the animal subtype registry are ready.
        if AnimalPersistence ~= nil and type(AnimalPersistence.loadFromXMLFile) == "function" then
            local okStatic, result = pcall(AnimalPersistence.loadFromXMLFile, xmlFile, key, nil, false)
            if okStatic and type(result) == "table" then
                animal = result
            elseif not okStatic then
                loadError = result
            end
        end

        -- Compatibility with RLRM versions that delegated the loader directly
        -- from Animal rather than exposing AnimalPersistence.
        if animal == nil and Animal ~= nil and type(Animal.loadFromXMLFile) == "function" then
            local okStatic, result = pcall(Animal.loadFromXMLFile, xmlFile, key, nil, false)
            if okStatic and type(result) == "table" then
                animal = result
            elseif not okStatic then
                loadError = result
            end
        end

        if animal == nil and Animal ~= nil and type(Animal.new) == "function" then
            local okNew, candidate = pcall(Animal.new)
            if okNew and type(candidate) == "table" and type(candidate.loadFromXMLFile) == "function" then
                local okLoad, result = pcall(candidate.loadFromXMLFile, candidate, xmlFile, key)
                if okLoad and result ~= false then
                    animal = candidate
                elseif not okLoad then
                    loadError = result
                end
            end
        end

        if animal ~= nil then
            local idFull = xmlGetValueSafe(xmlFile, key .. "#idFull", nil)
            if idFull ~= nil and animal.idFull == nil then
                animal.idFull = idFull
            end
            return animal
        end

        logWarning("Could not restore complete RLRM animal at %s: %s", tostring(key), tostring(loadError or "RLRM Animal loader unavailable"))
    end

    local classObject = nil

    if ClassUtil ~= nil and ClassUtil.getClassObject ~= nil then
        local ok, result = pcall(ClassUtil.getClassObject, className)
        if ok then
            classObject = result
        end
    end

    if classObject == nil and AnimalCluster ~= nil then
        classObject = AnimalCluster
    end

    if classObject == nil then
        logWarning("Could not restore animal cluster at %s: class '%s' is not available", tostring(key), tostring(className))
        return nil
    end

    local cluster = nil

    -- Only use the built-in cluster XML methods with the newer XMLFile object API.
    -- With numeric handles from loadXMLFile they try to call xmlFile:getInt()/setInt().
    if type(xmlFile) ~= "number" and classObject.loadFromXMLFile ~= nil then
        local ok, result = pcall(classObject.loadFromXMLFile, xmlFile, key)
        if ok and type(result) == "table" then
            cluster = result
        end
    end

    if cluster == nil and classObject.new ~= nil then
        local okNew, result = pcall(classObject.new)
        if okNew and type(result) == "table" then
            cluster = result
            if type(xmlFile) ~= "number" and cluster.loadFromXMLFile ~= nil then
                local okLoad, err = pcall(cluster.loadFromXMLFile, cluster, xmlFile, key)
                if not okLoad then
                    logWarning("Could not restore animal cluster via instance loadFromXMLFile at %s: %s", tostring(key), tostring(err))
                end
            end
        end
    end

    if cluster == nil then
        logWarning("Could not instantiate animal cluster at %s using class '%s'", tostring(key), tostring(className))
        return nil
    end

    local subTypeName = xmlGetValueSafe(xmlFile, key .. "#subType", "")
    local subTypeIndex = xmlGetValueSafe(xmlFile, key .. "#subTypeIndex", 0)
    if (subTypeIndex == nil or subTypeIndex == 0) and subTypeName ~= nil and subTypeName ~= "" and g_currentMission ~= nil and g_currentMission.animalSystem ~= nil
        and g_currentMission.animalSystem.getSubTypeIndexByName ~= nil then
        local ok, result = pcall(g_currentMission.animalSystem.getSubTypeIndexByName, g_currentMission.animalSystem, subTypeName)
        if ok and result ~= nil then
            subTypeIndex = result
        end
    end

    -- Always reapply the manually persisted values. This keeps the numeric XML path
    -- independent of AnimalCluster:loadFromXMLFile and gives us enough data to add
    -- the animals back to a compatible livestock trailer.
    cluster.numAnimals = toNumber(xmlGetValueSafe(xmlFile, key .. "#numAnimals", cluster.numAnimals or 1), cluster.numAnimals or 1)
    cluster.subTypeIndex = toNumber(subTypeIndex, cluster.subTypeIndex)
    cluster.age = toNumber(xmlGetValueSafe(xmlFile, key .. "#age", cluster.age or 0), cluster.age or 0)
    cluster.health = toNumber(xmlGetValueSafe(xmlFile, key .. "#health", cluster.health or 0), cluster.health or 0)
    cluster.fitness = toNumber(xmlGetValueSafe(xmlFile, key .. "#fitness", cluster.fitness or 0), cluster.fitness or 0)
    local id = xmlGetValueSafe(xmlFile, key .. "#id", nil)
    if id ~= nil then cluster.id = id end
    local gender = xmlGetValueSafe(xmlFile, key .. "#gender", "")
    if gender ~= nil and gender ~= "" then cluster.gender = gender end
    local breed = xmlGetValueSafe(xmlFile, key .. "#breed", "")
    if breed ~= nil and breed ~= "" then cluster.breed = breed end

    return cluster
end

function DerwenFieldPastures:saveToXMLFile(xmlFile, key, usedModNames)
    key = key or "fieldPastures"
    if self.ensureAssessmentSiteIds then self:ensureAssessmentSiteIds() end
    xmlSetValueSafe(xmlFile, key .. "#assessmentSiteSerial", self.assessmentSiteSerial or 0)

    local sessionCount = 0
    for _, _ in pairs(self.sessions) do
        sessionCount = sessionCount + 1
    end

    xmlSetValueSafe(xmlFile, key .. "#version", self.VERSION)
    xmlSetValueSafe(xmlFile, key .. "#sessionCount", sessionCount)
    xmlSetValueSafe(xmlFile, key .. "#benefitMultiplier", getBenefitMultiplier())

    local i = 0
    for _, session in pairs(self.sessions) do
        local sKey = string.format("%s.session(%d)", key, i)
        xmlSetValueSafe(xmlFile, sKey .. "#fieldId", session.fieldId or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#assessmentSiteId", session.assessmentSiteId or "")
        xmlSetValueSafe(xmlFile, sKey .. "#locationType", tostring(session.locationType or "field"))
        xmlSetValueSafe(xmlFile, sKey .. "#paddockId", session.paddockId or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#totalAreaSqm", session.totalAreaSqm or ((session.areaHa or 0) * 10000))
        xmlSetValueSafe(xmlFile, sKey .. "#forageAreaSqm", session.forageAreaSqm or ((session.areaHa or 0) * 10000))
        xmlSetValueSafe(xmlFile, sKey .. "#forageRatio", session.forageRatio or 1)
        xmlSetValueSafe(xmlFile, sKey .. "#ownedRatio", session.ownedRatio or 1)
        xmlSetValueSafe(xmlFile, sKey .. "#syntheticClosure", session.syntheticClosure == true and 1 or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#gateGapDistance", session.gateGapDistance or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#farmId", session.farmId or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#sheepCount", session.sheepCount or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#areaHa", session.areaHa or 1)
        xmlSetValueSafe(xmlFile, sKey .. "#originX", session.originX or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#originY", session.originY or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#originZ", session.originZ or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#searchRadius", session.searchRadius or 25)
        xmlSetValueSafe(xmlFile, sKey .. "#fruitTypeIndex", session.fruitTypeIndex or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#fruitName", tostring(session.fruitName or "UNKNOWN"))
        xmlSetValueSafe(xmlFile, sKey .. "#baseTotalFeedLitres", session.baseTotalFeedLitres or session.totalFeedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#totalFeedLitres", session.totalFeedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#remainingFeedLitres", session.remainingFeedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#baseGrassFeedLitres", session.baseGrassFeedLitres or session.totalFeedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#grassFeedLitres", session.grassFeedLitres or session.totalFeedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#remainingGrassFeedLitres", session.remainingGrassFeedLitres or session.remainingFeedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#baseBrowseFeedLitres", session.baseBrowseFeedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#browseFeedLitres", session.browseFeedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#remainingBrowseFeedLitres", session.remainingBrowseFeedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#totalConsumedGrassLitres", session.totalConsumedGrassLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#totalConsumedBrowseLitres", session.totalConsumedBrowseLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#totalConsumedBushBrowseLitres", session.totalConsumedBushBrowseLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#bushDepletionCreditLitres", session.bushDepletionCreditLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#bushPatchesDepleted", session.bushPatchesDepleted or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#nextBushDepletionIndex", session.nextBushDepletionIndex or 1)
        xmlSetValueSafe(xmlFile, sKey .. "#seasonalAvailabilityInitialised", session.seasonalAvailabilityInitialised == true and 1 or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#seasonalGrassCapacityLitres", session.seasonalGrassCapacityLitres or session.grassFeedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#seasonalBrowseCapacityLitres", session.seasonalBrowseCapacityLitres or session.browseFeedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#seasonalPeriod", session.seasonalPeriod or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#spwCapacityApplied", session.spwCapacityApplied == true and 1 or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#spwCapacityFactor", session.spwCapacityFactor or 1)
        xmlSetValueSafe(xmlFile, sKey .. "#spwProfileId", tostring(session.spwProfileId or ""))
        xmlSetValueSafe(xmlFile, sKey .. "#spwCondition", session.spwCondition or -1)
        xmlSetValueSafe(xmlFile, sKey .. "#spwWetness", session.spwWetness or -1)
        xmlSetValueSafe(xmlFile, sKey .. "#spwPoaching", session.spwPoaching or -1)
        xmlSetValueSafe(xmlFile, sKey .. "#spwWelfare", session.spwWelfare or -1)
        xmlSetValueSafe(xmlFile, sKey .. "#spwShelter", session.spwShelter or -1)
        local vegetation = session.vegetationProfile
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationScanVersion", vegetation ~= nil and vegetation.scanVersion or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#forageYieldModelVersion", session.forageYieldModelVersion or self.FORAGE_YIELD_MODEL_VERSION or 2)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationTreeCount", vegetation ~= nil and vegetation.treeCount or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationTreeOverlapCount", vegetation ~= nil and vegetation.treeOverlapCount or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationTreeManagerCount", vegetation ~= nil and vegetation.treeManagerCount or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationTreeDensityPerHa", vegetation ~= nil and vegetation.treeDensityPerHa or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationTreeCoverage", vegetation ~= nil and vegetation.treeCoverage or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationCanopyAreaSqm", vegetation ~= nil and vegetation.estimatedCanopyAreaSqm or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationBushSamples", vegetation ~= nil and vegetation.bushSamples or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationInsideSamples", vegetation ~= nil and vegetation.insideSamples or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationSampleStep", vegetation ~= nil and vegetation.sampleStep or 2)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationBushRatio", vegetation ~= nil and vegetation.bushRatio or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationBushAreaSqm", vegetation ~= nil and vegetation.bushAreaSqm or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationEffectiveBushRatio", vegetation ~= nil and vegetation.effectiveBushRatio or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationBrowseBushAreaSqm", vegetation ~= nil and vegetation.browseBushAreaSqm or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationBushBrowseCapacityLitres", vegetation ~= nil and vegetation.bushBrowseCapacityLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationTreeBrowseCapacityLitres", vegetation ~= nil and vegetation.treeBrowseCapacityLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationTotalBrowseCapacityLitres", vegetation ~= nil and vegetation.totalBrowseCapacityLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationBushLayers", vegetation ~= nil and tostring(vegetation.bushLayerNames or "") or "")
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationUnresolvedBushLayers", vegetation ~= nil and tostring(vegetation.unresolvedBushLayerNames or "") or "")
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationShelterScore", vegetation ~= nil and vegetation.shelterScore or session.shelterScore or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#vegetationSurveyedAt", vegetation ~= nil and vegetation.surveyedAt or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#feedPercent", session.feedPercent or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#dailyIntakeUsedLitres", session.dailyIntakeUsedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#dailySheepIntakeUsedLitres", session.dailySheepIntakeUsedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#dailyCattleIntakeUsedLitres", session.dailyCattleIntakeUsedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#dailyIntakeDayIndex", session.dailyIntakeDayIndex or getFieldPasturesDayIndex())
        xmlSetValueSafe(xmlFile, sKey .. "#totalConsumedLitres", session.totalConsumedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#dailyWaterUsedLitres", session.dailyWaterUsedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#dailyWaterDayIndex", session.dailyWaterDayIndex or getFieldPasturesDayIndex())
        xmlSetValueSafe(xmlFile, sKey .. "#totalWaterConsumedLitres", session.totalWaterConsumedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#strawLitres", session.strawLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#dailyStrawDemandLitres", session.dailyStrawDemandLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#dailyStrawUsedLitres", session.dailyStrawUsedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#dailyStrawDayIndex", session.dailyStrawDayIndex or getFieldPasturesDayIndex())
        xmlSetValueSafe(xmlFile, sKey .. "#totalStrawUsedLitres", session.totalStrawUsedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#totalStrawAddedLitres", session.totalStrawAddedLitres or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#lastStrawSupplyFactor", session.lastStrawSupplyFactor or 1)
        xmlSetValueSafe(xmlFile, sKey .. "#healthPendingHours", session.healthPendingHours or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#healthPendingFactorHours", session.healthPendingFactorHours or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#healthUpdateCount", session.healthUpdateCount or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#damagePatches", session.damagePatches or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#grazingBenefitProgress", session.grazingBenefitProgress or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#fertilityApplied", session.fertilityApplied == true and 1 or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#fertilityAttempted", session.fertilityAttempted == true and 1 or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#fertilityPatches", session.fertilityPatches or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#nextFertilityBenefitProgress", session.nextFertilityBenefitProgress or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#weedPatches", session.weedPatches or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#growthState", session.growthState or -1)
        xmlSetValueSafe(xmlFile, sKey .. "#createdAt", session.createdAt or 0)
        xmlSetValueSafe(xmlFile, sKey .. "#sourceTrailerName", tostring(session.sourceTrailerName or ""))

        local polygonCount = session.polygon ~= nil and #session.polygon or 0
        xmlSetValueSafe(xmlFile, sKey .. "#polygonCount", polygonCount)
        for pIndex, point in ipairs(session.polygon or {}) do
            local pKey = string.format("%s.point(%d)", sKey, pIndex - 1)
            xmlSetValueSafe(xmlFile, pKey .. "#x", point.x or 0)
            xmlSetValueSafe(xmlFile, pKey .. "#z", point.z or 0)
        end

        local clusterCount = session.storedClusters ~= nil and #session.storedClusters or 0
        xmlSetValueSafe(xmlFile, sKey .. "#clusterCount", clusterCount)

        local nativeSystem = session.animalClusterSystem
        if nativeSystem == nil then
            nativeSystem = select(1, DerwenFieldPastures.createNativePastureClusterSystem(session.farmId, session.storedClusters or {}))
            session.animalClusterSystem = nativeSystem
        end
        local nativeSaved = false
        if nativeSystem ~= nil and nativeSystem.saveToXMLFile ~= nil then
            local nativeAnimals = DerwenFieldPastures.getNativeClusterSystemAnimals(nativeSystem)
            if #nativeAnimals > 0 then
                session.storedClusters = nativeAnimals
                clusterCount = #nativeAnimals
                xmlSetValueSafe(xmlFile, sKey .. "#clusterCount", clusterCount)
            end
            local okNative, nativeErr = pcall(nativeSystem.saveToXMLFile, nativeSystem, xmlFile, sKey, nil)
            nativeSaved = okNative
            if not okNative then
                logWarning("Native GIANTS/RLRM AnimalClusterSystem save failed for %s: %s", tostring(sKey), tostring(nativeErr))
            end
        end
        xmlSetValueSafe(xmlFile, sKey .. "#nativeAnimalStorage", nativeSaved and 1 or 0)

        if not nativeSaved then
            for cIndex, cluster in ipairs(session.storedClusters or {}) do
                local cKey = string.format("%s.cluster(%d)", sKey, cIndex - 1)
                saveClusterToXML(xmlFile, cKey, cluster)
            end
        end

        i = i + 1
    end

    if sessionCount > 0 then
        dbg("Field Pastures v%s persisted %d active field grazing session(s).", self.VERSION, sessionCount)
    end

    if usedModNames ~= nil and self._savingPersistent ~= true and not self.careerSaveHook then
        saveFieldPasturesSettings()
        self:savePersistentSessions("game save")
    end
end

function DerwenFieldPastures:loadFromXMLFile(xmlFile, key)
    key = key or "fieldPastures"

    local previousVersion = xmlGetValueSafe(xmlFile, key .. "#version", "none")
    self.assessmentSiteSerial = math.max(tonumber(self.assessmentSiteSerial) or 0, tonumber(xmlGetValueSafe(xmlFile, key .. "#assessmentSiteSerial", 0)) or 0)
    local sessionCount = xmlGetValueSafe(xmlFile, key .. "#sessionCount", 0)
    setBenefitMultiplier(xmlGetValueSafe(xmlFile, key .. "#benefitMultiplier", self.benefitMultiplier or self.DEFAULT_BENEFIT_MULTIPLIER))

    if previousVersion ~= "none" then
        dbg("Loaded Field Pastures save metadata: previousVersion=%s sessionCount=%s", tostring(previousVersion), tostring(sessionCount))
    end

    self.sessions = self.sessions or {}

    for i = 0, math.max(0, (tonumber(sessionCount) or 0) - 1) do
        local sKey = string.format("%s.session(%d)", key, i)
        local fieldId = xmlGetValueSafe(xmlFile, sKey .. "#fieldId", 0)
        fieldId = tonumber(fieldId) or 0

        if fieldId ~= 0 then
            local locationType = xmlGetValueSafe(xmlFile, sKey .. "#locationType", fieldId < 0 and "paddock" or "field")
            local session = {
                fieldId = fieldId,
                assessmentSiteId = xmlGetValueSafe(xmlFile, sKey .. "#assessmentSiteId", ""),
                locationType = locationType,
                isPaddock = locationType == "paddock" or fieldId < 0,
                paddockId = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#paddockId", math.abs(fieldId)), math.abs(fieldId)),
                totalAreaSqm = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#totalAreaSqm", 0), 0),
                forageAreaSqm = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#forageAreaSqm", 0), 0),
                forageRatio = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#forageRatio", 1), 1),
                ownedRatio = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#ownedRatio", 1), 1),
                syntheticClosure = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#syntheticClosure", 0), 0) == 1,
                gateGapDistance = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#gateGapDistance", 0), 0),
                farmId = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#farmId", 0), 0),
                sheepCount = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#sheepCount", 0), 0),
                areaHa = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#areaHa", 1), 1),
                originX = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#originX", 0), 0),
                originY = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#originY", 0), 0),
                originZ = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#originZ", 0), 0),
                searchRadius = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#searchRadius", 25), 25),
                fruitTypeIndex = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#fruitTypeIndex", 0), 0),
                fruitName = xmlGetValueSafe(xmlFile, sKey .. "#fruitName", "UNKNOWN"),
                baseTotalFeedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#baseTotalFeedLitres", xmlGetValueSafe(xmlFile, sKey .. "#totalFeedLitres", 0)), 0),
                totalFeedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#totalFeedLitres", 0), 0),
                remainingFeedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#remainingFeedLitres", 0), 0),
                baseGrassFeedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#baseGrassFeedLitres", -1), -1),
                grassFeedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#grassFeedLitres", -1), -1),
                remainingGrassFeedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#remainingGrassFeedLitres", -1), -1),
                baseBrowseFeedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#baseBrowseFeedLitres", -1), -1),
                browseFeedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#browseFeedLitres", -1), -1),
                remainingBrowseFeedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#remainingBrowseFeedLitres", -1), -1),
                totalConsumedGrassLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#totalConsumedGrassLitres", -1), -1),
                totalConsumedBrowseLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#totalConsumedBrowseLitres", -1), -1),
                totalConsumedBushBrowseLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#totalConsumedBushBrowseLitres", 0), 0),
                bushDepletionCreditLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#bushDepletionCreditLitres", 0), 0),
                bushPatchesDepleted = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#bushPatchesDepleted", 0), 0),
                nextBushDepletionIndex = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#nextBushDepletionIndex", 1), 1),
                seasonalAvailabilityInitialised = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#seasonalAvailabilityInitialised", 0), 0) == 1,
                seasonalGrassCapacityLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#seasonalGrassCapacityLitres", -1), -1),
                seasonalBrowseCapacityLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#seasonalBrowseCapacityLitres", -1), -1),
                seasonalPeriod = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#seasonalPeriod", 0), 0),
                feedPercent = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#feedPercent", 0), 0),
                spwCapacityApplied = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#spwCapacityApplied", 0), 0) == 1,
                spwCapacityFactor = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#spwCapacityFactor", 1), 1),
                spwProfileId = xmlGetValueSafe(xmlFile, sKey .. "#spwProfileId", ""),
                spwCondition = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#spwCondition", -1), -1),
                spwWetness = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#spwWetness", -1), -1),
                spwPoaching = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#spwPoaching", -1), -1),
                spwWelfare = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#spwWelfare", -1), -1),
                spwShelter = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#spwShelter", -1), -1),
                dailyIntakeUsedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#dailyIntakeUsedLitres", 0), 0),
                dailySheepIntakeUsedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#dailySheepIntakeUsedLitres", 0), 0),
                dailyCattleIntakeUsedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#dailyCattleIntakeUsedLitres", 0), 0),
                dailyIntakeDayIndex = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#dailyIntakeDayIndex", getFieldPasturesDayIndex()), getFieldPasturesDayIndex()),
                totalConsumedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#totalConsumedLitres", 0), 0),
                dailyWaterUsedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#dailyWaterUsedLitres", 0), 0),
                dailyWaterDayIndex = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#dailyWaterDayIndex", getFieldPasturesDayIndex()), getFieldPasturesDayIndex()),
                totalWaterConsumedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#totalWaterConsumedLitres", 0), 0),
                strawLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#strawLitres", 0), 0),
                dailyStrawDemandLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#dailyStrawDemandLitres", 0), 0),
                dailyStrawUsedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#dailyStrawUsedLitres", 0), 0),
                dailyStrawDayIndex = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#dailyStrawDayIndex", getFieldPasturesDayIndex()), getFieldPasturesDayIndex()),
                totalStrawUsedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#totalStrawUsedLitres", 0), 0),
                totalStrawAddedLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#totalStrawAddedLitres", 0), 0),
                lastStrawSupplyFactor = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#lastStrawSupplyFactor", 1), 1),
                healthPendingHours = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#healthPendingHours", 0), 0),
                healthPendingFactorHours = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#healthPendingFactorHours", 0), 0),
                healthUpdateCount = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#healthUpdateCount", 0), 0),
                damagePatches = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#damagePatches", 0), 0),
                grazingBenefitProgress = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#grazingBenefitProgress", 0), 0),
                fertilityApplied = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#fertilityApplied", 0), 0) == 1,
                fertilityAttempted = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#fertilityAttempted", 0), 0) == 1,
                fertilityPatches = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#fertilityPatches", 0), 0),
                nextFertilityBenefitProgress = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#nextFertilityBenefitProgress", 0), 0),
                weedPatches = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#weedPatches", 0), 0),
                growthState = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#growthState", -1), -1),
                createdAt = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#createdAt", 0), 0),
                sourceTrailerName = xmlGetValueSafe(xmlFile, sKey .. "#sourceTrailerName", ""),
                lastGrazingGameTime = getFieldPasturesGameTime(),
                lastGrazingMissionTime = getSafeMissionTime(),
                grazeTimer = 0,
                elapsedMs = 0,
                visualRestoreDelayMs = 3000,
                storedClusters = {},
                restoredFromSave = true,
                needsVisualRestore = true
            }

            session.forageYieldModelVersion = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#forageYieldModelVersion", 1), 1)
            local vegetationScanVersion = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationScanVersion", 0), 0)
            if vegetationScanVersion >= (DerwenFieldPastures.VEGETATION_SCAN_VERSION or 1) then
                session.vegetationProfile = {
                    scanVersion = vegetationScanVersion,
                    treeCount = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationTreeCount", 0), 0),
                    treeOverlapCount = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationTreeOverlapCount", 0), 0),
                    treeManagerCount = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationTreeManagerCount", 0), 0),
                    treeDensityPerHa = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationTreeDensityPerHa", 0), 0),
                    treeCoverage = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationTreeCoverage", 0), 0),
                    estimatedCanopyAreaSqm = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationCanopyAreaSqm", 0), 0),
                    bushSamples = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationBushSamples", 0), 0),
                    insideSamples = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationInsideSamples", 0), 0),
                    sampleStep = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationSampleStep", 2), 2),
                    bushSamplePoints = {},
                    bushRatio = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationBushRatio", 0), 0),
                    areaSqm = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#totalAreaSqm", 0), 0),
                    bushAreaSqm = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationBushAreaSqm", 0), 0),
                    effectiveBushRatio = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationEffectiveBushRatio", 0), 0),
                    browseBushAreaSqm = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationBrowseBushAreaSqm", 0), 0),
                    bushBrowseCapacityLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationBushBrowseCapacityLitres", 0), 0),
                    treeBrowseCapacityLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationTreeBrowseCapacityLitres", 0), 0),
                    totalBrowseCapacityLitres = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationTotalBrowseCapacityLitres", 0), 0),
                    bushLayerNames = xmlGetValueSafe(xmlFile, sKey .. "#vegetationBushLayers", ""),
                    unresolvedBushLayerNames = xmlGetValueSafe(xmlFile, sKey .. "#vegetationUnresolvedBushLayers", ""),
                    shelterScore = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationShelterScore", 0), 0),
                    surveyedAt = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#vegetationSurveyedAt", 0), 0)
                }
                DerwenFieldPastures.Vegetation.calculateBrowseCapacity(session.vegetationProfile, session.totalAreaSqm)
                session.shelterScore = session.vegetationProfile.shelterScore
                session.hasVegetationSurvey = true
            end

            session.polygon = {}
            local polygonCount = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#polygonCount", 0), 0)
            for pIndex = 0, math.max(0, polygonCount - 1) do
                local pKey = string.format("%s.point(%d)", sKey, pIndex)
                local px = toNumber(xmlGetValueSafe(xmlFile, pKey .. "#x", nil), nil)
                local pz = toNumber(xmlGetValueSafe(xmlFile, pKey .. "#z", nil), nil)
                if px ~= nil and pz ~= nil then
                    session.polygon[#session.polygon + 1] = { x = px, z = pz }
                end
            end
            if session.isPaddock then
                session.gateDiagnostics = {}
                session.requiresVerifiedGate = session.syntheticClosure == true
                session.gateSecurityNeedsRescan = true
                session.grazingPausedByGate = true
                local bounds = getSessionPolygonBounds(session)
                if bounds == nil or #session.polygon < 3 then
                    logWarning("Saved paddock %s has no valid polygon and will not be restored.", tostring(session.paddockId))
                    session.invalidPaddockRestore = true
                end
            end

            local restoredRule = getGrazingRuleForFruit(session.fruitName)
            session.grazingMode = session.isPaddock and "paddock" or (restoredRule ~= nil and restoredRule.mode or "unknown")
            session.feedLitresPerHa, session.feedMultiplier = getGrazingCropFeedPerHa(session.fruitName, session.fruitTypeIndex, session.growthState)


            local clusterCount = xmlGetValueSafe(xmlFile, sKey .. "#clusterCount", 0)
            local nativeAnimalStorage = toNumber(xmlGetValueSafe(xmlFile, sKey .. "#nativeAnimalStorage", 0), 0) == 1
            if nativeAnimalStorage then
                local nativeSystem, nativeErr = DerwenFieldPastures.createNativePastureClusterSystem(session.farmId, {})
                if nativeSystem ~= nil and nativeSystem.loadFromXMLFile ~= nil then
                    local okNative, loadErr = pcall(nativeSystem.loadFromXMLFile, nativeSystem, xmlFile, sKey)
                    if okNative then
                        local nativeAnimals = DerwenFieldPastures.getNativeClusterSystemAnimals(nativeSystem)
                        session.animalClusterSystem = nativeSystem
                        session.storedClusters = nativeAnimals
                        logInfo("Native GIANTS/RLRM AnimalClusterSystem restored %d animal(s) for %s.", #nativeAnimals, tostring(sKey))
                    else
                        logWarning("Native GIANTS/RLRM AnimalClusterSystem load failed for %s: %s", tostring(sKey), tostring(loadErr))
                    end
                else
                    logWarning("Native AnimalClusterSystem could not be created for %s: %s", tostring(sKey), tostring(nativeErr))
                end
            end

            if #session.storedClusters == 0 then
                for cIndex = 0, math.max(0, (tonumber(clusterCount) or 0) - 1) do
                    local cKey = string.format("%s.cluster(%d)", sKey, cIndex)
                    local cluster = loadClusterFromXML(xmlFile, cKey)
                    if cluster ~= nil then
                        table.insert(session.storedClusters, cluster)
                        dbg("Restored legacy Field Pastures cluster %d for field %s: %s", cIndex + 1, tostring(fieldId), getClusterDebugText(cluster))
                    end
                end
            end

            if session.sheepCount == nil or tonumber(session.sheepCount) == nil or tonumber(session.sheepCount) <= 0 then
                session.sheepCount = getAnimalCountFromClusters(session.storedClusters)
            end

            session.clusterCount = #session.storedClusters
            self:refreshSessionSpeciesState(session)
            session.containsRLRMAnimals = sessionContainsRLRMAnimals(session)
            local loadedBaseGrass = tonumber(session.baseGrassFeedLitres) or -1
            if loadedBaseGrass < 0 then
                session.baseGrassFeedLitres = math.max(0, tonumber(session.baseTotalFeedLitres) or tonumber(session.totalFeedLitres) or 0)
                session.grassFeedLitres = math.max(0, tonumber(session.totalFeedLitres) or 0)
                session.remainingGrassFeedLitres = math.max(0, tonumber(session.remainingFeedLitres) or 0)
                session.baseBrowseFeedLitres = 0
                session.browseFeedLitres = 0
                session.remainingBrowseFeedLitres = 0
                session.totalConsumedGrassLitres = math.max(0, tonumber(session.totalConsumedLitres) or 0)
                session.totalConsumedBrowseLitres = 0
                if session.isPaddock and session.vegetationProfile ~= nil then
                    self:applyBrowseProfileToSession(session, session.vegetationProfile, true)
                end
            else
                session.baseGrassFeedLitres = math.max(0, loadedBaseGrass)
                session.grassFeedLitres = math.max(0, tonumber(session.grassFeedLitres) or 0)
                session.remainingGrassFeedLitres = math.max(0, tonumber(session.remainingGrassFeedLitres) or 0)
                session.baseBrowseFeedLitres = math.max(0, tonumber(session.baseBrowseFeedLitres) or 0)
                session.browseFeedLitres = math.max(0, tonumber(session.browseFeedLitres) or 0)
                session.remainingBrowseFeedLitres = math.max(0, tonumber(session.remainingBrowseFeedLitres) or 0)
                session.totalConsumedGrassLitres = math.max(0, tonumber(session.totalConsumedGrassLitres) or 0)
                session.totalConsumedBrowseLitres = math.max(0, tonumber(session.totalConsumedBrowseLitres) or 0)
                session.totalConsumedBushBrowseLitres = math.max(0, tonumber(session.totalConsumedBushBrowseLitres) or 0)
                session.bushDepletionCreditLitres = math.max(0, tonumber(session.bushDepletionCreditLitres) or 0)
                session.bushPatchesDepleted = math.max(0, tonumber(session.bushPatchesDepleted) or 0)
                session.nextBushDepletionIndex = math.max(1, tonumber(session.nextBushDepletionIndex) or 1)
                self:ensureSessionFoodPools(session)
            end
            self:migrateForageYieldModel(session)
            if session.invalidPaddockRestore ~= true then
                self.sessions[fieldId] = session
                local restoredCount = tonumber(session.sheepCount) or 0
                local restoredLabel = self:getSessionAnimalLabel(session, restoredCount)
                logInfo("Field Pastures restored %s with %d %s from save.", getSessionLocationText(session), restoredCount, restoredLabel)
                if session.isPaddock then
                    showWarningMessage(string.format("Freeform Pastures: restored %d %s in %s. Stand inside and scan the paddock to re-verify its gate.",
                        restoredCount, restoredLabel, getSessionLocationText(session)))
                else
                    showInfoMessage(string.format("Freeform Pastures: restored %d %s in %s from the saved game.", restoredCount, restoredLabel, getSessionLocationText(session)))
                end
            end
        end
    end
end


local function getFieldPasturesPersistenceFilename()
    local directory = getSavegameDirectory()
    if directory == nil or directory == "" then
        return nil
    end

    return directory .. "/fieldPastures.xml"
end

function DerwenFieldPastures:savePersistentSessions(reason)
    local filename = getFieldPasturesPersistenceFilename()
    if filename == nil or XMLFile == nil or XMLFile.create == nil then
        logWarning("Field Pastures custom persistence unavailable for reason=%s", tostring(reason))
        return false
    end

    local xmlFile = XMLFile.create("fieldPasturesPersistence", filename, "fieldPastures", getFieldPasturesXMLSchema())
    if xmlFile == nil then
        logWarning("Could not create Field Pastures persistence XML: %s", tostring(filename))
        return false
    end

    self._savingPersistent = true
    local okSaveData, saveErr = pcall(function()
        self:saveToXMLFile(xmlFile, "fieldPastures")
        FreeformRecovery.save(xmlFile)
    end)
    self._savingPersistent = false
    if not okSaveData then
        xmlFile:delete()
        logWarning("Could not serialize Field Pastures sessions: %s", tostring(saveErr))
        return false
    end

    local saved = xmlFile:save(false, true)
    xmlFile:delete()

    if not saved then
        logWarning("Could not write Field Pastures persistence file %s", tostring(filename))
        return false
    end

    local sessionCount = 0
    for _, _ in pairs(self.sessions or {}) do
        sessionCount = sessionCount + 1
    end
    if DerwenFieldPastures.DEBUG or reason ~= "graze tick" then
        dbg("Saved Field Pastures persistence file (%s): sessions=%d path=%s", tostring(reason or "manual"), sessionCount, tostring(filename))
    end
    return saved == true
end

function DerwenFieldPastures:loadPersistentSessions(reason)
    -- GIANTS clears the save directory for new careers. There is nothing to
    -- restore there, even if the slot previously held another farm.
    local info = g_currentMission and g_currentMission.missionInfo
    if info ~= nil and info.isValid == false then
        return false
    end

    local filename = getFieldPasturesPersistenceFilename()
    if filename == nil then
        logWarning("Cannot restore Field Pastures (%s) because the savegame directory is unavailable.", tostring(reason))
        return false
    end
    if XMLFile == nil or XMLFile.loadIfExists == nil then
        logWarning("Cannot restore Field Pastures (%s) because XMLFile.loadIfExists is unavailable.", tostring(reason))
        return false
    end

    local xmlFile = XMLFile.loadIfExists("fieldPasturesPersistence", filename, getFieldPasturesXMLSchema())
    if xmlFile == nil then
        dbg("No Field Pastures persistence file found at %s", tostring(filename))
        return false
    end

    local okLoad, loadErr = pcall(function()
        FreeformRecovery.load(xmlFile)
        self:loadFromXMLFile(xmlFile, "fieldPastures")
    end)
    xmlFile:delete()
    if not okLoad then
        logWarning("Could not restore Field Pastures persistence file %s: %s", tostring(filename), tostring(loadErr))
        return false
    end

    dbg("Loaded Field Pastures persistence file (%s): path=%s", tostring(reason or "load"), tostring(filename))
    return true
end

function DerwenFieldPastures:clearPersistentSessions(reason, clearMemory)
    local filename = getFieldPasturesPersistenceFilename()
    if clearMemory == true then
        for fieldId, session in pairs(self.sessions or {}) do
            deleteVisualSheep(session)
            if g_server ~= nil and self.broadcastSessionStop ~= nil then
                self:broadcastSessionStop(fieldId)
            end
        end
        self.sessions = {}
    end

    if filename == nil or XMLFile == nil or XMLFile.create == nil then
        logWarning("Field Pastures persistence clear unavailable for reason=%s", tostring(reason))
        return false
    end

    local xmlFile = XMLFile.create("fieldPasturesPersistence", filename, "fieldPastures", getFieldPasturesXMLSchema())
    if xmlFile == nil then
        logWarning("Could not clear Field Pastures persistence XML: %s", tostring(filename))
        return false
    end

    xmlFile:setString("fieldPastures#version", self.VERSION)
    xmlFile:setInt("fieldPastures#sessionCount", 0)
    xmlFile:setInt("fieldPastures#assessmentSiteSerial", self.assessmentSiteSerial or 0)
    xmlFile:setFloat("fieldPastures#benefitMultiplier", getBenefitMultiplier())
    local saved = xmlFile:save(false, true)
    xmlFile:delete()

    dbg("Cleared Field Pastures persistence file (%s): path=%s", tostring(reason or "manual"), tostring(filename))
    return saved == true
end

function DerwenFieldPastures:consoleCommandClearPersistence()
    if g_server == nil then return "Freeform Pastures: this command is server-only in multiplayer" end
    self:clearPersistentSessions("console command", true)
    showInfoMessage("Freeform Pastures: saved field sessions and active grazing sessions cleared.")
    return "Field Pastures persistence and active field sessions cleared"
end

function DerwenFieldPastures:consoleCommandSaveNow()
    if g_server == nil then return "Freeform Pastures: this command is server-only in multiplayer" end
    local ok = self:savePersistentSessions("manual command")
    if ok then
        return "Field Pastures persistence written manually"
    end
    return "Field Pastures persistence could not be written"
end


DerwenFieldPastures.PADDOCK_SCAN_RADIUS = 160
DerwenFieldPastures.PADDOCK_ENDPOINT_TOLERANCE = 0.45
DerwenFieldPastures.PADDOCK_ENDPOINT_RELAXED_TOLERANCE = 1.75
DerwenFieldPastures.PADDOCK_GATE_GAP_MAX = 15.0
DerwenFieldPastures.PADDOCK_GATE_GAP_EPSILON = 0.25
DerwenFieldPastures.PADDOCK_DEBUG_GROUP = "FP-Paddock"
DerwenFieldPastures.PADDOCK_ORIGIN_BOUNDS_TOLERANCE = 3.0

local function fpPaddockPointInPolygon(x, z, polygon)
    if polygon == nil or #polygon < 3 then
        return false
    end

    local inside = false
    local j = #polygon
    for i = 1, #polygon do
        local xi = polygon[i].x
        local zi = polygon[i].z
        local xj = polygon[j].x
        local zj = polygon[j].z
        local crosses = ((zi > z) ~= (zj > z))
        if crosses then
            local denom = zj - zi
            if math.abs(denom) < 0.000001 then
                denom = denom < 0 and -0.000001 or 0.000001
            end
            local boundaryX = (xj - xi) * (z - zi) / denom + xi
            if x < boundaryX then
                inside = not inside
            end
        end
        j = i
    end
    return inside
end

local function fpPaddockPolygonArea(polygon)
    if polygon == nil or #polygon < 3 then
        return 0
    end
    local sum = 0
    for i = 1, #polygon do
        local j = i == #polygon and 1 or i + 1
        sum = sum + polygon[i].x * polygon[j].z - polygon[j].x * polygon[i].z
    end
    return math.abs(sum) * 0.5
end

local function fpPaddockCreateGiantsPolygon(polygon)
    if polygon == nil or #polygon < 3 or Polygon2D == nil or Polygon2D.new == nil then
        return nil
    end

    local coordinates = {}
    for _, point in ipairs(polygon) do
        coordinates[#coordinates + 1] = point.x
        coordinates[#coordinates + 1] = 0
        coordinates[#coordinates + 1] = point.z
    end

    local okNew, polygon2D = pcall(Polygon2D.new)
    if not okNew or polygon2D == nil or polygon2D.setVerticesFromXYZ == nil then
        return nil
    end

    local okSet = pcall(polygon2D.setVerticesFromXYZ, polygon2D, coordinates)
    if not okSet then
        return nil
    end
    return polygon2D
end

local function fpPaddockGetBounds(polygon)
    local minX, maxX = math.huge, -math.huge
    local minZ, maxZ = math.huge, -math.huge
    for _, point in ipairs(polygon or {}) do
        minX = math.min(minX, point.x)
        maxX = math.max(maxX, point.x)
        minZ = math.min(minZ, point.z)
        maxZ = math.max(maxZ, point.z)
    end
    return minX, maxX, minZ, maxZ
end

local function fpPaddockContainsPoint(x, z, polygon, polygon2D)
    if polygon2D ~= nil and polygon2D.getIsPosInside ~= nil then
        local ok, result = pcall(polygon2D.getIsPosInside, polygon2D, x, z)
        if ok and result ~= nil then
            return result == true, "GIANTS"
        end
    end
    return fpPaddockPointInPolygon(x, z, polygon), "Lua"
end

local function fpPaddockClearDebug()
    if g_debugManager ~= nil and g_debugManager.removeGroup ~= nil then
        g_debugManager:removeGroup(DerwenFieldPastures.PADDOCK_DEBUG_GROUP)
    end
end

local function fpPaddockAddDebugPoint(x, z, text)
    if DerwenFieldPastures.DEBUG ~= true then
        return
    end
    if DebugPoint == nil or DebugPoint.new == nil then
        return
    end
    local y = 0
    if g_terrainNode ~= nil and g_terrainNode ~= 0 and getTerrainHeightAtWorldPos ~= nil then
        y = getTerrainHeightAtWorldPos(g_terrainNode, x, 0, z)
    end
    local ok, point = pcall(DebugPoint.new)
    if not ok or point == nil then
        return
    end
    if point.createWithWorldPos ~= nil then
        point:createWithWorldPos(x, y + 0.25, z, true)
    end
    if point.setText ~= nil then
        point:setText(tostring(text or ""))
    end
    if point.addToManager ~= nil then
        point:addToManager(DerwenFieldPastures.PADDOCK_DEBUG_GROUP)
    end
end

local function fpPaddockGetFenceObject(placeable)
    if type(placeable) ~= "table" or type(placeable.getFence) ~= "function" then
        return nil
    end

    local ok, fence = pcall(placeable.getFence, placeable)
    if ok and type(fence) == "table" and type(fence.getSegments) == "function" then
        return fence
    end
    return nil
end

local function fpPaddockIsFencePlaceable(placeable)
    if type(placeable) ~= "table" then
        return false
    end

    -- Only accept real placeable objects. Specialisation subtables often inherit
    -- the placeable methods through a metatable, which made every spec_* table look
    -- like a separate fence and multiplied the same husbandry segments many times.
    if rawget(placeable, "spec_fence") ~= nil or rawget(placeable, "spec_husbandryFence") ~= nil then
        return true
    end

    local hasPlaceableIdentity = rawget(placeable, "rootNode") ~= nil
        or rawget(placeable, "configFileName") ~= nil
        or rawget(placeable, "configFileNameClean") ~= nil
        or rawget(placeable, "xmlFilename") ~= nil
        or rawget(placeable, "specializations") ~= nil
        or rawget(placeable, "typeName") ~= nil

    return hasPlaceableIdentity and fpPaddockGetFenceObject(placeable) ~= nil
end

local function fpPaddockRegisterRuntimeFence(placeable, source)
    if type(placeable) ~= "table" then
        return
    end
    if not fpPaddockIsFencePlaceable(placeable) then
        return
    end

    local registry = DerwenFieldPastures.runtimeFencePlaceables
    if type(registry) ~= "table" then
        registry = setmetatable({}, { __mode = "k" })
        DerwenFieldPastures.runtimeFencePlaceables = registry
    end
    local entry = registry[placeable]
    if type(entry) ~= "table" then
        entry = { sources = {} }
        registry[placeable] = entry
    end
    entry.sources[tostring(source or "runtime")] = true
end

local function fpPaddockUnregisterRuntimeFence(placeable)
    local registry = DerwenFieldPastures.runtimeFencePlaceables
    if type(registry) == "table" and type(placeable) == "table" then
        registry[placeable] = nil
    end
end

local function fpPaddockAddPlaceable(list, seen, discovery, placeable, source)
    if type(placeable) ~= "table" then
        return
    end
    if not fpPaddockIsFencePlaceable(placeable) then
        return
    end

    if not seen[placeable] then
        seen[placeable] = true
        table.insert(list, placeable)
    end
    discovery[placeable] = discovery[placeable] or {}
    discovery[placeable][tostring(source or "unknown")] = true
end


local function fpPaddockRegisterFenceCandidates(value, source, maxDepth, visited)
    if type(value) ~= "table" then
        return 0
    end

    visited = visited or {}
    if visited[value] then
        return 0
    end
    visited[value] = true

    local found = 0
    if fpPaddockIsFencePlaceable(value) then
        local registry = DerwenFieldPastures.runtimeFencePlaceables
        local wasKnown = type(registry) == "table" and registry[value] ~= nil
        fpPaddockRegisterRuntimeFence(value, source)
        if not wasKnown then
            found = found + 1
            dbg("Paddock runtime fence captured: source=%s file=%s hasLegacyOrdinary=%s hasHusbandry=%s hasFenceObject=%s", tostring(source),
                tostring(value.configFileNameClean or value.configFileName or value.xmlFilename or value.rootNode or "unknown"),
                tostring(value.spec_fence ~= nil), tostring(value.spec_husbandryFence ~= nil), tostring(fpPaddockGetFenceObject(value) ~= nil))
        end
    end

    if (maxDepth or 0) <= 0 then
        return found
    end

    local preferredKeys = {
        "placeable", "previewPlaceable", "currentPlaceable", "loadedPlaceable",
        "lastPlaceable", "placeablePreview", "placeableObject", "object",
        "brush", "previousBrush", "selectorBrush", "fence", "target"
    }
    for _, key in ipairs(preferredKeys) do
        local child = rawget(value, key)
        if type(child) == "table" then
            found = found + fpPaddockRegisterFenceCandidates(child, tostring(source) .. "." .. key, maxDepth - 1, visited)
        end
    end

    -- Event objects and brush instances do not use one consistent field name.
    -- Inspect their immediate table fields as a final bounded fallback.
    if maxDepth >= 2 then
        for key, child in pairs(value) do
            if type(child) == "table" and not visited[child] then
                local keyText = string.lower(tostring(key))
                if string.find(keyText, "placeable", 1, true) ~= nil
                    or string.find(keyText, "fence", 1, true) ~= nil
                    or string.find(keyText, "brush", 1, true) ~= nil
                    or fpPaddockIsFencePlaceable(child) then
                    found = found + fpPaddockRegisterFenceCandidates(child, tostring(source) .. "." .. tostring(key), maxDepth - 1, visited)
                end
            end
        end
    end

    return found
end

local function fpPaddockCaptureConstructionGuiFences()
    local found = 0
    local visited = {}
    local gui = g_gui
    if type(gui) == "table" then
        if type(gui.currentGui) == "table" then
            found = found + fpPaddockRegisterFenceCandidates(gui.currentGui, "constructionGui.current", 4, visited)
        end
        if type(gui.guis) == "table" then
            for name, screen in pairs(gui.guis) do
                local nameText = string.lower(tostring(name))
                if type(screen) == "table" and (string.find(nameText, "construction", 1, true) ~= nil or screen.brush ~= nil) then
                    found = found + fpPaddockRegisterFenceCandidates(screen, "constructionGui." .. tostring(name), 4, visited)
                end
            end
        end
    end
    return found
end

local function fpPaddockCollectPlaceables()
    fpPaddockCaptureConstructionGuiFences()

    local list = {}
    local seen = {}
    local discovery = {}
    local mission = g_currentMission
    if mission == nil then
        return list, discovery
    end

    local containers = {}
    if mission.placeables ~= nil then
        table.insert(containers, { values = mission.placeables, source = "mission.placeables" })
    end
    if mission.placeableSystem ~= nil and mission.placeableSystem.placeables ~= nil then
        table.insert(containers, { values = mission.placeableSystem.placeables, source = "placeableSystem.placeables" })
    end
    if mission.husbandrySystem ~= nil and mission.husbandrySystem.placeables ~= nil then
        table.insert(containers, { values = mission.husbandrySystem.placeables, source = "husbandrySystem.placeables" })
    end
    if mission.ownedItems ~= nil then
        table.insert(containers, { values = mission.ownedItems, source = "mission.ownedItems" })
    end
    if mission.ownedItemsByFarmId ~= nil then
        table.insert(containers, { values = mission.ownedItemsByFarmId, source = "mission.ownedItemsByFarmId" })
    end
    if mission.nodeToObject ~= nil then
        table.insert(containers, { values = mission.nodeToObject, source = "mission.nodeToObject" })
    end
    if mission.rootNodeToObject ~= nil then
        table.insert(containers, { values = mission.rootNodeToObject, source = "mission.rootNodeToObject" })
    end
    if mission.placeableSystem ~= nil then
        local placeableSystem = mission.placeableSystem
        if placeableSystem.nodeToPlaceable ~= nil then
            table.insert(containers, { values = placeableSystem.nodeToPlaceable, source = "placeableSystem.nodeToPlaceable" })
        end
        if placeableSystem.placeablesById ~= nil then
            table.insert(containers, { values = placeableSystem.placeablesById, source = "placeableSystem.placeablesById" })
        end
        if placeableSystem.idToPlaceable ~= nil then
            table.insert(containers, { values = placeableSystem.idToPlaceable, source = "placeableSystem.idToPlaceable" })
        end
    end

    local visitedContainers = {}
    local function scanContainer(container, source, depth)
        if type(container) ~= "table" or depth > 2 or visitedContainers[container] then
            return
        end
        visitedContainers[container] = true
        for _, value in pairs(container) do
            if type(value) == "table" then
                if fpPaddockIsFencePlaceable(value) then
                    fpPaddockAddPlaceable(list, seen, discovery, value, source)
                elseif value.rootNode == nil and value.configFileName == nil and value.specializations == nil and depth < 2 then
                    scanContainer(value, source, depth + 1)
                end
            end
        end
    end

    for _, containerInfo in ipairs(containers) do
        scanContainer(containerInfo.values, containerInfo.source, 0)
    end

    local registry = DerwenFieldPastures.runtimeFencePlaceables
    if type(registry) == "table" then
        for placeable, entry in pairs(registry) do
            if type(placeable) == "table" and placeable.isDeleted ~= true and placeable.isDeleting ~= true then
                fpPaddockAddPlaceable(list, seen, discovery, placeable, "runtimeRegistry")
                if type(entry) == "table" and type(entry.sources) == "table" then
                    for source in pairs(entry.sources) do
                        discovery[placeable]["runtime:" .. tostring(source)] = true
                    end
                end
            end
        end
    end

    return list, discovery
end

local function fpPaddockFormatDiscoverySources(sources)
    local names = {}
    for source in pairs(sources or {}) do
        table.insert(names, tostring(source))
    end
    table.sort(names)
    return #names > 0 and table.concat(names, "+") or "unknown"
end

local function fpPaddockGetClassName(object)
    if object == nil then
        return "nil"
    end
    if ClassUtil ~= nil and ClassUtil.getClassName ~= nil then
        local ok, result = pcall(ClassUtil.getClassName, object)
        if ok and result ~= nil then
            return tostring(result)
        end
    end
    if object.className ~= nil then
        return tostring(object.className)
    end
    if object.metadata ~= nil and object.metadata.className ~= nil then
        return tostring(object.metadata.className)
    end
    return "unknown"
end

local function fpPaddockReadAnimatedObjectState(animatedObject)
    if animatedObject == nil then
        return nil, nil, nil, "unknown"
    end

    local animation = animatedObject.animation
    local time = animation ~= nil and tonumber(animation.time) or nil
    local direction = animation ~= nil and tonumber(animation.direction) or 0
    if time == nil and animatedObject.getAnimTime ~= nil then
        local ok, result = pcall(animatedObject.getAnimTime, animatedObject)
        if ok then
            time = tonumber(result)
        end
    end

    local openedTarget = 1
    if animatedObject.aiBlockingRegion ~= nil and animatedObject.aiBlockingRegion.openedStateAnimTime ~= nil then
        openedTarget = tonumber(animatedObject.aiBlockingRegion.openedStateAnimTime) or 1
    end
    local closedTarget = openedTarget >= 0.5 and 0 or 1
    if time == nil then
        return nil, direction, openedTarget, "unknown"
    end
    if math.abs(time - closedTarget) <= 0.025 and (direction or 0) == 0 then
        return time, direction, openedTarget, "closed"
    end
    return time, direction, openedTarget, "open"
end

local function fpPaddockIsGenericGateSegment(segment)
    -- Welsh step stiles use the gate class but have no animated opening.
    if segment and segment.getId and segment:getId()=="STEP_STILE" then return false end
    if segment == nil then
        return false
    end
    if segment.metadata ~= nil and segment.metadata.gate ~= nil then
        return true
    end
    if type(segment.animatedObjects) == "table" and next(segment.animatedObjects) ~= nil then
        return true
    end
    local className = string.lower(fpPaddockGetClassName(segment))
    return string.find(className, "fencegate", 1, true) ~= nil
end

local function fpPaddockGetGenericGateState(segment)
    if not fpPaddockIsGenericGateSegment(segment) then
        return false, "none", nil, "notGate"
    end

    local animatedObjects = {}
    if type(segment.animatedObjects) == "table" then
        for _, animatedObject in pairs(segment.animatedObjects) do
            if type(animatedObject) == "table" then
                table.insert(animatedObjects, animatedObject)
            end
        end
    end
    if segment.animatedObject ~= nil then
        table.insert(animatedObjects, segment.animatedObject)
    end

    if #animatedObjects == 0 then
        return true, "unknown", nil, "noAnimatedObjects"
    end

    local allClosed = true
    local anyKnown = false
    local firstTime = nil
    local details = {}
    for index, animatedObject in ipairs(animatedObjects) do
        local time, direction, openedTarget, state = fpPaddockReadAnimatedObjectState(animatedObject)
        firstTime = firstTime or time
        anyKnown = anyKnown or time ~= nil
        if state ~= "closed" then
            allClosed = false
        end
        table.insert(details, string.format("a%d=time:%s dir:%s openTarget:%s state:%s", index, time ~= nil and string.format("%.3f", time) or "nil",
            tostring(direction), openedTarget ~= nil and string.format("%.3f", openedTarget) or "nil", state))
    end

    if not anyKnown then
        return true, "unknown", firstTime, table.concat(details, ";")
    end
    return true, allClosed and "closed" or "open", firstTime, table.concat(details, ";")
end

local function fpPaddockGetGateOpenState(segment)
    if segment == nil or segment.gateIndex == nil then
        return false, false, nil, "none", "notGate"
    end

    local time, direction, openedTarget, state = fpPaddockReadAnimatedObjectState(segment.animatedObject)
    if state == "unknown" then
        return true, false, nil, "unknown", string.format("time:nil dir:%s openTarget:%s", tostring(direction), tostring(openedTarget))
    end
    return true, state == "open", time, state, string.format("time:%.3f dir:%s openTarget:%.3f", time or -1, tostring(direction), openedTarget or -1)
end

local function fpPaddockDistanceSqToSegment(px, pz, x1, z1, x2, z2)
    local dx = x2 - x1
    local dz = z2 - z1
    local lenSq = dx * dx + dz * dz
    if lenSq <= 0.000001 then
        local ex = px - x1
        local ez = pz - z1
        return ex * ex + ez * ez
    end
    local t = ((px - x1) * dx + (pz - z1) * dz) / lenSq
    t = math.max(0, math.min(1, t))
    local sx = x1 + dx * t
    local sz = z1 + dz * t
    local ex = px - sx
    local ez = pz - sz
    return ex * ex + ez * ez
end

local function fpPaddockGetRegisteredHusbandrySet()
    local registered = {}
    local mission = g_currentMission
    local husbandrySystem = mission ~= nil and mission.husbandrySystem or nil
    local placeables = husbandrySystem ~= nil and husbandrySystem.placeables or nil
    if type(placeables) == "table" then
        for _, placeable in pairs(placeables) do
            if type(placeable) == "table" then
                registered[placeable] = true
            end
        end
    end
    return registered
end

local function fpPaddockCollectSegments(originX, originZ, radius)
    local segments = {}
    local stats = {
        placeables = 0,
        ordinaryFenceSegments = 0,
        standaloneHusbandryFenceSegments = 0,
        husbandryFenceSegments = 0,
        gateSegments = 0,
        legacyGateSegments = 0,
        genericGateSegments = 0,
        closedGates = 0,
        openGates = 0,
        unknownGateStates = 0,
        gateDiagnostics = {},
        ignoredHusbandryFenceSegments = 0,
        registeredHusbandryFenceSegments = 0,
        registeredHusbandryPlaceables = 0,
        standaloneHusbandryFencePlaceables = 0,
        husbandryRawFramePlaceables = 0,
        husbandryTransformedFramePlaceables = 0,
        ordinaryFencePlaceables = 0,
        genericFencePlaceables = 0,
        genericFenceSegments = 0,
        runtimeRegistryPlaceables = 0,
        missionDiscoveredPlaceables = 0
    }
    local radiusSq = radius * radius
    local registeredHusbandries = fpPaddockGetRegisteredHusbandrySet()
    -- Several construction-runtime wrappers can expose the same underlying Fence
    -- object before the game is saved. Process each Fence instance only once.
    local seenGenericFenceObjects = {}

    local function evaluateSegmentList(list)
        local nearestSq = math.huge
        local within = 0
        for _, candidate in ipairs(list or {}) do
            local distanceSq = fpPaddockDistanceSqToSegment(originX, originZ, candidate.x1, candidate.z1, candidate.x2, candidate.z2)
            nearestSq = math.min(nearestSq, distanceSq)
            if distanceSq <= radiusSq then
                within = within + 1
            end
        end
        return within, nearestSq < math.huge and math.sqrt(nearestSq) or math.huge
    end

    local function getPlaceableLabel(placeable)
        return tostring(placeable.configFileNameClean or placeable.configFileName or placeable.xmlFilename or placeable.rootNode or "unknown")
    end

    local function recordGate(placeable, sourceName, segment, x1, z1, x2, z2, state, gateTime, details)
        stats.gateSegments = stats.gateSegments + 1
        if sourceName == "legacy" then
            stats.legacyGateSegments = stats.legacyGateSegments + 1
        else
            stats.genericGateSegments = stats.genericGateSegments + 1
        end
        if state == "closed" then
            stats.closedGates = stats.closedGates + 1
        elseif state == "open" then
            stats.openGates = stats.openGates + 1
        else
            stats.unknownGateStates = stats.unknownGateStates + 1
        end
        local segmentId = segment ~= nil and (segment.id or segment.segmentId) or nil
        local diagnostic = {
            placeable = placeable,
            file = getPlaceableLabel(placeable),
            source = sourceName,
            segment = segment,
            segmentId = segmentId,
            className = fpPaddockGetClassName(segment),
            state = state,
            gateTime = gateTime,
            details = details,
            x1 = x1, z1 = z1, x2 = x2, z2 = z2,
            midX = (x1 + x2) * 0.5,
            midZ = (z1 + z2) * 0.5
        }
        table.insert(stats.gateDiagnostics, diagnostic)
        dbg("Paddock gate state: file=%s source=%s segmentId=%s class=%s state=%s animTime=%s details=%s endpoints=[%.2f,%.2f -> %.2f,%.2f]",
            diagnostic.file, sourceName, tostring(segmentId or "nil"), diagnostic.className, tostring(state), gateTime ~= nil and string.format("%.3f",
            gateTime) or "nil", tostring(details or "none"), x1, z1, x2, z2)
    end

    local paddockPlaceables, discoverySources = fpPaddockCollectPlaceables()
    for _, placeable in ipairs(paddockPlaceables) do
        stats.placeables = stats.placeables + 1
        local discovery = discoverySources[placeable] or {}
        if discovery.runtimeRegistry then
            stats.runtimeRegistryPlaceables = stats.runtimeRegistryPlaceables + 1
        end
        if discovery["mission.placeables"] or discovery["placeableSystem.placeables"] or discovery["mission.ownedItems"] or discovery["mission.ownedItemsByFarmId"] then
            stats.missionDiscoveredPlaceables = stats.missionDiscoveredPlaceables + 1
        end

        local specFence = placeable.spec_fence
        if specFence ~= nil and type(specFence.segments) == "table" then
            stats.ordinaryFencePlaceables = stats.ordinaryFencePlaceables + 1
            local ordinaryCandidates = {}
            for _, segment in ipairs(specFence.segments) do
                local x1 = tonumber(segment.x1)
                local z1 = tonumber(segment.z1)
                local x2 = tonumber(segment.x2)
                local z2 = tonumber(segment.z2)
                if x1 ~= nil and z1 ~= nil and x2 ~= nil and z2 ~= nil then
                    table.insert(ordinaryCandidates, { x1 = x1, z1 = z1, x2 = x2, z2 = z2 })
                end
            end
            local ordinaryWithin, ordinaryNearest = evaluateSegmentList(ordinaryCandidates)
            dbg("Paddock ordinary fence coordinates: file=%s discovery=%s nearest=%.2f within=%d segmentCount=%d", getPlaceableLabel(placeable),
                fpPaddockFormatDiscoverySources(discovery), ordinaryNearest, ordinaryWithin, #ordinaryCandidates)

            for _, segment in ipairs(specFence.segments) do
                local x1 = tonumber(segment.x1)
                local z1 = tonumber(segment.z1)
                local x2 = tonumber(segment.x2)
                local z2 = tonumber(segment.z2)
                if x1 ~= nil and z1 ~= nil and x2 ~= nil and z2 ~= nil and fpPaddockDistanceSqToSegment(originX, originZ, x1, z1, x2, z2) <= radiusSq then
                    local isGate, isOpen, gateTime, gateState, gateDetails = fpPaddockGetGateOpenState(segment)
                    if isGate then
                        recordGate(placeable, "legacy", segment, x1, z1, x2, z2, gateState, gateTime, gateDetails)
                    end
                    if not isGate or gateState == "closed" then
                        table.insert(segments, {
                            x1 = x1, z1 = z1, x2 = x2, z2 = z2,
                            placeable = placeable,
                            source = "constructionFence",
                            coordinateFrame = "world",
                            isGate = isGate,
                            gateTime = gateTime,
                            gateState = gateState
                        })
                    end
                    stats.ordinaryFenceSegments = stats.ordinaryFenceSegments + 1
                end
            end
        end

        -- FS25's current construction brush does not necessarily use spec_fence.
        -- It acquires a singleton placeable exposing getFence(), and FenceNewSegmentEvent
        -- adds FenceSegment objects to that shared Fence instance. Read that official
        -- Fence object directly for ordinary construction fences.
        local genericFence = nil
        if placeable.spec_husbandryFence == nil then
            genericFence = fpPaddockGetFenceObject(placeable)
        end
        local duplicateGenericFenceOwner = genericFence ~= nil and seenGenericFenceObjects[genericFence] or nil
        if genericFence ~= nil and duplicateGenericFenceOwner == nil then
            seenGenericFenceObjects[genericFence] = placeable
            stats.genericFencePlaceables = stats.genericFencePlaceables + 1
            local genericCandidates = {}
            local okGenericSegments, genericSegments = pcall(genericFence.getSegments, genericFence)
            if okGenericSegments and type(genericSegments) == "table" then
                for _, segment in ipairs(genericSegments) do
                    if type(segment) == "table" and type(segment.getStartPos) == "function" and type(segment.getEndPos) == "function" then
                        local okStart, x1, y1, z1 = pcall(segment.getStartPos, segment)
                        local okEnd, x2, y2, z2 = pcall(segment.getEndPos, segment)
                        if okStart and okEnd and x1 ~= nil and z1 ~= nil and x2 ~= nil and z2 ~= nil then
                            table.insert(genericCandidates, {
                                x1 = tonumber(x1), y1 = tonumber(y1) or 0, z1 = tonumber(z1),
                                x2 = tonumber(x2), y2 = tonumber(y2) or 0, z2 = tonumber(z2),
                                originalSegment = segment,
                                segmentId = segment.id or segment.segmentId,
                                className = fpPaddockGetClassName(segment)
                            })
                        end
                    end
                end
            end

            local genericWithin, genericNearest = evaluateSegmentList(genericCandidates)
            dbg("Paddock construction Fence object: file=%s discovery=%s nearest=%.2f within=%d segmentCount=%d", getPlaceableLabel(placeable),
                fpPaddockFormatDiscoverySources(discovery), genericNearest, genericWithin, #genericCandidates)

            for _, candidate in ipairs(genericCandidates) do
                if fpPaddockDistanceSqToSegment(originX, originZ, candidate.x1, candidate.z1, candidate.x2, candidate.z2) <= radiusSq then
                    local isGate, gateState, gateTime, gateDetails = fpPaddockGetGenericGateState(candidate.originalSegment)
                    if isGate then
                        recordGate(placeable, "FenceObject", candidate.originalSegment, candidate.x1, candidate.z1, candidate.x2, candidate.z2, gateState, gateTime, gateDetails)
                    end
                    if not isGate or gateState == "closed" then
                        table.insert(segments, {
                            x1 = candidate.x1, z1 = candidate.z1, x2 = candidate.x2, z2 = candidate.z2,
                            placeable = placeable,
                            source = "constructionFenceObject",
                            coordinateFrame = "world",
                            originalSegment = candidate.originalSegment,
                            isGate = isGate,
                            gateTime = gateTime,
                            gateState = gateState
                        })
                    end
                    stats.genericFenceSegments = stats.genericFenceSegments + 1
                end
            end
        elseif genericFence ~= nil then
            dbg("Paddock construction Fence duplicate skipped: file=%s discovery=%s sameFenceAs=%s", getPlaceableLabel(placeable),
                fpPaddockFormatDiscoverySources(discovery), getPlaceableLabel(duplicateGenericFenceOwner))
        end

        -- FenceSegment positions used by PlaceableHusbandryFence are not consistent
        -- across all husbandry/fence configurations: some are exposed in world space,
        -- while customizable pasture fences can be relative to the placeable root.
        -- Build both representations and choose the one nearest the scan origin.
        local specHusbandryFence = placeable.spec_husbandryFence
        local fence = specHusbandryFence ~= nil and specHusbandryFence.fence or nil
        if fence ~= nil and fence.getSegments ~= nil then
            local isRegisteredHusbandry = registeredHusbandries[placeable] == true
            if isRegisteredHusbandry then
                stats.registeredHusbandryPlaceables = stats.registeredHusbandryPlaceables + 1
            else
                stats.standaloneHusbandryFencePlaceables = stats.standaloneHusbandryFencePlaceables + 1
            end

            local rawSegments = {}
            local transformedSegments = {}
            local okSegments, husbandrySegments = pcall(fence.getSegments, fence)
            if okSegments and type(husbandrySegments) == "table" then
                for _, segment in ipairs(husbandrySegments) do
                    if segment.getStartPos ~= nil and segment.getEndPos ~= nil then
                        local okStart, x1, y1, z1 = pcall(segment.getStartPos, segment)
                        local okEnd, x2, y2, z2 = pcall(segment.getEndPos, segment)
                        if okStart and okEnd and x1 ~= nil and z1 ~= nil and x2 ~= nil and z2 ~= nil then
                            local base = {
                                x1 = tonumber(x1), y1 = tonumber(y1) or 0, z1 = tonumber(z1),
                                x2 = tonumber(x2), y2 = tonumber(y2) or 0, z2 = tonumber(z2),
                                originalSegment = segment
                            }
                            table.insert(rawSegments, base)

                            if placeable.rootNode ~= nil and placeable.rootNode ~= 0 and localToWorld ~= nil then
                                local okWorld1, wx1, wy1, wz1 = pcall(localToWorld, placeable.rootNode, base.x1, base.y1, base.z1)
                                local okWorld2, wx2, wy2, wz2 = pcall(localToWorld, placeable.rootNode, base.x2, base.y2, base.z2)
                                if okWorld1 and okWorld2 and wx1 ~= nil and wz1 ~= nil and wx2 ~= nil and wz2 ~= nil then
                                    table.insert(transformedSegments, {
                                        x1 = wx1, y1 = wy1 or 0, z1 = wz1,
                                        x2 = wx2, y2 = wy2 or 0, z2 = wz2,
                                        originalSegment = segment
                                    })
                                end
                            end
                        end
                    end
                end
            end

            local rawWithin, rawNearest = evaluateSegmentList(rawSegments)
            local transformedWithin, transformedNearest = evaluateSegmentList(transformedSegments)
            local chosenSegments = rawSegments
            local coordinateFrame = "raw"
            if #transformedSegments == #rawSegments and #transformedSegments > 0 then
                if transformedWithin > rawWithin or (transformedWithin == rawWithin and transformedNearest + 1.0 < rawNearest) then
                    chosenSegments = transformedSegments
                    coordinateFrame = "localToWorld"
                end
            end

            if coordinateFrame == "localToWorld" then
                stats.husbandryTransformedFramePlaceables = stats.husbandryTransformedFramePlaceables + 1
            else
                stats.husbandryRawFramePlaceables = stats.husbandryRawFramePlaceables + 1
            end

            local rootX, rootY, rootZ = 0, 0, 0
            if placeable.rootNode ~= nil and placeable.rootNode ~= 0 and getWorldTranslation ~= nil then
                local okRoot, rx, ry, rz = pcall(getWorldTranslation, placeable.rootNode)
                if okRoot then
                    rootX, rootY, rootZ = rx or 0, ry or 0, rz or 0
                end
            end
            dbg(("Paddock husbandry fence coordinates: file=%s registered=%s root=%.2f,%.2f rawNearest=%.2f rawWithin=%d "
                .. "transformedNearest=%.2f transformedWithin=%d chosen=%s segmentCount=%d"), getPlaceableLabel(placeable), tostring(isRegisteredHusbandry),
                rootX, rootZ, rawNearest, rawWithin, transformedNearest, transformedWithin, coordinateFrame, #chosenSegments)

            for _, candidate in ipairs(chosenSegments) do
                if fpPaddockDistanceSqToSegment(originX, originZ, candidate.x1, candidate.z1, candidate.x2, candidate.z2) <= radiusSq then
                    stats.husbandryFenceSegments = stats.husbandryFenceSegments + 1
                    local source = isRegisteredHusbandry and "registeredHusbandryFence" or "standaloneHusbandryFence"
                    table.insert(segments, {
                        x1 = candidate.x1, z1 = candidate.z1, x2 = candidate.x2, z2 = candidate.z2,
                        placeable = placeable,
                        source = source,
                        coordinateFrame = coordinateFrame,
                        originalSegment = candidate.originalSegment,
                        isRegisteredHusbandry = isRegisteredHusbandry,
                        isGate = false,
                        gateTime = nil
                    })
                    if isRegisteredHusbandry then
                        stats.registeredHusbandryFenceSegments = stats.registeredHusbandryFenceSegments + 1
                    else
                        stats.standaloneHusbandryFenceSegments = stats.standaloneHusbandryFenceSegments + 1
                    end
                end
            end
        end
    end

    return segments, stats
end

local function fpPaddockBuildGraph(segments, tolerance)
    local nodes = {}
    local edges = {}
    local toleranceSq = tolerance * tolerance

    local function getNodeIndex(x, z)
        for index, node in ipairs(nodes) do
            local dx = node.x - x
            local dz = node.z - z
            if dx * dx + dz * dz <= toleranceSq then
                node.x = (node.x * node.samples + x) / (node.samples + 1)
                node.z = (node.z * node.samples + z) / (node.samples + 1)
                node.samples = node.samples + 1
                return index
            end
        end
        table.insert(nodes, { x = x, z = z, samples = 1, edges = {} })
        return #nodes
    end

    for _, segment in ipairs(segments) do
        local a = getNodeIndex(segment.x1, segment.z1)
        local b = getNodeIndex(segment.x2, segment.z2)
        if a ~= b then
            local edge = { a = a, b = b, source = segment.source, segment = segment }
            table.insert(edges, edge)
            local edgeIndex = #edges
            table.insert(nodes[a].edges, edgeIndex)
            table.insert(nodes[b].edges, edgeIndex)
        end
    end

    return nodes, edges
end

local function fpPaddockBuildClosedLoops(nodes, edges, gateGapMax)
    local visitedNodes = {}
    local loops = {}
    local openComponents = {}
    local components = {}
    gateGapMax = gateGapMax or 0

    local function orderPath(startNode, endNode, expectedCount)
        local ordered = {}
        local current = startNode
        local previous = nil
        local safety = 0
        while current ~= nil and safety <= expectedCount + 2 do
            safety = safety + 1
            table.insert(ordered, { x = nodes[current].x, z = nodes[current].z, nodeIndex = current })
            if current == endNode then
                break
            end
            local nextNode = nil
            for _, edgeIndex in ipairs(nodes[current].edges) do
                local edge = edges[edgeIndex]
                local candidate = edge.a == current and edge.b or edge.a
                if candidate ~= previous then
                    nextNode = candidate
                    break
                end
            end
            previous, current = current, nextNode
        end
        if current == endNode and #ordered == expectedCount then
            return ordered
        end
        return nil
    end

    local function nodeDistance(aIndex, bIndex)
        local a = nodes[aIndex]
        local b = nodes[bIndex]
        local dx = a.x - b.x
        local dz = a.z - b.z
        return math.sqrt(dx * dx + dz * dz)
    end

    local function componentPlaceable(component)
        local placeable = nil
        for _, edgeIndex in ipairs(component.edges or {}) do
            local edge = edges[edgeIndex]
            local edgePlaceable = edge ~= nil and edge.segment ~= nil and edge.segment.placeable or nil
            if placeable == nil then
                placeable = edgePlaceable
            elseif edgePlaceable ~= placeable then
                return nil
            end
        end
        return placeable
    end

    for startIndex = 1, #nodes do
        if not visitedNodes[startIndex] then
            local queue = { startIndex }
            local componentNodes = {}
            local componentEdgeSet = {}
            visitedNodes[startIndex] = true
            local head = 1
            while head <= #queue do
                local nodeIndex = queue[head]
                head = head + 1
                table.insert(componentNodes, nodeIndex)
                for _, edgeIndex in ipairs(nodes[nodeIndex].edges) do
                    componentEdgeSet[edgeIndex] = true
                    local edge = edges[edgeIndex]
                    local other = edge.a == nodeIndex and edge.b or edge.a
                    if not visitedNodes[other] then
                        visitedNodes[other] = true
                        table.insert(queue, other)
                    end
                end
            end

            local componentEdges = {}
            for edgeIndex in pairs(componentEdgeSet) do
                table.insert(componentEdges, edgeIndex)
            end

            local gapNodes = {}
            local simpleLoop = #componentNodes >= 3 and #componentEdges == #componentNodes
            local simpleOpenChain = #componentNodes >= 2 and #componentEdges == #componentNodes - 1
            for _, nodeIndex in ipairs(componentNodes) do
                local degree = #nodes[nodeIndex].edges
                if degree ~= 2 then
                    simpleLoop = false
                end
                if degree == 1 then
                    table.insert(gapNodes, nodeIndex)
                elseif degree ~= 2 then
                    simpleOpenChain = false
                end
            end
            if #gapNodes ~= 2 then
                simpleOpenChain = false
            end

            table.insert(components, {
                nodes = componentNodes,
                edges = componentEdges,
                gaps = gapNodes,
                simpleLoop = simpleLoop,
                simpleOpenChain = simpleOpenChain,
                consumed = false
            })
        end
    end

    -- Preserve genuinely closed components first.
    for _, component in ipairs(components) do
        if component.simpleLoop then
            local ordered = orderPath(component.nodes[1], component.nodes[1], #component.nodes)
            -- orderPath stops immediately when start=end, so retain the original loop walker.
            ordered = {}
            local current = component.nodes[1]
            local previous = nil
            local safety = 0
            repeat
                safety = safety + 1
                table.insert(ordered, { x = nodes[current].x, z = nodes[current].z, nodeIndex = current })
                local nextNode = nil
                for _, edgeIndex in ipairs(nodes[current].edges) do
                    local edge = edges[edgeIndex]
                    local candidate = edge.a == current and edge.b or edge.a
                    if candidate ~= previous then
                        nextNode = candidate
                        break
                    end
                end
                previous, current = current, nextNode
            until current == component.nodes[1] or current == nil or safety > #component.nodes + 2

            if current == component.nodes[1] and #ordered == #component.nodes then
                table.insert(loops, {
                    polygon = ordered,
                    areaSqm = fpPaddockPolygonArea(ordered),
                    nodeCount = #component.nodes,
                    edgeCount = #component.edges,
                    syntheticClosure = false
                })
                component.consumed = true
            end
        end
    end

    -- A real-world enclosure can be part of a larger connected fence network.
    -- In that case the component is not a "simple loop" because tracks, yard
    -- fences or adjoining field boundaries create branches.  Peel leaf/branch
    -- nodes away and accept the remaining 2-core only when it resolves to one
    -- unambiguous simple cycle.  Closed gate segments remain ordinary edges, so
    -- an open gate naturally breaks the cycle before this stage.
    for _, component in ipairs(components) do
        if not component.consumed and #component.nodes >= 3 and #component.edges >= 3 then
            local activeNodes = {}
            local activeEdges = {}
            local degree = {}
            local adjacency = {}

            for _, nodeIndex in ipairs(component.nodes) do
                activeNodes[nodeIndex] = true
                degree[nodeIndex] = 0
                adjacency[nodeIndex] = {}
            end
            for _, edgeIndex in ipairs(component.edges) do
                local edge = edges[edgeIndex]
                if edge ~= nil then
                    activeEdges[edgeIndex] = true
                    degree[edge.a] = (degree[edge.a] or 0) + 1
                    degree[edge.b] = (degree[edge.b] or 0) + 1
                    table.insert(adjacency[edge.a], { node = edge.b, edge = edgeIndex })
                    table.insert(adjacency[edge.b], { node = edge.a, edge = edgeIndex })
                end
            end

            local queue = {}
            local queueHead = 1
            for _, nodeIndex in ipairs(component.nodes) do
                if (degree[nodeIndex] or 0) <= 1 then
                    table.insert(queue, nodeIndex)
                end
            end

            while queueHead <= #queue do
                local nodeIndex = queue[queueHead]
                queueHead = queueHead + 1
                if activeNodes[nodeIndex] then
                    activeNodes[nodeIndex] = nil
                    for _, connection in ipairs(adjacency[nodeIndex] or {}) do
                        if activeEdges[connection.edge] then
                            activeEdges[connection.edge] = nil
                            if activeNodes[connection.node] then
                                degree[connection.node] = math.max(0, (degree[connection.node] or 0) - 1)
                                if degree[connection.node] <= 1 then
                                    table.insert(queue, connection.node)
                                end
                            end
                        end
                    end
                end
            end

            local coreNodes = {}
            local coreEdges = {}
            local coreDegree = {}
            for _, nodeIndex in ipairs(component.nodes) do
                if activeNodes[nodeIndex] then
                    table.insert(coreNodes, nodeIndex)
                    coreDegree[nodeIndex] = 0
                end
            end
            for _, edgeIndex in ipairs(component.edges) do
                if activeEdges[edgeIndex] then
                    local edge = edges[edgeIndex]
                    if edge ~= nil and activeNodes[edge.a] and activeNodes[edge.b] then
                        table.insert(coreEdges, edgeIndex)
                        coreDegree[edge.a] = (coreDegree[edge.a] or 0) + 1
                        coreDegree[edge.b] = (coreDegree[edge.b] or 0) + 1
                    end
                end
            end

            local simpleCoreCycle = #coreNodes >= 3 and #coreEdges == #coreNodes
            if simpleCoreCycle then
                for _, nodeIndex in ipairs(coreNodes) do
                    if coreDegree[nodeIndex] ~= 2 then
                        simpleCoreCycle = false
                        break
                    end
                end
            end

            if simpleCoreCycle then
                local coreEdgeSet = {}
                for _, edgeIndex in ipairs(coreEdges) do
                    coreEdgeSet[edgeIndex] = true
                end

                local ordered = {}
                local startNode = coreNodes[1]
                local current = startNode
                local previous = nil
                local safety = 0
                repeat
                    safety = safety + 1
                    table.insert(ordered, { x = nodes[current].x, z = nodes[current].z, nodeIndex = current })
                    local nextNode = nil
                    for _, edgeIndex in ipairs(nodes[current].edges) do
                        if coreEdgeSet[edgeIndex] then
                            local edge = edges[edgeIndex]
                            local candidate = edge.a == current and edge.b or edge.a
                            if candidate ~= previous then
                                nextNode = candidate
                                break
                            end
                        end
                    end
                    previous, current = current, nextNode
                until current == startNode or current == nil or safety > #coreNodes + 2

                if current == startNode and #ordered == #coreNodes then
                    table.insert(loops, {
                        polygon = ordered,
                        areaSqm = fpPaddockPolygonArea(ordered),
                        nodeCount = #coreNodes,
                        edgeCount = #coreEdges,
                        syntheticClosure = false,
                        derivedFromBranchedComponent = true,
                        prunedBranchNodes = #component.nodes - #coreNodes,
                        prunedBranchEdges = #component.edges - #coreEdges
                    })
                    component.consumed = true
                    dbg("Paddock branched component resolved to a single closed cycle: coreNodes=%d coreEdges=%d prunedNodes=%d prunedEdges=%d area=%.1f",
                        #coreNodes, #coreEdges, #component.nodes - #coreNodes, #component.edges - #coreEdges, fpPaddockPolygonArea(ordered))
                end
            end
        end
    end

    -- Husbandry gates can be stored as a detached one-edge component inside the
    -- opening of the main fence chain. Join the two small side gaps around that
    -- edge instead of incorrectly bridging across the entire entrance.
    for _, chain in ipairs(components) do
        if not chain.consumed and chain.simpleOpenChain and #chain.nodes >= 3 then
            local chainPlaceable = componentPlaceable(chain)
            local bestGate = nil
            local best = nil
            for _, gate in ipairs(components) do
                if gate ~= chain and not gate.consumed and gate.simpleOpenChain and #gate.nodes == 2 and #gate.edges == 1 then
                    local gatePlaceable = componentPlaceable(gate)
                    if chainPlaceable ~= nil and gatePlaceable == chainPlaceable then
                        local a, b = chain.gaps[1], chain.gaps[2]
                        local c, d = gate.gaps[1], gate.gaps[2]
                        local ac, bd = nodeDistance(a, c), nodeDistance(b, d)
                        local ad, bc = nodeDistance(a, d), nodeDistance(b, c)
                        local option1 = ac + bd
                        local option2 = ad + bc
                        local pairing
                        local total
                        if option1 <= option2 then
                            pairing = { chainA = a, chainB = b, gateA = c, gateB = d, bridgeA = ac, bridgeB = bd }
                            total = option1
                        else
                            pairing = { chainA = a, chainB = b, gateA = d, gateB = c, bridgeA = ad, bridgeB = bc }
                            total = option2
                        end
                        local gateLength = nodeDistance(c, d)
                        if pairing.bridgeA <= gateGapMax and pairing.bridgeB <= gateGapMax and total <= gateGapMax + DerwenFieldPastures.PADDOCK_GATE_GAP_EPSILON then
                            if best == nil or total < best.total then
                                bestGate = gate
                                best = pairing
                                best.total = total
                                best.gateLength = gateLength
                            end
                        end
                    end
                end
            end

            if bestGate ~= nil and best ~= nil then
                local ordered = orderPath(best.chainA, best.chainB, #chain.nodes)
                if ordered ~= nil then
                    table.insert(ordered, { x = nodes[best.gateB].x, z = nodes[best.gateB].z, nodeIndex = best.gateB })
                    table.insert(ordered, { x = nodes[best.gateA].x, z = nodes[best.gateA].z, nodeIndex = best.gateA })
                    table.insert(loops, {
                        polygon = ordered,
                        areaSqm = fpPaddockPolygonArea(ordered),
                        nodeCount = #chain.nodes + #bestGate.nodes,
                        edgeCount = #chain.edges + #bestGate.edges,
                        syntheticClosure = true,
                        detachedGate = true,
                        gateGapDistance = best.total,
                        gateBridgeA = best.bridgeA,
                        gateBridgeB = best.bridgeB,
                        gateSegmentLength = best.gateLength,
                        gateGapStart = { x = nodes[best.chainA].x, z = nodes[best.chainA].z },
                        gateGapEnd = { x = nodes[best.chainB].x, z = nodes[best.chainB].z }
                    })
                    chain.consumed = true
                    bestGate.consumed = true
                end
            end
        end
    end

    -- Remaining simple chains can still represent a separate gate opening where
    -- the gate itself is not exposed as a readable fence segment.
    for _, component in ipairs(components) do
        if not component.consumed and component.simpleOpenChain then
            local gapAIndex = component.gaps[1]
            local gapBIndex = component.gaps[2]
            local gapDistance = nodeDistance(gapAIndex, gapBIndex)
            if #component.nodes >= 3 and gapDistance <= gateGapMax + DerwenFieldPastures.PADDOCK_GATE_GAP_EPSILON then
                local ordered = orderPath(gapAIndex, gapBIndex, #component.nodes)
                if ordered ~= nil then
                    local gapA = nodes[gapAIndex]
                    local gapB = nodes[gapBIndex]
                    table.insert(loops, {
                        polygon = ordered,
                        areaSqm = fpPaddockPolygonArea(ordered),
                        nodeCount = #component.nodes,
                        edgeCount = #component.edges,
                        syntheticClosure = true,
                        detachedGate = false,
                        gateGapDistance = gapDistance,
                        gateGapStart = { x = gapA.x, z = gapA.z },
                        gateGapEnd = { x = gapB.x, z = gapB.z }
                    })
                    component.consumed = true
                end
            end
        end
    end

    for _, component in ipairs(components) do
        if not component.consumed then
            if component.simpleOpenChain and #component.gaps == 2 then
                component.gapDistance = nodeDistance(component.gaps[1], component.gaps[2])
            end
            table.insert(openComponents, component)
        end
    end

    return loops, openComponents
end


function DerwenFieldPastures.Vegetation.clamp(value, minimum, maximum)
    value = tonumber(value) or 0
    return math.max(minimum or 0, math.min(maximum or 1, value))
end

function DerwenFieldPastures.Vegetation.getTerrainRoot()
    if g_terrainNode ~= nil and g_terrainNode ~= 0 then
        return g_terrainNode
    end
    if g_currentMission == nil then
        return nil
    end
    return g_currentMission.terrainRootNode or g_currentMission.terrainRoot or g_currentMission.terrainId
end

function DerwenFieldPastures.Vegetation.looksLikeBushName(name)
    if name == nil then
        return false
    end
    local upper = string.upper(tostring(name))
    for _, keyword in ipairs(DerwenFieldPastures.VEGETATION_BUSH_KEYWORDS or {}) do
        if string.find(upper, keyword, 1, true) ~= nil then
            return true
        end
    end
    return false
end

function DerwenFieldPastures.Vegetation.addCandidate(candidateNames, candidateLookup, name)
    if name == nil or name == "" or not DerwenFieldPastures.Vegetation.looksLikeBushName(name) then
        return
    end
    local key = string.upper(tostring(name))
    if candidateLookup[key] ~= true then
        candidateLookup[key] = true
        candidateNames[#candidateNames + 1] = tostring(name)
    end
end

function DerwenFieldPastures.Vegetation.collectNamesFromTable(candidateNames, candidateLookup, sourceTable)
    if type(sourceTable) ~= "table" then
        return
    end
    for key, value in pairs(sourceTable) do
        if type(key) == "string" then
            DerwenFieldPastures.Vegetation.addCandidate(candidateNames, candidateLookup, key)
        end
        if type(value) == "string" then
            DerwenFieldPastures.Vegetation.addCandidate(candidateNames, candidateLookup, value)
        elseif type(value) == "table" then
            DerwenFieldPastures.Vegetation.addCandidate(candidateNames, candidateLookup, value.name)
            DerwenFieldPastures.Vegetation.addCandidate(candidateNames, candidateLookup, value.nameUpper)
            DerwenFieldPastures.Vegetation.addCandidate(candidateNames, candidateLookup, value.nameLower)
            DerwenFieldPastures.Vegetation.addCandidate(candidateNames, candidateLookup, value.layerName)
            DerwenFieldPastures.Vegetation.addCandidate(candidateNames, candidateLookup, value.foliageName)
            DerwenFieldPastures.Vegetation.addCandidate(candidateNames, candidateLookup, value.typeName)
        end
    end
end

function DerwenFieldPastures.Vegetation.getFoliagePaint(name)
    local foliageSystem = g_currentMission ~= nil and g_currentMission.foliageSystem or nil
    if foliageSystem == nil or foliageSystem.getFoliagePaintByName == nil then
        return nil, nil
    end
    local variants = { tostring(name), string.lower(tostring(name)), string.upper(tostring(name)) }
    for _, variant in ipairs(variants) do
        local ok, foliagePaint = pcall(foliageSystem.getFoliagePaintByName, foliageSystem, variant)
        if ok and foliagePaint ~= nil then
            return foliagePaint, variant
        end
    end
    return nil, nil
end

function DerwenFieldPastures.Vegetation.getLayerNumChannels(dataPlaneId)
    if dataPlaneId == nil or getTerrainDetailNumChannels == nil then
        return nil
    end
    local ok, numChannels = pcall(getTerrainDetailNumChannels, dataPlaneId)
    if ok and tonumber(numChannels) ~= nil and tonumber(numChannels) > 0 then
        return tonumber(numChannels)
    end
    return nil
end

function DerwenFieldPastures.Vegetation.isDepletableBushLayer(layer)
    local name = string.upper(tostring(layer ~= nil and layer.name or ""))
    for _, keyword in ipairs(DerwenFieldPastures.VEGETATION_NONDEPLETABLE_BUSH_KEYWORDS or {}) do
        if string.find(name, keyword, 1, true) ~= nil then
            return false
        end
    end
    for _, keyword in ipairs(DerwenFieldPastures.VEGETATION_DEPLETABLE_BUSH_KEYWORDS or {}) do
        if string.find(name, keyword, 1, true) ~= nil then
            return true
        end
    end
    return false
end

function DerwenFieldPastures.Vegetation.getBushModifier(layer)
    if layer == nil or layer.dataPlaneId == nil
        or DensityMapModifier == nil or DensityMapFilter == nil or DensityValueCompareType == nil
        or DensityCoordType == nil then
        return nil, "density map API unavailable"
    end

    -- A terrain detail data plane already represents one foliage type. Its
    -- channels contain the foliage density/state, not the foliage type index.
    -- Clear those state channels to remove the visible foliage.
    local firstChannel = math.max(0, math.floor(tonumber(layer.firstChannel) or 0))
    local numChannels = math.floor(tonumber(layer.numChannels) or 0)
    if numChannels <= 0 then
        numChannels = math.floor(tonumber(DerwenFieldPastures.Vegetation.getLayerNumChannels(layer.dataPlaneId)) or 0)
    end
    if numChannels <= 0 then
        return nil, "foliage state channel count unavailable"
    end

    DerwenFieldPastures.vegetationBushModifierCache = DerwenFieldPastures.vegetationBushModifierCache or {}
    local key = string.format("state:%s:%d:%d", tostring(layer.dataPlaneId), firstChannel, numChannels)
    local cached = DerwenFieldPastures.vegetationBushModifierCache[key]
    if cached ~= nil then
        return cached, nil
    end

    local terrainRoot = DerwenFieldPastures.Vegetation.getTerrainRoot()
    local okModifier, modifier = pcall(DensityMapModifier.new, layer.dataPlaneId, firstChannel, numChannels, terrainRoot)
    if not okModifier or modifier == nil then
        return nil, string.format("foliage-state modifier creation failed: %s", tostring(modifier))
    end

    -- GIANTS constructs DensityMapFilter from the modifier whose channels it
    -- filters. Passing the data-plane id directly creates an unusable filter.
    local okFilter, filter = pcall(DensityMapFilter.new, modifier)
    if not okFilter or filter == nil then
        return nil, string.format("foliage-state filter creation failed: %s", tostring(filter))
    end
    local okCompare, compareError = pcall(filter.setValueCompareParams, filter, DensityValueCompareType.GREATER, 0)
    if not okCompare then
        return nil, string.format("foliage-state filter comparison failed: %s", tostring(compareError))
    end

    cached = {
        modifier = modifier,
        filter = filter,
        firstChannel = firstChannel,
        numChannels = numChannels,
        terrainRoot = terrainRoot,
        mode = "densityState"
    }
    DerwenFieldPastures.vegetationBushModifierCache[key] = cached
    return cached, nil
end

function DerwenFieldPastures.Vegetation.removeBushPatch(point, patchSize)
    if point == nil or type(point.layers) ~= "table" then
        return false, 0, "sample has no foliage layers"
    end
    local x = tonumber(point.x)
    local z = tonumber(point.z)
    if x == nil or z == nil then
        return false, 0, "sample has no world position"
    end
    local half = math.max(0.5, (tonumber(patchSize) or 2) * 0.5)
    local removedLayers = 0
    local lastReason = nil
    for _, layer in ipairs(point.layers) do
        if DerwenFieldPastures.Vegetation.isDepletableBushLayer(layer)
            and DerwenFieldPastures.Vegetation.getDensity(layer, x, z) > 0 then
            local cached, modifierReason = DerwenFieldPastures.Vegetation.getBushModifier(layer)
            if cached == nil then
                lastReason = modifierReason or "density-map modifier unavailable"
            else
                local okCoords, coordsError = pcall(cached.modifier.setParallelogramWorldCoords, cached.modifier,
                    x - half, z - half, x + half, z - half, x - half, z + half,
                    DensityCoordType.POINT_POINT_POINT)
                if not okCoords then
                    lastReason = string.format("coordinate setup failed: %s", tostring(coordsError))
                else
                    local beforeType = nil
                    if getDensityTypeIndexAtWorldPos ~= nil then
                        local okBefore, valueBefore = pcall(getDensityTypeIndexAtWorldPos, layer.dataPlaneId, x, 0, z)
                        if okBefore then beforeType = tonumber(valueBefore) end
                    end
                    local beforeStates = nil
                    if getDensityStatesAtWorldPos ~= nil then
                        local okStates, valueStates = pcall(getDensityStatesAtWorldPos, layer.dataPlaneId, x, 0, z)
                        if okStates then beforeStates = tonumber(valueStates) end
                    end

                    local okExecute, changedArea, totalArea = pcall(cached.modifier.executeSet, cached.modifier, 0, cached.filter)
                    if not okExecute then
                        lastReason = string.format("foliage-state executeSet failed: %s", tostring(changedArea))
                    else
                        local afterType = nil
                        if getDensityTypeIndexAtWorldPos ~= nil then
                            local okAfter, valueAfter = pcall(getDensityTypeIndexAtWorldPos, layer.dataPlaneId, x, 0, z)
                            if okAfter then afterType = tonumber(valueAfter) end
                        end
                        local afterStates = nil
                        if getDensityStatesAtWorldPos ~= nil then
                            local okAfterStates, valueAfterStates = pcall(getDensityStatesAtWorldPos, layer.dataPlaneId, x, 0, z)
                            if okAfterStates then afterStates = tonumber(valueAfterStates) end
                        end

                        local centreCleared = (afterStates ~= nil and afterStates <= 0)
                            or (afterType ~= nil and afterType ~= tonumber(layer.typeIndex))
                            or DerwenFieldPastures.Vegetation.getDensity(layer, x, z) <= 0
                        if centreCleared then
                            removedLayers = removedLayers + 1
                        else
                            lastReason = string.format(
                                "foliage-state clear did not change centre (layer=%s beforeType=%s afterType=%s beforeStates=%s afterStates=%s channels=%s+%s changed=%s total=%s)",
                                tostring(layer.name), tostring(beforeType), tostring(afterType), tostring(beforeStates), tostring(afterStates),
                                tostring(cached.firstChannel), tostring(cached.numChannels), tostring(changedArea), tostring(totalArea))
                        end
                    end
                end
            end
        end
    end
    return removedLayers > 0, removedLayers, lastReason
end

function DerwenFieldPastures.Vegetation.getBushPointOrderValue(point, salt)
    local x = tonumber(point ~= nil and point.x) or 0
    local z = tonumber(point ~= nil and point.z) or 0
    local value = math.sin((x + (tonumber(salt) or 0) * 0.013) * 12.9898 + z * 78.233) * 43758.5453
    return value - math.floor(value)
end

function DerwenFieldPastures.Vegetation.prepareBushSamplePoints(points, salt)
    local prepared = {}
    for _, point in ipairs(points or {}) do
        prepared[#prepared + 1] = point
    end
    table.sort(prepared, function(a, b)
        return DerwenFieldPastures.Vegetation.getBushPointOrderValue(a, salt) < DerwenFieldPastures.Vegetation.getBushPointOrderValue(b, salt)
    end)
    return prepared
end

function DerwenFieldPastures.Vegetation.resolveBushLayer(name)
    local terrainRoot = DerwenFieldPastures.Vegetation.getTerrainRoot()
    if terrainRoot == nil then
        return nil
    end

    local variants = { tostring(name), string.lower(tostring(name)), string.upper(tostring(name)) }
    local checked = {}
    for _, variant in ipairs(variants) do
        if checked[variant] ~= true then
            checked[variant] = true
            if getTerrainDataPlaneByName ~= nil then
                local ok, dataPlaneId = pcall(getTerrainDataPlaneByName, terrainRoot, variant)
                if ok and tonumber(dataPlaneId) ~= nil and tonumber(dataPlaneId) > 0 then
                    local typeIndex = nil
                    if getTerrainDetailTypeIndex ~= nil then
                        local okType, resolvedTypeIndex = pcall(getTerrainDetailTypeIndex, dataPlaneId)
                        if okType and tonumber(resolvedTypeIndex) ~= nil and tonumber(resolvedTypeIndex) > 0 then
                            typeIndex = tonumber(resolvedTypeIndex)
                        end
                    end
                    if typeIndex ~= nil then
                        return { name = variant, dataPlaneId = dataPlaneId, typeIndex = typeIndex, firstChannel = 0,
                            numChannels = DerwenFieldPastures.Vegetation.getLayerNumChannels(dataPlaneId), source = "terrainDataPlane" }
                    end
                end
            end
            if getTerrainDetailByName ~= nil then
                local ok, detailId = pcall(getTerrainDetailByName, terrainRoot, variant)
                if ok and tonumber(detailId) ~= nil and tonumber(detailId) > 0 then
                    local typeIndex = nil
                    if getTerrainDetailTypeIndex ~= nil then
                        local okType, resolvedTypeIndex = pcall(getTerrainDetailTypeIndex, detailId)
                        if okType and tonumber(resolvedTypeIndex) ~= nil and tonumber(resolvedTypeIndex) > 0 then
                            typeIndex = tonumber(resolvedTypeIndex)
                        end
                    end
                    if typeIndex ~= nil then
                        return { name = variant, dataPlaneId = detailId, typeIndex = typeIndex, firstChannel = 0,
                            numChannels = DerwenFieldPastures.Vegetation.getLayerNumChannels(detailId), source = "terrainDetail" }
                    end
                end
            end
        end
    end

    local foliagePaint, resolvedName = DerwenFieldPastures.Vegetation.getFoliagePaint(name)
    if foliagePaint ~= nil then
        local possibleIds = {
            foliagePaint.densityMapId,
            foliagePaint.dataPlaneId,
            foliagePaint.terrainDataPlaneId
        }
        for _, possibleId in pairs(possibleIds) do
            if tonumber(possibleId) ~= nil and tonumber(possibleId) > 0 and getDensityAtWorldPos ~= nil then
                local valid = true
                if getDensityMapSize ~= nil then
                    local okSize, mapSize = pcall(getDensityMapSize, possibleId)
                    valid = okSize and tonumber(mapSize) ~= nil and tonumber(mapSize) > 0
                end
                if valid then
                    local typeIndex = tonumber(foliagePaint.typeIndex or foliagePaint.densityMapTypeIndex or foliagePaint.terrainDetailTypeIndex)
                    if (typeIndex == nil or typeIndex <= 0) and getTerrainDetailTypeIndex ~= nil then
                        local okType, resolvedTypeIndex = pcall(getTerrainDetailTypeIndex, possibleId)
                        if okType and tonumber(resolvedTypeIndex) ~= nil and tonumber(resolvedTypeIndex) > 0 then
                            typeIndex = tonumber(resolvedTypeIndex)
                        end
                    end
                    if typeIndex ~= nil and typeIndex > 0 then
                        local firstChannel = tonumber(foliagePaint.firstChannel or foliagePaint.startChannel or foliagePaint.densityMapFirstChannel) or 0
                        local numChannels = tonumber(foliagePaint.numChannels or foliagePaint.densityMapNumChannels or foliagePaint.terrainDetailNumChannels)
                            or DerwenFieldPastures.Vegetation.getLayerNumChannels(possibleId)
                        return { name = resolvedName or tostring(name), dataPlaneId = possibleId, typeIndex = typeIndex, firstChannel = firstChannel,
                            numChannels = numChannels, source = "foliagePaint" }
                    end
                end
            end
        end
    end

    return nil
end

function DerwenFieldPastures.Vegetation.getBushLayers()
    local cached = DerwenFieldPastures.vegetationBushLayerCache
    if cached ~= nil then
        return cached.layers or {}, cached.unresolved or {}
    end

    local candidateNames = {}
    local candidateLookup = {}
    for _, name in ipairs(DerwenFieldPastures.VEGETATION_BUSH_LAYER_CANDIDATES or {}) do
        DerwenFieldPastures.Vegetation.addCandidate(candidateNames, candidateLookup, name)
    end

    local foliageSystem = g_currentMission ~= nil and g_currentMission.foliageSystem or nil
    if foliageSystem ~= nil then
        DerwenFieldPastures.Vegetation.collectNamesFromTable(candidateNames, candidateLookup, foliageSystem.foliagePaints)
        DerwenFieldPastures.Vegetation.collectNamesFromTable(candidateNames, candidateLookup, foliageSystem.foliagePaintsByName)
        DerwenFieldPastures.Vegetation.collectNamesFromTable(candidateNames, candidateLookup, foliageSystem.nameToFoliagePaint)
        DerwenFieldPastures.Vegetation.collectNamesFromTable(candidateNames, candidateLookup, foliageSystem.paintableFoliages)
        DerwenFieldPastures.Vegetation.collectNamesFromTable(candidateNames, candidateLookup, foliageSystem.decoFoliages)
    end
    if g_fruitTypeManager ~= nil then
        DerwenFieldPastures.Vegetation.collectNamesFromTable(candidateNames, candidateLookup, g_fruitTypeManager.fruitTypes)
        DerwenFieldPastures.Vegetation.collectNamesFromTable(candidateNames, candidateLookup, g_fruitTypeManager.nameToFruitType)
    end

    local layers = {}
    local unresolved = {}
    for _, name in ipairs(candidateNames) do
        if #layers >= (DerwenFieldPastures.VEGETATION_MAX_BUSH_LAYERS or 32) then
            break
        end
        local layer = DerwenFieldPastures.Vegetation.resolveBushLayer(name)
        if layer ~= nil then
            local duplicate = false
            for _, existing in ipairs(layers) do
                if existing.dataPlaneId == layer.dataPlaneId and existing.typeIndex == layer.typeIndex then
                    duplicate = true
                    break
                end
            end
            if not duplicate then
                layers[#layers + 1] = layer
            end
        else
            unresolved[#unresolved + 1] = name
        end
    end

    DerwenFieldPastures.vegetationBushLayerCache = { layers = layers, unresolved = unresolved }
    local layerNames = {}
    for _, layer in ipairs(layers) do
        layerNames[#layerNames + 1] = string.format("%s[%s,type=%s]", tostring(layer.name), tostring(layer.source), tostring(layer.typeIndex or "?"))
    end
    logInfo("Vegetation survey resolved %d bush/undergrowth foliage layer(s): %s", #layers, #layerNames > 0 and table.concat(layerNames, ", ") or "none")
    if DerwenFieldPastures.DEBUG == true and #unresolved > 0 then
        dbg("Vegetation survey unresolved bush layer candidates: %s", table.concat(unresolved, ", "))
    end
    return layers, unresolved
end

function DerwenFieldPastures.Vegetation.getDensity(layer, x, z)
    if layer == nil or layer.dataPlaneId == nil or layer.typeIndex == nil or getDensityTypeIndexAtWorldPos == nil then
        return 0
    end
    local ok, typeIndex = pcall(getDensityTypeIndexAtWorldPos, layer.dataPlaneId, x, 0, z)
    if not ok or tonumber(typeIndex) ~= tonumber(layer.typeIndex) then
        return 0
    end
    if getDensityStatesAtWorldPos ~= nil then
        local okStates, states = pcall(getDensityStatesAtWorldPos, layer.dataPlaneId, x, 0, z)
        if okStates and tonumber(states) ~= nil and tonumber(states) <= 0 then
            return 0
        end
    end
    return 1
end

function DerwenFieldPastures.Vegetation.getTreeTypeName(nodeId)
    if nodeId == nil or nodeId == 0 or getSplitType == nil or g_splitShapeManager == nil or g_splitShapeManager.getSplitTypeNameByIndex == nil then
        return "UNKNOWN"
    end
    local okType, splitTypeIndex = pcall(getSplitType, nodeId)
    if not okType or splitTypeIndex == nil or splitTypeIndex == 0 then
        return "UNKNOWN"
    end
    local okName, splitTypeName = pcall(g_splitShapeManager.getSplitTypeNameByIndex, g_splitShapeManager, splitTypeIndex)
    if okName and splitTypeName ~= nil then
        return tostring(splitTypeName)
    end
    return tostring(splitTypeIndex)
end

function DerwenFieldPastures:onVegetationTreeOverlapCallback(objectId, ...)
    local context = self._vegetationTreeScanContext
    if context == nil or objectId == nil or objectId == 0 or context.seenNodes[objectId] == true then
        return
    end
    if getWorldTranslation == nil then
        return
    end
    local ok, x, _, z = pcall(getWorldTranslation, objectId)
    if not ok or x == nil or z == nil or not fpPaddockContainsPoint(x, z, context.polygon, context.polygon2D) then
        return
    end

    context.seenNodes[objectId] = true
    local positionKey = string.format("%d:%d", math.floor(x * 5 + 0.5), math.floor(z * 5 + 0.5))
    if context.positionKeys[positionKey] ~= true then
        context.positionKeys[positionKey] = true
        context.count = context.count + 1
        context.overlapCount = context.overlapCount + 1
        local typeName = DerwenFieldPastures.Vegetation.getTreeTypeName(objectId)
        context.typeCounts[typeName] = (context.typeCounts[typeName] or 0) + 1
    end
end

function DerwenFieldPastures.Vegetation.scanTrees(manager, polygon, areaSqm, polygon2D)
    local minX, maxX, minZ, maxZ = fpPaddockGetBounds(polygon)
    local centreX = (minX + maxX) * 0.5
    local centreZ = (minZ + maxZ) * 0.5
    local radius = math.max(5, math.sqrt((maxX - minX) * (maxX - minX) + (maxZ - minZ) * (maxZ - minZ)) * 0.5 + 4)
    local centreY = getTerrainYAtWorldPosition(centreX, centreZ, 0) + math.min(12, radius * 0.2)
    local context = {
        polygon = polygon,
        polygon2D = polygon2D,
        seenNodes = {},
        positionKeys = {},
        typeCounts = {},
        count = 0,
        overlapCount = 0,
        managerCount = 0,
        overlapSucceeded = false
    }

    manager._vegetationTreeScanContext = context
    local treeMask = CollisionFlag ~= nil and CollisionFlag.TREE or nil
    if overlapSphere ~= nil and treeMask ~= nil then
        local ok = pcall(overlapSphere, centreX, centreY, centreZ, radius, "onVegetationTreeOverlapCallback", manager, treeMask, false, false, true, false)
        context.overlapSucceeded = ok
    end
    manager._vegetationTreeScanContext = nil

    local treePlantManager = g_treePlantManager or (g_currentMission ~= nil and g_currentMission.treePlantManager or nil)
    local treesData = treePlantManager ~= nil and treePlantManager.treesData or nil
    local function addManagedTree(tree)
        if type(tree) ~= "table" then
            return
        end
        local x = tonumber(tree.x)
        local z = tonumber(tree.z)
        if (x == nil or z == nil) and tree.node ~= nil and tree.node ~= 0 and getWorldTranslation ~= nil then
            local ok, wx, _, wz = pcall(getWorldTranslation, tree.node)
            if ok then
                x, z = wx, wz
            end
        end
        if x == nil or z == nil or not fpPaddockContainsPoint(x, z, polygon, polygon2D) then
            return
        end
        local positionKey = string.format("%d:%d", math.floor(x * 5 + 0.5), math.floor(z * 5 + 0.5))
        if context.positionKeys[positionKey] == true then
            return
        end
        context.positionKeys[positionKey] = true
        context.count = context.count + 1
        context.managerCount = context.managerCount + 1
        local typeName = "MANAGED_TREE"
        if treePlantManager ~= nil and treePlantManager.getTreeTypeNameFromIndex ~= nil and tree.treeType ~= nil then
            local ok, resolved = pcall(treePlantManager.getTreeTypeNameFromIndex, treePlantManager, tree.treeType)
            if ok and resolved ~= nil then
                typeName = tostring(resolved)
            end
        end
        context.typeCounts[typeName] = (context.typeCounts[typeName] or 0) + 1
    end
    if type(treesData) == "table" then
        for _, tree in ipairs(treesData.growingTrees or {}) do addManagedTree(tree) end
        for _, tree in ipairs(treesData.splitTrees or {}) do addManagedTree(tree) end
    end

    local canopyAreaSqm = context.count * (DerwenFieldPastures.VEGETATION_TREE_CANOPY_AREA_SQM or 32)
    local coverage = DerwenFieldPastures.Vegetation.clamp(canopyAreaSqm / math.max(1, areaSqm), 0, 0.95)
    return {
        count = context.count,
        overlapCount = context.overlapCount,
        managerCount = context.managerCount,
        overlapSucceeded = context.overlapSucceeded,
        typeCounts = context.typeCounts,
        estimatedCanopyAreaSqm = math.min(areaSqm, canopyAreaSqm),
        coverage = coverage,
        densityPerHa = context.count / math.max(0.01, areaSqm / 10000)
    }
end

function DerwenFieldPastures.Vegetation.calculateBrowseCapacity(profile, areaSqm)
    profile = profile or {}
    areaSqm = math.max(0, tonumber(areaSqm) or tonumber(profile.areaSqm) or 0)
    local areaHa = areaSqm / 10000
    local rawBushRatio = DerwenFieldPastures.Vegetation.clamp(tonumber(profile.bushRatio) or 0, 0, 1)
    local effectiveBushRatio = rawBushRatio >= (DerwenFieldPastures.VEGETATION_MIN_BUSH_RATIO or 0) and rawBushRatio or 0
    local bushAreaSqm = areaSqm * effectiveBushRatio
    local bushBrowse = bushAreaSqm * (DerwenFieldPastures.VEGETATION_BUSH_BROWSE_L_PER_SQM or 0)
    local treeCount = math.max(0, tonumber(profile.treeCount) or 0)
    local rawTreeBrowse = treeCount * (DerwenFieldPastures.VEGETATION_TREE_BROWSE_L_PER_TREE or 0)
    local treeAreaCap = areaHa * (DerwenFieldPastures.VEGETATION_TREE_BROWSE_MAX_L_PER_HA or 0)
    local treeBrowse = math.min(rawTreeBrowse, treeAreaCap)
    local maxShare = DerwenFieldPastures.VEGETATION_TREE_BROWSE_MAX_SHARE or 0.20
    if maxShare > 0 and maxShare < 1 then
        local referenceForage = (areaHa * (DerwenFieldPastures.BASE_FEED_L_PER_HA or 0)) + bushBrowse
        local shareCap = referenceForage * maxShare / (1 - maxShare)
        treeBrowse = math.min(treeBrowse, shareCap)
    end
    profile.areaSqm = areaSqm
    profile.effectiveBushRatio = effectiveBushRatio
    profile.browseBushAreaSqm = bushAreaSqm
    profile.bushBrowseCapacityLitres = math.max(0, bushBrowse)
    profile.treeBrowseCapacityLitres = math.max(0, treeBrowse)
    profile.totalBrowseCapacityLitres = profile.bushBrowseCapacityLitres + profile.treeBrowseCapacityLitres
    return profile.totalBrowseCapacityLitres
end

function DerwenFieldPastures.Vegetation.buildProfile(manager, polygon, areaSqm, forage, polygon2D)
    local treeInfo = DerwenFieldPastures.Vegetation.scanTrees(manager, polygon, areaSqm, polygon2D)
    local bushRatio = DerwenFieldPastures.Vegetation.clamp(forage ~= nil and forage.bushRatio or 0, 0, 1)
    local effectiveBushRatio = bushRatio >= (DerwenFieldPastures.VEGETATION_MIN_BUSH_RATIO or 0) and bushRatio or 0
    local treeCoverage = DerwenFieldPastures.Vegetation.clamp(treeInfo.coverage or 0, 0, 1)
    local treeDensityPerHa = math.max(0, tonumber(treeInfo.densityPerHa) or 0)
    local windbreakFullDensity = math.max(1, DerwenFieldPastures.VEGETATION_TREE_WINDBREAK_FULL_DENSITY_PER_HA or 30)
    local windbreakFactor = DerwenFieldPastures.Vegetation.clamp(treeDensityPerHa / windbreakFullDensity, 0, 1)
    local directCanopyShelter = treeCoverage * (DerwenFieldPastures.VEGETATION_TREE_SHELTER_WEIGHT or 0.90)
    local woodlandWindbreakShelter = windbreakFactor * (DerwenFieldPastures.VEGETATION_TREE_WINDBREAK_MAX or 0.25)
    local bushShelter = effectiveBushRatio * (DerwenFieldPastures.VEGETATION_BUSH_SHELTER_WEIGHT or 0.70)
    local shelterScore = DerwenFieldPastures.Vegetation.clamp(directCanopyShelter + woodlandWindbreakShelter + bushShelter, 0, 1)
    local layerNames = {}
    for _, layer in ipairs(forage ~= nil and forage.bushLayers or {}) do
        layerNames[#layerNames + 1] = tostring(layer.name)
    end
    local profile = {
        scanVersion = DerwenFieldPastures.VEGETATION_SCAN_VERSION or 1,
        areaSqm = areaSqm,
        treeCount = treeInfo.count or 0,
        treeOverlapCount = treeInfo.overlapCount or 0,
        treeManagerCount = treeInfo.managerCount or 0,
        treeDensityPerHa = treeInfo.densityPerHa or 0,
        treeCoverage = treeCoverage,
        estimatedCanopyAreaSqm = treeInfo.estimatedCanopyAreaSqm or 0,
        treeTypeCounts = treeInfo.typeCounts or {},
        bushSamples = forage ~= nil and forage.bushSamples or 0,
        bushRatio = bushRatio,
        effectiveBushRatio = effectiveBushRatio,
        bushAreaSqm = areaSqm * bushRatio,
        bushLayerHits = forage ~= nil and forage.bushLayerHits or {},
        bushSamplePoints = DerwenFieldPastures.Vegetation.prepareBushSamplePoints(forage ~= nil and forage.bushSamplePoints or {}, areaSqm),
        sampleStep = tonumber(forage ~= nil and forage.step) or 2,
        insideSamples = tonumber(forage ~= nil and forage.insideSamples) or 0,
        bushLayerNames = table.concat(layerNames, ","),
        unresolvedBushLayerNames = forage ~= nil and table.concat(forage.unresolvedBushLayers or {}, ",") or "",
        shelterScore = shelterScore,
        surveyedAt = getSafeMissionTime()
    }
    DerwenFieldPastures.Vegetation.calculateBrowseCapacity(profile, areaSqm)
    return profile
end

function DerwenFieldPastures.Vegetation.copyProfile(profile)
    if type(profile) ~= "table" then
        return nil
    end
    local copy = {
        scanVersion = tonumber(profile.scanVersion) or 1,
        areaSqm = tonumber(profile.areaSqm) or 0,
        treeCount = tonumber(profile.treeCount) or 0,
        treeOverlapCount = tonumber(profile.treeOverlapCount) or 0,
        treeManagerCount = tonumber(profile.treeManagerCount) or 0,
        treeDensityPerHa = tonumber(profile.treeDensityPerHa) or 0,
        treeCoverage = tonumber(profile.treeCoverage) or 0,
        estimatedCanopyAreaSqm = tonumber(profile.estimatedCanopyAreaSqm) or 0,
        bushSamples = tonumber(profile.bushSamples) or 0,
        bushRatio = tonumber(profile.bushRatio) or 0,
        sampleStep = tonumber(profile.sampleStep) or 2,
        insideSamples = tonumber(profile.insideSamples) or 0,
        bushSamplePoints = DerwenFieldPastures.Vegetation.prepareBushSamplePoints(profile.bushSamplePoints or {}, profile.areaSqm),
        effectiveBushRatio = tonumber(profile.effectiveBushRatio) or 0,
        bushAreaSqm = tonumber(profile.bushAreaSqm) or 0,
        browseBushAreaSqm = tonumber(profile.browseBushAreaSqm) or 0,
        bushBrowseCapacityLitres = tonumber(profile.bushBrowseCapacityLitres) or 0,
        treeBrowseCapacityLitres = tonumber(profile.treeBrowseCapacityLitres) or 0,
        totalBrowseCapacityLitres = tonumber(profile.totalBrowseCapacityLitres) or 0,
        bushLayerNames = tostring(profile.bushLayerNames or ""),
        unresolvedBushLayerNames = tostring(profile.unresolvedBushLayerNames or ""),
        shelterScore = tonumber(profile.shelterScore) or 0,
        surveyedAt = tonumber(profile.surveyedAt) or 0
    }
    DerwenFieldPastures.Vegetation.calculateBrowseCapacity(copy, copy.areaSqm)
    return copy
end

function DerwenFieldPastures:ensureSessionFoodPools(session)
    if session == nil then
        return
    end
    local totalAllowed = math.max(0, tonumber(session.totalFeedLitres) or 0)
    local totalRemaining = math.max(0, tonumber(session.remainingFeedLitres) or 0)
    local browseAllowed = tonumber(session.browseFeedLitres)
    if browseAllowed == nil or browseAllowed < 0 then
        browseAllowed = math.max(0, tonumber(session.baseBrowseFeedLitres) or 0)
    end
    local browseRemaining = tonumber(session.remainingBrowseFeedLitres)
    if browseRemaining == nil or browseRemaining < 0 then
        browseRemaining = math.min(browseAllowed, totalRemaining)
    end
    local grassAllowed = tonumber(session.grassFeedLitres)
    if grassAllowed == nil or grassAllowed < 0 then
        grassAllowed = math.max(0, totalAllowed - browseAllowed)
    end
    local grassRemaining = tonumber(session.remainingGrassFeedLitres)
    if grassRemaining == nil or grassRemaining < 0 then
        grassRemaining = math.max(0, totalRemaining - browseRemaining)
    end
    session.baseBrowseFeedLitres = math.max(0, tonumber(session.baseBrowseFeedLitres) or browseAllowed)
    session.browseFeedLitres = math.max(0, browseAllowed)
    session.remainingBrowseFeedLitres = math.min(session.browseFeedLitres, math.max(0, browseRemaining))
    session.baseGrassFeedLitres = math.max(0, tonumber(session.baseGrassFeedLitres) or grassAllowed)
    session.grassFeedLitres = math.max(0, grassAllowed)
    session.remainingGrassFeedLitres = math.min(session.grassFeedLitres, math.max(0, grassRemaining))
    session.totalConsumedBrowseLitres = math.max(0, tonumber(session.totalConsumedBrowseLitres) or math.max(0, session.browseFeedLitres - session.remainingBrowseFeedLitres))
    session.totalConsumedGrassLitres = math.max(0, tonumber(session.totalConsumedGrassLitres) or math.max(0, session.grassFeedLitres - session.remainingGrassFeedLitres))
    session.baseTotalFeedLitres = session.baseGrassFeedLitres + session.baseBrowseFeedLitres
    session.totalFeedLitres = session.grassFeedLitres + session.browseFeedLitres
    session.remainingFeedLitres = session.remainingGrassFeedLitres + session.remainingBrowseFeedLitres
    session.feedPercent = session.totalFeedLitres > 0 and (session.remainingFeedLitres / session.totalFeedLitres) * 100 or 0
end

function DerwenFieldPastures:applyBrowseProfileToSession(session, profile, preserveConsumption)
    if session == nil then
        return
    end
    self:ensureSessionFoodPools(session)
    local copied = DerwenFieldPastures.Vegetation.copyProfile(profile)
    local rawBrowse = copied ~= nil and math.max(0, tonumber(copied.totalBrowseCapacityLitres) or 0) or 0
    local consumedBrowse = preserveConsumption == true and math.max(0, tonumber(session.totalConsumedBrowseLitres) or 0) or 0
    local previousRemaining = math.max(0, tonumber(session.remainingBrowseFeedLitres) or 0)
    session.vegetationProfile = copied
    session.hasVegetationSurvey = copied ~= nil
    session.shelterScore = copied ~= nil and (tonumber(copied.shelterScore) or 0) or nil
    session.baseBrowseFeedLitres = rawBrowse
    session.totalConsumedBrowseLitres = consumedBrowse

    if session.seasonalAvailabilityInitialised == true then
        session.remainingBrowseFeedLitres = previousRemaining
        self:applySeasonalAvailability(session, false)
    else
        local factor = session.spwCapacityApplied == true and math.max(0.10, math.min(1, tonumber(session.spwCapacityFactor) or 1)) or 1
        local allowedBrowse = rawBrowse * factor
        session.browseFeedLitres = allowedBrowse
        session.remainingBrowseFeedLitres = math.max(0, allowedBrowse - consumedBrowse)
        self:ensureSessionFoodPools(session)
    end
end

function DerwenFieldPastures:getSessionBushBrowseShare(session)
    local profile = session ~= nil and session.vegetationProfile or nil
    if profile == nil then
        return 0
    end
    local seasonal = self:getSeasonalAvailability(session)
    local bush = math.max(0, tonumber(profile.bushBrowseCapacityLitres) or 0) * math.max(0, tonumber(seasonal.bushFactor) or 1)
    local tree = math.max(0, tonumber(profile.treeBrowseCapacityLitres) or 0) * math.max(0, tonumber(seasonal.treeFactor) or 1)
    local total = bush + tree
    return total > 0 and DerwenFieldPastures.Vegetation.clamp(bush / total, 0, 1) or 0
end

local fpPaddockSampleForage

function DerwenFieldPastures:ensureBushDepletionSamples(session)
    if session == nil or session.isPaddock ~= true then
        return nil
    end
    local profile = session.vegetationProfile
    if profile ~= nil and type(profile.bushSamplePoints) == "table" and #profile.bushSamplePoints > 0 then
        return profile
    end
    if session.polygon == nil or #session.polygon < 3 then
        return profile
    end
    local areaSqm = math.max(1, tonumber(session.totalAreaSqm) or fpPaddockPolygonArea(session.polygon))
    local polygon2D = fpPaddockCreateGiantsPolygon(session.polygon)
    local forage = fpPaddockSampleForage(session.polygon, areaSqm, polygon2D)
    if profile == nil then
        profile = DerwenFieldPastures.Vegetation.buildProfile(self, session.polygon, areaSqm, forage, polygon2D)
        session.vegetationProfile = profile
    else
        profile.bushSamplePoints = DerwenFieldPastures.Vegetation.prepareBushSamplePoints(forage.bushSamplePoints or {}, session.paddockId or areaSqm)
        profile.sampleStep = tonumber(forage.step) or 2
        profile.insideSamples = tonumber(forage.insideSamples) or 0
    end
    session.nextBushDepletionIndex = 1
    return profile
end

function DerwenFieldPastures:processVisibleBushDepletion(session)
    if g_server == nil or session == nil or session.isPaddock ~= true then
        return 0
    end
    local credit = math.max(0, tonumber(session.bushDepletionCreditLitres) or 0)
    if credit <= 0 then
        return 0
    end
    local profile = self:ensureBushDepletionSamples(session)
    local points = profile ~= nil and profile.bushSamplePoints or nil
    session.lastBushDepletionCandidateCount = type(points) == "table" and #points or 0
    if type(points) ~= "table" or #points == 0 then
        session.lastBushDepletionFailure = "no depletable bush sample points"
        return 0
    end
    local insideSamples = math.max(1, tonumber(profile.insideSamples) or #points)
    local sampleAreaSqm = math.max(1, (tonumber(profile.areaSqm) or tonumber(session.totalAreaSqm) or 1) / insideSamples)
    local litresPerPatch = sampleAreaSqm * (self.VEGETATION_BUSH_BROWSE_L_PER_SQM or 0)
    if litresPerPatch <= 0 then
        return 0
    end
    local patchSize = math.max(1, (tonumber(profile.sampleStep) or math.sqrt(sampleAreaSqm)) * (self.VEGETATION_BUSH_DEPLETION_PATCH_SCALE or 0.95))
    local removed = 0
    local examined = 0
    local maxRemoved = math.max(1, math.floor(self.VEGETATION_BUSH_DEPLETION_MAX_PATCHES_PER_TICK or 8))
    local index = math.max(1, math.floor(tonumber(session.nextBushDepletionIndex) or 1))
    while credit >= litresPerPatch and removed < maxRemoved and examined < #points do
        if index > #points then index = 1 end
        local point = points[index]
        index = index + 1
        examined = examined + 1
        if point.depleted ~= true then
            local success, layerCount, failureReason = DerwenFieldPastures.Vegetation.removeBushPatch(point, patchSize)
            if success then
                point.depleted = true
                point.failedAttempts = nil
                credit = credit - litresPerPatch
                removed = removed + 1
                session.bushPatchesDepleted = math.max(0, tonumber(session.bushPatchesDepleted) or 0) + 1
                session.lastBushDepletionFailure = nil
                dbg("Browse depleted bush patch %d in %s at %.1f %.1f (%d layer(s), %.1fL represented)", session.bushPatchesDepleted,
                    getSessionLocationText(session), point.x or 0, point.z or 0, layerCount or 0, litresPerPatch)
            else
                point.failedAttempts = math.max(0, tonumber(point.failedAttempts) or 0) + 1
                session.lastBushDepletionFailure = failureReason or "foliage edit did not change the density map"
            end
        end
    end
    session.nextBushDepletionIndex = index
    session.bushDepletionCreditLitres = math.max(0, credit)
    session.lastBushDepletionLitresPerPatch = litresPerPatch
    if removed == 0 and credit >= litresPerPatch and session.lastBushDepletionFailure ~= nil then
        local now = getSafeMissionTime()
        if now - (tonumber(session.lastBushDepletionWarningTime) or -100000) >= 10000 then
            session.lastBushDepletionWarningTime = now
            logWarning("Bush depletion could not edit foliage in %s: %s. candidates=%d credit=%.1fL patch=%.1fL", getSessionLocationText(session),
                tostring(session.lastBushDepletionFailure), #points, credit, litresPerPatch)
        end
    end
    return removed
end

function DerwenFieldPastures:getSessionBrowsePreference(session, animalTypeFilter)
    local totalAnimals = 0
    local goatAnimals = 0
    for _, cluster in ipairs(session ~= nil and session.storedClusters or {}) do
        local clusterTypeIndex = self:getClusterAnimalTypeIndex(cluster)
        if animalTypeFilter == nil or tonumber(clusterTypeIndex) == tonumber(animalTypeFilter) then
        local count = math.max(0, tonumber(getClusterAnimalCount(cluster)) or 0)
        local subTypeName = string.upper(tostring(getClusterSubTypeName(cluster) or ""))
        local animalType = getAnimalTypeFromCluster(cluster)
        local typeName = string.upper(tostring(animalType ~= nil and (animalType.name or animalType.title or animalType.groupTitle) or ""))
        totalAnimals = totalAnimals + count
        if string.find(subTypeName, "GOAT", 1, true) ~= nil or string.find(subTypeName, "CAPRA", 1, true) ~= nil or string.find(typeName, "GOAT", 1, true) ~= nil then
            goatAnimals = goatAnimals + count
        end
        end
    end
    if totalAnimals <= 0 then
        return DerwenFieldPastures.SHEEP_BROWSE_PREFERENCE or 0.20, 0
    end
    local goatRatio = DerwenFieldPastures.Vegetation.clamp(goatAnimals / totalAnimals, 0, 1)
    local sheepPreference = DerwenFieldPastures.SHEEP_BROWSE_PREFERENCE or 0.20
    local goatPreference = DerwenFieldPastures.GOAT_BROWSE_PREFERENCE or 0.75
    return sheepPreference + ((goatPreference - sheepPreference) * goatRatio), goatRatio
end

function DerwenFieldPastures:consumeSessionFoodPools(session, requestedLitres, animalTypeFilter)
    self:ensureSessionFoodPools(session)
    local requested = math.max(0, tonumber(requestedLitres) or 0)
    local preference, goatRatio = self:getSessionBrowsePreference(session, animalTypeFilter)
    local browseTarget = requested * preference
    local grassTarget = requested - browseTarget
    local browseConsumed = math.min(browseTarget, session.remainingBrowseFeedLitres)
    local grassConsumed = math.min(grassTarget, session.remainingGrassFeedLitres)
    local shortage = requested - browseConsumed - grassConsumed
    if shortage > 0 then
        if preference >= 0.5 then
            local extraBrowse = math.min(shortage, math.max(0, session.remainingBrowseFeedLitres - browseConsumed))
            browseConsumed = browseConsumed + extraBrowse
            shortage = shortage - extraBrowse
            local extraGrass = math.min(shortage, math.max(0, session.remainingGrassFeedLitres - grassConsumed))
            grassConsumed = grassConsumed + extraGrass
        else
            local extraGrass = math.min(shortage, math.max(0, session.remainingGrassFeedLitres - grassConsumed))
            grassConsumed = grassConsumed + extraGrass
            shortage = shortage - extraGrass
            local extraBrowse = math.min(shortage, math.max(0, session.remainingBrowseFeedLitres - browseConsumed))
            browseConsumed = browseConsumed + extraBrowse
        end
    end
    session.remainingBrowseFeedLitres = math.max(0, session.remainingBrowseFeedLitres - browseConsumed)
    session.remainingGrassFeedLitres = math.max(0, session.remainingGrassFeedLitres - grassConsumed)
    local bushShare = self:getSessionBushBrowseShare(session)
    local bushConsumed = browseConsumed * bushShare
    session.totalConsumedBrowseLitres = (tonumber(session.totalConsumedBrowseLitres) or 0) + browseConsumed
    session.totalConsumedBushBrowseLitres = (tonumber(session.totalConsumedBushBrowseLitres) or 0) + bushConsumed
    session.bushDepletionCreditLitres = (tonumber(session.bushDepletionCreditLitres) or 0) + (bushConsumed * (tonumber(self.VEGETATION_BUSH_VISUAL_DEPLETION_FACTOR) or 0.50))
    session.lastBushBrowseShare = bushShare
    session.totalConsumedGrassLitres = (tonumber(session.totalConsumedGrassLitres) or 0) + grassConsumed
    session.lastBrowsePreference = preference
    session.lastGoatRatio = goatRatio
    self:ensureSessionFoodPools(session)
    return grassConsumed, browseConsumed
end

function DerwenFieldPastures.Vegetation.formatCounts(counts)
    local entries = {}
    for name, count in pairs(counts or {}) do
        entries[#entries + 1] = string.format("%s=%d", tostring(name), tonumber(count) or 0)
    end
    table.sort(entries)
    return #entries > 0 and table.concat(entries, ", ") or "none"
end

function DerwenFieldPastures.Vegetation.logProfile(label, profile)
    if profile == nil then
        logInfo("Vegetation survey %s: no profile", tostring(label or ""))
        return
    end
    logInfo(("Vegetation survey %s: trees=%d (overlap=%d managedFallback=%d, %.1f/ha, estimatedCover=%.1f%%) bushes=%d samples (%.1f%%, %.0fm2) "
        .. "browse=%.0fL (bush=%.0fL tree=%.0fL) shelterPreview=%.0f%% layers=%s"), tostring(label or ""), tonumber(profile.treeCount) or 0,
        tonumber(profile.treeOverlapCount) or 0, tonumber(profile.treeManagerCount) or 0, tonumber(profile.treeDensityPerHa) or 0,
        (tonumber(profile.treeCoverage) or 0) * 100, tonumber(profile.bushSamples) or 0, (tonumber(profile.bushRatio) or 0) * 100,
        tonumber(profile.bushAreaSqm) or 0, tonumber(profile.totalBrowseCapacityLitres) or 0, tonumber(profile.bushBrowseCapacityLitres) or 0,
        tonumber(profile.treeBrowseCapacityLitres) or 0, (tonumber(profile.shelterScore) or 0) * 100, tostring(profile.bushLayerNames ~= "" and profile.bushLayerNames or "none"))
    if profile.treeTypeCounts ~= nil then
        dbg("Vegetation tree types %s: %s", tostring(label or ""), DerwenFieldPastures.Vegetation.formatCounts(profile.treeTypeCounts))
    end
    if profile.bushLayerHits ~= nil and DerwenFieldPastures.DEBUG == true then
        dbg("Vegetation bush layer sample hits %s: %s", tostring(label or ""), DerwenFieldPastures.Vegetation.formatCounts(profile.bushLayerHits))
    end
end

fpPaddockSampleForage = function(polygon, areaSqm, polygon2D)
    local minX, maxX = math.huge, -math.huge
    local minZ, maxZ = math.huge, -math.huge
    for _, point in ipairs(polygon) do
        minX = math.min(minX, point.x)
        maxX = math.max(maxX, point.x)
        minZ = math.min(minZ, point.z)
        maxZ = math.max(maxZ, point.z)
    end

    local step = math.max(2, math.min(6, math.sqrt(math.max(areaSqm, 1) / 1200)))
    local inside = 0
    local grass = 0
    local meadow = 0
    local alfalfa = 0
    local other = 0
    local owned = 0
    local bush = 0
    local bushLayerHits = {}
    local bushSamplePoints = {}
    local fruitNameSamples = {}
    local bushLayers, unresolvedBushLayers = DerwenFieldPastures.Vegetation.getBushLayers()
    local farmId = getCurrentFarmId()

    local x = minX + step * 0.5
    while x <= maxX do
        local z = minZ + step * 0.5
        while z <= maxZ do
            local isInside = fpPaddockContainsPoint(x, z, polygon, polygon2D)
            if isInside then
                inside = inside + 1
                local _, fruitName = getFruitInfoAtWorldPosition(x, z)
                fruitName = tostring(fruitName or "NONE")
                fruitNameSamples[fruitName] = (fruitNameSamples[fruitName] or 0) + 1
                if fruitName == "GRASS" then
                    grass = grass + 1
                elseif fruitName == "MEADOW" then
                    meadow = meadow + 1
                elseif getIsAlfalfaFruitName(fruitName) then
                    alfalfa = alfalfa + 1
                else
                    other = other + 1
                end

                local hasBush = false
                local pointLayers = {}
                for _, layer in ipairs(bushLayers) do
                    if DerwenFieldPastures.Vegetation.getDensity(layer, x, z) > 0 then
                        hasBush = true
                        bushLayerHits[layer.name] = (bushLayerHits[layer.name] or 0) + 1
                        if DerwenFieldPastures.Vegetation.isDepletableBushLayer(layer) then
                            pointLayers[#pointLayers + 1] = layer
                        end
                    end
                end
                if hasBush then
                    bush = bush + 1
                    if #pointLayers > 0 then
                        bushSamplePoints[#bushSamplePoints + 1] = { x = x, z = z, layers = pointLayers }
                    end
                end

                if farmId ~= nil and select(1, hasFarmAgriculturalAuthority(x, z, farmId)) then
                    -- Keep the legacy ownedSamples/ownedRatio field names for
                    -- compatibility; these now mean authorised agricultural use.
                    owned = owned + 1
                end
            end
            z = z + step
        end
        x = x + step
    end

    local forageSamples = grass + meadow + alfalfa
    local forageRatio = inside > 0 and forageSamples / inside or 0
    local grassFeed = tonumber(DerwenFieldPastures.ALLOWED_CROPS.GRASS.feedLitresPerHa) or DerwenFieldPastures.BASE_FEED_L_PER_HA
    local meadowFeed = tonumber(DerwenFieldPastures.ALLOWED_CROPS.MEADOW.feedLitresPerHa) or DerwenFieldPastures.BASE_FEED_L_PER_HA
    local alfalfaRule = DerwenFieldPastures.ALLOWED_CROPS.ALFALFA
    local alfalfaFeed = tonumber(alfalfaRule ~= nil and alfalfaRule.feedLitresPerHa) or DerwenFieldPastures.BASE_FEED_L_PER_HA
    local averageFeedLitresPerHa = meadowFeed
    if forageSamples > 0 then
        averageFeedLitresPerHa = ((grass * grassFeed) + (meadow * meadowFeed) + (alfalfa * alfalfaFeed)) / forageSamples
    end

    return {
        step = step,
        insideSamples = inside,
        grassSamples = grass,
        meadowSamples = meadow,
        alfalfaSamples = alfalfa,
        otherSamples = other,
        ownedSamples = owned,
        forageRatio = forageRatio,
        forageAreaSqm = areaSqm * forageRatio,
        feedLitresPerHa = averageFeedLitresPerHa,
        ownedRatio = inside > 0 and owned / inside or 0,
        bushSamples = bush,
        bushRatio = inside > 0 and bush / inside or 0,
        bushAreaSqm = inside > 0 and areaSqm * bush / inside or 0,
        bushLayerHits = bushLayerHits,
        bushLayers = bushLayers,
        bushSamplePoints = bushSamplePoints,
        unresolvedBushLayers = unresolvedBushLayers,
        fruitNameSamples = fruitNameSamples
    }
end

local function fpPaddockPrepareLoopCandidates(loops, originX, originZ, attemptName)
    local containingLoop = nil
    for index, loop in ipairs(loops) do
        loop.polygon2D = fpPaddockCreateGiantsPolygon(loop.polygon)
        local contains, method = fpPaddockContainsPoint(originX, originZ, loop.polygon, loop.polygon2D)
        local luaContains = fpPaddockPointInPolygon(originX, originZ, loop.polygon)
        local minX, maxX, minZ, maxZ = fpPaddockGetBounds(loop.polygon)
        loop.containsOrigin = contains
        loop.containsMethod = method
        loop.luaContainsOrigin = luaContains
        loop.bounds = { minX = minX, maxX = maxX, minZ = minZ, maxZ = maxZ }
        dbg(("Paddock loop candidate %s/%d: vertices=%d area=%.1f synthetic=%s detachedGate=%s gateGap=%.3f gateBridges=%.3f/%.3f "
            .. "gateLength=%.3f contains=%s method=%s luaContains=%s bounds=[%.2f..%.2f, %.2f..%.2f]"), tostring(attemptName or "scan"), index,
            #loop.polygon, loop.areaSqm, tostring(loop.syntheticClosure == true), tostring(loop.detachedGate == true), loop.gateGapDistance or 0,
            loop.gateBridgeA or 0, loop.gateBridgeB or 0, loop.gateSegmentLength or 0, tostring(contains), tostring(method), tostring(luaContains), minX, maxX, minZ, maxZ)
        if contains and (containingLoop == nil or loop.areaSqm < containingLoop.areaSqm) then
            containingLoop = loop
        end
    end
    return containingLoop
end

local function fpPaddockLogOpenComponents(nodes, edges, openComponents, originX, originZ, attemptName)
    for index, component in ipairs(openComponents or {}) do
        local minX, maxX = math.huge, -math.huge
        local minZ, maxZ = math.huge, -math.huge
        local nearestSq = math.huge
        local ordinary = 0
        local husbandry = 0
        for _, nodeIndex in ipairs(component.nodes or {}) do
            local node = nodes[nodeIndex]
            if node ~= nil then
                minX = math.min(minX, node.x)
                maxX = math.max(maxX, node.x)
                minZ = math.min(minZ, node.z)
                maxZ = math.max(maxZ, node.z)
                local dx = node.x - originX
                local dz = node.z - originZ
                nearestSq = math.min(nearestSq, dx * dx + dz * dz)
            end
        end
        for _, edgeIndex in ipairs(component.edges or {}) do
            local edge = edges[edgeIndex]
            if edge ~= nil and edge.source == "constructionFence" then
                ordinary = ordinary + 1
            else
                husbandry = husbandry + 1
            end
        end
        local nearest = nearestSq < math.huge and math.sqrt(nearestSq) or -1
        dbg("Paddock open component %s/%d: nodes=%d edges=%d gaps=%d gapDistance=%s nearestOrigin=%.2f ordinaryEdges=%d husbandryEdges=%d bounds=[%.2f..%.2f, %.2f..%.2f]",
            tostring(attemptName or "scan"), index, #(component.nodes or {}), #(component.edges or {}), #(component.gaps or {}),
            component.gapDistance ~= nil and string.format("%.3f", component.gapDistance) or "n/a", nearest, ordinary, husbandry, minX, maxX, minZ, maxZ)
    end
end

function DerwenFieldPastures:consoleCommandScanPaddock(radiusText, gateGapText)
    local originX, originZ, source
    local pendingOrigin = self.pendingPaddockScanOrigin
    local automaticScan = pendingOrigin ~= nil
    local silentScan = self.pendingPaddockScanSilent == true
    self.pendingPaddockScanOrigin = nil
    self.pendingPaddockScanSilent = nil

    local function scanWarning(text, ...)
        if not silentScan then
            logWarning(text, ...)
        elseif DerwenFieldPastures.DEBUG == true then
            dbg(text, ...)
        end
    end

    if pendingOrigin ~= nil and pendingOrigin.x ~= nil and pendingOrigin.z ~= nil then
        originX = pendingOrigin.x
        originZ = pendingOrigin.z
        source = pendingOrigin.source or "explicit"
    else
        local resolvedX, _, resolvedZ, resolvedSource = getPlayerOrVehiclePosition()
        originX = resolvedX
        originZ = resolvedZ
        source = resolvedSource
    end

    if originX == nil or originZ == nil then
        return "Unable to resolve player, vehicle, or trailer position"
    end

    local radius = tonumber(radiusText) or self.PADDOCK_SCAN_RADIUS
    radius = math.max(20, math.min(500, radius))
    local gateGapMax = tonumber(gateGapText) or self.PADDOCK_GATE_GAP_MAX
    gateGapMax = math.max(2, math.min(30, gateGapMax))
    fpPaddockClearDebug()

    local segments, stats = fpPaddockCollectSegments(originX, originZ, radius)

    -- First keep the normal tight snap tolerance. If that leaves separate fence
    -- sections, retry with a modest relaxed tolerance. Construction-mode snapping
    -- and independently placed gate/fence pieces can differ by more than 45 cm.
    local endpointToleranceUsed = self.PADDOCK_ENDPOINT_TOLERANCE
    local nodes, edges = fpPaddockBuildGraph(segments, endpointToleranceUsed)
    local loops, openComponents = fpPaddockBuildClosedLoops(nodes, edges, gateGapMax)
    local containingLoop = fpPaddockPrepareLoopCandidates(loops, originX, originZ, "strict")
    fpPaddockLogOpenComponents(nodes, edges, openComponents, originX, originZ, "strict")

    local strictWasAmbiguousSynthetic = containingLoop ~= nil and containingLoop.syntheticClosure == true and #openComponents > 0
    if containingLoop == nil or strictWasAmbiguousSynthetic then
        local relaxedTolerance = self.PADDOCK_ENDPOINT_RELAXED_TOLERANCE or 1.75
        local relaxedNodes, relaxedEdges = fpPaddockBuildGraph(segments, relaxedTolerance)
        local relaxedLoops, relaxedOpenComponents = fpPaddockBuildClosedLoops(relaxedNodes, relaxedEdges, gateGapMax)
        local relaxedContainingLoop = fpPaddockPrepareLoopCandidates(relaxedLoops, originX, originZ, "relaxed")
        fpPaddockLogOpenComponents(relaxedNodes, relaxedEdges, relaxedOpenComponents, originX, originZ, "relaxed")

        if relaxedContainingLoop ~= nil and (relaxedContainingLoop.syntheticClosure ~= true or #relaxedOpenComponents == 0) then
            nodes = relaxedNodes
            edges = relaxedEdges
            loops = relaxedLoops
            openComponents = relaxedOpenComponents
            containingLoop = relaxedContainingLoop
            endpointToleranceUsed = relaxedTolerance
            containingLoop.originSelectionFallback = "relaxedEndpointSnap"
        elseif containingLoop == nil and relaxedContainingLoop ~= nil then
            nodes = relaxedNodes
            edges = relaxedEdges
            loops = relaxedLoops
            openComponents = relaxedOpenComponents
            containingLoop = relaxedContainingLoop
            endpointToleranceUsed = relaxedTolerance
            containingLoop.originSelectionFallback = "relaxedSynthetic"
        elseif strictWasAmbiguousSynthetic then
            -- Do not accept a synthetic closure while another disconnected fence
            -- component remains. That was causing a nearby GIANTS pasture entrance
            -- to be labelled as the paddock gate instead of the player's enclosure.
            containingLoop = nil
        end
    end

    if containingLoop == nil and #loops == 1 and #openComponents == 0 then
        local loop = loops[1]
        local bounds = loop.bounds
        local tolerance = self.PADDOCK_ORIGIN_BOUNDS_TOLERANCE or 3
        if bounds ~= nil and originX >= bounds.minX - tolerance and originX <= bounds.maxX + tolerance and originZ >= bounds.minZ - tolerance and originZ <= bounds.maxZ + tolerance then
            containingLoop = loop
            containingLoop.originSelectionFallback = "singleLoopBounds"
            scanWarning(("Paddock origin containment test disagreed with the only detected loop; accepting the loop provisionally because the scan "
                .. "origin lies inside its expanded bounds. Visual contour verification is required."))
        end
    end

    local blockedByGateState = false
    if containingLoop ~= nil and containingLoop.syntheticClosure == true and ((stats.openGates or 0) > 0 or (stats.unknownGateStates or 0) > 0) then
        blockedByGateState = true
        containingLoop = nil
        scanWarning("Paddock synthetic closure rejected because a nearby detected gate is open, moving, or has an unreadable animation state.")
    end

    dbg(("Paddock scan: source=%s origin=%.2f,%.2f radius=%.1f gateLimit=%.2f endpointTolerance=%.2f fencePlaceables=%d "
        .. "ordinaryFencePlaceables=%d genericFencePlaceables=%d runtimeRegistryPlaceables=%d missionDiscoveredPlaceables=%d ordinarySegments=%d "
        .. "genericFenceSegments=%d standaloneHusbandrySegments=%d registeredHusbandrySegments=%d registeredHusbandryPlaceables=%d "
        .. "standaloneHusbandryFencePlaceables=%d rawFramePlaceables=%d transformedFramePlaceables=%d segments=%d nodes=%d closedLoops=%d "
        .. "openComponents=%d gateSegments=%d legacyGateSegments=%d genericGateSegments=%d closedGateSegments=%d openGateSegments=%d unknownGateStates=%d"),
        tostring(source), originX, originZ, radius, gateGapMax, endpointToleranceUsed, stats.placeables, stats.ordinaryFencePlaceables or 0,
        stats.genericFencePlaceables or 0, stats.runtimeRegistryPlaceables or 0, stats.missionDiscoveredPlaceables or 0, stats.ordinaryFenceSegments,
        stats.genericFenceSegments or 0, stats.standaloneHusbandryFenceSegments or 0, stats.registeredHusbandryFenceSegments or 0,
        stats.registeredHusbandryPlaceables or 0, stats.standaloneHusbandryFencePlaceables or 0, stats.husbandryRawFramePlaceables or 0,
        stats.husbandryTransformedFramePlaceables or 0, #segments, #nodes, #loops, #openComponents, stats.gateSegments, stats.legacyGateSegments or 0,
        stats.genericGateSegments or 0, stats.closedGates or 0, stats.openGates or 0, stats.unknownGateStates or 0)

    fpPaddockAddDebugPoint(originX, originZ, "SCAN ORIGIN")
    for _, gate in ipairs(stats.gateDiagnostics or {}) do
        local label
        if gate.state == "closed" then
            label = string.format("GATE CLOSED %s", gate.gateTime ~= nil and string.format("%.2f", gate.gateTime) or "?")
        elseif gate.state == "open" then
            label = string.format("GATE OPEN %s", gate.gateTime ~= nil and string.format("%.2f", gate.gateTime) or "?")
        else
            label = "GATE UNKNOWN"
        end
        fpPaddockAddDebugPoint(gate.midX, gate.midZ, label)
    end

    if containingLoop ~= nil then
        local forage = fpPaddockSampleForage(containingLoop.polygon, containingLoop.areaSqm, containingLoop.polygon2D)
        local vegetationProfile = DerwenFieldPastures.Vegetation.buildProfile(self, containingLoop.polygon, containingLoop.areaSqm, forage, containingLoop.polygon2D)
        for index, point in ipairs(containingLoop.polygon) do
            fpPaddockAddDebugPoint(point.x, point.z, string.format("P%d", index))
        end
        if containingLoop.syntheticClosure then
            local midX = (containingLoop.gateGapStart.x + containingLoop.gateGapEnd.x) * 0.5
            local midZ = (containingLoop.gateGapStart.z + containingLoop.gateGapEnd.z) * 0.5
            fpPaddockAddDebugPoint(midX, midZ, string.format("GATE GAP %.1fm", containingLoop.gateGapDistance))
        end
        dbg(("Paddock closed loop found: vertices=%d area=%.0f m2 (%.2f ha) forageArea=%.0f m2 grassSamples=%d meadowSamples=%d "
            .. "alfalfaSamples=%d otherSamples=%d forageCoverage=%.1f%% ownedCoverage=%.1f%% sampleStep=%.1fm syntheticGateClosure=%s "
            .. "detachedGate=%s gateGap=%.2fm endpointTolerance=%.2fm selectionFallback=%s verifiedClosedGateSegments=%d"), #containingLoop.polygon,
            containingLoop.areaSqm, containingLoop.areaSqm / 10000, forage.forageAreaSqm, forage.grassSamples, forage.meadowSamples,
            forage.alfalfaSamples or 0, forage.otherSamples, forage.forageRatio * 100, forage.ownedRatio * 100, forage.step,
            tostring(containingLoop.syntheticClosure == true), tostring(containingLoop.detachedGate == true), containingLoop.gateGapDistance or 0,
            endpointToleranceUsed, tostring(containingLoop.originSelectionFallback or "none"), stats.closedGates or 0)
        if not silentScan then
            logInfo("Paddock detected: %.2f ha total, %.2f ha forage, %.1f%% coverage, closedGateSegments=%d", containingLoop.areaSqm / 10000,
                forage.forageAreaSqm / 10000, forage.forageRatio * 100, stats.closedGates or 0)
            DerwenFieldPastures.Vegetation.logProfile("paddock scan", vegetationProfile)
        elseif DerwenFieldPastures.DEBUG == true then
            dbg("Silent paddock destination probe accepted %.2f ha at %.2f,%.2f", containingLoop.areaSqm / 10000, originX, originZ)
        end
        if not automaticScan or DerwenFieldPastures.DEBUG == true then
            if containingLoop.syntheticClosure then
                showInfoMessage(string.format("Freeform Pastures: paddock detected through a %.1f m separate gate opening; %.2f ha grass forage and %.0f L browse.",
                    containingLoop.gateGapDistance, forage.forageAreaSqm / 10000, vegetationProfile.totalBrowseCapacityLitres or 0))
            else
                showInfoMessage(string.format("Freeform Pastures: closed paddock detected, %.2f ha total, %.2f ha grass forage and %.0f L browse.",
                    containingLoop.areaSqm / 10000, forage.forageAreaSqm / 10000, vegetationProfile.totalBrowseCapacityLitres or 0))
            end
        end
        self.lastPaddockScan = {
            polygon = containingLoop.polygon,
            areaSqm = containingLoop.areaSqm,
            forage = forage,
            vegetationProfile = vegetationProfile,
            originX = originX,
            originZ = originZ,
            syntheticClosure = containingLoop.syntheticClosure == true,
            gateGapDistance = containingLoop.gateGapDistance,
            originSelectionFallback = containingLoop.originSelectionFallback,
            endpointTolerance = endpointToleranceUsed,
            gateDiagnostics = stats.gateDiagnostics,
            verifiedClosedGates = stats.closedGates or 0,
            derivedFromBranchedComponent = containingLoop.derivedFromBranchedComponent == true,
            prunedBranchNodes = containingLoop.prunedBranchNodes or 0,
            prunedBranchEdges = containingLoop.prunedBranchEdges or 0,
            scanTimestamp = getSafeMissionTime()
        }
        if self.rebindPaddockSessionFromScan ~= nil then
            self:rebindPaddockSessionFromScan(self.lastPaddockScan)
        end
        if containingLoop.syntheticClosure then
            return string.format("Paddock via separate gate opening: %.2f ha total, %.2f ha grass forage, %.0f L browse, %.1f m gap",
                containingLoop.areaSqm / 10000, forage.forageAreaSqm / 10000, vegetationProfile.totalBrowseCapacityLitres or 0, containingLoop.gateGapDistance)
        end
        return string.format("Closed paddock: %.2f ha total, %.2f ha grass forage, %.0f L browse, %d vertices", containingLoop.areaSqm / 10000,
            forage.forageAreaSqm / 10000, vegetationProfile.totalBrowseCapacityLitres or 0, #containingLoop.polygon)
    end

    local gapCount = 0
    for componentIndex, component in ipairs(openComponents) do
        for gapIndex, nodeIndex in ipairs(component.gaps or {}) do
            gapCount = gapCount + 1
            local node = nodes[nodeIndex]
            fpPaddockAddDebugPoint(node.x, node.z, string.format("C%d GAP%d", componentIndex, gapIndex))
        end
    end

    self.lastPaddockScan = nil
    local reason
    if blockedByGateState then
        reason = "No closed paddock found; the detected gate is open, moving, or its state could not be verified"
    elseif stats.openGates > 0 then
        reason = string.format("No closed paddock found; %d gate(s) are open or moving", stats.openGates)
    elseif stats.unknownGateStates > 0 then
        reason = string.format("No closed paddock found; %d gate state(s) could not be verified", stats.unknownGateStates)
    elseif #segments == 0 then
        reason = "No readable GIANTS fence segments found nearby"
    elseif gapCount > 0 then
        local nearestGapDistance = nil
        for _, component in ipairs(openComponents) do
            if component.gapDistance ~= nil and (nearestGapDistance == nil or component.gapDistance < nearestGapDistance) then
                nearestGapDistance = component.gapDistance
            end
        end
        if nearestGapDistance ~= nil then
            reason = string.format("No closed paddock found; %d unmatched construction-fence endpoint(s), nearest opening %.3f m (gate limit %.2f m)", gapCount, nearestGapDistance, gateGapMax)
        else
            reason = string.format("No closed paddock found; %d unmatched construction-fence endpoint(s) marked by component", gapCount)
        end
    else
        reason = "Construction-fence segments were found, but none formed a closed loop containing the scan origin"
    end
    if not silentScan then
        logWarning("Paddock scan failed: %s", reason)
        showWarningMessage("Freeform Pastures: " .. reason .. ".")
    elseif DerwenFieldPastures.DEBUG == true then
        dbg("Silent paddock destination probe rejected: %s", reason)
    end
    return reason
end

function DerwenFieldPastures:consoleCommandClearPaddockDebug()
    fpPaddockClearDebug()
    self.lastPaddockScan = nil
    return "Field Pastures paddock debug markers cleared"
end

local function copyPaddockPolygon(polygon)
    local copy = {}
    for _, point in ipairs(polygon or {}) do
        if point.x ~= nil and point.z ~= nil then
            copy[#copy + 1] = { x = tonumber(point.x), z = tonumber(point.z) }
        end
    end
    return copy
end

local function getPaddockPolygonCentroid(polygon)
    local x, z = 0, 0
    local count = 0
    for _, point in ipairs(polygon or {}) do
        if point.x ~= nil and point.z ~= nil then
            x = x + point.x
            z = z + point.z
            count = count + 1
        end
    end
    if count == 0 then
        return nil, nil
    end
    return x / count, z / count
end

local function getPaddockBoundaryDistanceSq(x, z, polygon)
    local nearest = math.huge
    if polygon == nil or #polygon < 2 then
        return nearest
    end
    for i = 1, #polygon do
        local j = i == #polygon and 1 or i + 1
        nearest = math.min(nearest, fpPaddockDistanceSqToSegment(x, z, polygon[i].x, polygon[i].z, polygon[j].x, polygon[j].z))
    end
    return nearest
end

local function getRelevantPaddockGateDiagnostics(scan)
    local result = {}
    if scan == nil or scan.polygon == nil then
        return result
    end
    local tolerance = tonumber(DerwenFieldPastures.PADDOCK_GATE_BOUNDARY_TOLERANCE) or 6
    local toleranceSq = tolerance * tolerance
    for _, gate in ipairs(scan.gateDiagnostics or {}) do
        local distanceSq = getPaddockBoundaryDistanceSq(gate.midX, gate.midZ, scan.polygon)
        if distanceSq <= toleranceSq then
            result[#result + 1] = gate
        end
    end
    return result
end

local function readPaddockGateDiagnosticState(gate)
    if gate == nil or gate.segment == nil then
        return "unknown", nil, "gate segment missing"
    end

    if gate.source == "legacy" then
        local isGate, isOpen, time, state, details = fpPaddockGetGateOpenState(gate.segment)
        if not isGate then
            return "unknown", time, "legacy gate no longer recognised"
        end
        return isOpen and "open" or state, time, details
    end

    local isGate, state, time, details = fpPaddockGetGenericGateState(gate.segment)
    if not isGate then
        return "unknown", time, "generic gate no longer recognised"
    end
    return state, time, details
end

local function validatePaddockGateSecurity(session)
    if session == nil or not isPaddockSession(session) then
        return true, "notPaddock"
    end

    local gates = session.gateDiagnostics or {}
    if #gates == 0 then
        if session.requiresVerifiedGate == true then
            return false, "the paddock opening has no live verified gate"
        end
        return true, "noGateRequired"
    end

    for _, gate in ipairs(gates) do
        local state, time, details = readPaddockGateDiagnosticState(gate)
        gate.state = state
        gate.gateTime = time
        gate.details = details
        if state ~= "closed" then
            return false, string.format("gate is %s", tostring(state or "unknown"))
        end
    end
    return true, "closed"
end

local function findPaddockSessionAtPosition(manager, x, z)
    local best = nil
    for _, session in pairs(manager.sessions or {}) do
        if isPaddockSession(session) and pointInSessionPolygon(x, z, session.polygon) then
            if best == nil or (tonumber(session.totalAreaSqm) or math.huge) < (tonumber(best.totalAreaSqm) or math.huge) then
                best = session
            end
        end
    end
    return best
end

function DerwenFieldPastures.fpInfoHudText(key, fallback)
    if g_i18n ~= nil and g_i18n.getText ~= nil then
        local ok, value = pcall(g_i18n.getText, g_i18n, key)
        if ok and type(value) == "string" and value ~= "" and value ~= key then
            return value
        end
    end
    return fallback
end

function DerwenFieldPastures.fpInfoHudFormatInteger(value)
    local rounded = math.max(0, math.floor((tonumber(value) or 0) + 0.5))
    if g_i18n ~= nil and g_i18n.formatNumber ~= nil then
        local ok, formatted = pcall(g_i18n.formatNumber, g_i18n, rounded, 0, true)
        if ok and type(formatted) == "string" and formatted ~= "" then
            return formatted
        end
    end

    local digits = tostring(rounded)
    local grouped = digits:reverse():gsub("(%d%d%d)", "%1,"):reverse()
    if grouped:sub(1, 1) == "," then
        grouped = grouped:sub(2)
    end
    return grouped
end

function DerwenFieldPastures.fpInfoHudFormatVolume(litres)
    return string.format("%s %s", DerwenFieldPastures.fpInfoHudFormatInteger(litres), DerwenFieldPastures.fpInfoHudText("fp_hud_unit_litre", "l"))
end

function DerwenFieldPastures.fpInfoHudSessionMatchesFarm(session)
    if session == nil then
        return false
    end
    local sessionFarmId = tonumber(session.farmId) or 0
    local localFarmId = tonumber(getCurrentFarmId()) or 0
    return sessionFarmId <= 0 or localFarmId <= 0 or sessionFarmId == localFarmId
end

function DerwenFieldPastures.fpInfoHudFindSessionAtPlayer(manager)
    local x, _, z = getPlayerOrVehiclePosition()
    if x == nil or z == nil then
        return nil
    end

    local paddockSession = findPaddockSessionAtPosition(manager, x, z)
    if paddockSession ~= nil and DerwenFieldPastures.fpInfoHudSessionMatchesFarm(paddockSession) then
        return paddockSession
    end

    local fieldId = getFieldIdAtPosition(x, z)
    local fieldSession = fieldId ~= nil and manager.sessions[fieldId] or nil
    if fieldSession ~= nil and not isPaddockSession(fieldSession) and DerwenFieldPastures.fpInfoHudSessionMatchesFarm(fieldSession) then
        return fieldSession
    end

    return nil
end

function DerwenFieldPastures.fpInfoHudAppendProviderLines(manager, session, lines)
    if manager ~= nil and manager.isCowSession ~= nil and manager:isCowSession(session) then
        return
    end
    local providerIds = {}
    local pastureWelfareAdded = false

    local function appendLines(extraLines)
        local added = 0
        if type(extraLines) == "table" and extraLines ~= lines then
            for _, line in ipairs(extraLines) do
                if type(line) == "table" and line.title ~= nil then
                    lines[#lines + 1] = line
                    added = added + 1
                end
            end
        end
        return added
    end

    for providerId, callback in pairs(manager.infoHudProviders or {}) do
        if type(callback) == "function" then
            providerIds[#providerIds + 1] = tostring(providerId)
        end
    end
    table.sort(providerIds)

    for _, providerId in ipairs(providerIds) do
        local callback = manager.infoHudProviders[providerId]
        local ok, extraLines = pcall(callback, session, lines)
        if not ok then
            logWarning("Info HUD provider '%s' failed: %s", tostring(providerId), tostring(extraLines))
        else
            local added = appendLines(extraLines)
            if providerId == "SheepPastureWelfare" and added > 0 then
                pastureWelfareAdded = true
            end
        end
    end

    -- Mod scripts use separate Lua environments. The mission object is the
    -- shared, stable bridge for optional cross-mod integrations.
    if not pastureWelfareAdded and g_currentMission ~= nil then
        local welfareManager = g_currentMission.SheepPastureWelfare
        if welfareManager ~= nil and type(welfareManager.buildGrazingInfoHudLines) == "function" then
            local ok, extraLines = pcall(welfareManager.buildGrazingInfoHudLines, welfareManager, "FreeformPastures", session)
            if not ok then
                if manager.spwInfoHudWarningShown ~= true then
                    manager.spwInfoHudWarningShown = true
                    logWarning("Sheep Pasture Welfare HUD bridge failed: %s", tostring(extraLines))
                end
            else
                appendLines(extraLines)
            end
        end
    end
end

function DerwenFieldPastures:getBeddingHudText(session)
    if session == nil then return "None" end
    local applied = math.max(0, tonumber(session.strawLitres) or 0)
    local reserve = math.max(0, tonumber(session.strawBaleReserveLitres) or 0)
    local usable = applied + reserve
    if usable <= 0.01 then return "None" end

    local dailyWear = math.max(0, tonumber(session.dailyStrawDemandLitres) or 0)
    local state = "Good"
    if dailyWear > 0.01 then
        local daysCover = usable / dailyWear
        if daysCover < 0.75 then
            state = "Low"
        elseif daysCover < 1.50 then
            state = "Fair"
        end
    end
    return string.format("%s - %s usable", state, DerwenFieldPastures.fpInfoHudFormatVolume(usable))
end

function DerwenFieldPastures.fpInfoHudBuildLines(manager, session)
    local sheepCount = math.max(0, math.floor(tonumber(session.sheepCount) or 0))
    local sheepLabel = manager:getSessionAnimalLabel(session, sheepCount)

    if manager:isMixedSpeciesSession(session) then
        manager:ensureSessionFoodPools(session)
        local sheepAnimals, cattleAnimals, totalAnimals = manager:getSessionSpeciesCounts(session)
        local feedRingSnapshot = manager:getFeedRingFoodSnapshot(session)
        local waterTroughSnapshot = manager:getWaterTroughSnapshot(session)
        local groundRemaining = math.max(0, tonumber(session.remainingGrassFeedLitres) or 0)
        local browseRemaining = math.max(0, tonumber(session.remainingBrowseFeedLitres) or 0)
        local ringRemaining = math.max(0, tonumber(feedRingSnapshot.currentLitres) or 0)
        local waterDemand = math.max(0, tonumber(session.dailyWaterDemandLitres) or 0)
        local waterUsed = math.max(0, tonumber(session.dailyWaterUsedLitres) or 0)
        local waterUnavailable = waterDemand > 0 and ((tonumber(waterTroughSnapshot.troughCount) or 0) <= 0 or (tonumber(waterTroughSnapshot.currentLitres) or 0) <= 0.01)
        local statusText = session.grazingPausedByGate == true and DerwenFieldPastures.fpInfoHudText("fp_hud_status_paused", "Paused") or "Mixed grazing"
        if waterUnavailable then statusText = "Water unavailable" end
        local lines = {
            { title = DerwenFieldPastures.fpInfoHudText("fp_hud_animals", "Animals"), text = string.format("%d mixed livestock", totalAnimals), accentuate = false },
            { title = "Sheep / goats", text = tostring(sheepAnimals), accentuate = false },
            { title = "Cattle", text = tostring(cattleAnimals), accentuate = false },
            { title = DerwenFieldPastures.fpInfoHudText("fp_hud_status", "Status"), text = statusText, accentuate = waterUnavailable or session.grazingPausedByGate == true },
            { title = DerwenFieldPastures.fpInfoHudText("fp_hud_grass_food", "Ground forage"), text = DerwenFieldPastures.fpInfoHudFormatVolume(groundRemaining),
                accentuate = groundRemaining <= 0.01 },
            { title = DerwenFieldPastures.fpInfoHudText("fp_hud_browse_food", "Browse"), text = DerwenFieldPastures.fpInfoHudFormatVolume(browseRemaining), accentuate = false },
            { title = "Sheep/goat demand", text = string.format("%s / %s", DerwenFieldPastures.fpInfoHudFormatVolume(session.dailySheepIntakeUsedLitres or 0),
                DerwenFieldPastures.fpInfoHudFormatVolume(session.dailySheepFoodDemandLitres or 0)), accentuate = false },
            { title = "Cattle demand", text = string.format("%s / %s", DerwenFieldPastures.fpInfoHudFormatVolume(session.dailyCattleIntakeUsedLitres or 0),
                DerwenFieldPastures.fpInfoHudFormatVolume(session.dailyCattleFoodDemandLitres or 0)), accentuate = false },
            { title = "Daily water demand", text = string.format("%s / %s", DerwenFieldPastures.fpInfoHudFormatVolume(waterUsed),
                DerwenFieldPastures.fpInfoHudFormatVolume(waterDemand)), accentuate = waterUnavailable }
        }
        if (tonumber(feedRingSnapshot.ringCount) or 0) > 0 then
            lines[#lines + 1] = { title = DerwenFieldPastures.fpInfoHudText("fp_hud_ring_feed", "Ring feeder"), text = string.format("%s / %s",
                DerwenFieldPastures.fpInfoHudFormatVolume(ringRemaining), DerwenFieldPastures.fpInfoHudFormatVolume(feedRingSnapshot.capacityLitres or 0)), accentuate = ringRemaining <= 0.01 }
        end
        if (tonumber(waterTroughSnapshot.troughCount) or 0) > 0 then
            lines[#lines + 1] = { title = DerwenFieldPastures.fpInfoHudText("fp_hud_water_trough", "Water trough"), text = string.format("%s / %s",
                DerwenFieldPastures.fpInfoHudFormatVolume(waterTroughSnapshot.currentLitres or 0),
                DerwenFieldPastures.fpInfoHudFormatVolume(waterTroughSnapshot.capacityLitres or 0)), accentuate = (tonumber(waterTroughSnapshot.currentLitres) or 0) <= 0.01 }
        elseif waterDemand > 0 then
            lines[#lines + 1] = { title = DerwenFieldPastures.fpInfoHudText("fp_hud_water_trough", "Water trough"), text = "None", accentuate = true }
        end
        if math.max(0, tonumber(session.strawLitres) or 0) + math.max(0, tonumber(session.strawBaleReserveLitres) or 0) > 0.01 or math.max(0,
            tonumber(session.dailyStrawDemandLitres) or 0) > 0.01 then
            lines[#lines + 1] = { title = DerwenFieldPastures.fpInfoHudText("fp_hud_straw_bedding", "Bedding"), text = manager:getBeddingHudText(session), accentuate = false }
        end
        if isPaddockSession(session) then
            lines[#lines + 1] = { title = DerwenFieldPastures.fpInfoHudText("fp_hud_gate", "Gate"), text = session.gateSecure ~= false
                and DerwenFieldPastures.fpInfoHudText("fp_hud_gate_secure", "Secure") or DerwenFieldPastures.fpInfoHudText("fp_hud_gate_open", "Open"), accentuate = session.gateSecure == false }
        end
        return lines
    end

    if manager:isCowSession(session) or manager:isAlpacaSession(session) then
        local alpaca = manager:isAlpacaSession(session)
        local demandUnknown = alpaca and not manager:hasVerifiedAlpacaDemand(session)
        manager:ensureSessionFoodPools(session)
        local groundCapacity = math.max(0, tonumber(session.grassFeedLitres) or 0)
        local groundRemaining = math.max(0, tonumber(session.remainingGrassFeedLitres) or 0)
        local groundPercent = groundCapacity > 0 and math.max(0, math.min(100, (groundRemaining / groundCapacity) * 100)) or 0
        local dailyDemand = math.max(0, tonumber(session.dailyFoodDemandLitres) or 0)
        local dailyUsed = math.max(0, tonumber(session.dailyIntakeUsedLitres) or 0)
        local waterTroughSnapshot = manager:getWaterTroughSnapshot(session)
        local dailyWaterDemand = math.max(0, tonumber(session.dailyWaterDemandLitres) or 0)
        local dailyWaterUsed = math.max(0, tonumber(session.dailyWaterUsedLitres) or 0)
        local waterUnavailable = dailyWaterDemand > 0 and ((tonumber(waterTroughSnapshot.troughCount) or 0) <= 0 or (tonumber(waterTroughSnapshot.currentLitres) or 0) <= 0.01)
        local isPaused = session.grazingPausedByGate == true
        local statusText = alpaca and "Alpaca grazing" or "Cattle grazing"
        if demandUnknown then
            statusText = "Native alpaca demand unavailable; paused"
        elseif isPaused then
            statusText = DerwenFieldPastures.fpInfoHudText("fp_hud_status_paused", "Paused")
        elseif groundRemaining <= 0.01 then
            statusText = DerwenFieldPastures.fpInfoHudText("fp_hud_status_depleted", "Food depleted")
        elseif waterUnavailable then
            statusText = "Water unavailable"
        end
        local lines = {
            {
                title = DerwenFieldPastures.fpInfoHudText("fp_hud_animals", "Animals"),
                text = string.format("%d %s", sheepCount, sheepLabel),
                accentuate = false
            },
            {
                title = DerwenFieldPastures.fpInfoHudText("fp_hud_status", "Status"),
                text = statusText,
                accentuate = groundRemaining <= 0.01 or waterUnavailable or isPaused
            },
            {
                title = DerwenFieldPastures.fpInfoHudText("fp_hud_grass_food", "Ground forage"),
                text = DerwenFieldPastures.fpInfoHudFormatVolume(groundRemaining),
                accentuate = groundRemaining <= 0.01
            },
            {
                title = DerwenFieldPastures.fpInfoHudText("fp_hud_food_remaining", "Food remaining"),
                text = string.format("%.0f%%", groundPercent),
                accentuate = groundPercent <= 10
            },
            {
                title = alpaca and "Daily alpaca demand" or "Daily cattle demand",
                text = demandUnknown and "Unavailable" or string.format("%s / %s", DerwenFieldPastures.fpInfoHudFormatVolume(dailyUsed), DerwenFieldPastures.fpInfoHudFormatVolume(dailyDemand)),
                accentuate = dailyDemand > 0 and dailyUsed + 0.01 < dailyDemand and groundRemaining <= 0.01
            },
            {
                title = "Daily water demand",
                text = demandUnknown and "Unavailable" or string.format("%s / %s", DerwenFieldPastures.fpInfoHudFormatVolume(dailyWaterUsed),
                    DerwenFieldPastures.fpInfoHudFormatVolume(dailyWaterDemand)),
                accentuate = waterUnavailable
            }
        }
        if (tonumber(waterTroughSnapshot.troughCount) or 0) > 0 then
            lines[#lines + 1] = {
                title = DerwenFieldPastures.fpInfoHudText("fp_hud_water_trough", "Water trough"),
                text = string.format("%s / %s", DerwenFieldPastures.fpInfoHudFormatVolume(waterTroughSnapshot.currentLitres or 0),
                    DerwenFieldPastures.fpInfoHudFormatVolume(waterTroughSnapshot.capacityLitres or 0)),
                accentuate = (tonumber(waterTroughSnapshot.currentLitres) or 0) <= 0.01
            }
        elseif dailyWaterDemand > 0 then
            lines[#lines + 1] = {
                title = DerwenFieldPastures.fpInfoHudText("fp_hud_water_trough", "Water trough"),
                text = "None",
                accentuate = true
            }
        end
        local cattleBeddingAvailable = math.max(0, tonumber(session.strawLitres) or 0) + math.max(0, tonumber(session.strawBaleReserveLitres) or 0)
        local cattleBeddingDemand = math.max(0, tonumber(session.dailyStrawDemandLitres) or 0)
        if cattleBeddingAvailable > 0.01 or cattleBeddingDemand > 0.01 then
            lines[#lines + 1] = {
                title = DerwenFieldPastures.fpInfoHudText("fp_hud_straw_bedding", "Bedding"),
                text = manager:getBeddingHudText(session),
                accentuate = false
            }
        end
        if isPaddockSession(session) then
            lines[#lines + 1] = {
                title = DerwenFieldPastures.fpInfoHudText("fp_hud_gate", "Gate"),
                text = session.gateSecure ~= false and DerwenFieldPastures.fpInfoHudText("fp_hud_gate_secure", "Secure") or DerwenFieldPastures.fpInfoHudText("fp_hud_gate_open", "Open"),
                accentuate = session.gateSecure == false
            }
        end
        return lines
    end

    local remainingFeed = math.max(0, tonumber(session.remainingFeedLitres) or 0)
    local feedRingSnapshot = manager:getFeedRingFoodSnapshot(session)
    local waterTroughSnapshot = manager:getWaterTroughSnapshot(session)
    local supplementalFeed = math.max(0, tonumber(feedRingSnapshot.currentLitres) or 0)
    local availableFood = remainingFeed + supplementalFeed
    local feedPercent = math.max(0, math.min(100, tonumber(session.feedPercent) or 0))
    local isDepleted = availableFood <= 0.01
    local isPaused = session.grazingPausedByGate == true

    local statusText = DerwenFieldPastures.fpInfoHudText("fp_hud_status_grazing", "Grazing")
    if isDepleted then
        statusText = DerwenFieldPastures.fpInfoHudText("fp_hud_status_depleted", "Food depleted")
    elseif isPaused then
        statusText = DerwenFieldPastures.fpInfoHudText("fp_hud_status_paused", "Paused")
    end

    local lines = {
        {
            title = DerwenFieldPastures.fpInfoHudText("fp_hud_animals", "Animals"),
            text = string.format("%d %s", sheepCount, sheepLabel),
            accentuate = false
        },
        {
            title = DerwenFieldPastures.fpInfoHudText("fp_hud_available_food", "Available food"),
            text = DerwenFieldPastures.fpInfoHudFormatVolume(availableFood),
            accentuate = false
        }
    }

    if (tonumber(feedRingSnapshot.ringCount) or 0) > 0 then
        lines[#lines + 1] = {
            title = DerwenFieldPastures.fpInfoHudText("fp_hud_ring_feed", "Ring feeder"),
            text = string.format("%s / %s", DerwenFieldPastures.fpInfoHudFormatVolume(supplementalFeed), DerwenFieldPastures.fpInfoHudFormatVolume(feedRingSnapshot.capacityLitres or 0)),
            accentuate = supplementalFeed <= 0.01
        }
    end

    if (tonumber(waterTroughSnapshot.troughCount) or 0) > 0 then
        lines[#lines + 1] = {
            title = DerwenFieldPastures.fpInfoHudText("fp_hud_water_trough", "Water trough"),
            text = string.format("%s / %s", DerwenFieldPastures.fpInfoHudFormatVolume(waterTroughSnapshot.currentLitres or 0),
                DerwenFieldPastures.fpInfoHudFormatVolume(waterTroughSnapshot.capacityLitres or 0)),
            accentuate = (tonumber(waterTroughSnapshot.currentLitres) or 0) <= 0.01
        }
    end

    local strawStored = math.max(0, tonumber(session.strawLitres) or 0)
    local strawBaleReserve = math.max(0, tonumber(session.strawBaleReserveLitres) or 0)
    local strawDemand = math.max(0, tonumber(session.dailyStrawDemandLitres) or 0)
    if strawStored > 0.01 or strawBaleReserve > 0.01 or strawDemand > 0.01 then
        lines[#lines + 1] = {
            title = DerwenFieldPastures.fpInfoHudText("fp_hud_straw_bedding", "Bedding"),
            text = manager:getBeddingHudText(session),
            accentuate = false
        }
    end

    if isPaddockSession(session) then
        manager:ensureSessionFoodPools(session)
        lines[#lines + 1] = {
            title = DerwenFieldPastures.fpInfoHudText("fp_hud_grass_food", "Ground forage"),
            text = DerwenFieldPastures.fpInfoHudFormatVolume(session.remainingGrassFeedLitres or 0),
            accentuate = false
        }
        lines[#lines + 1] = {
            title = DerwenFieldPastures.fpInfoHudText("fp_hud_browse_food", "Browse"),
            text = DerwenFieldPastures.fpInfoHudFormatVolume(session.remainingBrowseFeedLitres or 0),
            accentuate = false
        }
    end

    lines[#lines + 1] = {
        title = DerwenFieldPastures.fpInfoHudText("fp_hud_food_remaining", "Food remaining"),
        text = string.format("%.0f%%", feedPercent),
        accentuate = false
    }
    lines[#lines + 1] = {
        title = DerwenFieldPastures.fpInfoHudText("fp_hud_status", "Status"),
        text = statusText,
        accentuate = isPaused or isDepleted
    }

    if isPaddockSession(session) then
        lines[#lines + 1] = {
            title = DerwenFieldPastures.fpInfoHudText("fp_hud_gate", "Gate"),
            text = session.gateSecure ~= false and DerwenFieldPastures.fpInfoHudText("fp_hud_gate_secure", "Secure") or DerwenFieldPastures.fpInfoHudText("fp_hud_gate_open", "Open"),
            accentuate = session.gateSecure == false
        }
    end

    DerwenFieldPastures.fpInfoHudAppendProviderLines(manager, session, lines)
    return lines
end

function DerwenFieldPastures.fpInfoHudEnsureBox(manager)
    if manager.infoHudBox ~= nil then
        return manager.infoHudBox
    end
    if g_client == nil or g_currentMission == nil or g_currentMission.hud == nil or g_currentMission.hud.infoDisplay == nil then
        return nil
    end
    if Platform ~= nil and Platform.playerInfo ~= nil and Platform.playerInfo.showPlaceableInfo == false then
        return nil
    end
    if InfoDisplayKeyValueBox == nil or g_currentMission.hud.infoDisplay.createBox == nil then
        return nil
    end

    local ok, box = pcall(g_currentMission.hud.infoDisplay.createBox, g_currentMission.hud.infoDisplay, InfoDisplayKeyValueBox)
    if ok then
        manager.infoHudBox = box
    else
        logWarning("Could not create the Freeform Pastures info HUD: %s", tostring(box))
    end
    return manager.infoHudBox
end

function DerwenFieldPastures.fpInfoHudDestroyBox(manager)
    local box = manager.infoHudBox
    manager.infoHudBox = nil
    if box ~= nil and g_currentMission ~= nil and g_currentMission.hud ~= nil and g_currentMission.hud.infoDisplay ~= nil and g_currentMission.hud.infoDisplay.destroyBox ~= nil then
        pcall(g_currentMission.hud.infoDisplay.destroyBox, g_currentMission.hud.infoDisplay, box)
    end
end

function DerwenFieldPastures.registerInfoHudProvider(providerId, callback)
    if type(providerId) ~= "string" or providerId == "" or type(callback) ~= "function" then
        return false
    end
    DerwenFieldPastures.infoHudProviders[providerId] = callback
    return true
end

function DerwenFieldPastures.unregisterInfoHudProvider(providerId)
    if providerId == nil then
        return false
    end
    DerwenFieldPastures.infoHudProviders[tostring(providerId)] = nil
    return true
end


function DerwenFieldPastures:getClusterAnimalEquivalent(cluster)
    if cluster == nil then return 0 end
    local count = 1
    if cluster.getNumAnimals ~= nil then
        local ok, value = pcall(cluster.getNumAnimals, cluster)
        if ok and tonumber(value) ~= nil then count = math.max(0, tonumber(value)) end
    elseif tonumber(cluster.numAnimals) ~= nil then
        count = math.max(0, tonumber(cluster.numAnimals))
    end

    local age = tonumber(cluster.age) or 2
    if cluster.getAge ~= nil then
        local ok, value = pcall(cluster.getAge, cluster)
        if ok and tonumber(value) ~= nil then age = tonumber(value) end
    end
    local gender = tostring(cluster.gender or ""):lower()
    local subTypeName = tostring(cluster.subType or cluster.subTypeName or ""):upper()
    if type(cluster.subType) == "table" then
        subTypeName = tostring(cluster.subType.name or cluster.subType.typeName or ""):upper()
    end

    local factor
    local weight = tonumber(cluster.weight)
    if weight ~= nil and weight > 2 and weight < 250 then
        local referenceWeight = subTypeName:find("GOAT", 1, true) ~= nil and 55 or 65
        factor = math.max(0.30, math.min(1.40, weight / referenceWeight))
    elseif age < 6 then
        factor = 0.45
    elseif age < 12 then
        factor = 0.65
    elseif age < 18 then
        factor = 0.85
    else
        factor = 1.00
    end
    if weight == nil then
        if subTypeName:find("GOAT", 1, true) ~= nil then
            factor = factor * 0.90
        elseif gender == "male" or subTypeName:find("RAM", 1, true) ~= nil then
            factor = factor * 1.10
        end
    end
    return count * factor
end

function DerwenFieldPastures:getWeatherDemandSnapshot(session)
    local snapshot = {
        temperatureC = 15,
        temperatureSource = "fallback",
        foodMultiplier = 1,
        waterTemperatureMultiplier = 1,
        wetForageMultiplier = 1,
        waterMultiplier = 1,
        precipitationSource = "none",
        precipitationSourceDetail = "unavailable",
        precipitationLabel = "dry",
        precipitationRateMMH = 0,
        surfaceWetness01 = 0
    }

    if DerwenWeatherDemandAdapter ~= nil and type(DerwenWeatherDemandAdapter.getDemandSnapshot) == "function" then
        local ok, result = pcall(DerwenWeatherDemandAdapter.getDemandSnapshot, DerwenWeatherDemandAdapter)
        if ok and type(result) == "table" then
            snapshot = result
        elseif session ~= nil and session.weatherDemandWarningShown ~= true then
            session.weatherDemandWarningShown = true
            logWarning("Weather demand adapter failed in %s: %s", getSessionLocationText(session), tostring(result))
        end
    end

    if session ~= nil then
        session.weatherTemperatureC = tonumber(snapshot.temperatureC) or 15
        session.weatherFoodDemandMultiplier = tonumber(snapshot.foodMultiplier) or 1
        session.weatherWaterTemperatureMultiplier = tonumber(snapshot.waterTemperatureMultiplier) or 1
        session.weatherWetForageMultiplier = tonumber(snapshot.wetForageMultiplier) or 1
        session.weatherWaterDemandMultiplier = tonumber(snapshot.waterMultiplier) or 1
        session.weatherPrecipitationSource = tostring(snapshot.precipitationSource or "none")
        session.weatherPrecipitationLabel = tostring(snapshot.precipitationLabel or "dry")
        session.weatherPrecipitationRateMMH = tonumber(snapshot.precipitationRateMMH) or 0
        session.weatherSurfaceWetness01 = tonumber(snapshot.surfaceWetness01) or 0
    end
    return snapshot
end

-- No sheep constants, age/sex multipliers or partial-demand totals for alpacas.
-- RLRM Animal:getInput is litres/hour; native subtype input curves are litres/day.
function DerwenFieldPastures:getAlpacaDailyInputDemand(session, inputType)
    local total = 0
    for _, animal in ipairs(session ~= nil and session.storedClusters or {}) do
        if not self:isAlpacaType(self:getClusterAnimalTypeIndex(animal)) then return nil, "Alpacas require an alpaca-only pasture" end
        local count = tonumber(getClusterAnimalCount(animal))
        if count == nil or count ~= count or count <= 0 or count == math.huge then return nil, "Alpaca stock count unavailable" end
        local daily
        if type(animal.getInput) == "function" then
            local ok, value = pcall(animal.getInput, animal, inputType)
            value = tonumber(value)
            if ok and value ~= nil and value == value and value > 0 and value < math.huge then daily = value * 24 end
        end
        if daily == nil then
            local subtype = type(animal.subType) == "table" and animal.subType or nil
            if type(animal.getSubType) == "function" then
                local ok, value = pcall(animal.getSubType, animal)
                if ok then subtype = value end
            end
            local system = g_currentMission ~= nil and g_currentMission.animalSystem or nil
            if subtype == nil and system ~= nil and type(system.getSubTypeByIndex) == "function" and animal.subTypeIndex ~= nil then
                local ok, value = pcall(system.getSubTypeByIndex, system, animal.subTypeIndex)
                if ok then subtype = value end
            end
            local curve = type(subtype) == "table" and type(subtype.input) == "table" and subtype.input[inputType] or nil
            local age = tonumber(animal.age) or 0
            if type(animal.getAge) == "function" then
                local ok, value = pcall(animal.getAge, animal)
                if ok and tonumber(value) ~= nil then age = tonumber(value) end
            end
            if curve ~= nil and type(curve.get) == "function" then
                local ok, value = pcall(curve.get, curve, age)
                value = tonumber(value)
                if ok and value ~= nil and value == value and value > 0 and value < math.huge then daily = value end
            end
        end
        if daily == nil then return nil, "Native alpaca " .. tostring(inputType) .. " demand unavailable; grazing paused" end
        total = total + daily * count
        if total ~= total or total == math.huge then return nil, "Alpaca demand exceeds supported range" end
    end
    if total <= 0 then return nil, "No alpacas with verified native demand" end
    return total, "native alpaca " .. tostring(inputType) .. " demand"
end

function DerwenFieldPastures:validateAlpacaTransfer(session, clusters)
    local incoming, incomingReason = self:getClusterListAnimalTypeIndex(clusters)
    if incoming == nil then return false, incomingReason or "Unsupported incoming animal types" end
    local alpaca = self:isAlpacaType(incoming)
    local hasAlpacas = false
    for _, animal in ipairs(session ~= nil and session.storedClusters or {}) do
        local isAlpaca = self:isAlpacaType(self:getClusterAnimalTypeIndex(animal))
        hasAlpacas = hasAlpacas or isAlpaca
        if isAlpaca ~= alpaca then return false, "Alpacas require an alpaca-only pasture; mixed transfers are not supported" end
    end
    if not alpaca and not hasAlpacas then return true end
    local system = g_currentMission ~= nil and g_currentMission.animalSystem or nil
    local ok, animalType = pcall(function() return system:getTypeByIndex(incoming) end)
    local attrs = ok and type(animalType) == "table" and animalType.navMeshAgentAttributes or nil
    if type(animalType) ~= "table" or type(animalType.configFilename) ~= "string" or animalType.configFilename == ""
        or type(attrs) ~= "table" then return false, "Native alpaca visual configuration unavailable" end
    for _, key in ipairs({"height", "radius", "maxClimbMeters", "maxSlope"}) do
        local value = tonumber(attrs[key])
        if value == nil or value ~= value or value < 0 or value == math.huge
            or ((key == "height" or key == "radius") and value == 0) then return false, "Native alpaca navigation configuration unavailable" end
    end
    if AnimalClusterHusbandry == nil or type(AnimalClusterHusbandry.new) ~= "function"
        or type(createAnimalHusbandry) ~= "function" or type(createNavMesh) ~= "function"
        or type(buildNavMeshFromContour) ~= "function" or type(getNavMeshSurfaceArea) ~= "function"
        or (g_terrainNode == nil and (g_currentMission == nil or g_currentMission.terrainRootNode == nil)) then
        return false, "Native alpaca visual/navigation APIs unavailable"
    end
    local area = tonumber(animalType.sqmPerAnimal)
    if area == nil or area ~= area or area <= 0 or area == math.huge then return false, "Native alpaca pasture area unavailable" end
    local candidate = {storedClusters=clusters}
    for _, input in ipairs({"food", "water"}) do
        local demand, reason = self:getAlpacaDailyInputDemand(candidate, input)
        if demand == nil then return false, reason end
    end
    return true
end

function DerwenFieldPastures:getSessionDailyFoodDemand(session, animalTypeFilter)
    if session == nil then return 0, "none" end

    if self:isAlpacaType(animalTypeFilter) or (animalTypeFilter == nil and self:isAlpacaSession(session)) then
        local demand, reason = self:getAlpacaDailyInputDemand(session, "food")
        if demand == nil then return 0, reason end
        local weather = self:getWeatherDemandSnapshot(session)
        return demand * math.max(0.80, math.min(1.30, tonumber(weather.foodMultiplier) or 1)), reason
    end
    local nativeDemand = 0
    local nativeAnimals = 0
    local fallbackDemand = 0
    local consideredAnimals = 0
    local consideredSheep = 0
    local consideredCattle = 0

    for _, animal in ipairs(session.storedClusters or {}) do
        local clusterTypeIndex = self:getClusterAnimalTypeIndex(animal)
        if animalTypeFilter == nil or tonumber(clusterTypeIndex) == tonumber(animalTypeFilter) then
            local count = math.max(0, tonumber(getClusterAnimalCount(animal)) or 0)
            consideredAnimals = consideredAnimals + count
            if AnimalType ~= nil and AnimalType.COW ~= nil and tonumber(clusterTypeIndex) == tonumber(AnimalType.COW) then
                consideredCattle = consideredCattle + count
            elseif AnimalType ~= nil and AnimalType.SHEEP ~= nil and tonumber(clusterTypeIndex) == tonumber(AnimalType.SHEEP) then
                consideredSheep = consideredSheep + count
            end

            local usedNative = false
            if animal.getInput ~= nil then
                local okFood, foodPerHour = pcall(animal.getInput, animal, "food")
                if okFood and tonumber(foodPerHour) ~= nil and tonumber(foodPerHour) >= 0 then
                    nativeDemand = nativeDemand + tonumber(foodPerHour) * 24 * math.max(1, count)
                    nativeAnimals = nativeAnimals + math.max(1, count)
                    usedNative = true
                end
            end

            if not usedNative then
                local subType = nil
                if animal.getSubType ~= nil then
                    local okSubType, value = pcall(animal.getSubType, animal)
                    if okSubType then subType = value end
                elseif type(animal.subType) == "table" then
                    subType = animal.subType
                end
                if subType == nil and g_currentMission ~= nil and g_currentMission.animalSystem ~= nil then
                    local subTypeIndex = tonumber(animal.subTypeIndex)
                    if subTypeIndex ~= nil and g_currentMission.animalSystem.getSubTypeByIndex ~= nil then
                        local okSubType, value = pcall(g_currentMission.animalSystem.getSubTypeByIndex, g_currentMission.animalSystem, subTypeIndex)
                        if okSubType then subType = value end
                    end
                end
                local foodCurve = subType ~= nil and subType.input ~= nil and subType.input.food or nil
                if foodCurve ~= nil and foodCurve.get ~= nil then
                    local age = tonumber(animal.age) or 0
                    if animal.getAge ~= nil then
                        local okAge, value = pcall(animal.getAge, animal)
                        if okAge and tonumber(value) ~= nil then age = tonumber(value) end
                    end
                    local okCurve, daily = pcall(foodCurve.get, foodCurve, age)
                    if okCurve and tonumber(daily) ~= nil then
                        fallbackDemand = fallbackDemand + math.max(0, tonumber(daily)) * math.max(1, count)
                        usedNative = true
                    end
                end
            end

            -- Only sheep/goats receive the historic Freeform fallback. Cattle are
            -- deliberately paused if their native/RLRM demand cannot be resolved.
            if not usedNative and AnimalType ~= nil and AnimalType.SHEEP ~= nil and tonumber(clusterTypeIndex) == tonumber(AnimalType.SHEEP) then
                fallbackDemand = fallbackDemand + self:getClusterAnimalEquivalent(animal) * (tonumber(self.SHEEP_DAILY_INTAKE_L) or 100)
            end
        end
    end

    local total = nativeDemand + fallbackDemand
    local source
    if total <= 0 then
        if consideredCattle > 0 and consideredSheep <= 0 then
            source = "no native cattle food demand"
        elseif consideredSheep > 0 and consideredCattle <= 0 then
            total = consideredSheep * (tonumber(self.SHEEP_DAILY_INTAKE_L) or 100)
            source = "generic sheep/goat fallback"
        else
            source = consideredAnimals > 0 and "no resolvable animal food demand" or "no animals"
        end
    elseif nativeDemand > 0 and fallbackDemand <= 0 then
        source = string.format("native animal demand (%d animals)", nativeAnimals)
    elseif nativeDemand > 0 then
        source = string.format("mixed native/fallback demand (%d native animals)", nativeAnimals)
    else
        source = "basegame subtype demand"
    end

    local weather = self:getWeatherDemandSnapshot(session)
    local multiplier = math.max(0.80, math.min(1.30, tonumber(weather.foodMultiplier) or 1))
    return total * multiplier, string.format("%s; weather x%.2f", source, multiplier)
end


-- Mirror GIANTS husbandry-water demand: prefer the live animal object's native
-- water input, otherwise use the subtype input.water age curve. No hard-coded
-- sheep water rate is used when native animal data is available.
function DerwenFieldPastures:getSessionDailyWaterDemand(session)
    if session == nil then return 0, "none" end
    if self:isAlpacaSession(session) then
        local demand, reason = self:getAlpacaDailyInputDemand(session, "water")
        if demand == nil then return 0, reason end
        local weather = self:getWeatherDemandSnapshot(session)
        return demand * math.max(0.60, math.min(1.80, tonumber(weather.waterMultiplier) or 1)), reason
    end
    local total = 0
    local nativeAnimals = 0

    for _, animal in ipairs(session.storedClusters or {}) do
        local count = 1
        if animal.getNumAnimals ~= nil then
            local okCount, value = pcall(animal.getNumAnimals, animal)
            if okCount and tonumber(value) ~= nil then count = math.max(0, tonumber(value)) end
        elseif tonumber(animal.numAnimals) ~= nil then
            count = math.max(0, tonumber(animal.numAnimals))
        end

        local usedNative = false
        if animal.getInput ~= nil then
            local okWater, waterPerHour = pcall(animal.getInput, animal, "water")
            if okWater and tonumber(waterPerHour) ~= nil and tonumber(waterPerHour) >= 0 then
                total = total + tonumber(waterPerHour) * 24 * math.max(1, count)
                nativeAnimals = nativeAnimals + math.max(1, count)
                usedNative = true
            end
        end

        if not usedNative then
            local subType = nil
            if animal.getSubType ~= nil then
                local okSubType, value = pcall(animal.getSubType, animal)
                if okSubType then subType = value end
            elseif type(animal.subType) == "table" then
                subType = animal.subType
            end
            if subType == nil and g_currentMission ~= nil and g_currentMission.animalSystem ~= nil then
                local subTypeIndex = tonumber(animal.subTypeIndex)
                if subTypeIndex ~= nil and g_currentMission.animalSystem.getSubTypeByIndex ~= nil then
                    local okSubType, value = pcall(g_currentMission.animalSystem.getSubTypeByIndex, g_currentMission.animalSystem, subTypeIndex)
                    if okSubType then subType = value end
                end
            end

            local waterCurve = subType ~= nil and subType.input ~= nil and subType.input.water or nil
            if waterCurve ~= nil and waterCurve.get ~= nil then
                local age = tonumber(animal.age) or 0
                if animal.getAge ~= nil then
                    local okAge, value = pcall(animal.getAge, animal)
                    if okAge and tonumber(value) ~= nil then age = tonumber(value) end
                end
                local okCurve, daily = pcall(waterCurve.get, waterCurve, age)
                if okCurve and tonumber(daily) ~= nil then
                    total = total + math.max(0, tonumber(daily)) * math.max(1, count)
                    nativeAnimals = nativeAnimals + math.max(1, count)
                end
            end
        end
    end

    if total > 0 then
        local weather = self:getWeatherDemandSnapshot(session)
        local multiplier = math.max(0.60, math.min(1.80, tonumber(weather.waterMultiplier) or 1))
        return total * multiplier, string.format("native animal water demand (%d animals); weather x%.2f", nativeAnimals, multiplier)
    end
    return 0, "no native water demand"
end

function DerwenFieldPastures:processWaterTroughConsumption(session, hours, nutritionPaused)
    if session == nil then return 0, 0, 1 end
    local dayIndex = getFieldPasturesDayIndex()
    if session.dailyWaterDayIndex ~= dayIndex then
        session.dailyWaterDayIndex = dayIndex
        session.dailyWaterUsedLitres = 0
        session.waterExhaustedMessageShown = false
    end

    local dailyDemand, demandSource = self:getSessionDailyWaterDemand(session)
    session.dailyWaterDemandLitres = dailyDemand
    session.dailyWaterDemandSource = demandSource
    if dailyDemand <= 0 then
        session.lastWaterSupplyFactor = 1
        return 0, 0, 1
    end

    local dailyRemaining = math.max(0, dailyDemand - (tonumber(session.dailyWaterUsedLitres) or 0))
    local requested = math.min(dailyDemand * (math.max(0, tonumber(hours) or 0) / 24), dailyRemaining)
    local snapshot = self:getWaterTroughSnapshot(session)
    local consumed = 0
    if not nutritionPaused and requested > 0 and (tonumber(snapshot.troughCount) or 0) > 0 then
        consumed = self:consumeWaterTroughWater(session, requested)
    end

    session.dailyWaterUsedLitres = (tonumber(session.dailyWaterUsedLitres) or 0) + consumed
    session.totalWaterConsumedLitres = (tonumber(session.totalWaterConsumedLitres) or 0) + consumed
    local factor = requested > 0 and math.clamp(consumed / requested, 0, 1) or 1
    session.lastWaterSupplyFactor = factor

    if (tonumber(snapshot.troughCount) or 0) > 0 and requested > 0 and consumed <= 0.001 and not nutritionPaused then
        if session.waterExhaustedMessageShown ~= true then
            session.waterExhaustedMessageShown = true
            logInfo("%s active water trough is empty; native animal water demand is %.1f L/day.", getSessionLocationText(session), dailyDemand)
        end
    elseif consumed > 0.001 then
        session.waterExhaustedMessageShown = false
    end
    return consumed, requested, factor
end


-- Straw is optional outdoor bedding, not nutrition. Mirror GIANTS/RLRM input
-- authority: prefer the live animal's native straw input (litres/hour), then
-- fall back to the subtype input.straw age curve (litres/day). No generic
-- species rate is invented when the native animal definition has no straw input.
function DerwenFieldPastures:getSessionDailyStrawDemand(session)
    if session == nil then return 0, "none" end
    local total = 0
    local nativeAnimals = 0
    local curveAnimals = 0

    for _, animal in ipairs(session.storedClusters or {}) do
        local count = 1
        if animal.getNumAnimals ~= nil then
            local okCount, value = pcall(animal.getNumAnimals, animal)
            if okCount and tonumber(value) ~= nil then count = math.max(0, tonumber(value)) end
        elseif tonumber(animal.numAnimals) ~= nil then
            count = math.max(0, tonumber(animal.numAnimals))
        end
        count = math.max(1, count)

        local usedNative = false
        if animal.getInput ~= nil then
            local okStraw, strawPerHour = pcall(animal.getInput, animal, "straw")
            if okStraw and tonumber(strawPerHour) ~= nil and tonumber(strawPerHour) >= 0 then
                total = total + math.max(0, tonumber(strawPerHour)) * 24 * count
                nativeAnimals = nativeAnimals + count
                usedNative = true
            end
        end

        if not usedNative then
            local subType = nil
            if animal.getSubType ~= nil then
                local okSubType, value = pcall(animal.getSubType, animal)
                if okSubType then subType = value end
            elseif type(animal.subType) == "table" then
                subType = animal.subType
            end
            if subType == nil and g_currentMission ~= nil and g_currentMission.animalSystem ~= nil then
                local subTypeIndex = tonumber(animal.subTypeIndex)
                if subTypeIndex ~= nil and g_currentMission.animalSystem.getSubTypeByIndex ~= nil then
                    local okSubType, value = pcall(g_currentMission.animalSystem.getSubTypeByIndex, g_currentMission.animalSystem, subTypeIndex)
                    if okSubType then subType = value end
                end
            end

            local strawCurve = subType ~= nil and subType.input ~= nil and subType.input.straw or nil
            if strawCurve ~= nil and strawCurve.get ~= nil then
                local age = tonumber(animal.age) or 0
                if animal.getAge ~= nil then
                    local okAge, value = pcall(animal.getAge, animal)
                    if okAge and tonumber(value) ~= nil then age = tonumber(value) end
                end
                local okCurve, daily = pcall(strawCurve.get, strawCurve, age)
                if okCurve and tonumber(daily) ~= nil then
                    total = total + math.max(0, tonumber(daily)) * count
                    curveAnimals = curveAnimals + count
                end
            end
        end
    end

    if total <= 0 then return 0, "no native straw demand" end
    if nativeAnimals > 0 and curveAnimals > 0 then
        return total, string.format("mixed live/subtype straw demand (%d/%d animals)", nativeAnimals, curveAnimals)
    elseif nativeAnimals > 0 then
        return total, string.format("native animal straw demand (%d animals)", nativeAnimals)
    end
    return total, string.format("basegame subtype straw demand (%d animals)", curveAnimals)
end

-- Free physical STRAW bales inside an active pasture are a reserve bedding
-- source. The bale remains the authoritative object until demand actually uses
-- it; Freeform Pastures does not duplicate the bale litres into persistence.
function DerwenFieldPastures:getEligibleStrawBales(session)
    local result = {}
    local totalLitres = 0
    if session == nil or g_currentMission == nil then
        return result, totalLitres
    end

    local strawFillType = self:getStrawFillTypeIndex()
    if strawFillType == nil then
        return result, totalLitres
    end

    local seen = {}
    local candidates = {}
    local function collect(container)
        if type(container) ~= "table" then return end
        for _, object in pairs(container) do
            if type(object) == "table" and not seen[object] then
                seen[object] = true
                candidates[#candidates + 1] = object
            end
        end
    end
    collect(g_currentMission.nodeToObject)
    collect(g_currentMission.rootNodeToObject)

    local sessionFarmId = tonumber(session.farmId) or 0
    for _, bale in ipairs(candidates) do
        local isBale = false
        if Bale ~= nil and bale.isa ~= nil then
            local ok, value = pcall(bale.isa, bale, Bale)
            isBale = ok and value == true
        elseif bale.getFillLevel ~= nil and bale.setFillLevel ~= nil and bale.getFillType ~= nil and bale.nodeId ~= nil then
            isBale = true
        end

        if isBale and bale.isDeleted ~= true and bale.isDeleting ~= true and bale.nodeId ~= nil and bale.nodeId ~= 0 and entityExists(bale.nodeId) then
            local fillType = nil
            local fillLevel = 0
            local okType, valueType = pcall(bale.getFillType, bale)
            if okType then fillType = valueType end
            local okLevel, valueLevel = pcall(bale.getFillLevel, bale)
            if okLevel then fillLevel = math.max(0, tonumber(valueLevel) or 0) end

            local freeBale = true
            if bale.getCanBeSold ~= nil then
                local okSell, canBeSold = pcall(bale.getCanBeSold, bale)
                if okSell and canBeSold == false then freeBale = false end
            end
            if freeBale and bale.getAllowPickup ~= nil then
                local okPickup, allowPickup = pcall(bale.getAllowPickup, bale)
                if okPickup and allowPickup == false then freeBale = false end
            elseif freeBale and bale.allowPickup == false then
                freeBale = false
            end
            if freeBale and bale.dynamicMountType ~= nil and MountableObject ~= nil and MountableObject.MOUNT_TYPE_NONE ~= nil then
                freeBale = bale.dynamicMountType == MountableObject.MOUNT_TYPE_NONE
            end

            local farmAllowed = true
            if bale.getOwnerFarmId ~= nil then
                local okFarm, baleFarmId = pcall(bale.getOwnerFarmId, bale)
                baleFarmId = okFarm and tonumber(baleFarmId) or nil
                if baleFarmId ~= nil and baleFarmId > 0 and sessionFarmId > 0 and baleFarmId ~= sessionFarmId then
                    farmAllowed = false
                end
            end

            if fillType == strawFillType and fillLevel > 0.01 and freeBale and farmAllowed then
                local x, _, z = getWorldTranslation(bale.nodeId)
                if getIsPointInSession(session, x, z) then
                    local objectId = nil
                    if NetworkUtil ~= nil and NetworkUtil.getObjectId ~= nil then
                        local okId, valueId = pcall(NetworkUtil.getObjectId, bale)
                        if okId then objectId = tonumber(valueId) end
                    end
                    result[#result + 1] = {bale=bale, litres=fillLevel, objectId=objectId or math.huge}
                    totalLitres = totalLitres + fillLevel
                end
            end
        end
    end

    table.sort(result, function(a, b)
        if a.objectId ~= b.objectId then return a.objectId < b.objectId end
        return tostring(a.bale) < tostring(b.bale)
    end)
    return result, totalLitres
end

function DerwenFieldPastures:refreshSessionStrawBaleReserve(session)
    if session == nil then return 0, 0 end
    if g_server == nil then
        return math.max(0, tonumber(session.strawBaleReserveLitres) or 0), math.max(0, math.floor(tonumber(session.strawBaleCount) or 0))
    end
    local bales, total = self:getEligibleStrawBales(session)
    session.strawBaleReserveLitres = total
    session.strawBaleCount = #bales
    return total, #bales, bales
end

function DerwenFieldPastures:consumeSessionStrawBales(session, requestedLitres, knownBales)
    if session == nil or g_server == nil then return 0 end
    local remaining = math.max(0, tonumber(requestedLitres) or 0)
    if remaining <= 0.001 then return 0 end

    local bales = knownBales
    if type(bales) ~= "table" then
        bales = select(1, self:getEligibleStrawBales(session))
    end

    local consumed = 0
    for _, entry in ipairs(bales or {}) do
        if remaining <= 0.001 then break end
        local bale = entry.bale
        if bale ~= nil and bale.isDeleted ~= true and bale.isDeleting ~= true and bale.nodeId ~= nil and bale.nodeId ~= 0 and entityExists(bale.nodeId) then
            local okLevel, currentLevel = pcall(bale.getFillLevel, bale)
            currentLevel = okLevel and math.max(0, tonumber(currentLevel) or 0) or 0
            if currentLevel > 0.001 then
                local take = math.min(currentLevel, remaining)
                local newLevel = math.max(0, currentLevel - take)
                local okSet, err = pcall(bale.setFillLevel, bale, newLevel)
                if okSet then
                    consumed = consumed + take
                    remaining = remaining - take
                    if newLevel < 0.01 and bale.delete ~= nil then
                        pcall(bale.delete, bale)
                    end
                else
                    logWarning("Could not reduce STRAW bale fill level in %s: %s", getSessionLocationText(session), tostring(err))
                end
            end
        end
    end

    self:refreshSessionStrawBaleReserve(session)
    return consumed
end

function DerwenFieldPastures:getBeddingEnvironmentSnapshot(session)
    local weather = self:getWeatherDemandSnapshot(session)
    local weatherWetness = math.max(0, math.min(1, tonumber(weather.surfaceWetness01) or 0))
    local welfareWetness = tonumber(session ~= nil and session.spwWetness or nil)
    if welfareWetness == nil or welfareWetness < 0 then welfareWetness = 0 end
    welfareWetness = math.max(0, math.min(1, welfareWetness))
    local wetness = math.max(weatherWetness, welfareWetness)

    local condition = tonumber(session ~= nil and session.spwCondition or nil)
    if condition == nil or condition < 0 then condition = 1 end
    condition = math.max(0, math.min(1, condition))

    local shelter = 0
    if session ~= nil then
        local vegetationShelter = tonumber(session.shelterScore)
        if vegetationShelter == nil and type(session.vegetationProfile) == "table" then
            vegetationShelter = tonumber(session.vegetationProfile.shelterScore)
        end
        if vegetationShelter ~= nil then shelter = math.max(shelter, math.max(0, math.min(1, vegetationShelter))) end
        local welfareShelter = tonumber(session.spwShelter)
        if welfareShelter ~= nil and welfareShelter >= 0 then
            shelter = math.max(shelter, math.max(0, math.min(1, welfareShelter)))
        end
    end

    local wetWear = 1 + wetness * (tonumber(self.BEDDING_WETNESS_WEAR_MAX) or 1.50)
    local conditionWear = 1 + (1 - condition) * (tonumber(self.BEDDING_POOR_CONDITION_WEAR_MAX) or 0.75)
    local shelterWear = 1 - shelter * (tonumber(self.BEDDING_SHELTER_WEAR_REDUCTION_MAX) or 0.25)
    local wearMultiplier = math.max(0.75, math.min(tonumber(self.BEDDING_MAX_WEAR_MULTIPLIER) or 3.00, wetWear * conditionWear * shelterWear))

    return {
        wetness = wetness,
        condition = condition,
        shelter = shelter,
        wearMultiplier = wearMultiplier,
        wetnessSource = tostring(session ~= nil and session.spwWetnessSource or weather.precipitationSource or "weather")
    }
end

function DerwenFieldPastures:updateBeddingDerivedState(session, effectiveDailyDemand, environment)
    if session == nil then return end
    environment = environment or self:getBeddingEnvironmentSnapshot(session)
    local applied = math.max(0, tonumber(session.strawLitres) or 0)
    local reserve = math.max(0, tonumber(session.strawBaleReserveLitres) or 0)
    local usable = applied + reserve
    local dailyWear = math.max(0, tonumber(effectiveDailyDemand) or 0)
    local daysCover = dailyWear > 0.01 and usable / dailyWear or (usable > 0.01 and 999 or 0)
    local coverage = 0
    if usable > 0.01 then
        coverage = dailyWear > 0.01 and math.max(0, math.min(1, daysCover / (tonumber(self.BEDDING_FULL_BENEFIT_DAYS) or 2.00))) or 1
    end

    local state = "None"
    if usable > 0.01 then
        if dailyWear <= 0.01 or daysCover >= 1.50 then
            state = "Good"
        elseif daysCover >= 0.75 then
            state = "Fair"
        else
            state = "Low"
        end
    end

    session.beddingUsableLitres = usable
    session.beddingState = state
    session.beddingDaysCover = daysCover
    session.beddingCoverage = coverage
    session.beddingWetness = environment.wetness
    session.beddingCondition = environment.condition
    session.beddingShelterScore = environment.shelter
    session.beddingWearMultiplier = environment.wearMultiplier
    -- These are environmental-management signals only. Pasture Welfare remains
    -- authoritative for whether/how they alter poaching and welfare outcomes.
    session.beddingPoachingMitigation = coverage * environment.wetness * (tonumber(self.BEDDING_POACHING_MITIGATION_MAX) or 0.15)
    session.beddingShelterBonus = coverage * environment.shelter * (tonumber(self.BEDDING_SHELTER_BONUS_MAX) or 0.15)
end

function DerwenFieldPastures:processStrawConsumption(session, hours)
    if session == nil then return 0, 0, 1 end
    local dayIndex = getFieldPasturesDayIndex()
    if session.dailyStrawDayIndex ~= dayIndex then
        session.dailyStrawDayIndex = dayIndex
        session.dailyStrawUsedLitres = 0
    end

    local baleReserve, baleCount, eligibleBales = self:refreshSessionStrawBaleReserve(session)
    local baseDailyDemand, demandSource = self:getSessionDailyStrawDemand(session)
    local beddingEnvironment = self:getBeddingEnvironmentSnapshot(session)
    local dailyDemand = baseDailyDemand * beddingEnvironment.wearMultiplier
    session.dailyStrawBaseDemandLitres = baseDailyDemand
    session.dailyStrawDemandLitres = dailyDemand
    session.dailyStrawDemandSource = string.format("usable bedding wear: %s; environment x%.2f", tostring(demandSource), beddingEnvironment.wearMultiplier)
    self:updateBeddingDerivedState(session, dailyDemand, beddingEnvironment)
    if dailyDemand <= 0 then
        session.lastStrawSupplyFactor = 1
        return 0, 0, 1
    end

    local dailyRemaining = math.max(0, dailyDemand - (tonumber(session.dailyStrawUsedLitres) or 0))
    local requested = math.min(dailyDemand * (math.max(0, tonumber(hours) or 0) / 24), dailyRemaining)
    local stored = math.max(0, tonumber(session.strawLitres) or 0)
    local looseConsumed = math.min(stored, requested)
    session.strawLitres = math.max(0, stored - looseConsumed)

    local baleRequested = math.max(0, requested - looseConsumed)
    local baleConsumed = 0
    if baleRequested > 0.001 and baleReserve > 0.001 and baleCount > 0 then
        baleConsumed = self:consumeSessionStrawBales(session, baleRequested, eligibleBales)
    end

    local consumed = looseConsumed + baleConsumed
    session.dailyStrawUsedLitres = (tonumber(session.dailyStrawUsedLitres) or 0) + consumed
    session.totalStrawUsedLitres = (tonumber(session.totalStrawUsedLitres) or 0) + consumed
    session.totalStrawBaleUsedLitres = (tonumber(session.totalStrawBaleUsedLitres) or 0) + baleConsumed
    local factor = requested > 0 and math.clamp(consumed / requested, 0, 1) or 1
    session.lastStrawSupplyFactor = factor
    self:refreshSessionStrawBaleReserve(session)
    self:updateBeddingDerivedState(session, dailyDemand, beddingEnvironment)
    return consumed, requested, factor
end

function DerwenFieldPastures:migrateForageYieldModel(session)
    if session == nil then return false end
    local currentVersion = tonumber(session.forageYieldModelVersion) or 1
    local targetVersion = tonumber(self.FORAGE_YIELD_MODEL_VERSION) or 2
    if currentVersion >= targetVersion then return false end

    local rule = getGrazingRuleForFruit(session.fruitName or (session.isPaddock and "MEADOW" or ""))
    local newRate = tonumber(rule ~= nil and rule.feedLitresPerHa) or tonumber(self.BASE_FEED_L_PER_HA) or 120000
    local forageAreaHa = math.max(0, (tonumber(session.forageAreaSqm) or ((tonumber(session.areaHa) or 0) * 10000)) / 10000)
    local multiplier = math.max(0, tonumber(session.feedMultiplier) or 1)
    local newBaseGrass = forageAreaHa * newRate * multiplier

    session.feedLitresPerHa = newRate
    session.baseGrassFeedLitres = newBaseGrass
    session.forageYieldModelVersion = targetVersion
    session.seasonalAvailabilityInitialised = false
    self:applySeasonalAvailability(session, true)
    self:ensureSessionFoodPools(session)
    logInfo("Migrated %s to forage yield model v%d: %.0f L/ha, grass capacity %.0f L.", getSessionLocationText(session), targetVersion, newRate, session.grassFeedLitres or 0)
    return true
end

function DerwenFieldPastures:updateGrazingCapacityMetrics(session)
    if session == nil then return end

    local areaHa = math.max(0.01, tonumber(session.areaHa) or ((tonumber(session.forageAreaSqm) or 0) / 10000) or 0.01)
    local baseCapacity = math.max(1, math.floor(areaHa * 40 + 0.5))
    local equivalents = 0
    local alpaca = self:isAlpacaSession(session)
    if alpaca then
        local system = g_currentMission ~= nil and g_currentMission.animalSystem or nil
        local animalType = system ~= nil and system:getTypeByIndex(self:getAlpacaTypeIndex()) or nil
        local area = type(animalType) == "table" and tonumber(animalType.sqmPerAnimal) or nil
        if area == nil or area <= 0 then return end -- unsupported; never sheep capacity fallback
        baseCapacity = math.max(1, math.floor(areaHa * 10000 / area))
    end
    for _, cluster in ipairs(session.storedClusters or {}) do
        equivalents = equivalents + (alpaca and getClusterAnimalCount(cluster) or self:getClusterAnimalEquivalent(cluster))
    end
    if equivalents <= 0 then equivalents = math.max(0, tonumber(session.sheepCount) or 0) end

    -- Freeform owns the physical grazing facts. Sheep Pasture Welfare owns the
    -- condition, wetness, poaching, safe-capacity and final pressure calculations.
    -- A fixed residual reserve is retained here so the provider can report a neutral
    -- sustainable forage quantity without reproducing welfare formulas.
    local utilisation = 0.70
    local forageCapacity = math.max(0, tonumber(alpaca and session.grassFeedLitres or session.totalFeedLitres) or tonumber(session.baseTotalFeedLitres) or 0)
    local consumed = math.max(0, tonumber(session.totalConsumedLitres) or 0)
    local sustainableBudget = forageCapacity * utilisation
    local sustainableRemaining = math.max(0, sustainableBudget - consumed)
    local dailyDemand, demandSource = self:getSessionDailyFoodDemand(session)
    session.dailyFoodDemandLitres = dailyDemand
    session.dailyFoodDemandSource = demandSource
    local remainingDays = dailyDemand > 0 and sustainableRemaining / dailyDemand or 0

    session.baseOutdoorCapacity = baseCapacity
    session.standardSheepEquivalents = equivalents -- standalone fallback; SPW recalculates from native animals when installed
    session.sustainableForageUtilisation = utilisation
    session.sustainableForageBudgetLitres = sustainableBudget
    session.sustainableForageRemainingLitres = sustainableRemaining
    session.sustainableGrazingDaysRemaining = remainingDays

    -- Standalone fallback only. An SPW snapshot replaces these values after sync.
    local stockingLoad = equivalents / math.max(1, baseCapacity)
    local foragePressure = 0
    if equivalents > 0 then
        if remainingDays >= 21 then
            foragePressure = 0
        elseif remainingDays >= 14 then
            foragePressure = ((21 - remainingDays) / 7) * 0.15
        elseif remainingDays >= 7 then
            foragePressure = 0.15 + ((14 - remainingDays) / 7) * 0.25
        elseif remainingDays >= 3 then
            foragePressure = 0.40 + ((7 - remainingDays) / 4) * 0.35
        elseif remainingDays >= 1 then
            foragePressure = 0.75 + ((3 - remainingDays) / 2) * 0.35
        else
            foragePressure = 1.10 + (1 - math.max(0, remainingDays)) * 0.50
        end
    end
    session.recommendedMaxAnimals = baseCapacity
    session.physicalStockingRatio = stockingLoad
    session.groundPressure = stockingLoad * (alpaca and 0.75 or 1) -- explicit padded-foot gameplay calibration
    session.foragePressure = math.max(0, math.min(1.6, foragePressure))
    session.grazingPressure = math.max(session.groundPressure, session.foragePressure)
end

function DerwenFieldPastures:getPastureWelfareManager()
    if SheepPastureWelfare ~= nil then
        return SheepPastureWelfare
    end
    if g_currentMission ~= nil and g_currentMission.SheepPastureWelfare ~= nil then
        return g_currentMission.SheepPastureWelfare
    end
    return nil
end

function DerwenFieldPastures:applyPastureWelfareSnapshot(session, snapshot)
    if session == nil or type(snapshot) ~= "table" then
        return false
    end
    session.spwProfileId = tostring(snapshot.profileId or session.spwProfileId or "")
    session.spwCondition = tonumber(snapshot.condition) or session.spwCondition
    session.spwRawWetness = tonumber(snapshot.rawWetness) or session.spwRawWetness
    session.spwNormalisedWetness = tonumber(snapshot.normalisedWetness) or session.spwNormalisedWetness
    session.spwWetness = tonumber(snapshot.effectiveWetness) or tonumber(snapshot.wetness) or session.spwWetness
    session.spwWetnessSource = tostring(snapshot.wetnessSource or session.spwWetnessSource or "unknown")
    session.spwDrainage = tonumber(snapshot.drainage) or session.spwDrainage or 0
    session.spwPoaching = tonumber(snapshot.poaching) or session.spwPoaching
    session.spwWelfare = tonumber(snapshot.welfare) or session.spwWelfare
    session.spwShelter = snapshot.hasShelterData == true and (tonumber(snapshot.shelter) or 0) or -1
    session.spwCapacityFactor = tonumber(snapshot.capacityFactor) or session.spwCapacityFactor or 1
    session.spwGroundSuitabilityFactor = tonumber(snapshot.groundSuitabilityFactor) or session.spwGroundSuitabilityFactor or 1
    session.standardSheepEquivalents = tonumber(snapshot.standardSheepEquivalents) or session.standardSheepEquivalents
    if type(snapshot.standardSheepEquivalentBreakdown) == "table" then
        session.spwAnimalEquivalentBreakdown = snapshot.standardSheepEquivalentBreakdown
    end
    session.baseOutdoorCapacity = tonumber(snapshot.baseCapacity) or session.baseOutdoorCapacity
    session.recommendedMaxAnimals = tonumber(snapshot.safeCapacity) or tonumber(snapshot.recommendedMaxAnimals) or session.recommendedMaxAnimals
    session.physicalStockingRatio = tonumber(snapshot.stockingLoad) or tonumber(snapshot.stockingPressure) or session.physicalStockingRatio
    session.groundPressure = tonumber(snapshot.groundPressure) or session.groundPressure
    session.foragePressure = tonumber(snapshot.foragePressure) or session.foragePressure
    session.grazingPressure = tonumber(snapshot.overallPressure) or tonumber(snapshot.stockingPressure) or session.grazingPressure
    return true
end

function DerwenFieldPastures:getPastureWelfareSourceReference(session)
    if session == nil then return nil end
    local isPaddock = session.isPaddock == true
        or session.locationType == "paddock"
        or (tonumber(session.fieldId) or 0) < 0
    local sourceId = isPaddock
        and math.abs(tonumber(session.paddockId) or tonumber(session.fieldId) or 0)
        or (tonumber(session.fieldId) or 0)
    return {
        sourceType = "FREEFORM_PASTURE",
        sourceId = sourceId,
        farmId = math.max(0, math.floor(tonumber(session.farmId) or 0)),
        locationType = isPaddock and "paddock" or "field"
    }
end

function DerwenFieldPastures:buildPastureWelfareFacts(session)
    if session == nil then return nil end
    local vegetationProfile = nil
    if type(session.vegetationProfile) == "table" then
        vegetationProfile = {shelterScore = tonumber(session.vegetationProfile.shelterScore)}
    end
    return {
        farmId = session.farmId,
        animalTypeIndex = session.animalTypeIndex,
        fieldId = session.fieldId,
        paddockId = session.paddockId,
        isPaddock = session.isPaddock,
        locationType = session.locationType,
        areaHa = session.areaHa,
        forageAreaSqm = session.forageAreaSqm,
        originX = session.originX,
        originY = session.originY,
        originZ = session.originZ,
        sheepCount = session.sheepCount,
        baseOutdoorCapacity = session.baseOutdoorCapacity,
        storedClusters = session.storedClusters,
        dailyFoodDemandLitres = session.dailyFoodDemandLitres,
        dailyFoodDemandSource = session.dailyFoodDemandSource,
        sustainableForageRemainingLitres = session.sustainableForageRemainingLitres,
        sustainableForageBudgetLitres = session.sustainableForageBudgetLitres,
        remainingFeedLitres = session.remainingFeedLitres,
        totalFeedLitres = session.totalFeedLitres,
        baseTotalFeedLitres = session.baseTotalFeedLitres,
        physicalForageRemainingLitres = session.physicalForageRemainingLitres,
        physicalForageCapacityLitres = session.physicalForageCapacityLitres,
        gateSecure = session.gateSecure,
        grazingPausedByGate = session.grazingPausedByGate,
        polygon = copyPaddockPolygon(session.polygon),
        vegetationProfile = vegetationProfile,
        hasVegetationSurvey = session.hasVegetationSurvey,
        shelterScore = session.shelterScore,
        beddingUsableLitres = math.max(0, tonumber(session.beddingUsableLitres) or ((tonumber(session.strawLitres) or 0) + (tonumber(session.strawBaleReserveLitres) or 0))),
        beddingState = session.beddingState,
        beddingWearMultiplier = session.beddingWearMultiplier,
        beddingWetness = session.beddingWetness,
        beddingShelterScore = session.beddingShelterScore,
        beddingPoachingMitigation = session.beddingPoachingMitigation,
        beddingShelterBonus = session.beddingShelterBonus,
        bedding = {
            usableLitres = math.max(0, tonumber(session.beddingUsableLitres) or ((tonumber(session.strawLitres) or 0) + (tonumber(session.strawBaleReserveLitres) or 0))),
            state = session.beddingState,
            wearMultiplier = session.beddingWearMultiplier,
            wetness = session.beddingWetness,
            shelterScore = session.beddingShelterScore,
            poachingMitigation = session.beddingPoachingMitigation,
            shelterBonus = session.beddingShelterBonus,
            optional = true
        }
    }
end

function DerwenFieldPastures:syncPastureWelfareThroughIntegration(session)
    if g_derwenFarming == nil
        or type(g_derwenFarming.resolveProvider) ~= "function"
        or type(g_derwenFarming.callProvider) ~= "function" then
        return false, nil, nil, "shared API unavailable", false
    end
    local source = self:getPastureWelfareSourceReference(session)
    local context = {
        source = source,
        sourceType = source ~= nil and source.sourceType or nil,
        sourceId = source ~= nil and source.sourceId or nil,
        farmId = source ~= nil and source.farmId or nil,
        providerId = "FreeformPastures",
        facts = self:buildPastureWelfareFacts(session)
    }
    local entry = g_derwenFarming:resolveProvider("pasture.condition", context, 2)
    if entry == nil then
        return false, nil, nil, "no pasture.condition contract v2 provider", false
    end
    local ok, snapshot, providerId, errorText = g_derwenFarming:callProvider(
        "pasture.condition",
        entry.providerId,
        "syncPastureState",
        nil,
        context
    )
    if ok and type(snapshot) == "table" then
        return true, snapshot, providerId, nil, true
    end
    return false, nil, providerId, errorText or "provider returned no snapshot", true
end

function DerwenFieldPastures:syncPastureWelfareSession(session, applyCapacity)
    if session == nil then
        return nil
    end
    if self:isMixedSpeciesSession(session) then
        return nil
    end
    if self:isCowSession(session) then
        return nil
    end
    self:updateGrazingCapacityMetrics(session)
    if g_server == nil then
        return nil
    end

    session.baseTotalFeedLitres = math.max(0, tonumber(session.baseTotalFeedLitres) or tonumber(session.totalFeedLitres) or 0)
    self:ensureSessionFoodPools(session)
    session.physicalForageRemainingLitres = math.max(0,
        (tonumber(session.remainingGrassFeedLitres) or 0)
        + (tonumber(session.remainingBrowseFeedLitres) or 0))
    session.physicalForageCapacityLitres = math.max(session.physicalForageRemainingLitres,
        (tonumber(session.grassFeedLitres) or 0)
        + (tonumber(session.browseFeedLitres) or 0))

    local sharedOk, snapshot, providerId, sharedError, sharedAttempted = self:syncPastureWelfareThroughIntegration(session)
    if sharedOk then
        session.spwIntegrationSource = "shared:" .. tostring(providerId or "pasture.condition")
    else
        if sharedAttempted and session.spwSharedFallbackWarningShown ~= true then
            session.spwSharedFallbackWarningShown = true
            logWarning("Shared pasture condition contract failed in %s; using direct Sheep Pasture Welfare fallback: %s", getSessionLocationText(session), tostring(sharedError))
        end
        local manager = self:getPastureWelfareManager()
        if manager == nil or type(manager.registerOrUpdateGrazingSession) ~= "function" then
            return nil
        end
        local ok
        ok, snapshot = pcall(manager.registerOrUpdateGrazingSession, manager, "FreeformPastures", session)
        if not ok then
            if session.spwIntegrationWarningShown ~= true then
                session.spwIntegrationWarningShown = true
                logWarning("Sheep Pasture Welfare session update failed in %s: %s", getSessionLocationText(session), tostring(snapshot))
            end
            return nil
        end
        session.spwIntegrationSource = "direct:SheepPastureWelfare"
    end

    self:applyPastureWelfareSnapshot(session, snapshot)

    if applyCapacity == true and not self:isAlpacaSession(session) and session.spwCapacityApplied ~= true and type(snapshot) == "table" then
        self:ensureSessionFoodPools(session)
        local factor = math.max(0.10, math.min(1, tonumber(snapshot.capacityFactor) or 1))
        local allowedGrass = math.max(0, (tonumber(session.baseGrassFeedLitres) or 0) * factor)
        local allowedBrowse = math.max(0, (tonumber(session.baseBrowseFeedLitres) or 0) * factor)
        local consumedGrass = math.max(0, tonumber(session.totalConsumedGrassLitres) or 0)
        local consumedBrowse = math.max(0, tonumber(session.totalConsumedBrowseLitres) or 0)
        session.grassFeedLitres = allowedGrass
        session.browseFeedLitres = allowedBrowse
        session.remainingGrassFeedLitres = math.min(math.max(0, tonumber(session.remainingGrassFeedLitres) or 0), math.max(0, allowedGrass - consumedGrass))
        session.remainingBrowseFeedLitres = math.min(math.max(0, tonumber(session.remainingBrowseFeedLitres) or 0), math.max(0, allowedBrowse - consumedBrowse))
        session.spwCapacityApplied = true
        self:ensureSessionFoodPools(session)
        local routeText = string.sub(tostring(session.spwIntegrationSource or ""), 1, 7) == "shared:" and "shared contract" or "direct fallback"
        logInfo("Sheep Pasture Welfare forage capacity applied via %s: %s condition=%.0f%% factor=%.0f%% grass=%.0f/%.0fL browse=%.0f/%.0fL total=%.0f/%.0fL",
            routeText, getSessionLocationText(session), (tonumber(session.spwCondition) or 0) * 100, factor * 100, session.remainingGrassFeedLitres or 0,
            allowedGrass, session.remainingBrowseFeedLitres or 0, allowedBrowse, session.remainingFeedLitres or 0, session.totalFeedLitres or 0)
    end

    return snapshot
end

function DerwenFieldPastures:adjustPastureWelfareFoodFactor(session, originalFoodFactor)
    local manager = self:getPastureWelfareManager()
    if g_server == nil or manager == nil or type(manager.getAdjustedGrazingFoodFactor) ~= "function" then
        return originalFoodFactor
    end
    local ok, adjusted = pcall(manager.getAdjustedGrazingFoodFactor, manager, "FreeformPastures", session, originalFoodFactor)
    if ok and tonumber(adjusted) ~= nil then
        return math.max(0, math.min(1, tonumber(adjusted)))
    end
    if not ok and session ~= nil and session.spwHealthWarningShown ~= true then
        session.spwHealthWarningShown = true
        logWarning("Sheep Pasture Welfare health factor failed in %s: %s", getSessionLocationText(session), tostring(adjusted))
    end
    return originalFoodFactor
end

function DerwenFieldPastures:endPastureWelfareSession(session)
    local manager = self:getPastureWelfareManager()
    if g_server ~= nil and session ~= nil and manager ~= nil and type(manager.endGrazingSession) == "function" then
        pcall(manager.endGrazingSession, manager, "FreeformPastures", session)
    end
end

local function getScannedPaddockAtPosition(manager, x, z)
    local scan = manager.lastPaddockScan
    if scan == nil or scan.polygon == nil or #scan.polygon < 3 then
        return nil
    end
    if not pointInSessionPolygon(x, z, scan.polygon) then
        return nil
    end
    return scan
end

local function allocatePaddockSessionKey(manager, polygon)
    local cx, cz = getPaddockPolygonCentroid(polygon)
    cx = cx or 0
    cz = cz or 0
    local hash = math.floor(math.abs((math.floor(cx * 10) * 131) + (math.floor(cz * 10) * 197))) % 900000
    local key = -(100000 + hash)
    while manager.sessions[key] ~= nil do
        key = key - 1
    end
    return key
end

function DerwenFieldPastures:createPaddockSession(scan, x, z, sheepCount, farmIdOverride)
    if scan == nil or scan.polygon == nil or #scan.polygon < 3 or scan.forage == nil then
        return false, "No valid scanned paddock is available. Run drFPScanPaddock while inside the enclosure."
    end
    if not pointInSessionPolygon(x, z, scan.polygon) then
        return false, "The livestock trailer is not inside the scanned paddock."
    end

    local forageRatio = tonumber(scan.forage.forageRatio) or 0
    local ownedRatio = tonumber(scan.forage.ownedRatio) or 0
    if ownedRatio < (self.PADDOCK_MIN_OWNED_RATIO or 0.95) then
        return false, string.format("Only %.1f%% of the paddock samples are owned or tenanted by the current farm; at least %.0f%% is required.",
            ownedRatio * 100, (self.PADDOCK_MIN_OWNED_RATIO or 0.95) * 100)
    end

    local existing = findPaddockSessionAtPosition(self, x, z)
    if existing ~= nil then
        return false, string.format("%s already has an active grazing session.", getSessionLocationText(existing))
    end

    local polygon = copyPaddockPolygon(scan.polygon)
    local key = allocatePaddockSessionKey(self, polygon)
    local paddockId = math.abs(key)
    local relevantGates = getRelevantPaddockGateDiagnostics(scan)
    local requiresVerifiedGate = scan.syntheticClosure == true

    local areaSqm = math.max(1, tonumber(scan.areaSqm) or 1)
    local forageAreaSqm = math.max(0, tonumber(scan.forage.forageAreaSqm) or (areaSqm * forageRatio))
    local areaHa = areaSqm / 10000
    local forageAreaHa = forageAreaSqm / 10000
    local feedPerHa = tonumber(scan.forage.feedLitresPerHa) or tonumber(self.ALLOWED_CROPS.MEADOW.feedLitresPerHa) or self.BASE_FEED_L_PER_HA
    local grassFeed = forageAreaHa > 0 and math.max(0, forageAreaHa * feedPerHa) or 0
    local vegetationProfile = DerwenFieldPastures.Vegetation.copyProfile(scan.vegetationProfile)
    if vegetationProfile ~= nil then
        DerwenFieldPastures.Vegetation.calculateBrowseCapacity(vegetationProfile, areaSqm)
    end
    local browseFeed = vegetationProfile ~= nil and math.max(0, tonumber(vegetationProfile.totalBrowseCapacityLitres) or 0) or 0
    local totalFeed = grassFeed + browseFeed
    sheepCount = math.max(1, math.floor(tonumber(sheepCount) or self.DEFAULT_SHEEP_COUNT))

    local minX, maxX, minZ, maxZ = fpPaddockGetBounds(polygon)
    local searchRadius = math.max(8, math.sqrt((maxX - minX) * (maxX - minX) + (maxZ - minZ) * (maxZ - minZ)) * 0.5)
    local _, fruitNameAtOrigin, growthState = getFruitInfoAtWorldPosition(x, z)
    local currentFarmId = tonumber(farmIdOverride) or select(3, isOwnedByCurrentFarm(x, z))

    local session = {
        fieldId = key,
        paddockId = paddockId,
        locationType = "paddock",
        isPaddock = true,
        farmId = currentFarmId,
        sheepCount = sheepCount,
        areaHa = areaHa,
        totalAreaSqm = areaSqm,
        forageAreaSqm = forageAreaSqm,
        forageRatio = forageRatio,
        ownedRatio = ownedRatio,
        originX = x,
        originY = getTerrainYAtWorldPosition(x, z, 0),
        originZ = z,
        searchRadius = searchRadius,
        fruitTypeIndex = 0,
        fruitName = "MEADOW",
        sourceFruitName = fruitNameAtOrigin,
        growthState = growthState,
        grazingMode = "paddock",
        feedLitresPerHa = feedPerHa,
        feedMultiplier = 1,
        forageYieldModelVersion = DerwenFieldPastures.FORAGE_YIELD_MODEL_VERSION,
        stockingDensity = sheepCount / math.max(0.01, areaHa),
        baseGrassFeedLitres = grassFeed,
        grassFeedLitres = grassFeed,
        remainingGrassFeedLitres = grassFeed,
        baseBrowseFeedLitres = browseFeed,
        browseFeedLitres = browseFeed,
        remainingBrowseFeedLitres = browseFeed,
        baseTotalFeedLitres = totalFeed,
        totalFeedLitres = totalFeed,
        remainingFeedLitres = totalFeed,
        feedPercent = totalFeed > 0 and 100 or 0,
        spwCapacityApplied = false,
        spwCapacityFactor = 1,
        spwShelter = -1,
        vegetationProfile = vegetationProfile,
        shelterScore = vegetationProfile ~= nil and tonumber(vegetationProfile.shelterScore) or nil,
        hasVegetationSurvey = vegetationProfile ~= nil,
        dailyIntakeUsedLitres = 0,
        dailyIntakeDayIndex = getFieldPasturesDayIndex(),
        totalConsumedLitres = 0,
        totalConsumedGrassLitres = 0,
        totalConsumedBrowseLitres = 0,
        totalConsumedBushBrowseLitres = 0,
        bushDepletionCreditLitres = 0,
        bushPatchesDepleted = 0,
        nextBushDepletionIndex = 1,
        healthPendingHours = 0,
        healthPendingFactorHours = 0,
        healthUpdateCount = 0,
        lastGrazingGameTime = getFieldPasturesGameTime(),
        lastGrazingMissionTime = getSafeMissionTime(),
        grazeTimer = 0,
        elapsedMs = 0,
        damagePatches = 0,
        weedPatches = 0,
        grazingBenefitProgress = 0,
        fertilityApplied = false,
        fertilityAttempted = false,
        fertilityPatches = 0,
        createdAt = getSafeMissionTime(),
        polygon = polygon,
        polygonBounds = { minX = minX, maxX = maxX, minZ = minZ, maxZ = maxZ },
        gateDiagnostics = relevantGates,
        requiresVerifiedGate = requiresVerifiedGate,
        verifiedClosedGates = scan.verifiedClosedGates or 0,
        syntheticClosure = scan.syntheticClosure == true,
        gateGapDistance = scan.gateGapDistance,
        gateSecure = true,
        gateCheckTimer = 0
    }

    local secure, gateReason = validatePaddockGateSecurity(session)
    if not secure then
        return false, "The paddock gate is not securely closed: " .. tostring(gateReason)
    end

    self.sessions[key] = session
    logInfo(("Started paddock grazing: paddock=%s totalArea=%.3fha forageArea=%.3fha forageCoverage=%.1f%% ownedCoverage=%.1f%% sheep=%d "
        .. "density=%.1f/ha grass=%.1fL browse=%.1fL totalFood=%.1fL gates=%d synthetic=%s"), tostring(paddockId), areaSqm / 10000, forageAreaHa,
        forageRatio * 100, ownedRatio * 100, sheepCount, sheepCount / math.max(0.01, areaHa), grassFeed, browseFeed, totalFeed, #relevantGates, tostring(session.syntheticClosure))
    return true, session
end

function DerwenFieldPastures:rebindPaddockSessionFromScan(scan)
    if scan == nil or scan.originX == nil or scan.originZ == nil then
        return false
    end

    local session = findPaddockSessionAtPosition(self, scan.originX, scan.originZ)
    if session == nil then
        return false
    end

    session.gateDiagnostics = getRelevantPaddockGateDiagnostics(scan)
    session.requiresVerifiedGate = scan.syntheticClosure == true
    session.syntheticClosure = scan.syntheticClosure == true
    session.gateGapDistance = scan.gateGapDistance
    session.verifiedClosedGates = scan.verifiedClosedGates or 0
    session.gateSecurityNeedsRescan = false
    if scan.vegetationProfile ~= nil then
        self:applyBrowseProfileToSession(session, scan.vegetationProfile, true)
    end

    local secure, reason = validatePaddockGateSecurity(session)
    session.gateSecure = secure
    session.grazingPausedByGate = not secure
    session.gateWarningShown = not secure
    self:syncPastureWelfareSession(session, false)
    self:applySeasonalAvailability(session, session.seasonalAvailabilityInitialised ~= true)
    self:broadcastSessionStart(session)
    if secure then
        logInfo("Re-verified %s from paddock scan; live gate monitoring restored with %d relevant gate(s).", getSessionLocationText(session), #session.gateDiagnostics)
        showInfoMessage(string.format("Freeform Pastures: %s boundary and gate re-verified.", getSessionLocationText(session)))
    else
        logWarning("Re-scan matched %s but the gate is not secure: %s", getSessionLocationText(session), tostring(reason))
    end
    return secure
end

function DerwenFieldPastures:loadMap(name)
    if self.loaded then return end
    FreeformRecovery.start()
    self.loaded = true
    if g_currentMission ~= nil then
        g_currentMission.DerwenFieldPastures = self
    end
    self.DEBUG = false
    DerwenFieldPastures.DEBUG = false
    self.visualAnimationDebug = false
    DerwenFieldPastures.visualAnimationDebug = false
    self.infoHudBox = nil
    self.feedRingsBySessionKey = {}
    DerwenFieldPastures.feedRingsBySessionKey = self.feedRingsBySessionKey
    self.waterTroughsBySessionKey = {}
    DerwenFieldPastures.waterTroughsBySessionKey = self.waterTroughsBySessionKey
    DerwenFieldPastures.vegetationBushLayerCache = nil
    DerwenFieldPastures.vegetationBushModifierCache = nil
    fpPaddockClearDebug()
    seedRandomSafe()
    fpPaddockInstallRuntimeFenceHooks()

    addConsoleCommand("drFPStatus", "Show active Freeform Pastures grazing sessions", "consoleCommandStatus", self)
    addConsoleCommand("drFPAnimalStatus", "Show Freeform Pastures animal-factor, health, weight and RLRM productivity diagnostics", "consoleCommandAnimalStatus", self)
    addConsoleCommand("drFPProductionStatus", "Show read-only RLRM product output x Freeform animal-factor validation; optional: reset", "consoleCommandProductionStatus", self)
    addConsoleCommand("drFPVegetation", "Rescan and report trees, bushes, browse capacity and shelter preview in the current Freeform paddock", "consoleCommandVegetation", self)
    addConsoleCommand("drFPWhyNot", "Explain why the Freeform Pastures action is unavailable here", "consoleCommandWhyNot", self)
    addConsoleCommand("drFPDebug", "Toggle Freeform Pastures diagnostics and fence labels: drFPDebug on/off", "consoleCommandDebug", self, "enabled", false)
    addConsoleCommand("drFPClearPersistence", "Recovery: clear all saved and active Freeform Pastures sessions", "consoleCommandClearPersistence", self)
    addConsoleCommand("drFPStrawDebug", "Dump live STRAW blower/Dischargeable vehicle discovery diagnostics; optional: patch", "consoleCommandStrawDebug", self)
    addConsoleCommand("drFPScanPaddock", "Scan the fence network around the player for a closed Freeform paddock; optional: radius gateGap", "consoleCommandScanPaddock", self)

    loadFieldPasturesSettings()
    installFieldPasturesSettingsHooks()
    updateFieldPasturesSettingsMenuState()

    logInfo("Loaded Freeform Pastures v%s. Benefit=%s.", self.VERSION, getBenefitSettingText())
    if g_server ~= nil then
        -- Use the GIANTS AnimalClusterSystem directly. RLRM overwrites this
        -- system's native save/load methods, so no access to RLRM-private Lua
        -- globals or delayed compatibility loader is required.
        self.persistenceLoadPending = false
        self.persistenceLoadRetryTimer = 0
        self.persistenceLoadElapsed = 0
        self.persistenceLoadWaitingLogged = false
        self:loadPersistentSessions("native AnimalClusterSystem load")
    elseif g_client ~= nil then
        self.networkSyncPending = true
        self.networkSyncTimer = 0
    end
    loadFieldPasturesSettings()
    updateFieldPasturesSettingsMenuState()
    if FreeformRLRMLifecycle ~= nil and type(FreeformRLRMLifecycle.onManagerLoad) == "function" then
        FreeformRLRMLifecycle.onManagerLoad(self)
    end
    if FreeformRLRMUIBridge ~= nil and type(FreeformRLRMUIBridge.onManagerLoad) == "function" then
        FreeformRLRMUIBridge.onManagerLoad(self)
    end
end

function DerwenFieldPastures:deleteMap()
    FreeformRecovery.stop()
    self.fpHudCachedSession=nil; self.fpHudCachedBox=nil; self.fpHudRefreshTimer=nil
    self.fpActionRefreshTimer=nil
    if FreeformRLRMUIBridge ~= nil and type(FreeformRLRMUIBridge.onManagerDelete) == "function" then
        FreeformRLRMUIBridge.onManagerDelete(self)
    end
    if FreeformRLRMLifecycle ~= nil and type(FreeformRLRMLifecycle.onManagerDelete) == "function" then
        FreeformRLRMLifecycle.onManagerDelete(self)
    end
    DerwenFieldPastures.vegetationBushLayerCache = nil
    DerwenFieldPastures.vegetationBushModifierCache = nil
    if g_currentMission ~= nil and g_currentMission.DerwenFieldPastures == self then
        g_currentMission.DerwenFieldPastures = nil
    end
    removeConsoleCommand("drFPStatus")
    removeConsoleCommand("drFPVegetation")
    removeConsoleCommand("drFPWhyNot")
    removeConsoleCommand("drFPDebug")
    removeConsoleCommand("drFPClearPersistence")
    removeConsoleCommand("drFPStrawDebug")
    removeConsoleCommand("drFPStart")
    removeConsoleCommand("drFPStop")
    removeConsoleCommand("drFPGrazeNow")
    removeConsoleCommand("drFPTrailerScan")
    removeConsoleCommand("drFPUnloadTrailer")
    removeConsoleCommand("drFPLoadTrailer")
    removeConsoleCommand("drFPSaveSafety")
    removeConsoleCommand("drFPSaveNow")
    removeConsoleCommand("drFPVisualInfo")
    removeConsoleCommand("drFPAnimDebug")
    removeConsoleCommand("drFPScanPaddock")
    removeConsoleCommand("drFPClearPaddockDebug")
    fpPaddockClearDebug()
    if self.actionEventIds ~= nil then
        for _, eventId in ipairs(self.actionEventIds) do
            if g_inputBinding ~= nil and eventId ~= nil then
                g_inputBinding:removeActionEvent(eventId)
            end
        end
    end
    self.actionEventIds = {}
    if self.animalTypeSelectorActionEventIds ~= nil then
        for _, eventId in ipairs(self.animalTypeSelectorActionEventIds) do
            if g_inputBinding ~= nil and eventId ~= nil then
                g_inputBinding:removeActionEvent(eventId)
            end
        end
    end
    self.animalTypeSelectorActionEventIds = {}
    self.selectedLoadAnimalTypeIndex = nil
    self.selectedLoadTrailerNode = nil
    self.selectedLoadSessionKey = nil
    self.transferRequestPending = false
    self.transferRequestTimer = 0
    self.pendingTransferRequestId = nil
    self.serverTransferLocks = setmetatable({}, { __mode = "k" })
    self.networkSyncPending = false
    self.networkSyncTimer = 0
    self.requestFarmIdOverride = nil
    DerwenFieldPastures.fpInfoHudDestroyBox(self)

    for _, session in pairs(self.sessions) do
        deleteVisualSheep(session)
    end
    self.sessions = {}
    self.feedRingsBySessionKey = {}
    DerwenFieldPastures.feedRingsBySessionKey = self.feedRingsBySessionKey
    self.waterTroughsBySessionKey = {}
    DerwenFieldPastures.waterTroughsBySessionKey = self.waterTroughsBySessionKey
    if self.visualTemplateNode ~= nil and self.visualTemplateNode ~= 0 then
        delete(self.visualTemplateNode)
        self.visualTemplateNode = nil
        self.visualTemplateSource = nil
        self.visualTemplateInfo = nil
    end

    if self.visualTemplateCache ~= nil then
        for _, cached in pairs(self.visualTemplateCache) do
            if cached.node ~= nil and cached.node ~= 0 then
                delete(cached.node)
            end
        end
        self.visualTemplateCache = {}
        DerwenFieldPastures.visualTemplateCache = self.visualTemplateCache
    end
    self.runtimeFencePlaceables = setmetatable({}, { __mode = "k" })
    DerwenFieldPastures.runtimeFencePlaceables = self.runtimeFencePlaceables
    self.loaded = false
    dbg("Deleted")
end

function DerwenFieldPastures:draw()
    if self.loaded ~= true or g_client == nil then
        return
    end

    if self.sessions==nil or next(self.sessions)==nil then
        self.fpHudCachedSession=nil; self.fpHudCachedBox=nil
        return
    end
    -- Location/farm checks remain live, so walking out hides the HUD immediately.
    local session = DerwenFieldPastures.fpInfoHudFindSessionAtPlayer(self)
    if session == nil then
        self.fpHudCachedSession=nil; self.fpHudCachedBox=nil
        return
    end

    local box = DerwenFieldPastures.fpInfoHudEnsureBox(self)
    if box == nil then
        return
    end

    -- Reuse populated HUD content between UI refreshes. Never throttle the
    -- per-frame show request or simulation/animal callbacks.
    if self.fpHudCachedSession==session and self.fpHudCachedBox==box and (self.fpHudRefreshTimer or 0)<250 then
        box:showNextFrame()
        return
    end
    self.fpHudCachedSession=session; self.fpHudCachedBox=box; self.fpHudRefreshTimer=0
    box:clear()
    if isPaddockSession(session) then
        box:setTitle(DerwenFieldPastures.fpInfoHudText("fp_hud_title_paddock", "Freeform Pasture"))
    elseif string.upper(tostring(session.fruitName or "")) == "ALFALFA" then
        box:setTitle(DerwenFieldPastures.fpInfoHudText("fp_hud_title_alfalfa", "Freeform Alfalfa Pasture"))
    elseif getIsAlfalfaFruitName(session.fruitName) then
        box:setTitle(DerwenFieldPastures.fpInfoHudText("fp_hud_title_lucerne", "Freeform Lucerne Pasture"))
    else
        box:setTitle(DerwenFieldPastures.fpInfoHudText("fp_hud_title_field", "Freeform Grass Pasture"))
    end

    for _, line in ipairs(DerwenFieldPastures.fpInfoHudBuildLines(self, session)) do
        box:addLine(tostring(line.title or ""), tostring(line.text or ""), line.accentuate == true)
    end
    box:showNextFrame()
end

function DerwenFieldPastures:update(dt)
    if g_currentMission == nil or g_currentMission.missionInfo == nil then
        return
    end

    local dtMs = dt or 0
    FreeformRecovery.update(dtMs, getFieldPasturesGameTime())
    self.fpHudRefreshTimer=math.min(250,(self.fpHudRefreshTimer or 250)+dtMs)
    if FreeformRLRMUIBridge ~= nil and type(FreeformRLRMUIBridge.update) == "function" then
        FreeformRLRMUIBridge.update(self, dtMs)
    end
    self.statusTimer = (self.statusTimer or 0) + dtMs
    self.paddockFenceCaptureTimer = (self.paddockFenceCaptureTimer or 0) + dtMs
    if self.paddockFenceCaptureTimer >= 500 then
        self.paddockFenceCaptureTimer = 0
        fpPaddockCaptureConstructionGuiFences()
    end

    self.strawBlowerPatchTimer = (self.strawBlowerPatchTimer or 0) + dtMs
    if self.strawBlowerPatchTimer >= (self.STRAW_BLOWER_PATCH_INTERVAL_MS or 1000) then
        self.strawBlowerPatchTimer = 0
        self:patchMissionStrawBlowers()
    end

    if self.transferRequestPending then
        self.transferRequestTimer = (self.transferRequestTimer or 0) + dtMs
        if self.transferRequestTimer >= 10000 then
            self.transferRequestPending = false
            self.transferRequestTimer = 0
            self.pendingTransferRequestId = nil
            showWarningMessage("Freeform Pastures: the server did not answer the livestock transfer request.")
        end
    end

    if self.networkSyncPending and g_server == nil and g_client ~= nil then
        self.networkSyncTimer = (self.networkSyncTimer or 0) + dtMs
        if self.networkSyncTimer >= 2500 then
            self.networkSyncPending = false
            g_client:getServerConnection():sendEvent(FreeformPasturesSessionSyncRequestEvent.new())
        end
    end

    if self.persistenceLoadPending and g_server ~= nil then
        self.persistenceLoadRetryTimer = (self.persistenceLoadRetryTimer or 0) + dtMs
        self.persistenceLoadElapsed = (self.persistenceLoadElapsed or 0) + dtMs
        if self.persistenceLoadRetryTimer >= 500 then
            self.persistenceLoadRetryTimer = 0
            local filenameReady = getFieldPasturesPersistenceFilename() ~= nil
            local animalRegistryReady = g_currentMission ~= nil
                and g_currentMission.animalSystem ~= nil
                and type(g_currentMission.animalSystem.getSubTypeIndexByName) == "function"
            local rlrmLoaded = g_modIsLoaded ~= nil and g_modIsLoaded["FS25_RealisticLivestockRM"] == true
            local rlrmLoaderReady = not rlrmLoaded
                or (AnimalPersistence ~= nil and type(AnimalPersistence.loadFromXMLFile) == "function")
                or (Animal ~= nil and type(Animal.loadFromXMLFile) == "function")

            if filenameReady and animalRegistryReady and rlrmLoaderReady then
                self.persistenceLoadPending = false
                self:loadPersistentSessions("delayed animal-system load")
                logInfo("Delayed pasture persistence restore completed after the animal system became ready.")
            elseif filenameReady and self.persistenceLoadElapsed >= 15000 then
                -- Do not block non-RLRM or changed-mod-list saves forever. The
                -- existing generic loader remains the final safety fallback.
                self.persistenceLoadPending = false
                logWarning("RLRM persistence loader was still unavailable after %.1f seconds; loading pasture records with the compatibility fallback.", self.persistenceLoadElapsed / 1000)
                self:loadPersistentSessions("delayed timeout fallback")
            elseif filenameReady and not self.persistenceLoadWaitingLogged and self.persistenceLoadElapsed >= 1000 then
                self.persistenceLoadWaitingLogged = true
                logInfo("Waiting for the RLRM animal persistence loader before restoring saved Freeform pasture animals.")
            end
        end
    end

    for _, session in pairs(self.sessions) do
        session.elapsedMs = (session.elapsedMs or 0) + dtMs
        session.grazeTimer = (session.grazeTimer or 0) + dtMs

        if g_client ~= nil and not session.usingNativeVisuals and (session.visualSheep == nil or #session.visualSheep == 0) and session.storedClusters ~= nil and #session.storedClusters > 0 then
            session.visualRetryTimer = (session.visualRetryTimer or 0) + dtMs
            local delay = session.needsVisualRestore and (session.visualRestoreDelayMs or 3000) or 5000
            if session.visualRetryTimer >= delay then
                session.visualRetryTimer = 0
                if spawnVisualSheep(session, session.storedClusters[1]) then
                    session.needsVisualRestore = false
                end
            end
        end

        if g_client ~= nil and session.nativeNavMeshRefreshPending then
            session.nativeNavMeshRefreshTimer = (session.nativeNavMeshRefreshTimer or 0) + dtMs
            if session.nativeNavMeshRefreshTimer >= 350 then
                local reason = session.nativeNavMeshRefreshReason or "pasture obstacle change"
                session.nativeNavMeshRefreshPending = false
                session.nativeNavMeshRefreshTimer = 0
                session.nativeNavMeshRefreshReason = nil

                local rebuilt, detail = self:rebuildNativeAnimalNavMeshesInPlace(session, reason)
                if rebuilt then
                    logInfo(
                        "Rebuilt existing native animal navmesh in place for %s after %s; live animal visuals were preserved (%s).",
                        getSessionLocationText(session),
                        tostring(reason),
                        tostring(detail)
                    )
                    self:updateNativeFeedingPlacesForSession(session, "navmesh rebuilt after " .. tostring(reason))
                else
                    logWarning(
                        "Could not rebuild native animal navmesh in place for %s after %s (%s). Existing animal visuals were preserved; no respawn was attempted.",
                        getSessionLocationText(session),
                        tostring(reason),
                        tostring(detail)
                    )
                end
            end
        end

        if g_client ~= nil then
            updateNativeFieldHusbandries(session, dtMs)
        end

        if g_client ~= nil and session.nativeVisualFallbackRequested then
            session.nativeVisualFallbackRequested = false
            if session.nativeVisualValidationFailureLogged ~= true then
                session.nativeVisualValidationFailureLogged = true
                logWarning(("RLRM native husbandry created no live animal visuals in %s. Freeform Pastures has no substitute/manual renderer; the "
                    .. "authoritative native visual route will be retried."), getSessionLocationText(session))
            end
            deleteVisualSheep(session)
        end

        if g_client ~= nil then
            updateVisualSheepMovement(session, dtMs)
        end

        if g_server ~= nil and isPaddockSession(session) then
            session.gateCheckTimer = (session.gateCheckTimer or 0) + dtMs
            if session.gateCheckTimer >= (self.PADDOCK_GATE_CHECK_INTERVAL_MS or 1000) then
                session.gateCheckTimer = 0
                local secure, gateReason = validatePaddockGateSecurity(session)
                local previousSecure = session.gateSecure
                local previousPaused = session.grazingPausedByGate
                if not secure then
                    session.grazingPausedByGate = true
                    if session.gateWarningShown ~= true then
                        session.gateWarningShown = true
                        logWarning("%s is no longer secure: %s. Grazing consumption is paused until the gate is closed.", getSessionLocationText(session), tostring(gateReason))
                        showWarningMessage(string.format("Freeform Pastures: %s gate is open; grazing is paused.", getSessionLocationText(session)))
                    end
                else
                    if session.grazingPausedByGate == true and session.gateWarningShown == true then
                        logInfo("%s is secure again; grazing resumed.", getSessionLocationText(session))
                        showInfoMessage(string.format("Freeform Pastures: %s gate is closed; grazing resumed.", getSessionLocationText(session)))
                    end
                    session.grazingPausedByGate = false
                    session.gateWarningShown = false
                end
                session.gateSecure = secure
                if previousSecure ~= session.gateSecure or previousPaused ~= session.grazingPausedByGate then
                    self:broadcastSessionState(session)
                end
            end
        end

        if g_server ~= nil and session.grazeTimer >= self.GRAZE_INTERVAL_MS then
            session.grazeTimer = 0
            self:processGrazingTick(session, self.GRAZE_INTERVAL_MS, session.grazingPausedByGate == true)
            self:broadcastSessionState(session)
        end
    end

    self.fpActionRefreshTimer=(self.fpActionRefreshTimer or 250)+dtMs
    if self.fpActionRefreshTimer>=250 then
        self.fpActionRefreshTimer=0
        self:updateActionEventState()
    end

    if self.statusTimer >= self.STATUS_INTERVAL_MS then
        self.statusTimer = 0
        for _, session in pairs(self.sessions) do
            dbg("Session %s: sheep=%d feed=%s remaining=%.1fL damagedPatches=%d", tostring(session.fieldId), session.sheepCount or 0,
                formatPct(session.feedPercent or 0), session.remainingFeedLitres or 0, session.damagePatches or 0)
        end
    end
end

function DerwenFieldPastures:createSession(field, x, z, sheepCount, spawnVisuals, farmIdOverride)
    local fieldId = getFieldId(field)
    local areaHa = getAreaHa(field) or 1
    local fruitTypeIndex, fruitName, growthState = getFruitInfoAtWorldPosition(x, z)
    local currentFarmId = tonumber(farmIdOverride) or getCurrentFarmId()
    local owned, ownerFarmId = hasFarmAgriculturalAuthority(x, z, currentFarmId)

    if fieldId == nil then
        return false, "No valid field id found at this position."
    end

    if self.sessions[fieldId] ~= nil then
        return false, string.format("Field %s already has an active grazing session.", tostring(fieldId))
    end

    if not owned then
        return false, string.format("Field %s is not owned or tenanted by your current farm. ownerFarmId=%s currentFarmId=%s", tostring(fieldId), tostring(ownerFarmId), tostring(currentFarmId))
    end

    local allowed, reason = validateGrazingWindow(fruitName, growthState, fruitTypeIndex)
    if not allowed then
        return false, reason
    end

    sheepCount = math.max(1, math.floor(sheepCount or self.DEFAULT_SHEEP_COUNT))

    local searchRadius = math.max(35, math.min(160, math.sqrt(areaHa * 10000) * 0.70))
    local feedLitresPerHa, feedMultiplier = getGrazingCropFeedPerHa(fruitName, fruitTypeIndex, growthState)
    local rule = getGrazingRuleForFruit(fruitName)
    local totalFeed = math.max(rule ~= nil and (rule.minimumFeedLitres or 100) or 100, areaHa * feedLitresPerHa)

    local session = {
        fieldId = fieldId,
        farmId = currentFarmId,
        sheepCount = sheepCount,
        areaHa = areaHa,
        originX = x,
        originY = getTerrainYAtWorldPosition(x, z, 0),
        originZ = z,
        searchRadius = searchRadius,
        fruitTypeIndex = fruitTypeIndex,
        fruitName = fruitName,
        growthState = growthState,
        grazingMode = rule ~= nil and rule.mode or "unknown",
        feedLitresPerHa = feedLitresPerHa,
        feedMultiplier = feedMultiplier,
        forageYieldModelVersion = DerwenFieldPastures.FORAGE_YIELD_MODEL_VERSION,
        stockingDensity = sheepCount / math.max(0.1, areaHa),
        baseGrassFeedLitres = totalFeed,
        grassFeedLitres = totalFeed,
        remainingGrassFeedLitres = totalFeed,
        baseBrowseFeedLitres = 0,
        browseFeedLitres = 0,
        remainingBrowseFeedLitres = 0,
        baseTotalFeedLitres = totalFeed,
        totalFeedLitres = totalFeed,
        remainingFeedLitres = totalFeed,
        feedPercent = totalFeed > 0 and 100 or 0,
        spwCapacityApplied = false,
        spwCapacityFactor = 1,
        dailyIntakeUsedLitres = 0,
        dailyIntakeDayIndex = getFieldPasturesDayIndex(),
        totalConsumedLitres = 0,
        totalConsumedGrassLitres = 0,
        totalConsumedBrowseLitres = 0,
        healthPendingHours = 0,
        healthPendingFactorHours = 0,
        healthUpdateCount = 0,
        lastGrazingGameTime = getFieldPasturesGameTime(),
        lastGrazingMissionTime = getSafeMissionTime(),
        grazeTimer = 0,
        elapsedMs = 0,
        damagePatches = 0,
        weedPatches = 0,
        grazingBenefitProgress = 0,
        fertilityApplied = false,
        fertilityAttempted = false,
        fertilityPatches = 0,
        createdAt = getSafeMissionTime()
    }

    self.sessions[fieldId] = session

    logInfo("Started field grazing: field=%s area=%.2f ha sheep=%d feed=%.0f L", tostring(fieldId), areaHa, sheepCount, totalFeed)
    dbg("Field grazing details: cover=%s(%s) growth=%s mode=%s feedMultiplier=%.2f density=%.1f/ha feedPerHa=%.1fL dailyNeed=%.1fL searchRadius=%.1fm",
        tostring(fruitName), tostring(fruitTypeIndex), tostring(growthState), tostring(rule ~= nil and rule.mode or "unknown"), feedMultiplier,
        sheepCount / math.max(0.1, areaHa), feedLitresPerHa, sheepCount * self.SHEEP_DAILY_INTAKE_L, searchRadius)
    if spawnVisuals ~= false then
        spawnVisualSheep(session, nil)
    end

    return true, session
end

function DerwenFieldPastures:consumeCattleGroundForage(session, requestedLitres)
    if session == nil then return 0 end
    self:ensureSessionFoodPools(session)
    local requested = math.max(0, tonumber(requestedLitres) or 0)
    local consumed = math.min(requested, math.max(0, tonumber(session.remainingGrassFeedLitres) or 0))
    session.remainingGrassFeedLitres = math.max(0, (tonumber(session.remainingGrassFeedLitres) or 0) - consumed)
    session.totalConsumedGrassLitres = (tonumber(session.totalConsumedGrassLitres) or 0) + consumed
    session.lastBrowsePreference = 0
    session.lastGoatRatio = 0
    session.lastBushBrowseShare = 0
    self:ensureSessionFoodPools(session)
    return consumed
end

function DerwenFieldPastures:consumeMixedSharedForage(session, sheepPastureRequested, cattleRequested)
    self:ensureSessionFoodPools(session)
    sheepPastureRequested = math.max(0, tonumber(sheepPastureRequested) or 0)
    cattleRequested = math.max(0, tonumber(cattleRequested) or 0)

    local preference, goatRatio = self:getSessionBrowsePreference(session, AnimalType ~= nil and AnimalType.SHEEP or nil)
    local browseTarget = sheepPastureRequested * preference
    local sheepBrowse = math.min(browseTarget, math.max(0, tonumber(session.remainingBrowseFeedLitres) or 0))
    local sheepGrassNeed = math.max(0, sheepPastureRequested - sheepBrowse)
    local grassAvailable = math.max(0, tonumber(session.remainingGrassFeedLitres) or 0)
    local combinedGrassNeed = sheepGrassNeed + cattleRequested
    local sheepGrass = 0
    local cattleGrass = 0

    if combinedGrassNeed > 0 and grassAvailable > 0 then
        if combinedGrassNeed <= grassAvailable then
            sheepGrass = sheepGrassNeed
            cattleGrass = cattleRequested
        else
            sheepGrass = grassAvailable * (sheepGrassNeed / combinedGrassNeed)
            cattleGrass = grassAvailable * (cattleRequested / combinedGrassNeed)
        end
    end

    -- Sheep/goats can substitute remaining browse for a grass shortfall; cattle
    -- remain ground-forage-only in this first mixed-species test.
    local sheepShortage = math.max(0, sheepPastureRequested - sheepBrowse - sheepGrass)
    if sheepShortage > 0 then
        local browseStillAvailable = math.max(0, (tonumber(session.remainingBrowseFeedLitres) or 0) - sheepBrowse)
        local extraBrowse = math.min(sheepShortage, browseStillAvailable)
        sheepBrowse = sheepBrowse + extraBrowse
    end

    session.remainingGrassFeedLitres = math.max(0, (tonumber(session.remainingGrassFeedLitres) or 0) - sheepGrass - cattleGrass)
    session.remainingBrowseFeedLitres = math.max(0, (tonumber(session.remainingBrowseFeedLitres) or 0) - sheepBrowse)
    session.totalConsumedGrassLitres = (tonumber(session.totalConsumedGrassLitres) or 0) + sheepGrass + cattleGrass
    session.totalConsumedBrowseLitres = (tonumber(session.totalConsumedBrowseLitres) or 0) + sheepBrowse
    local bushShare = self:getSessionBushBrowseShare(session)
    local bushConsumed = sheepBrowse * bushShare
    session.totalConsumedBushBrowseLitres = (tonumber(session.totalConsumedBushBrowseLitres) or 0) + bushConsumed
    session.bushDepletionCreditLitres = (tonumber(session.bushDepletionCreditLitres) or 0) + (bushConsumed * (tonumber(self.VEGETATION_BUSH_VISUAL_DEPLETION_FACTOR) or 0.50))
    session.lastBushBrowseShare = bushShare
    session.lastBrowsePreference = preference
    session.lastGoatRatio = goatRatio
    self:ensureSessionFoodPools(session)
    return sheepGrass, sheepBrowse, cattleGrass
end

function DerwenFieldPastures:processMixedGrazingTick(session, intervalMs, nutritionPaused)
    if session == nil then return end
    local sheepCount, cattleCount, totalCount = self:refreshSessionSpeciesState(session)
    if sheepCount <= 0 or cattleCount <= 0 then return end

    session.mixedSpeciesGrazingEnabled = true
    session.lastAnimalFactor = 1
    self:applySeasonalAvailability(session, session.seasonalAvailabilityInitialised ~= true)
    self:ensureSessionFoodPools(session)
    nutritionPaused = nutritionPaused == true

    if session.mixedSpeciesWelfareNoticeShown ~= true then
        session.mixedSpeciesWelfareNoticeShown = true
        logInfo(("Mixed-species pasture active in %s: sheep/goats=%d cattle=%d. RLRM identity/persistence and native visuals remain authoritative; "
            .. "mixed-species Pasture Welfare/health effects are not simulated."), getSessionLocationText(session), sheepCount, cattleCount)
    end

    local hours = getGrazingElapsedHours(session, intervalMs)
    local waterConsumed, waterRequested, waterSupplyFactor = self:processWaterTroughConsumption(session, hours, nutritionPaused)
    local beddingConsumed, beddingRequested, beddingSupplyFactor = self:processStrawConsumption(session, hours)

    local dayIndex = getFieldPasturesDayIndex()
    if session.dailyIntakeDayIndex ~= dayIndex then
        session.dailyIntakeDayIndex = dayIndex
        session.dailySheepIntakeUsedLitres = 0
        session.dailyCattleIntakeUsedLitres = 0
        session.dailyIntakeUsedLitres = 0
        session.dailyCapWarningShown = false
    end

    local sheepDemand, sheepSource = self:getSessionDailyFoodDemand(session, AnimalType ~= nil and AnimalType.SHEEP or nil)
    local cattleDemand, cattleSource = self:getSessionDailyFoodDemand(session, AnimalType ~= nil and AnimalType.COW or nil)
    session.dailySheepFoodDemandLitres = sheepDemand
    session.dailyCattleFoodDemandLitres = cattleDemand
    session.dailyFoodDemandLitres = sheepDemand + cattleDemand
    session.dailyFoodDemandSource = string.format("sheep/goats %.1fL (%s); cattle %.1fL (%s)", sheepDemand, tostring(sheepSource), cattleDemand, tostring(cattleSource))

    local sheepUsed = math.max(0, tonumber(session.dailySheepIntakeUsedLitres) or 0)
    local cattleUsed = math.max(0, tonumber(session.dailyCattleIntakeUsedLitres) or 0)
    local sheepRequest = math.min(math.max(0, sheepDemand - sheepUsed), sheepDemand * (math.max(0, tonumber(hours) or 0) / 24))
    local cattleRequest = math.min(math.max(0, cattleDemand - cattleUsed), cattleDemand * (math.max(0, tonumber(hours) or 0) / 24))

    local sheepSupplement = 0
    local sheepGrass = 0
    local sheepBrowse = 0
    local cattleGrass = 0
    if not nutritionPaused then
        sheepSupplement = self:consumeFeedRingFood(session, sheepRequest)
        local sheepPastureRequest = math.max(0, sheepRequest - sheepSupplement)
        sheepGrass, sheepBrowse, cattleGrass = self:consumeMixedSharedForage(session, sheepPastureRequest, cattleRequest)
    end

    local sheepConsumed = sheepSupplement + sheepGrass + sheepBrowse
    local cattleConsumed = cattleGrass
    session.dailySheepIntakeUsedLitres = sheepUsed + sheepConsumed
    session.dailyCattleIntakeUsedLitres = cattleUsed + cattleConsumed
    session.dailyIntakeUsedLitres = session.dailySheepIntakeUsedLitres + session.dailyCattleIntakeUsedLitres
    session.totalConsumedLitres = (tonumber(session.totalConsumedLitres) or 0) + sheepConsumed + cattleConsumed
    session.lastSheepFoodSupplyFactor = sheepRequest > 0 and math.max(0, math.min(1, sheepConsumed / sheepRequest)) or 1
    session.lastCattleFoodSupplyFactor = cattleRequest > 0 and math.max(0, math.min(1, cattleConsumed / cattleRequest)) or 1
    session.lastFoodSupplyFactor = math.min(session.lastSheepFoodSupplyFactor, session.lastCattleFoodSupplyFactor)
    session.lastWelfareAdjustedFoodFactor = session.lastFoodSupplyFactor
    session.lastAnimalFactor = 1 -- mixed-species health/welfare effects intentionally deferred

    self:ensureSessionFoodPools(session)
    if sheepBrowse > 0 then self:processVisibleBushDepletion(session) end
    refreshVisualSheepTargets(session)

    if session.mixedDemandLogged ~= true then
        session.mixedDemandLogged = true
        logInfo(("Mixed-species demand for %s: sheep/goats=%d food=%.1f L/day; cattle=%d food=%.1f L/day; shared water=%.1f L/day; shared bedding "
            .. "wear=%.1f L/day. Sheep/goats retain ring-feed/browse access; cattle use ground forage only."), getSessionLocationText(session),
            sheepCount, sheepDemand, cattleCount, cattleDemand, tonumber(session.dailyWaterDemandLitres) or 0, tonumber(session.dailyStrawDemandLitres) or 0)
    end

    dbg(("Mixed graze tick %s animals=%d sheep/goats=%d cattle=%d sheepFood=%.3f/%.3fL cattleFood=%.3f/%.3fL grass(sheep/cattle)=%.3f/%.3fL "
        .. "browse=%.3fL ring=%.3fL water=%.3f/%.3fL bedding=%.3f/%.3fL remainingGrass=%.1fL remainingBrowse=%.1fL"), getSessionLocationText(session),
        totalCount, sheepCount, cattleCount, sheepConsumed, sheepRequest, cattleConsumed, cattleRequest, sheepGrass, cattleGrass, sheepBrowse,
        sheepSupplement, waterConsumed or 0, waterRequested or 0, beddingConsumed or 0, beddingRequested or 0, tonumber(session.remainingGrassFeedLitres) or 0,
        tonumber(session.remainingBrowseFeedLitres) or 0)
end

function DerwenFieldPastures:processCattleGrazingTick(session, intervalMs, nutritionPaused)
    if session == nil then return end

    session.cattleTransferOnly = false
    session.cattleGrazingEnabled = true
    session.lastAnimalFactor = 1

    self:applySeasonalAvailability(session, session.seasonalAvailabilityInitialised ~= true)
    self:ensureSessionFoodPools(session)
    nutritionPaused = nutritionPaused == true

    if not isPaddockSession(session) and session.originX ~= nil and session.originZ ~= nil and isMapReadyForFieldQueries() then
        local currentFruitTypeIndex, currentFruitName, currentGrowthState = getFruitInfoAtWorldPosition(session.originX, session.originZ)
        local allowed, reason = validateGrazingWindow(currentFruitName, currentGrowthState, currentFruitTypeIndex)
        if not allowed and session.invalidWindowWarningShown ~= true then
            session.invalidWindowWarningShown = true
            logInfo("%s is no longer in a valid cattle grazing state. %s Load the cattle back into a compatible trailer when ready.", getSessionLocationText(session), tostring(reason))
            showWarningMessage(string.format("Freeform Pastures: %s is no longer in a valid cattle grazing state. Load cattle back when ready.", getSessionLocationText(session)))
        elseif allowed then
            session.invalidWindowWarningShown = false
        end
    end

    local hours = getGrazingElapsedHours(session, intervalMs)
    local waterConsumed, waterRequested, waterSupplyFactor = self:processWaterTroughConsumption(session, hours, nutritionPaused)
    local beddingConsumed, beddingRequested, beddingSupplyFactor = self:processStrawConsumption(session, hours)
    local waterDemand = math.max(0, tonumber(session.dailyWaterDemandLitres) or 0)
    if session.cattleWaterDemandLogged ~= true then
        session.cattleWaterDemandLogged = true
        if waterDemand > 0 then
            logInfo(("Cattle water enabled for %s: native/RLRM demand=%.1f L/day (%s). Physical Freeform water troughs are authoritative; RWSM "
                .. "weather scaling is active. Water supply does not affect cattle health/welfare."), getSessionLocationText(session), waterDemand,
                tostring(session.dailyWaterDemandSource or "native animal demand"))
        else
            logWarning("No native/RLRM cattle water demand could be resolved for %s. Water consumption is paused rather than applying a species fallback.", getSessionLocationText(session))
        end
    end
    if session.cattleBeddingLogged ~= true then
        session.cattleBeddingLogged = true
        local baseBeddingDemand = math.max(0, tonumber(session.dailyStrawBaseDemandLitres) or 0)
        local effectiveBeddingDemand = math.max(0, tonumber(session.dailyStrawDemandLitres) or 0)
        logInfo(("Optional cattle bedding enabled for %s: native/RLRM base wear=%.1f L/day, environmental wear=%.1f L/day (x%.2f). Bedding is "
            .. "optional; zero bedding does not penalise cattle health/welfare in Freeform."), getSessionLocationText(session), baseBeddingDemand,
            effectiveBeddingDemand, tonumber(session.beddingWearMultiplier) or 1)
    end
    local dayIndex = getFieldPasturesDayIndex()
    if session.dailyIntakeDayIndex ~= dayIndex then
        session.dailyIntakeDayIndex = dayIndex
        session.dailyIntakeUsedLitres = 0
        session.dailyCapWarningShown = false
    end

    local dailyCap, demandSource = self:getSessionDailyFoodDemand(session)
    session.dailyFoodDemandLitres = dailyCap
    session.dailyFoodDemandSource = demandSource

    if dailyCap <= 0 then
        session.lastFoodSupplyFactor = 1
        if session.cattleFoodDemandWarningShown ~= true then
            session.cattleFoodDemandWarningShown = true
            logWarning("No native/RLRM cattle food demand could be resolved for %s. Cattle forage consumption is paused rather than applying a sheep fallback.", getSessionLocationText(session))
        end
        return
    end

    if session.cattleFoodDemandLogged ~= true then
        session.cattleFoodDemandLogged = true
        logInfo(("Cattle grazing enabled for %s: %d cattle native/RLRM food demand=%.1f L/day (%s). Ground forage, physical water troughs and "
            .. "optional generic bedding are active; browse, ring feeding, cattle welfare/health effects, milk and manure are not simulated."),
            getSessionLocationText(session), math.max(0, math.floor(tonumber(session.sheepCount) or 0)), dailyCap, tostring(demandSource))
    end

    local dailyRemaining = math.max(0, dailyCap - (tonumber(session.dailyIntakeUsedLitres) or 0))
    local requested = math.min(dailyCap * (math.max(0, tonumber(hours) or 0) / 24), dailyRemaining)
    local consumed = 0
    if not nutritionPaused then
        consumed = self:consumeCattleGroundForage(session, requested)
    end

    session.dailyIntakeUsedLitres = (tonumber(session.dailyIntakeUsedLitres) or 0) + consumed
    session.totalConsumedLitres = (tonumber(session.totalConsumedLitres) or 0) + consumed
    session.physicalForageRemainingLitres = math.max(0, tonumber(session.remainingGrassFeedLitres) or 0)
    session.physicalForageCapacityLitres = math.max(0, tonumber(session.grassFeedLitres) or 0)
    self:ensureSessionFoodPools(session)

    local intakeRatio = requested > 0 and math.max(0, math.min(1, consumed / requested)) or 1
    session.lastFoodSupplyFactor = intakeRatio
    session.lastWelfareAdjustedFoodFactor = intakeRatio
    session.lastAnimalFactor = 1 -- health/productivity effects deliberately deferred

    local groundCapacity = math.max(0, tonumber(session.grassFeedLitres) or 0)
    local groundPercent = groundCapacity > 0 and (math.max(0, tonumber(session.remainingGrassFeedLitres) or 0) / groundCapacity) * 100 or 0
    session.cattleFeedStatusMessages = session.cattleFeedStatusMessages or {}
    for _, threshold in ipairs(FEED_STATUS_THRESHOLDS) do
        if groundPercent <= threshold and session.cattleFeedStatusMessages[threshold] ~= true then
            session.cattleFeedStatusMessages[threshold] = true
            showInfoMessage(string.format("Freeform Pastures: cattle ground forage in %s is below %d%%.", getSessionLocationText(session), threshold))
            break
        end
    end
    refreshVisualSheepTargets(session)

    if dailyRemaining <= 0 and session.dailyCapWarningShown ~= true then
        session.dailyCapWarningShown = true
        dbg("%s cattle have reached their native/RLRM daily grazing requirement for this game day.", getSessionLocationText(session))
    end

    local groundRemaining = math.max(0, tonumber(session.remainingGrassFeedLitres) or 0)
    if groundRemaining <= 0.01 and session.cattleGroundForageExhaustedMessageShown ~= true then
        session.cattleGroundForageExhaustedMessageShown = true
        logInfo("Ground forage is exhausted in %s for cattle. These animals rely on ground forage.", getSessionLocationText(session))
        showWarningMessage(string.format("Freeform Pastures: cattle have exhausted the ground forage in %s.", getSessionLocationText(session)))
    elseif groundRemaining > 0.01 then
        session.cattleGroundForageExhaustedMessageShown = false
    end

    dbg(("Cattle graze tick %s gameHours=%.3f paused=%s food=%.3f/%.3fL today=%.1f/%.1fL groundRemaining=%.1fL foodFactor=%.0f%% "
        .. "water=%.3f/%.3fL waterFactor=%.0f%% foodSource=%s waterSource=%s"), getSessionLocationText(session), hours, tostring(nutritionPaused),
        consumed, requested, session.dailyIntakeUsedLitres or 0, dailyCap, groundRemaining, intakeRatio * 100, waterConsumed or 0, waterRequested or 0,
        (waterSupplyFactor or 1) * 100, tostring(demandSource), tostring(session.dailyWaterDemandSource or "none"))
end

function DerwenFieldPastures:processAlpacaGrazingTick(session, intervalMs, nutritionPaused)
    if session == nil then return end

    self:syncPastureWelfareSession(session, false)
    session.alpacaDemandAvailable = select(1, self:getAlpacaDailyInputDemand(session, "food")) ~= nil
        and select(1, self:getAlpacaDailyInputDemand(session, "water")) ~= nil
    if not session.alpacaDemandAvailable then
        session.alpacaDemandReason = "Native alpaca food/water demand unavailable; resource consumption paused"
        session.dailyFoodDemandLitres = 0
        session.dailyWaterDemandLitres = 0
        session.dailyFoodDemandSource = session.alpacaDemandReason
        session.dailyWaterDemandSource = session.alpacaDemandReason
        session.lastFoodSupplyFactor = nil
        session.lastWaterSupplyFactor = nil
        session.lastAnimalFactor = 1
        if session.alpacaDemandWarningShown ~= true then
            session.alpacaDemandWarningShown = true
            logWarning("%s: %s", getSessionLocationText(session), session.alpacaDemandReason)
            showWarningMessage("Freeform Pastures: " .. session.alpacaDemandReason)
        end
        return
    end
    session.alpacaDemandReason = nil
    session.alpacaDemandWarningShown = false
    session.alpacaTransferOnly = false
    session.alpacaGrazingEnabled = true
    session.lastAnimalFactor = 1

    self:applySeasonalAvailability(session, session.seasonalAvailabilityInitialised ~= true)
    self:ensureSessionFoodPools(session)
    nutritionPaused = nutritionPaused == true

    if not isPaddockSession(session) and session.originX ~= nil and session.originZ ~= nil and isMapReadyForFieldQueries() then
        local currentFruitTypeIndex, currentFruitName, currentGrowthState = getFruitInfoAtWorldPosition(session.originX, session.originZ)
        local allowed, reason = validateGrazingWindow(currentFruitName, currentGrowthState, currentFruitTypeIndex)
        if not allowed and session.invalidWindowWarningShown ~= true then
            session.invalidWindowWarningShown = true
            logInfo("%s is no longer in a valid alpaca grazing state. %s Load the alpaca back into a compatible trailer when ready.", getSessionLocationText(session), tostring(reason))
            showWarningMessage(string.format("Freeform Pastures: %s is no longer in a valid alpaca grazing state. Load alpaca back when ready.", getSessionLocationText(session)))
        elseif allowed then
            session.invalidWindowWarningShown = false
        end
    end

    local hours = getGrazingElapsedHours(session, intervalMs)
    local waterConsumed, waterRequested, waterSupplyFactor = self:processWaterTroughConsumption(session, hours, nutritionPaused)
    local beddingConsumed, beddingRequested, beddingSupplyFactor = self:processStrawConsumption(session, hours)
    local waterDemand = math.max(0, tonumber(session.dailyWaterDemandLitres) or 0)
    if session.alpacaWaterDemandLogged ~= true then
        session.alpacaWaterDemandLogged = true
        if waterDemand > 0 then
            logInfo(("Alpaca water enabled for %s: native/RLRM demand=%.1f L/day (%s). Physical Freeform water troughs are authoritative; RWSM "
                .. "weather scaling is active. Water supply does not affect alpaca health/welfare."), getSessionLocationText(session), waterDemand,
                tostring(session.dailyWaterDemandSource or "native animal demand"))
        else
            logWarning("No native/RLRM alpaca water demand could be resolved for %s. Water consumption is paused rather than applying a species fallback.", getSessionLocationText(session))
        end
    end
    if session.alpacaBeddingLogged ~= true then
        session.alpacaBeddingLogged = true
        local baseBeddingDemand = math.max(0, tonumber(session.dailyStrawBaseDemandLitres) or 0)
        local effectiveBeddingDemand = math.max(0, tonumber(session.dailyStrawDemandLitres) or 0)
        logInfo(("Optional alpaca bedding enabled for %s: native/RLRM base wear=%.1f L/day, environmental wear=%.1f L/day (x%.2f). Bedding is "
            .. "optional; zero bedding does not penalise alpaca health/welfare in Freeform."), getSessionLocationText(session), baseBeddingDemand,
            effectiveBeddingDemand, tonumber(session.beddingWearMultiplier) or 1)
    end
    local dayIndex = getFieldPasturesDayIndex()
    if session.dailyIntakeDayIndex ~= dayIndex then
        session.dailyIntakeDayIndex = dayIndex
        session.dailyIntakeUsedLitres = 0
        session.dailyCapWarningShown = false
    end

    local dailyCap, demandSource = self:getSessionDailyFoodDemand(session)
    session.dailyFoodDemandLitres = dailyCap
    session.dailyFoodDemandSource = demandSource

    if dailyCap <= 0 then
        session.lastFoodSupplyFactor = nil
        session.alpacaDemandAvailable = false
        if session.alpacaFoodDemandWarningShown ~= true then
            session.alpacaFoodDemandWarningShown = true
            logWarning("No native/RLRM alpaca food demand could be resolved for %s. Alpaca forage consumption is paused rather than applying a sheep fallback.", getSessionLocationText(session))
        end
        return
    end

    if session.alpacaFoodDemandLogged ~= true then
        session.alpacaFoodDemandLogged = true
        logInfo(("Alpaca grazing enabled for %s: %d alpaca native/RLRM food demand=%.1f L/day (%s). Ground forage, physical water troughs and "
            .. "optional generic bedding are active; browse, ring feeding, alpaca welfare/health effects, milk and manure are not simulated."),
            getSessionLocationText(session), math.max(0, math.floor(tonumber(session.sheepCount) or 0)), dailyCap, tostring(demandSource))
    end

    local dailyRemaining = math.max(0, dailyCap - (tonumber(session.dailyIntakeUsedLitres) or 0))
    local requested = math.min(dailyCap * (math.max(0, tonumber(hours) or 0) / 24), dailyRemaining)
    local consumed = 0
    if not nutritionPaused then
        consumed = self:consumeCattleGroundForage(session, requested)
    end

    session.dailyIntakeUsedLitres = (tonumber(session.dailyIntakeUsedLitres) or 0) + consumed
    session.totalConsumedLitres = (tonumber(session.totalConsumedLitres) or 0) + consumed
    session.physicalForageRemainingLitres = math.max(0, tonumber(session.remainingGrassFeedLitres) or 0)
    session.physicalForageCapacityLitres = math.max(0, tonumber(session.grassFeedLitres) or 0)
    self:ensureSessionFoodPools(session)

    local intakeRatio = requested > 0 and math.max(0, math.min(1, consumed / requested)) or 1
    session.lastFoodSupplyFactor = intakeRatio
    session.lastWelfareAdjustedFoodFactor = intakeRatio
    session.lastAnimalFactor = 1 -- health/productivity effects deliberately deferred

    local groundCapacity = math.max(0, tonumber(session.grassFeedLitres) or 0)
    local groundPercent = groundCapacity > 0 and (math.max(0, tonumber(session.remainingGrassFeedLitres) or 0) / groundCapacity) * 100 or 0
    session.alpacaFeedStatusMessages = session.alpacaFeedStatusMessages or {}
    for _, threshold in ipairs(FEED_STATUS_THRESHOLDS) do
        if groundPercent <= threshold and session.alpacaFeedStatusMessages[threshold] ~= true then
            session.alpacaFeedStatusMessages[threshold] = true
            showInfoMessage(string.format("Freeform Pastures: alpaca ground forage in %s is below %d%%.", getSessionLocationText(session), threshold))
            break
        end
    end
    refreshVisualSheepTargets(session)

    if dailyRemaining <= 0 and session.dailyCapWarningShown ~= true then
        session.dailyCapWarningShown = true
        dbg("%s alpaca have reached their native/RLRM daily grazing requirement for this game day.", getSessionLocationText(session))
    end

    local groundRemaining = math.max(0, tonumber(session.remainingGrassFeedLitres) or 0)
    if groundRemaining <= 0.01 and session.alpacaGroundForageExhaustedMessageShown ~= true then
        session.alpacaGroundForageExhaustedMessageShown = true
        logInfo("Ground forage is exhausted in %s for alpaca. These animals rely on ground forage.", getSessionLocationText(session))
        showWarningMessage(string.format("Freeform Pastures: alpaca have exhausted the ground forage in %s.", getSessionLocationText(session)))
    elseif groundRemaining > 0.01 then
        session.alpacaGroundForageExhaustedMessageShown = false
    end

    dbg(("Alpaca graze tick %s gameHours=%.3f paused=%s food=%.3f/%.3fL today=%.1f/%.1fL groundRemaining=%.1fL foodFactor=%.0f%% "
        .. "water=%.3f/%.3fL waterFactor=%.0f%% foodSource=%s waterSource=%s"), getSessionLocationText(session), hours, tostring(nutritionPaused),
        consumed, requested, session.dailyIntakeUsedLitres or 0, dailyCap, groundRemaining, intakeRatio * 100, waterConsumed or 0, waterRequested or 0,
        (waterSupplyFactor or 1) * 100, tostring(demandSource), tostring(session.dailyWaterDemandSource or "none"))
end

function DerwenFieldPastures:processGrazingTick(session, intervalMs, nutritionPaused)
    if session == nil then
        return
    end

    if self:isAlpacaSession(session) then
        self:processAlpacaGrazingTick(session, intervalMs, nutritionPaused)
        return
    end
    -- Mixed sessions share the pasture environment while keeping species-specific
    -- food rules. Water and optional bedding are shared physical resources.
    if self:isMixedSpeciesSession(session) then
        self:processMixedGrazingTick(session, intervalMs, nutritionPaused)
        return
    end

    -- Cattle use a deliberately isolated food/water path. Native/RLRM food demand
    -- consumes ground forage and native/RLRM water demand consumes physical Freeform
    -- trough water. Welfare, health, milk, manure, browse, supplements and
    -- field-benefit effects remain deferred.
    if self:isCowSession(session) then
        self:processCattleGrazingTick(session, intervalMs, nutritionPaused)
        return
    end

    self:syncPastureWelfareSession(session, true)
    self:applySeasonalAvailability(session, session.seasonalAvailabilityInitialised ~= true)
    self:ensureSessionFoodPools(session)
    nutritionPaused = nutritionPaused == true

    if not isPaddockSession(session) and session.originX ~= nil and session.originZ ~= nil and isMapReadyForFieldQueries() then
        local currentFruitTypeIndex, currentFruitName, currentGrowthState = getFruitInfoAtWorldPosition(session.originX, session.originZ)
        local allowed, reason = validateGrazingWindow(currentFruitName, currentGrowthState, currentFruitTypeIndex)
        if not allowed and session.invalidWindowWarningShown ~= true then
            session.invalidWindowWarningShown = true
            logInfo("%s is no longer in a valid Field Pastures state. %s Load the sheep back into a compatible trailer when ready.", getSessionLocationText(session), tostring(reason))
            showWarningMessage(string.format("Freeform Pastures: %s is no longer in a valid grazing state. Load sheep back when ready.", getSessionLocationText(session)))
        elseif allowed then
            session.invalidWindowWarningShown = false
        end
    end

    local hours = getGrazingElapsedHours(session, intervalMs)
    local sheepCount = math.max(0, tonumber(session.sheepCount) or 0)
    local dayIndex = getFieldPasturesDayIndex()
    if session.dailyIntakeDayIndex ~= dayIndex then
        session.dailyIntakeDayIndex = dayIndex
        session.dailyIntakeUsedLitres = 0
        session.dailyCapWarningShown = false
    end

    local dailyCap, demandSource = self:getSessionDailyFoodDemand(session)
    session.dailyFoodDemandLitres = dailyCap
    session.dailyFoodDemandSource = demandSource
    local dailyRemaining = math.max(0, dailyCap - (tonumber(session.dailyIntakeUsedLitres) or 0))
    local requested = dailyCap * (hours / 24)
    local effectiveRequested = math.min(requested, dailyRemaining)
    local supplementalConsumed = 0
    local grassConsumed = 0
    local browseConsumed = 0
    if not nutritionPaused then
        -- Supplemental ring feed is consumed first. This
        -- reduces grazing pressure without altering the natural forage pools.
        supplementalConsumed = self:consumeFeedRingFood(session, effectiveRequested)
        local pastureRequested = math.max(0, effectiveRequested - supplementalConsumed)
        grassConsumed, browseConsumed = self:consumeSessionFoodPools(session, pastureRequested)
    end
    local consumed = supplementalConsumed + grassConsumed + browseConsumed
    local waterConsumed, waterRequested, waterSupplyFactor = self:processWaterTroughConsumption(session, hours, nutritionPaused)
    local strawConsumed, strawRequested, strawSupplyFactor = self:processStrawConsumption(session, hours)
    local depletedBushPatches = 0
    if browseConsumed > 0 then
        depletedBushPatches = self:processVisibleBushDepletion(session)
    end

    session.dailyIntakeUsedLitres = (tonumber(session.dailyIntakeUsedLitres) or 0) + consumed
    session.totalConsumedLitres = (tonumber(session.totalConsumedLitres) or 0) + consumed
    self:ensureSessionFoodPools(session)
    showFeedStatusIfNeeded(session)

    local intakeRatio = 1
    if effectiveRequested > 0 then
        intakeRatio = math.max(0, math.min(1, consumed / effectiveRequested))
    end
    local welfareAdjustedFoodFactor = self:adjustPastureWelfareFoodFactor(session, intakeRatio)
    local effectiveAnimalFactor = math.max(0, math.min(1, welfareAdjustedFoodFactor * math.max(0, math.min(1, waterSupplyFactor or 1))))
    session.lastFoodSupplyFactor = intakeRatio
    session.lastWelfareAdjustedFoodFactor = welfareAdjustedFoodFactor
    session.lastAnimalFactor = effectiveAnimalFactor
    updateGrazingAnimalHealth(session, effectiveAnimalFactor, hours)
    self:processVirtualProductionValidation(session, hours, effectiveAnimalFactor)

    local damagePoints = math.max(1, math.ceil((session.sheepCount or 1) / self.DAMAGE_SHEEP_PER_POINT))
    local grassIntakeRatio = effectiveRequested > 0 and math.max(0, math.min(1, grassConsumed / effectiveRequested)) or 0
    damagePoints = math.ceil(damagePoints * grassIntakeRatio)
    if nutritionPaused or session.remainingFeedLitres <= 0 or consumed <= 0 then
        damagePoints = 0
    end

    if dailyRemaining <= 0 and session.dailyCapWarningShown ~= true then
        session.dailyCapWarningShown = true
        dbg("Field %s sheep have reached their Field Pastures daily grazing requirement for this game day.", tostring(session.fieldId))
    end

    local rule = getGrazingRuleForFruit(session.fruitName)
    local visualDamageMode = rule ~= nil and rule.visualDamageMode or "none"
    local damagedThisTick = 0
    local weededThisTick = 0

    local allowWeeding = not isPaddockSession(session) and rule ~= nil and rule.allowWeeding == true
    for i = 1, damagePoints do
        local x, z = getVisualSheepPositionForDamage(session, i)
        if x ~= nil then
            local weedRemoved = false
            if allowWeeding then
                weedRemoved = applyWeedingAt(x, z, self.WEEDING_HALF_SIZE)
                if weedRemoved then
                    weededThisTick = weededThisTick + 1
                end
            end

            if not weedRemoved and visualDamageMode == "wheel" then
                local ok, err = damageCropAt(x, z, self.DAMAGE_HALF_SIZE)
                if ok then
                    damagedThisTick = damagedThisTick + 1
                else
                    dbg("Grass grazing visual update failed on field %s: %s", tostring(session.fieldId), tostring(err))
                end
            end
        end
    end

    if allowWeeding then
        local totalWeedAttempts = math.max(0, math.ceil(damagePoints * getBenefitMultiplier()))
        local extraWeedAttempts = math.max(0, totalWeedAttempts - damagePoints)
        for i = 1, extraWeedAttempts do
            local x, z = getVisualSheepPositionForDamage(session, damagePoints + i)
            if x ~= nil and applyWeedingAt(x, z, self.WEEDING_HALF_SIZE) then
                weededThisTick = weededThisTick + 1
            end
        end
    end

    session.damagePatches = (session.damagePatches or 0) + damagedThisTick
    session.weedPatches = (session.weedPatches or 0) + weededThisTick
    session.grazingBenefitProgress = (session.grazingBenefitProgress or 0) + math.max(0, damagePoints)

    if not isPaddockSession(session) then
        local fertilityProgress = session.grazingBenefitProgress or 0
        local nextFertilityProgress = session.nextFertilityBenefitProgress or self.FERTILITY_PATCH_REQUIREMENT
        if fertilityProgress >= nextFertilityProgress then
            local applied = applyGrazingFertilityBenefit(session)
            local interval = math.max(6, math.floor((self.FERTILITY_REPEAT_PATCH_INTERVAL or self.FERTILITY_PATCH_REQUIREMENT or 12) / math.max(1, getBenefitMultiplier())))
            if applied then
                session.nextFertilityBenefitProgress = fertilityProgress + interval
            else
                session.nextFertilityBenefitProgress = fertilityProgress + math.max(3, math.floor(interval * 0.5))
            end
        end
    end

    refreshVisualSheepTargets(session)

    dbg(("Graze tick field=%s gameHours=%.3f paused=%s consumed=%.3fL (ring=%.3f grass=%.3f browse=%.3f bushShare=%.0f%% pref=%.0f%% "
        .. "goats=%.0f%%) today=%.1f/%.1fL feed=%s remainingGrass=%.1fL remainingBrowse=%.1fL grassPatches=%d bushRemoved=%d totalBushRemoved=%d "
        .. "bushCandidates=%d bushCredit=%.1fL weeded=%d benefit=%s/%s setting=%s"), tostring(session.fieldId), hours, tostring(nutritionPaused),
        consumed, supplementalConsumed, grassConsumed, browseConsumed, (tonumber(session.lastBushBrowseShare) or 0) * 100,
        (tonumber(session.lastBrowsePreference) or 0) * 100, (tonumber(session.lastGoatRatio) or 0) * 100, session.dailyIntakeUsedLitres or 0,
        dailyCap or 0, formatPct(session.feedPercent), session.remainingGrassFeedLitres or 0, session.remainingBrowseFeedLitres or 0, damagedThisTick,
        depletedBushPatches, tonumber(session.bushPatchesDepleted) or 0, tonumber(session.lastBushDepletionCandidateCount) or 0,
        tonumber(session.bushDepletionCreditLitres) or 0, weededThisTick, tostring(session.grazingBenefitProgress or 0), tostring(self.FERTILITY_PATCH_REQUIREMENT), getBenefitSettingText())
    dbg("Water tick field=%s consumed=%.3f/%.3fL waterFactor=%.0f%% animalFactor=%.0f%% today=%.1f/%.1fL", tostring(session.fieldId), waterConsumed or 0,
        waterRequested or 0, (waterSupplyFactor or 1) * 100, (session.lastAnimalFactor or 1) * 100, session.dailyWaterUsedLitres or 0, session.dailyWaterDemandLitres or 0)
    dbg(("Bedding tick field=%s applied=%.1fL consumed=%.3f/%.3fL supply=%.0f%% today=%.1f/%.1fL wear=x%.2f wet=%.0f%% condition=%.0f%% "
        .. "shelter=%.0f%% poachingMitigation=%.0f%% shelterBonus=%.0f%% source=%s"), tostring(session.fieldId), tonumber(session.strawLitres) or 0,
        strawConsumed or 0, strawRequested or 0, (strawSupplyFactor or 1) * 100, session.dailyStrawUsedLitres or 0, session.dailyStrawDemandLitres or 0,
        tonumber(session.beddingWearMultiplier) or 1, (tonumber(session.beddingWetness) or 0) * 100, (tonumber(session.beddingCondition) or 1) * 100,
        (tonumber(session.beddingShelterScore) or 0) * 100, (tonumber(session.beddingPoachingMitigation) or 0) * 100, (tonumber(session.beddingShelterBonus) or 0) * 100,
        tostring(session.dailyStrawDemandSource or "unknown"))
    local feedRingSnapshot = self:getFeedRingFoodSnapshot(session)
    local combinedAvailableFeed = math.max(0, tonumber(session.remainingFeedLitres) or 0) + math.max(0, tonumber(feedRingSnapshot.currentLitres) or 0)
    if combinedAvailableFeed <= 0 and session.feedExhaustedMessageShown ~= true then
        session.feedExhaustedMessageShown = true
        logInfo("%s pasture and ring-feeder food are exhausted. Load the sheep back into a compatible trailer or add supplementary feed.", getSessionLocationText(session))
        showWarningMessage(string.format("Freeform Pastures: all available food is exhausted in %s. Add feed or load sheep back when ready.", getSessionLocationText(session)))
    elseif combinedAvailableFeed > 0 then
        session.feedExhaustedMessageShown = false
    end
    self:syncPastureWelfareSession(session, false)
end

function DerwenFieldPastures:consoleCommandStart(sheepCount)
    local field, x, _, z, source = getFieldAtPlayer()
    if field == nil then
        logWarning("No field found under current %s position. Stand or drive into an owned planted grass or alfalfa/lucerne field and try again.", tostring(source))
        return "No field found"
    end

    local count = parseNumber(sheepCount, self.DEFAULT_SHEEP_COUNT)
    local ok, result = self:createSession(field, x, z, count)
    if not ok then
        logWarning("Could not start grazing: %s", tostring(result))
        return tostring(result)
    end

    return string.format("Started field grazing on field %s with %d sheep", tostring(result.fieldId), result.sheepCount)
end

function DerwenFieldPastures:consoleCommandStop(fieldId)
    local id = tonumber(fieldId)
    if id == nil then
        local field = getFieldAtPlayer()
        id = getFieldId(field)
    end

    if id == nil then
        logWarning("No field id supplied and no field found under player.")
        return "No field id"
    end

    if self.sessions[id] == nil then
        logWarning("No active grazing session for field %s", tostring(id))
        return "No active session"
    end

    deleteVisualSheep(self.sessions[id])
    self.sessions[id] = nil
    logInfo("Stopped grazing session for field %s", tostring(id))
    return string.format("Stopped field %s", tostring(id))
end


function DerwenFieldPastures:consoleCommandVisualInfo()
    local info = self.visualTemplateInfo or DerwenFieldPastures.visualTemplateInfo
    logInfo("Visual template source=%s", tostring(self.visualTemplateSource or DerwenFieldPastures.visualTemplateSource))

    if info == nil then
        logInfo("No sheep visual template metadata has been loaded yet. Start or restore a grazing session first.")
        return "No visual metadata"
    end

    logInfo("Visual info: source=%s animalConfig=%s visualIndex=%s animationReady=%s animation=%s locomotion=%s animationXml=%s skeleton=%s mesh=%s shader=%s",
        tostring(info.source), tostring(info.animalConfig), tostring(info.visualAnimalIndex), tostring(info.animationReady == true),
        tostring(info.animationFilename), tostring(info.locomotionFilename), tostring(info.animationXmlFilename), tostring(info.skeletonIndex),
        tostring(info.meshIndex), tostring(info.shaderIndex))
    if info.clipCandidates ~= nil then
        logInfo("Visual animation clips: idle=%d graze=%d walk=%d", info.clipCandidates.idle ~= nil and #info.clipCandidates.idle or 0,
            info.clipCandidates.graze ~= nil and #info.clipCandidates.graze or 0, info.clipCandidates.walk ~= nil and #info.clipCandidates.walk or 0)
    end

    local activeAnimations = 0
    local activeVisuals = 0
    for _, session in pairs(self.sessions) do
        if session.visualSheep ~= nil then
            activeVisuals = activeVisuals + #session.visualSheep
            for _, sheep in ipairs(session.visualSheep) do
                if sheep.animationSet ~= nil and sheep.animationSet ~= 0 then
                    activeAnimations = activeAnimations + 1
                end
            end
        end
    end

    logInfo("Visual sessions: visualSheep=%d animatedSheep=%d", activeVisuals, activeAnimations)
    return string.format("visualSheep=%d animatedSheep=%d", activeVisuals, activeAnimations)
end


function DerwenFieldPastures:consoleCommandBenefit(percent)
    local text = tostring(percent or "")
    local value = tonumber(text)
    if value ~= nil and value >= 100 then
        value = value / 100
    end

    setBenefitMultiplier(value or self.benefitMultiplier)
    saveFieldPasturesSettings()
    return getBenefitSettingText()
end

function DerwenFieldPastures:consoleCommandAnimDebug(enabled)
    local text = string.lower(tostring(enabled or ""))
    if text == "on" or text == "true" or text == "1" then
        self.visualAnimationDebug = true
    elseif text == "off" or text == "false" or text == "0" then
        self.visualAnimationDebug = false
    else
        self.visualAnimationDebug = not self.visualAnimationDebug
    end

    DerwenFieldPastures.visualAnimationDebug = self.visualAnimationDebug
    logInfo("Sheep animation debug logging %s", self.visualAnimationDebug and "enabled" or "disabled")
    return self.visualAnimationDebug and "on" or "off"
end

function DerwenFieldPastures:consoleCommandDebug(enabled)
    local text = string.lower(tostring(enabled or ""))
    if text == "on" or text == "true" or text == "1" then
        self.DEBUG = true
    elseif text == "off" or text == "false" or text == "0" then
        self.DEBUG = false
    else
        self.DEBUG = not (self.DEBUG == true)
    end

    DerwenFieldPastures.DEBUG = self.DEBUG == true
    self.visualAnimationDebug = DerwenFieldPastures.DEBUG
    DerwenFieldPastures.visualAnimationDebug = self.visualAnimationDebug

    if not DerwenFieldPastures.DEBUG then
        fpPaddockClearDebug()
    end

    logInfo("Diagnostics %s", DerwenFieldPastures.DEBUG and "enabled" or "disabled")
    return DerwenFieldPastures.DEBUG and "Field Pastures diagnostics enabled" or "Field Pastures diagnostics disabled"
end


function DerwenFieldPastures:consoleCommandVegetation()
    if g_server == nil then
        logWarning("Vegetation rescans are server-authoritative. Run drFPVegetation on the host/server.")
        return "Server only"
    end

    local x, _, z = getPlayerOrVehiclePosition()
    if x == nil or z == nil then
        return "No player position"
    end

    local session = findPaddockSessionAtPosition(self, x, z)
    local polygon = nil
    local areaSqm = nil
    local polygon2D = nil
    local label = "current paddock"
    if session ~= nil and session.polygon ~= nil and #session.polygon >= 3 then
        polygon = session.polygon
        areaSqm = tonumber(session.totalAreaSqm) or fpPaddockPolygonArea(polygon)
        polygon2D = fpPaddockCreateGiantsPolygon(polygon)
        label = getSessionLocationText(session)
    elseif self.lastPaddockScan ~= nil and self.lastPaddockScan.polygon ~= nil and pointInSessionPolygon(x, z, self.lastPaddockScan.polygon) then
        polygon = self.lastPaddockScan.polygon
        areaSqm = tonumber(self.lastPaddockScan.areaSqm) or fpPaddockPolygonArea(polygon)
        polygon2D = fpPaddockCreateGiantsPolygon(polygon)
        label = "last scanned paddock"
    else
        logWarning("No active or recently scanned Freeform paddock contains the player. Run drFPScanPaddock first.")
        return "No paddock found"
    end

    DerwenFieldPastures.vegetationBushLayerCache = nil
    local forage = fpPaddockSampleForage(polygon, areaSqm, polygon2D)
    local profile = DerwenFieldPastures.Vegetation.buildProfile(self, polygon, areaSqm, forage, polygon2D)
    DerwenFieldPastures.Vegetation.logProfile(label, profile)
    logInfo("Vegetation forage sample breakdown %s: grass=%d meadow=%d alfalfa=%d other=%d fruitLayers=%s", label, forage.grassSamples or 0,
        forage.meadowSamples or 0, forage.alfalfaSamples or 0, forage.otherSamples or 0, DerwenFieldPastures.Vegetation.formatCounts(forage.fruitNameSamples))

    if session ~= nil then
        self:applyBrowseProfileToSession(session, profile, true)
        self:syncPastureWelfareSession(session, false)
        self:applySeasonalAvailability(session, session.seasonalAvailabilityInitialised ~= true)
        self:broadcastSessionStart(session)
    elseif self.lastPaddockScan ~= nil then
        self.lastPaddockScan.forage = forage
        self.lastPaddockScan.vegetationProfile = profile
    end

    return string.format("Trees %d, bushes %.1f%%, browse %.0fL, shelter preview %.0f%%", profile.treeCount or 0, (profile.bushRatio or 0) * 100,
        profile.totalBrowseCapacityLitres or 0, (profile.shelterScore or 0) * 100)
end

-- Read the live age curve only on a status request. A mature target is not
-- the expected weight of young stock. Never retain API handles across loads.
function DerwenFieldPastures.logRLRMGrowth(session)
    local api = RealisticLivestockAPI
    if type(api) ~= "table" or type(api.API_VERSION) ~= "number" or api.API_VERSION < 2
        or type(api.isReady) ~= "function" or type(api.describeAnimal) ~= "function" then return end
    local ok, ready = pcall(api.isReady)
    if not ok or not ready then return end

    local count, total, lowest = 0, 0, math.huge
    for _, animal in ipairs(session.storedClusters or {}) do
        local read, info = pcall(api.describeAnimal, animal)
        if read and type(info) == "table" and type(info.weight) == "number" and info.weight >= 0
            and type(info.normalWeight) == "number" and info.normalWeight > 0 and info.normalWeight < math.huge then
            local percent = 100 * info.weight / info.normalWeight
            if percent < math.huge then
                count, total, lowest = count + 1, total + percent, math.min(lowest, percent)
            end
        end
    end
    if count > 0 then
        logInfo("RLRM weight for age (%d animals measured): average=%.1f%% of normal, lowest=%.1f%%", count, total / count, lowest)
    end
end

function DerwenFieldPastures:consoleCommandStatus()
    logInfo("Benefit setting=%s", getBenefitSettingText())
    local seasonal = self:getSeasonalAvailability(nil)
    local monthName = self.MONTH_NAMES[seasonal.period] or tostring(seasonal.period)
    logInfo("Seasonal availability month=%s seasonPeriod=%d progress=%.0f%% daysPerMonth=%d grass=%.0f%% bushBrowse=%.0f%% treeBrowse=%.0f%%",
        monthName, seasonal.seasonPeriod or 0, seasonal.progress * 100, seasonal.daysPerPeriod, seasonal.grassFactor * 100, seasonal.bushFactor * 100, seasonal.treeFactor * 100)
    local count = 0
    for _, session in pairs(self.sessions) do
        count = count + 1
        local currentFruitTypeIndex = session.fruitTypeIndex
        local currentFruitName = session.fruitName
        local currentGrowthState = session.growthState
        if session.originX ~= nil and session.originZ ~= nil and isMapReadyForFieldQueries() then
            local fruitTypeIndex, fruitName, growthState = getFruitInfoAtWorldPosition(session.originX, session.originZ)
            currentFruitTypeIndex = fruitTypeIndex or currentFruitTypeIndex
            currentFruitName = fruitName or currentFruitName
            currentGrowthState = growthState or currentGrowthState
        end

        local windowText, windowReason
        if isPaddockSession(session) then
            windowText = session.grazingPausedByGate == true and "paused - gate open" or "active paddock"
        else
            windowText, windowReason = getCurrentGrazingWindowText(currentFruitName, currentGrowthState, currentFruitTypeIndex)
        end
        local dailyCap, demandSource = self:getSessionDailyFoodDemand(session)
        session.dailyFoodDemandLitres = dailyCap
        session.dailyFoodDemandSource = demandSource
        local fertilityText = tostring(session.grazingBenefitProgress or 0) .. "/" .. tostring(self.FERTILITY_PATCH_REQUIREMENT)
        if session.fertilityApplied == true then
            fertilityText = "applied"
        elseif session.fertilityAttempted == true then
            fertilityText = "pending"
        end

        self:applySeasonalAvailability(session, session.seasonalAvailabilityInitialised ~= true)
        self:ensureSessionFoodPools(session)
        local appliedAnimalFactor = tonumber(session.lastAppliedAnimalFactor)
        local appliedAnimalFactorText = appliedAnimalFactor ~= nil and string.format("%.0f%%", math.max(0, math.min(1, appliedAnimalFactor)) * 100) or "n/a"
        logInfo(("Field=%s area=%.2fha cover=%s growth=%s(%s) mode=%s feedPerHa=%.1fL multiplier=%.2f animals=%d feed=%s remaining=%.1fL "
            .. "grass=%.1f/%.1fL browse=%.1f/%.1fL intakeToday=%.1f/%.1fL animalFactorApplied=%s healthHours=%d grassPatches=%d bushPatches=%d "
            .. "credit=%.1fL fertility=%s fertPatches=%d visuals=%d spread=%.1fm state=%s"), tostring(session.fieldId), session.areaHa or 0,
            tostring(currentFruitName), tostring(currentGrowthState), getGrowthStateName(currentFruitTypeIndex, currentGrowthState),
            tostring(session.grazingMode or "unknown"), tonumber(session.feedLitresPerHa) or 0, tonumber(session.feedMultiplier) or 1,
            session.sheepCount or 0, formatPct(session.feedPercent or 0), session.remainingFeedLitres or 0, session.remainingGrassFeedLitres or 0,
            session.grassFeedLitres or 0, session.remainingBrowseFeedLitres or 0, session.browseFeedLitres or 0, session.dailyIntakeUsedLitres or 0,
            dailyCap, appliedAnimalFactorText, tonumber(session.healthUpdateCount) or 0, session.damagePatches or 0, tonumber(session.bushPatchesDepleted) or 0,
            tonumber(session.bushDepletionCreditLitres) or 0, fertilityText, session.fertilityPatches or 0, session.visualSheepCount or 0, getSessionSearchRadius(session), tostring(windowText))
        if self:isMixedSpeciesSession(session) then
            local mixedSheep, mixedCattle = self:getSessionSpeciesCounts(session)
            logInfo("Mixed species: sheep/goats=%d cattle=%d sheep/goatFood=%.1f/%.1fL cattleFood=%.1f/%.1fL sharedWater=%.1fL/day sharedBeddingWear=%.1fL/day",
                mixedSheep, mixedCattle, tonumber(session.dailySheepIntakeUsedLitres) or 0, tonumber(session.dailySheepFoodDemandLitres) or 0,
                tonumber(session.dailyCattleIntakeUsedLitres) or 0, tonumber(session.dailyCattleFoodDemandLitres) or 0, tonumber(session.dailyWaterDemandLitres) or 0,
                tonumber(session.dailyStrawDemandLitres) or 0)
        end
        local outcome = DerwenFieldPastures.captureGrazingAnimalOutcomeSnapshot(session)
        DerwenFieldPastures.logRLRMGrowth(session)
        local healthText = outcome.averageHealth ~= nil and string.format("%.1f%%", outcome.averageHealth * 100) or "n/a"
        local weightText = outcome.averageWeightKg ~= nil and string.format("%.2fkg", outcome.averageWeightKg) or "n/a"
        local thresholdText = outcome.averageHealthThreshold ~= nil and string.format("%.0f%%", outcome.averageHealthThreshold * 100) or "n/a"
        local geneticProductivityText = outcome.averageGeneticProductivity ~= nil and string.format("%.0f%%", outcome.averageGeneticProductivity * 100) or "n/a"
        local pastureLimitedPotentialText = outcome.averageGeneticProductivity ~= nil and string.format("%.0f%%", outcome.averageGeneticProductivity * math.max(0,
            math.min(1, tonumber(session.lastAnimalFactor) or 1)) * 100) or "n/a"
        logInfo(("Animal environment: food=%.0f%% welfareAdjustedFood=%.0f%% water=%.0f%% final=%.0f%% applied=%s authority=%s avgHealth=%s "
            .. "avgWeight=%s healthThreshold=%s geneticProductivity=%s pastureLimitedGeneticPotential=%s"), (tonumber(session.lastFoodSupplyFactor) or 1) * 100,
            (tonumber(session.lastWelfareAdjustedFoodFactor) or tonumber(session.lastFoodSupplyFactor) or 1) * 100, (tonumber(session.lastWaterSupplyFactor) or 1) * 100,
            (tonumber(session.lastAnimalFactor) or 1) * 100, appliedAnimalFactorText, tostring(outcome.authority or "unknown"), healthText,
            weightText, thresholdText, geneticProductivityText, pastureLimitedPotentialText)
        logInfo(("Native livestock food demand=%.1f L/day source=%s sustainableOutlook=%.1f days equivalents=%.2f baseCapacity=%d safeCapacity=%d "
            .. "stockingLoad=%.0f%% groundPressure=%.0f%% foragePressure=%.0f%% overallPressure=%.0f%%"), dailyCap, tostring(demandSource),
            tonumber(session.sustainableGrazingDaysRemaining) or 0, tonumber(session.standardSheepEquivalents) or 0,
            math.floor((tonumber(session.baseOutdoorCapacity) or tonumber(session.recommendedMaxAnimals) or 0) + 0.5),
            math.floor((tonumber(session.recommendedMaxAnimals) or 0) + 0.5), (tonumber(session.physicalStockingRatio) or 0) * 100,
            (tonumber(session.groundPressure) or 0) * 100, (tonumber(session.foragePressure) or 0) * 100, (tonumber(session.grazingPressure) or 0) * 100)
        local weatherDemand = self:getWeatherDemandSnapshot(session)
        logInfo("Weather demand: temperature=%.1fC food=x%.2f waterTemp=x%.2f wetForage=x%.2f water=x%.2f precipitation=%s %.2fmm/h surfaceWetness=%.0f%% source=%s api=%s bridge=%s",
            tonumber(weatherDemand.temperatureC) or 15, tonumber(weatherDemand.foodMultiplier) or 1, tonumber(weatherDemand.waterTemperatureMultiplier) or 1,
            tonumber(weatherDemand.wetForageMultiplier) or 1, tonumber(weatherDemand.waterMultiplier) or 1, tostring(weatherDemand.precipitationLabel or "dry"),
            tonumber(weatherDemand.precipitationRateMMH) or 0, (tonumber(weatherDemand.surfaceWetness01) or 0) * 100,
            tostring(weatherDemand.precipitationSource or "none"), tostring(weatherDemand.precipitationSourceDetail or "n/a"), tostring(weatherDemand.rwsmBridgeVersion or "n/a"))
        local strawBaseDemand, strawBaseDemandSource = self:getSessionDailyStrawDemand(session)
        local beddingEnvironment = self:getBeddingEnvironmentSnapshot(session)
        local strawDemand = strawBaseDemand * beddingEnvironment.wearMultiplier
        self:updateBeddingDerivedState(session, strawDemand, beddingEnvironment)
        session.dailyStrawBaseDemandLitres = strawBaseDemand
        session.dailyStrawDemandLitres = strawDemand
        session.dailyStrawDemandSource = string.format("usable bedding wear: %s; environment x%.2f", tostring(strawBaseDemandSource), beddingEnvironment.wearMultiplier)
        logInfo(("Optional bedding: state=%s usable=%.1fL applied=%.1fL baleReserve=%.1fL/%d bale(s) baseWear=%.1fL/day effectiveWear=%.1fL/day "
            .. "x%.2f wet=%.0f%% condition=%.0f%% shelter=%.0f%% poachingMitigationSignal=%.0f%% shelterBonusSignal=%.0f%% usedToday=%.1fL "
            .. "totalAdded=%.1fL totalUsed=%.1fL baleUsed=%.1fL source=%s"), tostring(session.beddingState or "None"), tonumber(session.beddingUsableLitres) or 0,
            tonumber(session.strawLitres) or 0, tonumber(session.strawBaleReserveLitres) or 0, tonumber(session.strawBaleCount) or 0, strawBaseDemand,
            strawDemand, beddingEnvironment.wearMultiplier, beddingEnvironment.wetness * 100, beddingEnvironment.condition * 100,
            beddingEnvironment.shelter * 100, (tonumber(session.beddingPoachingMitigation) or 0) * 100, (tonumber(session.beddingShelterBonus) or 0) * 100,
            tonumber(session.dailyStrawUsedLitres) or 0, tonumber(session.totalStrawAddedLitres) or 0, tonumber(session.totalStrawUsedLitres) or 0,
            tonumber(session.totalStrawBaleUsedLitres) or 0, tostring(session.dailyStrawDemandSource))
        logInfo(("Pasture Welfare ground state: condition=%.0f%% rawWetness=%.0f%% normalisedWetness=%.0f%% effectiveWetness=%.0f%% source=%s "
            .. "drainage=%.0f%% poaching=%.0f%% groundSuitability=%.0f%%"), (tonumber(session.spwCondition) or 0) * 100,
            (tonumber(session.spwRawWetness) or tonumber(session.spwWetness) or 0) * 100, (tonumber(session.spwNormalisedWetness) or tonumber(session.spwWetness) or 0) * 100,
            (tonumber(session.spwWetness) or 0) * 100, tostring(session.spwWetnessSource or "unknown"), (tonumber(session.spwDrainage) or 0) * 100,
            (tonumber(session.spwPoaching) or 0) * 100, (tonumber(session.spwGroundSuitabilityFactor) or 1) * 100)
        local equivalentBreakdown = session.spwAnimalEquivalentBreakdown
        if type(equivalentBreakdown) == "table" and #equivalentBreakdown > 0 then
            logInfo("Pasture Welfare standard-sheep-equivalent breakdown (%d animal entr%s):", #equivalentBreakdown, #equivalentBreakdown == 1 and "y" or "ies")
            local diagnosticTotal = 0
            for index, row in ipairs(equivalentBreakdown) do
                local weightText = row.weightKg ~= nil and string.format("%.1fkg", tonumber(row.weightKg) or 0) or "n/a"
                local targetText = row.targetWeightKg ~= nil and string.format("%.1fkg", tonumber(row.targetWeightKg) or 0) or "n/a"
                local nameText = tostring(row.name or "")
                if nameText == "" then nameText = "unnamed" end
                local idText = tostring(row.uniqueId or "")
                if idText == "" then idText = "n/a" end
                local flags = ""
                if row.isPregnant == true then flags = flags .. " pregnant" end
                if row.isLactating == true then flags = flags .. " lactating" end
                diagnosticTotal = diagnosticTotal + math.max(0, tonumber(row.equivalent) or 0)
                logInfo(("  SSE[%02d] subtype=%s name=%s id=%s age=%.1fmo gender=%s weight=%s target=%s ref=%.0fkg count=%.0f factor=%.3f "
                    .. "equivalent=%.3f source=%s demand=%.1fL/day (%s)%s"), index, tostring(row.subTypeName or "UNKNOWN"), nameText, idText,
                    tonumber(row.ageMonths) or 0, tostring(row.gender or "unknown"), weightText, targetText, tonumber(row.referenceWeightKg) or 0,
                    tonumber(row.count) or 0, tonumber(row.factor) or 0, tonumber(row.equivalent) or 0, tostring(row.source or "unknown"),
                    tonumber(row.dailyFoodDemandLitres) or 0, tostring(row.dailyFoodDemandSource or "unknown"), flags)
            end
            logInfo("  SSE total=%.3f (snapshot=%.3f)", diagnosticTotal, tonumber(session.standardSheepEquivalents) or 0)
        else
            logInfo("Pasture Welfare standard-sheep-equivalent breakdown unavailable; using aggregate equivalents=%.3f", tonumber(session.standardSheepEquivalents) or 0)
        end
        if session.vegetationProfile ~= nil then
            DerwenFieldPastures.Vegetation.logProfile(getSessionLocationText(session), session.vegetationProfile)
        end
        if windowReason ~= nil then
            logInfo("Field %s note: %s Load-back remains available with a compatible livestock trailer.", tostring(session.fieldId), tostring(windowReason))
        end
    end

    if count == 0 then
        logInfo("No active grazing sessions")
    end

    return string.format("%d active grazing session(s)", count)
end

function DerwenFieldPastures:consoleCommandAnimalStatus()
    local sessionCount = 0
    local animalCount = 0

    for _, session in pairs(self.sessions) do
        sessionCount = sessionCount + 1
        local snapshot = DerwenFieldPastures.captureGrazingAnimalOutcomeSnapshot(session)
        animalCount = animalCount + (tonumber(snapshot.animalCount) or 0)

        local foodFactor = math.max(0, math.min(1, tonumber(session.lastFoodSupplyFactor) or 1))
        local welfareFactor = math.max(0, math.min(1, tonumber(session.lastWelfareAdjustedFoodFactor) or foodFactor))
        local waterFactor = math.max(0, math.min(1, tonumber(session.lastWaterSupplyFactor) or 1))
        local finalFactor = math.max(0, math.min(1, tonumber(session.lastAnimalFactor) or (welfareFactor * waterFactor)))
        local appliedFactor = tonumber(session.lastAppliedAnimalFactor)
        local appliedText = appliedFactor ~= nil and string.format("%.1f%%", math.max(0, math.min(1, appliedFactor)) * 100) or "n/a"
        local pendingHours = math.max(0, tonumber(session.healthPendingHours) or 0)
        local pendingFactor = pendingHours > 0 and math.max(0, math.min(1, (tonumber(session.healthPendingFactorHours) or 0) / pendingHours)) or nil
        local pendingText = pendingFactor ~= nil and string.format("%.1f%% over %.2fh", pendingFactor * 100, pendingHours) or "none"

        logInfo("Animal factor %s: food=%.1f%% welfareAdjustedFood=%.1f%% water=%.1f%% final=%.1f%% lastApplied=%s pending=%s authority=%s animals=%d healthUpdates=%d",
            getSessionLocationText(session), foodFactor * 100, welfareFactor * 100, waterFactor * 100, finalFactor * 100, appliedText, pendingText,
            tostring(snapshot.authority or "unknown"), tonumber(snapshot.animalCount) or 0, tonumber(session.healthUpdateCount) or 0)

        if session.lastHealthBeforeFactor ~= nil and session.lastHealthAfterFactor ~= nil then
            logInfo("  Last health application: health %.1f%% -> %.1f%% (%+.2f pp), weight %s -> %s, threshold=%s", session.lastHealthBeforeFactor * 100,
                session.lastHealthAfterFactor * 100, (tonumber(session.lastHealthDeltaFactor) or 0) * 100, session.lastWeightBeforeKg ~= nil
                and string.format("%.2fkg", session.lastWeightBeforeKg) or "n/a", session.lastWeightAfterKg ~= nil and string.format("%.2fkg",
                session.lastWeightAfterKg) or "n/a", session.lastAverageHealthThreshold ~= nil and string.format("%.1f%%", session.lastAverageHealthThreshold * 100) or "n/a")
        else
            logInfo("  Last health application: waiting for the first completed animal-health hour")
        end

        for index, cluster in ipairs(session.storedClusters or {}) do
            local count = DerwenFieldPastures.getGrazingAnimalCount(cluster)
            local authority = DerwenFieldPastures.getGrazingAnimalAuthority(cluster)
            local health = DerwenFieldPastures.getGrazingAnimalHealthFactor(cluster)
            local weight = DerwenFieldPastures.getGrazingAnimalWeightKg(cluster)
            local threshold = DerwenFieldPastures.getGrazingAnimalHealthThreshold(cluster)
            local productivity = DerwenFieldPastures.getGrazingAnimalGeneticProductivity(cluster)
            local potential = productivity ~= nil and productivity * finalFactor or nil
            local id = cluster ~= nil and (cluster.uniqueId or cluster.id or cluster.animalId) or nil
            local name = cluster ~= nil and (cluster.name or cluster.nickname) or nil

            logInfo("  Animal[%02d] authority=%s id=%s name=%s subtype=%s count=%d health=%s weight=%s threshold=%s geneticProductivity=%s pastureLimitedGeneticPotential=%s",
                index, authority, tostring(id or "n/a"), tostring(name or "n/a"), DerwenFieldPastures.getGrazingAnimalSubTypeName(cluster), count,
                health ~= nil and string.format("%.1f%%", health * 100) or "n/a", weight ~= nil and string.format("%.2fkg", weight) or "n/a",
                threshold ~= nil and string.format("%.1f%%", threshold * 100) or "n/a", productivity ~= nil and string.format("%.1f%%",
                productivity * 100) or "n/a", potential ~= nil and string.format("%.1f%%", potential * 100) or "n/a")
        end

        if snapshot.averageGeneticProductivity ~= nil then
            logInfo(("  RLRM productivity note: geneticProductivity remains animal-owned and unchanged; pastureLimitedGeneticPotential is "
                .. "diagnostic only, not a written RLRM stat or final wool/milk output."))
        end
    end

    if sessionCount == 0 then
        logInfo("No active grazing sessions")
    end

    return string.format("%d active grazing session(s), %d animal(s)", sessionCount, animalCount)
end

function DerwenFieldPastures:consoleCommandProductionStatus(mode)
    local reset = tostring(mode or ""):lower() == "reset"
    local sessionCount = 0
    local outputAnimalCount = 0

    for _, session in pairs(self.sessions) do
        sessionCount = sessionCount + 1
        if reset then
            session.virtualProductionByFillType = {}
            session.virtualProductionElapsedHours = 0
        end

        local foodFactor = math.max(0, math.min(1, tonumber(session.lastFoodSupplyFactor) or 1))
        local welfareFactor = math.max(0, math.min(1, tonumber(session.lastWelfareAdjustedFoodFactor) or foodFactor))
        local waterFactor = math.max(0, math.min(1, tonumber(session.lastWaterSupplyFactor) or 1))
        local finalFactor = math.max(0, math.min(1, tonumber(session.lastAnimalFactor) or (welfareFactor * waterFactor)))
        local snapshot = DerwenFieldPastures.captureGrazingProductionSnapshot(session, finalFactor)
        outputAnimalCount = outputAnimalCount + (tonumber(snapshot.outputAnimalCount) or 0)
        session.lastProductionSnapshot = snapshot

        logInfo("Production validation %s: authority=%s animals=%d outputAnimals=%d food=%.1f%% welfareAdjustedFood=%.1f%% water=%.1f%% final=%.1f%% accumulatedGameHours=%.2f%s",
            getSessionLocationText(session), tostring(snapshot.authority or "none"), tonumber(snapshot.animalCount) or 0, tonumber(snapshot.outputAnimalCount) or 0,
            foodFactor * 100, welfareFactor * 100, waterFactor * 100, finalFactor * 100, tonumber(session.virtualProductionElapsedHours) or 0, reset and " [accumulator reset]" or "")
        logInfo("  Read-only validation: RLRM owns animal output/genetics; Freeform writes no pallets, FillUnits or RLRM productivity values.")

        local rows = {}
        for key, row in pairs(snapshot.byFillType or {}) do
            rows[#rows + 1] = {key = key, row = row}
        end
        table.sort(rows, function(a, b)
            return tostring(a.row.fillTypeName or a.key) < tostring(b.row.fillTypeName or b.key)
        end)

        if #rows == 0 then
            logInfo("  No RLRM 'pallets' product output is exposed by the animals in this pasture.")
        else
            for _, entry in ipairs(rows) do
                local key = entry.key
                local row = entry.row
                local accumulator = session.virtualProductionByFillType ~= nil and session.virtualProductionByFillType[key] or nil
                local accumulated = accumulator ~= nil and math.max(0, tonumber(accumulator.litres) or 0) or 0
                logInfo("  %s: rawRLRM=%.4f L/h effectiveNow=%.4f L/h projected100=%.4f L/h projected50=%.4f L/h projected0=0.0000 L/h virtualAccumulated=%.3f L",
                    tostring(row.fillTypeName or key), tonumber(row.rawLitresPerHour) or 0, tonumber(row.effectiveLitresPerHour) or 0,
                    tonumber(row.rawLitresPerHour) or 0, (tonumber(row.rawLitresPerHour) or 0) * 0.5, accumulated)
            end

            for _, animal in ipairs(snapshot.animals or {}) do
                logInfo("    Animal[%02d] subtype=%s count=%d product=%s rawRLRM=%.4f L/h geneticProductivity=%s", tonumber(animal.index) or 0,
                    tostring(animal.subTypeName or "UNKNOWN"), tonumber(animal.count) or 0, tostring(animal.fillTypeName or "PALLETS"),
                    tonumber(animal.rawLitresPerHour) or 0, animal.geneticProductivity ~= nil and string.format("%.1f%%", animal.geneticProductivity * 100) or "n/a")
            end
        end
    end

    if sessionCount == 0 then
        logInfo("No active grazing sessions")
    end

    return string.format("%d active grazing session(s), %d RLRM product-output animal(s)", sessionCount, outputAnimalCount)
end

function DerwenFieldPastures:consoleCommandWhyNot()
    local trailer = getFirstLivestockTrailerNearPlayer(true)
    local x, y, z, source = nil, nil, nil, "player"

    if trailer ~= nil and trailer.rootNode ~= nil and trailer.rootNode ~= 0 then
        x, y, z = getWorldTranslation(trailer.rootNode)
        source = "nearest livestock trailer"
    else
        x, y, z, source = getPlayerOrVehiclePosition()
    end

    if x == nil or z == nil then
        logInfo("Freeform Pastures check: no player or trailer position found.")
        return "No position"
    end

    local field = getFieldObjectAtWorldPosition(x, z)
    local fieldId = getFieldId(field)
    local owned, ownerFarmId, currentFarmId = isOwnedByCurrentFarm(x, z)
    local fruitTypeIndex, fruitName, growthState = getFruitInfoAtWorldPosition(x, z)
    local period = getCurrentSeasonPeriod()
    local paddockSession = findPaddockSessionAtPosition(self, x, z)
    local session = paddockSession or (fieldId ~= nil and self.sessions[fieldId] or nil)

    logInfo("Freeform Pastures check: source=%s field=%s owned=%s ownerFarmId=%s currentFarmId=%s cover=%s(%s) growth=%s(%s) period=%s",
        tostring(source), tostring(fieldId or "none"), tostring(owned), tostring(ownerFarmId), tostring(currentFarmId), tostring(fruitName),
        tostring(fruitTypeIndex), tostring(growthState), getGrowthStateName(fruitTypeIndex, growthState), tostring(period))

    if session ~= nil and session.storedClusters ~= nil and #session.storedClusters > 0 then
        if trailer ~= nil then
            local storedCount = tonumber(session.sheepCount) or 0
            logInfo("Freeform Pastures check: load-back should be available. %s has %d %s stored in an active grazing session.",
                getSessionLocationText(session), storedCount, self:getSessionAnimalLabel(session, storedCount))
        else
            local storedCount = tonumber(session.sheepCount) or 0
            logInfo("Freeform Pastures check: %s has %d %s stored in an active grazing session, but no compatible livestock trailer was found nearby.",
                getSessionLocationText(session), storedCount, self:getSessionAnimalLabel(session, storedCount))
        end
        return "Load-back available"
    end

    if trailer == nil then
        logInfo("Freeform Pastures check: no compatible livestock trailer found nearby.")
        return "No livestock trailer"
    end

    local clusters = getClustersFromTrailer(trailer)
    if clusters == nil or #clusters == 0 or getAnimalCountFromClusters(clusters) <= 0 then
        logInfo("Freeform Pastures check: livestock trailer found, but it has no supported animals loaded.")
        return "Trailer empty"
    end

    if not owned then
        logInfo("Freeform Pastures check: unload is blocked because this location is not owned by the current farm.")
        return "Land not owned"
    end

    if fieldId ~= nil then
        local allowed, reason = validateGrazingWindow(fruitName, growthState, fruitTypeIndex)
        if allowed then
            logInfo("Freeform Pastures check: supported open-field unload is available here.")
            return "Field unload available"
        end
        logInfo("Freeform Pastures check: this cover is not supported as an open field (%s), but an owned secure fenced paddock can be scanned and used here.", tostring(reason))
    else
        logInfo("Freeform Pastures check: no field is required here; an owned secure fenced paddock can be scanned and used.")
    end

    return "Paddock scan available"
end

function DerwenFieldPastures:consoleCommandGrazeNow()
    local count = 0
    for _, session in pairs(self.sessions) do
        self:processGrazingTick(session, self.GRAZE_INTERVAL_MS)
        count = count + 1
    end
    return string.format("Forced grazing tick on %d session(s)", count)
end

local function getAnimalTrailerDebug(vehicle)
    if vehicle == nil then
        return nil
    end

    local spec = vehicle.spec_livestockTrailer or vehicle.spec_animalTransport or vehicle.spec_animalTrailer
    if spec == nil then
        return nil
    end

    local info = {
        vehicleName = vehicle.getName ~= nil and vehicle:getName() or tostring(vehicle.configFileName or vehicle.xmlFilename or vehicle),
        specName = vehicle.spec_livestockTrailer ~= nil and "spec_livestockTrailer" or (vehicle.spec_animalTransport ~= nil and "spec_animalTransport" or "spec_animalTrailer"),
        numAnimals = nil,
        currentAnimalType = nil,
        clusters = nil,
        supportsSheep = nil,
        supportsCattle = nil
    }

    if vehicle.getNumOfAnimals ~= nil then
        local ok, num = pcall(vehicle.getNumOfAnimals, vehicle)
        if ok then info.numAnimals = num end
    elseif spec.getNumOfAnimals ~= nil then
        local ok, num = pcall(spec.getNumOfAnimals, spec)
        if ok then info.numAnimals = num end
    end

    if vehicle.getCurrentAnimalType ~= nil then
        local ok, animalType = pcall(vehicle.getCurrentAnimalType, vehicle)
        if ok then info.currentAnimalType = animalType end
    end

    if spec.clusterSystem ~= nil and spec.clusterSystem.getClusters ~= nil then
        local ok, clusters = pcall(spec.clusterSystem.getClusters, spec.clusterSystem)
        if ok and clusters ~= nil then
            info.clusters = #clusters
        end
    elseif vehicle.getClusters ~= nil then
        local ok, clusters = pcall(vehicle.getClusters, vehicle)
        if ok and clusters ~= nil then
            info.clusters = #clusters
        end
    end

    if AnimalType ~= nil and vehicle.getSupportsAnimalType ~= nil then
        if AnimalType.SHEEP ~= nil then
            local ok, supported = pcall(vehicle.getSupportsAnimalType, vehicle, AnimalType.SHEEP)
            if ok then info.supportsSheep = supported end
        end
        if AnimalType.COW ~= nil then
            local ok, supported = pcall(vehicle.getSupportsAnimalType, vehicle, AnimalType.COW)
            if ok then info.supportsCattle = supported end
        end
    end

    return info
end

local function addVehicleAndAttached(list, seen, vehicle, depth)
    if vehicle == nil or seen[vehicle] then
        return
    end

    seen[vehicle] = true
    table.insert(list, vehicle)

    if depth ~= nil and depth <= 0 then
        return
    end

    if vehicle.getAttachedImplements ~= nil then
        local ok, implements = pcall(vehicle.getAttachedImplements, vehicle)
        if ok and implements ~= nil then
            for _, impl in ipairs(implements) do
                if impl.object ~= nil then
                    addVehicleAndAttached(list, seen, impl.object, (depth or 4) - 1)
                end
            end
        end
    end
end

function DerwenFieldPastures:addMissionVehicleGraph(list, seen, depth)
    if g_currentMission == nil then
        return 0, 0
    end

    local before = #list
    local vehicleSystemCount = 0
    local legacyMissionCount = 0

    -- FS25 VehicleSystem is the authoritative owner of loaded vehicles.
    -- g_currentMission.vehicles may be absent/empty even while vehicles exist.
    local vehicleSystem = g_currentMission.vehicleSystem
    if vehicleSystem ~= nil and type(vehicleSystem.vehicles) == "table" then
        for _, vehicle in pairs(vehicleSystem.vehicles) do
            vehicleSystemCount = vehicleSystemCount + 1
            addVehicleAndAttached(list, seen, vehicle, depth or 8)
        end
    end

    -- Retain the legacy mission table only as a compatibility fallback.
    if type(g_currentMission.vehicles) == "table" then
        for _, vehicle in pairs(g_currentMission.vehicles) do
            legacyMissionCount = legacyMissionCount + 1
            addVehicleAndAttached(list, seen, vehicle, depth or 8)
        end
    end

    return #list - before, vehicleSystemCount, legacyMissionCount
end

local function getCurrentVehicleSafe()
    if g_currentMission ~= nil and g_currentMission.controlledVehicle ~= nil then
        return g_currentMission.controlledVehicle, "g_currentMission.controlledVehicle"
    end

    if g_currentMission ~= nil and g_currentMission.player ~= nil then
        if g_currentMission.player.getCurrentVehicle ~= nil then
            local ok, vehicle = pcall(g_currentMission.player.getCurrentVehicle, g_currentMission.player)
            if ok and vehicle ~= nil then
                return vehicle, "g_currentMission.player:getCurrentVehicle"
            end
        end

        if g_currentMission.player.currentVehicle ~= nil then
            return g_currentMission.player.currentVehicle, "g_currentMission.player.currentVehicle"
        end

        if g_currentMission.player.controlledVehicle ~= nil then
            return g_currentMission.player.controlledVehicle, "g_currentMission.player.controlledVehicle"
        end
    end

    if g_localPlayer ~= nil then
        if g_localPlayer.getCurrentVehicle ~= nil then
            local ok, vehicle = pcall(g_localPlayer.getCurrentVehicle, g_localPlayer)
            if ok and vehicle ~= nil then
                return vehicle, "g_localPlayer:getCurrentVehicle"
            end
        end

        if g_localPlayer.currentVehicle ~= nil then
            return g_localPlayer.currentVehicle, "g_localPlayer.currentVehicle"
        end

        if g_localPlayer.controlledVehicle ~= nil then
            return g_localPlayer.controlledVehicle, "g_localPlayer.controlledVehicle"
        end
    end

    return nil, "none"
end

local function addNearbyVehicles(list, seen, radius)
    local x, _, z = getPlayerOrVehiclePosition()
    if x == nil or z == nil or g_currentMission == nil then
        return 0
    end

    local candidates, candidateSeen = {}, {}
    DerwenFieldPastures:addMissionVehicleGraph(candidates, candidateSeen, 4)

    local added = 0
    local maxDistSq = (radius or 30) * (radius or 30)

    for _, vehicle in ipairs(candidates) do
        if vehicle ~= nil and vehicle.rootNode ~= nil and vehicle.rootNode ~= 0 then
            local vx, _, vz = getWorldTranslation(vehicle.rootNode)
            local dx = vx - x
            local dz = vz - z
            if dx * dx + dz * dz <= maxDistSq then
                local before = #list
                addVehicleAndAttached(list, seen, vehicle, 4)
                added = added + (#list - before)
            end
        end
    end

    return added
end


local function getClusterAnimalCount(cluster)
    if cluster == nil then
        return 0
    end

    if type(cluster.getNumAnimals) == "function" then
        local ok, result = pcall(cluster.getNumAnimals, cluster)
        if ok and result ~= nil then
            return tonumber(result) or 1
        end
    end

    if cluster.isIndividual == true then
        return 1
    end

    return tonumber(cluster.numAnimals or cluster.numAnimalsTotal or cluster.numAnimalsLoaded or cluster.count or 1) or 1
end

function getClusterDebugText(cluster)
    if cluster == nil then
        return "nil"
    end

    local parts = {}
    local keys = {"numAnimals", "subTypeIndex", "animalTypeIndex", "age", "health", "fitness", "id", "idFull"}
    for _, key in ipairs(keys) do
        if cluster[key] ~= nil then
            table.insert(parts, string.format("%s=%s", key, tostring(cluster[key])))
        end
    end

    if #parts == 0 then
        return tostring(cluster)
    end

    return table.concat(parts, ",")
end

getClustersFromTrailer = function(vehicle)
    if vehicle == nil then
        return nil, nil
    end

    local spec = vehicle.spec_livestockTrailer or vehicle.spec_animalTransport or vehicle.spec_animalTrailer
    if spec == nil then
        return nil, nil
    end

    if spec.clusterSystem ~= nil and spec.clusterSystem.getClusters ~= nil then
        local ok, clusters = pcall(spec.clusterSystem.getClusters, spec.clusterSystem)
        if ok then
            return clusters, spec.clusterSystem
        end
    end

    if vehicle.getClusters ~= nil then
        local ok, clusters = pcall(vehicle.getClusters, vehicle)
        if ok then
            return clusters, spec.clusterSystem
        end
    end

    return nil, spec.clusterSystem
end

function getAnimalCountFromClusters(clusters)
    local count = 0
    if clusters ~= nil then
        for _, cluster in ipairs(clusters) do
            count = count + getClusterAnimalCount(cluster)
        end
    end
    return count
end

local function getTrailerCapacityInfo(vehicle, animalTypeOverride)
    local current = 0
    local max = nil

    if vehicle ~= nil and vehicle.getNumOfAnimals ~= nil then
        local ok, result = pcall(vehicle.getNumOfAnimals, vehicle)
        if ok and result ~= nil then current = tonumber(result) or 0 end
    end

    if vehicle ~= nil and vehicle.getMaxNumOfAnimals ~= nil then
        local animalTypesToTry = {}

        if animalTypeOverride ~= nil then
            table.insert(animalTypesToTry, animalTypeOverride)
        end

        if vehicle.getCurrentAnimalType ~= nil then
            local okType, animalType = pcall(vehicle.getCurrentAnimalType, vehicle)
            if okType and animalType ~= nil then
                table.insert(animalTypesToTry, animalType)
            end
        end

        for _, animalType in ipairs(animalTypesToTry) do
            local okMax, result = pcall(vehicle.getMaxNumOfAnimals, vehicle, animalType)
            if okMax and result ~= nil then
                local numeric = tonumber(result)
                if numeric ~= nil and numeric > 0 then
                    max = numeric
                    break
                end
            end
        end
    end

    return current, max
end

function DerwenFieldPastures:getAnimalTypeDisplayLabel(animalTypeIndex)
    local label = self:getAnimalLabelForType(animalTypeIndex, 2)
    if label == nil or label == "" then return "Animals" end
    return string.upper(string.sub(label, 1, 1)) .. string.sub(label, 2)
end

function DerwenFieldPastures:getSessionLoadAnimalTypeOptions(session, trailer)
    local options = {}
    local seen = {}
    if session == nil or trailer == nil then return options end

    for _, cluster in ipairs(session.storedClusters or {}) do
        local animalTypeIndex = tonumber(self:getClusterAnimalTypeIndex(cluster))
        if animalTypeIndex ~= nil and self:isSupportedPastureAnimalTypeIndex(animalTypeIndex) and not seen[animalTypeIndex] then
            local animalType = getAnimalTypeFromCluster(cluster)
            local compatible = true
            if trailer.getMaxNumOfAnimals ~= nil and animalType ~= nil then
                local _, maxAnimals = getTrailerCapacityInfo(trailer, animalType)
                compatible = maxAnimals ~= nil and maxAnimals > 0
            end
            if compatible then
                local count = 0
                for _, storedCluster in ipairs(session.storedClusters or {}) do
                    if tonumber(self:getClusterAnimalTypeIndex(storedCluster)) == animalTypeIndex then
                        count = count + getClusterAnimalCount(storedCluster)
                    end
                end
                options[#options + 1] = {
                    animalTypeIndex = animalTypeIndex,
                    animalType = animalType,
                    count = count,
                    label = self:getAnimalTypeDisplayLabel(animalTypeIndex)
                }
                seen[animalTypeIndex] = true
            end
        end
    end

    table.sort(options, function(a, b)
        return tostring(a.label) < tostring(b.label)
    end)
    return options
end

function DerwenFieldPastures:getSelectedLoadAnimalTypeIndex(trailer, session)
    local options = self:getSessionLoadAnimalTypeOptions(session, trailer)
    if #options == 0 then return nil, options end
    if #options == 1 then
        return options[1].animalTypeIndex, options
    end

    local trailerNode = trailer ~= nil and trailer.rootNode or nil
    local sessionKey = session ~= nil and session.fieldId or nil
    local selectionValid = tonumber(self.selectedLoadTrailerNode) == tonumber(trailerNode)
        and tonumber(self.selectedLoadSessionKey) == tonumber(sessionKey)

    if selectionValid then
        for _, option in ipairs(options) do
            if tonumber(option.animalTypeIndex) == tonumber(self.selectedLoadAnimalTypeIndex) then
                return option.animalTypeIndex, options
            end
        end
    end

    self.selectedLoadTrailerNode = trailerNode
    self.selectedLoadSessionKey = sessionKey
    self.selectedLoadAnimalTypeIndex = options[1].animalTypeIndex
    return self.selectedLoadAnimalTypeIndex, options
end

function DerwenFieldPastures:cycleSelectedLoadAnimalType(direction)
    local mode, trailer, _, session = self:getCurrentActionState()
    if mode ~= "loadPaddock" and mode ~= "loadField" then return end
    if trailer == nil or session == nil or not self:isMixedSpeciesSession(session) then return end

    local trailerClusters = select(1, getClustersFromTrailer(trailer)) or {}
    if getAnimalCountFromClusters(trailerClusters) > 0 then return end

    local selectedTypeIndex, options = self:getSelectedLoadAnimalTypeIndex(trailer, session)
    if #options <= 1 then return end

    local selectedIndex = 1
    for index, option in ipairs(options) do
        if tonumber(option.animalTypeIndex) == tonumber(selectedTypeIndex) then
            selectedIndex = index
            break
        end
    end
    selectedIndex = ((selectedIndex - 1 + (direction or 1)) % #options) + 1
    self.selectedLoadAnimalTypeIndex = options[selectedIndex].animalTypeIndex
    self.selectedLoadTrailerNode = trailer.rootNode
    self.selectedLoadSessionKey = session.fieldId
    showInfoMessage(string.format("Freeform Pastures: selected %s for loading.", options[selectedIndex].label))
    self:updateActionEventState()
end

function DerwenFieldPastures:onPreviousAnimalTypeAction()
    self:cycleSelectedLoadAnimalType(-1)
end

function DerwenFieldPastures:onNextAnimalTypeAction()
    self:cycleSelectedLoadAnimalType(1)
end

function DerwenFieldPastures:registerAnimalTypeSelectorActionEvents()
    if g_inputBinding == nil or InputAction == nil then return end

    -- GIANTS may rebuild global player action events more than once as input
    -- contexts change. Keep this registration idempotent so stale selector
    -- events cannot survive in the F1 help list.
    for _, eventId in ipairs(self.animalTypeSelectorActionEventIds or {}) do
        if eventId ~= nil then
            g_inputBinding:removeActionEvent(eventId)
        end
    end
    self.animalTypeSelectorActionEventIds = {}

    local definitions = {
        { action = InputAction.DerwenFieldPasturesPreviousAnimalType, callback = DerwenFieldPastures.onPreviousAnimalTypeAction, text = "Previous animal type" },
        { action = InputAction.DerwenFieldPasturesNextAnimalType, callback = DerwenFieldPastures.onNextAnimalTypeAction, text = "Next animal type" }
    }
    for _, definition in ipairs(definitions) do
        if definition.action ~= nil then
            local _, eventId = g_inputBinding:registerActionEvent(definition.action, DerwenFieldPastures, definition.callback, false, true, false, true, nil, false)
            if eventId ~= nil then
                setActionEventVisible(eventId, false, definition.text)
                self.animalTypeSelectorActionEventIds[#self.animalTypeSelectorActionEventIds + 1] = eventId
            end
        end
    end
end

function DerwenFieldPastures:updateAnimalTypeSelectorActionEvents(mode, trailer, session)
    local showSelector = false
    local selectedTypeIndex = nil
    local options = {}
    if (mode == "loadPaddock" or mode == "loadField") and trailer ~= nil and session ~= nil and self:isMixedSpeciesSession(session) then
        local trailerClusters = select(1, getClustersFromTrailer(trailer)) or {}
        if getAnimalCountFromClusters(trailerClusters) == 0 then
            selectedTypeIndex, options = self:getSelectedLoadAnimalTypeIndex(trailer, session)
            showSelector = selectedTypeIndex ~= nil and #options > 1
        end
    end

    local selectedLabel = selectedTypeIndex ~= nil and self:getAnimalTypeDisplayLabel(selectedTypeIndex) or nil
    for index, eventId in ipairs(self.animalTypeSelectorActionEventIds or {}) do
        local prefix = index == 1 and "Previous animal type" or "Next animal type"
        local text = selectedLabel ~= nil and string.format("%s (%s)", prefix, selectedLabel) or prefix
        setActionEventVisible(eventId, showSelector, text)
    end
end

local function getLivestockTrailerCandidates(quiet)
    local vehicle, vehicleSource = getCurrentVehicleSafe()
    local vehicles = {}
    local seen = {}

    if vehicle ~= nil then
        if not quiet then
            dbg("Trailer candidate search starting from %s", tostring(vehicleSource))
        end
        addVehicleAndAttached(vehicles, seen, vehicle, 4)
    else
        if not quiet then
            logWarning("No controlled vehicle reference found. Falling back to nearby vehicle scan around the player.")
        end
    end

    addNearbyVehicles(vehicles, seen, 35)

    local trailers = {}
    for _, v in ipairs(vehicles) do
        local info = getAnimalTrailerDebug(v)
        if info ~= nil then
            table.insert(trailers, v)
        end
    end

    return trailers, vehicles
end

local function getFirstLoadedLivestockTrailer(quiet)
    local trailers = getLivestockTrailerCandidates(quiet)
    for _, trailer in ipairs(trailers) do
        local clusters = getClustersFromTrailer(trailer)
        if clusters ~= nil and #clusters > 0 then
            return trailer, clusters
        end
    end
    return nil, nil
end

local function getFirstLivestockTrailerNearPlayer(quiet)
    local trailers = getLivestockTrailerCandidates(quiet)
    return trailers[1]
end

function fpMpGetClusterSubTypeIndexForNetwork(cluster)
    if cluster == nil then return 0 end
    if type(cluster.getSubTypeIndex) == "function" then
        local ok, value = pcall(cluster.getSubTypeIndex, cluster)
        if ok and value ~= nil then return tonumber(value) or 0 end
    end
    return tonumber(cluster.subTypeIndex) or 0
end

function fpMpGetClusterAgeForNetwork(cluster)
    if cluster == nil then return 0 end
    if type(cluster.getAge) == "function" then
        local ok, value = pcall(cluster.getAge, cluster)
        if ok and value ~= nil then return tonumber(value) or 0 end
    end
    return tonumber(cluster.age) or 0
end

function fpMpMakeClusterNetworkSnapshot(cluster, index)
    local uniqueId = cluster ~= nil and cluster.uniqueId or nil
    local originalId = cluster ~= nil and (cluster.idFull or cluster.id) or nil
    return {
        id = tonumber(cluster ~= nil and cluster.id or nil) or tonumber(index) or 1,
        originalId = originalId ~= nil and tostring(originalId) or "",
        subTypeIndex = fpMpGetClusterSubTypeIndexForNetwork(cluster),
        age = fpMpGetClusterAgeForNetwork(cluster),
        numAnimals = math.max(1, math.floor(getClusterAnimalCount(cluster))),
        health = tonumber(cluster ~= nil and cluster.health or nil) or 0,
        fitness = tonumber(cluster ~= nil and cluster.fitness or nil) or 0,
        isIndividual = cluster ~= nil and (cluster.isIndividual == true or uniqueId ~= nil) or false,
        farmId = tonumber(cluster ~= nil and cluster.farmId or nil) or 0,
        uniqueId = uniqueId ~= nil and tostring(uniqueId) or "",
        gender = cluster ~= nil and cluster.gender ~= nil and tostring(cluster.gender) or "",
        breed = cluster ~= nil and cluster.breed ~= nil and tostring(cluster.breed) or "",
        reproduction = tonumber(cluster ~= nil and cluster.reproduction or nil) or 0,
        isPregnant = cluster ~= nil and cluster.isPregnant == true or false,
        isParent = cluster ~= nil and cluster.isParent == true or false,
        isLactating = cluster ~= nil and cluster.isLactating == true or false,
        monthsSinceLastBirth = math.max(0, math.floor(tonumber(cluster ~= nil and cluster.monthsSinceLastBirth or nil) or 0)),
        motherId = cluster ~= nil and cluster.motherId ~= nil and tostring(cluster.motherId) or "",
        fatherId = cluster ~= nil and cluster.fatherId ~= nil and tostring(cluster.fatherId) or "",
        pregnancyCount = cluster ~= nil and cluster.pregnancy ~= nil and type(cluster.pregnancy.pregnancies) == "table" and #cluster.pregnancy.pregnancies or 0,
        pregnancyExpectedDay = cluster ~= nil and cluster.pregnancy ~= nil and cluster.pregnancy.expected ~= nil and tonumber(cluster.pregnancy.expected.day) or 0,
        pregnancyExpectedMonth = cluster ~= nil and cluster.pregnancy ~= nil and cluster.pregnancy.expected ~= nil and tonumber(cluster.pregnancy.expected.month) or 0,
        pregnancyExpectedYear = cluster ~= nil and cluster.pregnancy ~= nil and cluster.pregnancy.expected ~= nil and tonumber(cluster.pregnancy.expected.year) or 0
    }
end

function fpMpMakeClusterNetworkSnapshots(clusters)
    local snapshots = {}
    for index, cluster in ipairs(clusters or {}) do
        snapshots[#snapshots + 1] = fpMpMakeClusterNetworkSnapshot(cluster, index)
    end
    return snapshots
end

function fpMpMakeNetworkClusterProxy(snapshot, index)
    snapshot = snapshot or {}
    local proxy = {
        id = tonumber(snapshot.id) or tonumber(index) or 1,
        idFull = snapshot.originalId ~= "" and snapshot.originalId or nil,
        subTypeIndex = tonumber(snapshot.subTypeIndex) or 0,
        age = tonumber(snapshot.age) or 0,
        numAnimals = math.max(1, math.floor(tonumber(snapshot.numAnimals) or 1)),
        health = tonumber(snapshot.health) or 0,
        fitness = tonumber(snapshot.fitness) or 0,
        isIndividual = snapshot.isIndividual == true,
        farmId = tonumber(snapshot.farmId) or 0,
        uniqueId = snapshot.uniqueId ~= "" and snapshot.uniqueId or nil,
        gender = snapshot.gender ~= "" and snapshot.gender or nil,
        breed = snapshot.breed ~= "" and snapshot.breed or nil,
        reproduction = tonumber(snapshot.reproduction) or 0,
        isPregnant = snapshot.isPregnant == true,
        isParent = snapshot.isParent == true,
        isLactating = snapshot.isLactating == true,
        monthsSinceLastBirth = tonumber(snapshot.monthsSinceLastBirth) or 0,
        motherId = snapshot.motherId ~= "" and snapshot.motherId or "-1",
        fatherId = snapshot.fatherId ~= "" and snapshot.fatherId or "-1",
        pregnancyCount = tonumber(snapshot.pregnancyCount) or 0,
        pregnancyExpectedDay = tonumber(snapshot.pregnancyExpectedDay) or 0,
        pregnancyExpectedMonth = tonumber(snapshot.pregnancyExpectedMonth) or 0,
        pregnancyExpectedYear = tonumber(snapshot.pregnancyExpectedYear) or 0,
        isNetworkProxy = true
    }
    function proxy:getNumAnimals() return self.numAnimals or 1 end
    function proxy:getSubTypeIndex() return self.subTypeIndex end
    function proxy:getAge() return self.age or 0 end
    function proxy:getDirtFactor() return 0 end
    return proxy
end

function fpMpWriteOptionalNetworkString(streamId, value)
    streamWriteString(streamId, value ~= nil and tostring(value) or "")
end

function fpMpReadOptionalNetworkString(streamId)
    return streamReadString(streamId) or ""
end

function fpMpWriteClusterSnapshot(streamId, snapshot)
    streamWriteInt32(streamId, math.floor(tonumber(snapshot.id) or 0))
    fpMpWriteOptionalNetworkString(streamId, snapshot.originalId)
    streamWriteUIntN(streamId, math.max(0, math.floor(tonumber(snapshot.subTypeIndex) or 0)), 16)
    streamWriteFloat32(streamId, tonumber(snapshot.age) or 0)
    streamWriteUIntN(streamId, math.max(1, math.min(65535, math.floor(tonumber(snapshot.numAnimals) or 1))), 16)
    streamWriteFloat32(streamId, tonumber(snapshot.health) or 0)
    streamWriteFloat32(streamId, tonumber(snapshot.fitness) or 0)
    streamWriteBool(streamId, snapshot.isIndividual == true)
    streamWriteUIntN(streamId, math.max(0, math.floor(tonumber(snapshot.farmId) or 0)), FarmManager ~= nil and FarmManager.FARM_ID_SEND_NUM_BITS or 8)
    fpMpWriteOptionalNetworkString(streamId, snapshot.uniqueId)
    fpMpWriteOptionalNetworkString(streamId, snapshot.gender)
    fpMpWriteOptionalNetworkString(streamId, snapshot.breed)
    streamWriteFloat32(streamId, tonumber(snapshot.reproduction) or 0)
    streamWriteBool(streamId, snapshot.isPregnant == true)
    streamWriteBool(streamId, snapshot.isParent == true)
    streamWriteBool(streamId, snapshot.isLactating == true)
    streamWriteUIntN(streamId, math.max(0, math.min(65535, math.floor(tonumber(snapshot.monthsSinceLastBirth) or 0))), 16)
    fpMpWriteOptionalNetworkString(streamId, snapshot.motherId)
    fpMpWriteOptionalNetworkString(streamId, snapshot.fatherId)
    streamWriteUIntN(streamId, math.max(0, math.min(255, math.floor(tonumber(snapshot.pregnancyCount) or 0))), 8)
    streamWriteUIntN(streamId, math.max(0, math.min(31, math.floor(tonumber(snapshot.pregnancyExpectedDay) or 0))), 5)
    streamWriteUIntN(streamId, math.max(0, math.min(15, math.floor(tonumber(snapshot.pregnancyExpectedMonth) or 0))), 4)
    streamWriteInt32(streamId, math.floor(tonumber(snapshot.pregnancyExpectedYear) or 0))
end

function fpMpReadClusterSnapshot(streamId)
    return {
        id = streamReadInt32(streamId),
        originalId = fpMpReadOptionalNetworkString(streamId),
        subTypeIndex = streamReadUIntN(streamId, 16),
        age = streamReadFloat32(streamId),
        numAnimals = streamReadUIntN(streamId, 16),
        health = streamReadFloat32(streamId),
        fitness = streamReadFloat32(streamId),
        isIndividual = streamReadBool(streamId),
        farmId = streamReadUIntN(streamId, FarmManager ~= nil and FarmManager.FARM_ID_SEND_NUM_BITS or 8),
        uniqueId = fpMpReadOptionalNetworkString(streamId),
        gender = fpMpReadOptionalNetworkString(streamId),
        breed = fpMpReadOptionalNetworkString(streamId),
        reproduction = streamReadFloat32(streamId),
        isPregnant = streamReadBool(streamId),
        isParent = streamReadBool(streamId),
        isLactating = streamReadBool(streamId),
        monthsSinceLastBirth = streamReadUIntN(streamId, 16),
        motherId = fpMpReadOptionalNetworkString(streamId),
        fatherId = fpMpReadOptionalNetworkString(streamId),
        pregnancyCount = streamReadUIntN(streamId, 8),
        pregnancyExpectedDay = streamReadUIntN(streamId, 5),
        pregnancyExpectedMonth = streamReadUIntN(streamId, 4),
        pregnancyExpectedYear = streamReadInt32(streamId)
    }
end

FreeformPasturesTransferRequestEvent = {}
FreeformPasturesTransferRequestEvent_mt = Class(FreeformPasturesTransferRequestEvent, Event)
InitEventClass(FreeformPasturesTransferRequestEvent, "FreeformPasturesTransferRequestEvent")
function FreeformPasturesTransferRequestEvent.emptyNew() return Event.new(FreeformPasturesTransferRequestEvent_mt) end
function FreeformPasturesTransferRequestEvent.new(trailer, mode, farmId, requestId, targetAnimalTypeIndex)
    local self = FreeformPasturesTransferRequestEvent.emptyNew()
    self.trailer = trailer
    self.mode = mode
    self.farmId = tonumber(farmId) or 0
    self.requestId = tonumber(requestId) or 0
    self.targetAnimalTypeIndex = mode=="recover" and targetAnimalTypeIndex or tonumber(targetAnimalTypeIndex)
    return self
end
function FreeformPasturesTransferRequestEvent:readStream(streamId, connection)
    self.trailer = NetworkUtil.readNodeObject(streamId)
    self.mode = streamReadBool(streamId) and "recover" or (streamReadBool(streamId) and "load" or "unload")
    self.farmId = streamReadUIntN(streamId, FarmManager ~= nil and FarmManager.FARM_ID_SEND_NUM_BITS or 8)
    self.requestId = streamReadUIntN(streamId, 16)
    if self.mode=="recover" then
        self.targetAnimalTypeIndex = streamReadString(streamId)
    elseif streamReadBool(streamId) then
        self.targetAnimalTypeIndex = streamReadUIntN(streamId, 16)
    else
        self.targetAnimalTypeIndex = nil
    end
    self:run(connection)
end
function FreeformPasturesTransferRequestEvent:writeStream(streamId, connection)
    NetworkUtil.writeNodeObject(streamId, self.trailer)
    streamWriteBool(streamId, self.mode=="recover")
    if self.mode~="recover" then streamWriteBool(streamId, self.mode == "load") end
    streamWriteUIntN(streamId, math.max(0, math.floor(self.farmId or 0)), FarmManager ~= nil and FarmManager.FARM_ID_SEND_NUM_BITS or 8)
    streamWriteUIntN(streamId, math.max(0, math.floor(self.requestId or 0)) % 65536, 16)
    if self.mode=="recover" then streamWriteString(streamId,self.targetAnimalTypeIndex) return end
    streamWriteBool(streamId, self.targetAnimalTypeIndex ~= nil)
    if self.targetAnimalTypeIndex ~= nil then
        streamWriteUIntN(streamId, math.max(0, math.floor(self.targetAnimalTypeIndex)) % 65536, 16)
    end
end
function FreeformPasturesTransferRequestEvent:run(connection)
    if connection:getIsServer() then return end
    local success, message = DerwenFieldPastures:handleTransferRequest(self.trailer, self.mode, self.farmId, connection, self.targetAnimalTypeIndex)
    connection:sendEvent(FreeformPasturesTransferResultEvent.new(self.requestId, success, message))
end

FreeformPasturesTransferResultEvent = {}
FreeformPasturesTransferResultEvent_mt = Class(FreeformPasturesTransferResultEvent, Event)
InitEventClass(FreeformPasturesTransferResultEvent, "FreeformPasturesTransferResultEvent")
function FreeformPasturesTransferResultEvent.emptyNew() return Event.new(FreeformPasturesTransferResultEvent_mt) end
function FreeformPasturesTransferResultEvent.new(requestId, success, message)
    local self = FreeformPasturesTransferResultEvent.emptyNew()
    self.requestId = tonumber(requestId) or 0
    self.success = success == true
    self.message = tostring(message or "Freeform Pastures transfer finished")
    return self
end
function FreeformPasturesTransferResultEvent:readStream(streamId, connection)
    self.requestId = streamReadUIntN(streamId, 16)
    self.success = streamReadBool(streamId)
    self.message = streamReadString(streamId)
    self:run(connection)
end
function FreeformPasturesTransferResultEvent:writeStream(streamId, connection)
    streamWriteUIntN(streamId, math.max(0, math.floor(self.requestId or 0)) % 65536, 16)
    streamWriteBool(streamId, self.success == true)
    streamWriteString(streamId, tostring(self.message or ""))
end
function FreeformPasturesTransferResultEvent:run(connection)
    if connection:getIsServer() then
        DerwenFieldPastures:onNetworkTransferResult(self.requestId, self.success, self.message)
    end
end

FreeformPasturesSessionStartEvent = {}
FreeformPasturesSessionStartEvent_mt = Class(FreeformPasturesSessionStartEvent, Event)
InitEventClass(FreeformPasturesSessionStartEvent, "FreeformPasturesSessionStartEvent")
function FreeformPasturesSessionStartEvent.emptyNew() return Event.new(FreeformPasturesSessionStartEvent_mt) end
function FreeformPasturesSessionStartEvent.new(session)
    local self = FreeformPasturesSessionStartEvent.emptyNew()
    self.fieldId = tonumber(session.fieldId) or 0
    self.assessmentSiteId = tostring(session.assessmentSiteId or "")
    self.dailyFoodDemandLitres = tonumber(session.dailyFoodDemandLitres) or 0
    self.dailyWaterDemandLitres = tonumber(session.dailyWaterDemandLitres) or 0
    self.alpacaDemandAvailable = DerwenFieldPastures:hasVerifiedAlpacaDemand(session)
    self.farmId = tonumber(session.farmId) or 0
    self.isPaddock = session.isPaddock == true
    self.paddockId = tonumber(session.paddockId) or 0
    self.sheepCount = tonumber(session.sheepCount) or 0
    self.areaHa = tonumber(session.areaHa) or 0
    self.totalAreaSqm = tonumber(session.totalAreaSqm) or 0
    self.forageAreaSqm = tonumber(session.forageAreaSqm) or 0
    self.forageRatio = tonumber(session.forageRatio) or 0
    self.ownedRatio = tonumber(session.ownedRatio) or 0
    self.originX = tonumber(session.originX) or 0
    self.originY = tonumber(session.originY) or 0
    self.originZ = tonumber(session.originZ) or 0
    self.searchRadius = tonumber(session.searchRadius) or 75
    self.fruitTypeIndex = tonumber(session.fruitTypeIndex) or 0
    self.fruitName = tostring(session.fruitName or "")
    self.sourceFruitName = tostring(session.sourceFruitName or "")
    self.growthState = tonumber(session.growthState) or 0
    self.grazingMode = tostring(session.grazingMode or "")
    self.feedLitresPerHa = tonumber(session.feedLitresPerHa) or 0
    self.feedMultiplier = tonumber(session.feedMultiplier) or 1
    self.totalFeedLitres = tonumber(session.totalFeedLitres) or 0
    self.remainingFeedLitres = tonumber(session.remainingFeedLitres) or 0
    self.grassFeedLitres = tonumber(session.grassFeedLitres) or self.totalFeedLitres
    self.remainingGrassFeedLitres = tonumber(session.remainingGrassFeedLitres) or self.remainingFeedLitres
    self.browseFeedLitres = tonumber(session.browseFeedLitres) or 0
    self.remainingBrowseFeedLitres = tonumber(session.remainingBrowseFeedLitres) or 0
    self.feedPercent = tonumber(session.feedPercent) or 0
    self.spwProfileId = tostring(session.spwProfileId or "")
    self.spwCondition = tonumber(session.spwCondition) or -1
    self.spwWetness = tonumber(session.spwWetness) or -1
    self.spwPoaching = tonumber(session.spwPoaching) or -1
    self.spwWelfare = tonumber(session.spwWelfare) or -1
    self.spwShelter = tonumber(session.spwShelter) or -1
    self.spwCapacityFactor = tonumber(session.spwCapacityFactor) or 1
    self.hasVegetationProfile = type(session.vegetationProfile) == "table"
    local vegetation = self.hasVegetationProfile and session.vegetationProfile or {}
    self.vegetationTreeCount = tonumber(vegetation.treeCount) or 0
    self.vegetationTreeCoverage = tonumber(vegetation.treeCoverage) or 0
    self.vegetationBushRatio = tonumber(vegetation.bushRatio) or 0
    self.vegetationBushAreaSqm = tonumber(vegetation.bushAreaSqm) or 0
    self.vegetationBushBrowseCapacityLitres = tonumber(vegetation.bushBrowseCapacityLitres) or 0
    self.vegetationTreeBrowseCapacityLitres = tonumber(vegetation.treeBrowseCapacityLitres) or 0
    self.vegetationTotalBrowseCapacityLitres = tonumber(vegetation.totalBrowseCapacityLitres) or 0
    self.shelterScore = tonumber(vegetation.shelterScore) or tonumber(session.shelterScore) or 0
    self.totalConsumedLitres = tonumber(session.totalConsumedLitres) or 0
    self.totalConsumedGrassLitres = tonumber(session.totalConsumedGrassLitres) or 0
    self.totalConsumedBrowseLitres = tonumber(session.totalConsumedBrowseLitres) or 0
    self.strawLitres = tonumber(session.strawLitres) or 0
    self.strawBaleReserveLitres = tonumber(session.strawBaleReserveLitres) or 0
    self.strawBaleCount = tonumber(session.strawBaleCount) or 0
    self.dailyStrawDemandLitres = tonumber(session.dailyStrawDemandLitres) or 0
    self.dailyStrawUsedLitres = tonumber(session.dailyStrawUsedLitres) or 0
    self.totalStrawUsedLitres = tonumber(session.totalStrawUsedLitres) or 0
    self.totalStrawAddedLitres = tonumber(session.totalStrawAddedLitres) or 0
    self.lastStrawSupplyFactor = tonumber(session.lastStrawSupplyFactor) or 1
    self.sourceTrailerName = tostring(session.sourceTrailerName or "")
    self.syntheticClosure = session.syntheticClosure == true
    self.gateGapDistance = tonumber(session.gateGapDistance) or 0
    self.gateSecure = session.gateSecure ~= false
    self.grazingPausedByGate = session.grazingPausedByGate == true
    self.polygon = copyPaddockPolygon(session.polygon)
    self.clusterSnapshots = fpMpMakeClusterNetworkSnapshots(session.storedClusters)
    return self
end
function FreeformPasturesSessionStartEvent:readStream(streamId, connection)
    self.fieldId = streamReadInt32(streamId)
    self.assessmentSiteId = streamReadString(streamId)
    self.dailyFoodDemandLitres = streamReadFloat32(streamId)
    self.dailyWaterDemandLitres = streamReadFloat32(streamId)
    self.alpacaDemandAvailable = streamReadBool(streamId)
    self.farmId = streamReadUIntN(streamId, FarmManager ~= nil and FarmManager.FARM_ID_SEND_NUM_BITS or 8)
    self.isPaddock = streamReadBool(streamId)
    self.paddockId = streamReadInt32(streamId)
    self.sheepCount = streamReadUIntN(streamId, 16)
    self.areaHa = streamReadFloat32(streamId)
    self.totalAreaSqm = streamReadFloat32(streamId)
    self.forageAreaSqm = streamReadFloat32(streamId)
    self.forageRatio = streamReadFloat32(streamId)
    self.ownedRatio = streamReadFloat32(streamId)
    self.originX = streamReadFloat32(streamId)
    self.originY = streamReadFloat32(streamId)
    self.originZ = streamReadFloat32(streamId)
    self.searchRadius = streamReadFloat32(streamId)
    self.fruitTypeIndex = streamReadUIntN(streamId, 16)
    self.fruitName = streamReadString(streamId)
    self.sourceFruitName = streamReadString(streamId)
    self.growthState = streamReadUIntN(streamId, 16)
    self.grazingMode = streamReadString(streamId)
    self.feedLitresPerHa = streamReadFloat32(streamId)
    self.feedMultiplier = streamReadFloat32(streamId)
    self.totalFeedLitres = streamReadFloat32(streamId)
    self.remainingFeedLitres = streamReadFloat32(streamId)
    self.grassFeedLitres = streamReadFloat32(streamId)
    self.remainingGrassFeedLitres = streamReadFloat32(streamId)
    self.browseFeedLitres = streamReadFloat32(streamId)
    self.remainingBrowseFeedLitres = streamReadFloat32(streamId)
    self.feedPercent = streamReadFloat32(streamId)
    self.spwProfileId = streamReadString(streamId)
    self.spwCondition = streamReadFloat32(streamId)
    self.spwWetness = streamReadFloat32(streamId)
    self.spwPoaching = streamReadFloat32(streamId)
    self.spwWelfare = streamReadFloat32(streamId)
    self.spwShelter = streamReadFloat32(streamId)
    self.spwCapacityFactor = streamReadFloat32(streamId)
    self.hasVegetationProfile = streamReadBool(streamId)
    self.vegetationTreeCount = streamReadUIntN(streamId, 16)
    self.vegetationTreeCoverage = streamReadFloat32(streamId)
    self.vegetationBushRatio = streamReadFloat32(streamId)
    self.vegetationBushAreaSqm = streamReadFloat32(streamId)
    self.vegetationBushBrowseCapacityLitres = streamReadFloat32(streamId)
    self.vegetationTreeBrowseCapacityLitres = streamReadFloat32(streamId)
    self.vegetationTotalBrowseCapacityLitres = streamReadFloat32(streamId)
    self.shelterScore = streamReadFloat32(streamId)
    self.totalConsumedLitres = streamReadFloat32(streamId)
    self.totalConsumedGrassLitres = streamReadFloat32(streamId)
    self.totalConsumedBrowseLitres = streamReadFloat32(streamId)
    self.strawLitres = streamReadFloat32(streamId)
    self.strawBaleReserveLitres = streamReadFloat32(streamId)
    self.strawBaleCount = streamReadUIntN(streamId, 16)
    self.dailyStrawDemandLitres = streamReadFloat32(streamId)
    self.dailyStrawUsedLitres = streamReadFloat32(streamId)
    self.totalStrawUsedLitres = streamReadFloat32(streamId)
    self.totalStrawAddedLitres = streamReadFloat32(streamId)
    self.lastStrawSupplyFactor = streamReadFloat32(streamId)
    self.sourceTrailerName = streamReadString(streamId)
    self.syntheticClosure = streamReadBool(streamId)
    self.gateGapDistance = streamReadFloat32(streamId)
    self.gateSecure = streamReadBool(streamId)
    self.grazingPausedByGate = streamReadBool(streamId)
    self.polygon = {}
    local polygonCount = streamReadUIntN(streamId, 16)
    for i = 1, polygonCount do
        self.polygon[i] = {x = streamReadFloat32(streamId), z = streamReadFloat32(streamId)}
    end
    self.clusterSnapshots = {}
    local count = streamReadUIntN(streamId, 16)
    for i = 1, count do self.clusterSnapshots[i] = fpMpReadClusterSnapshot(streamId) end
    self:run(connection)
end
function FreeformPasturesSessionStartEvent:writeStream(streamId, connection)
    streamWriteInt32(streamId, math.floor(self.fieldId or 0))
    streamWriteString(streamId, tostring(self.assessmentSiteId or ""))
    streamWriteFloat32(streamId, self.dailyFoodDemandLitres or 0)
    streamWriteFloat32(streamId, self.dailyWaterDemandLitres or 0)
    streamWriteBool(streamId, self.alpacaDemandAvailable == true)
    streamWriteUIntN(streamId, math.max(0, math.floor(self.farmId or 0)), FarmManager ~= nil and FarmManager.FARM_ID_SEND_NUM_BITS or 8)
    streamWriteBool(streamId, self.isPaddock == true)
    streamWriteInt32(streamId, math.floor(self.paddockId or 0))
    streamWriteUIntN(streamId, math.max(0, math.min(65535, math.floor(self.sheepCount or 0))), 16)
    streamWriteFloat32(streamId, self.areaHa or 0)
    streamWriteFloat32(streamId, self.totalAreaSqm or 0)
    streamWriteFloat32(streamId, self.forageAreaSqm or 0)
    streamWriteFloat32(streamId, self.forageRatio or 0)
    streamWriteFloat32(streamId, self.ownedRatio or 0)
    streamWriteFloat32(streamId, self.originX or 0)
    streamWriteFloat32(streamId, self.originY or 0)
    streamWriteFloat32(streamId, self.originZ or 0)
    streamWriteFloat32(streamId, self.searchRadius or 75)
    streamWriteUIntN(streamId, math.max(0, math.floor(self.fruitTypeIndex or 0)), 16)
    streamWriteString(streamId, self.fruitName or "")
    streamWriteString(streamId, self.sourceFruitName or "")
    streamWriteUIntN(streamId, math.max(0, math.floor(self.growthState or 0)), 16)
    streamWriteString(streamId, self.grazingMode or "")
    streamWriteFloat32(streamId, self.feedLitresPerHa or 0)
    streamWriteFloat32(streamId, self.feedMultiplier or 1)
    streamWriteFloat32(streamId, self.totalFeedLitres or 0)
    streamWriteFloat32(streamId, self.remainingFeedLitres or 0)
    streamWriteFloat32(streamId, self.grassFeedLitres or 0)
    streamWriteFloat32(streamId, self.remainingGrassFeedLitres or 0)
    streamWriteFloat32(streamId, self.browseFeedLitres or 0)
    streamWriteFloat32(streamId, self.remainingBrowseFeedLitres or 0)
    streamWriteFloat32(streamId, self.feedPercent or 0)
    streamWriteString(streamId, self.spwProfileId or "")
    streamWriteFloat32(streamId, self.spwCondition or -1)
    streamWriteFloat32(streamId, self.spwWetness or -1)
    streamWriteFloat32(streamId, self.spwPoaching or -1)
    streamWriteFloat32(streamId, self.spwWelfare or -1)
    streamWriteFloat32(streamId, self.spwShelter or -1)
    streamWriteFloat32(streamId, self.spwCapacityFactor or 1)
    streamWriteBool(streamId, self.hasVegetationProfile == true)
    streamWriteUIntN(streamId, math.max(0, math.min(65535, math.floor(self.vegetationTreeCount or 0))), 16)
    streamWriteFloat32(streamId, self.vegetationTreeCoverage or 0)
    streamWriteFloat32(streamId, self.vegetationBushRatio or 0)
    streamWriteFloat32(streamId, self.vegetationBushAreaSqm or 0)
    streamWriteFloat32(streamId, self.vegetationBushBrowseCapacityLitres or 0)
    streamWriteFloat32(streamId, self.vegetationTreeBrowseCapacityLitres or 0)
    streamWriteFloat32(streamId, self.vegetationTotalBrowseCapacityLitres or 0)
    streamWriteFloat32(streamId, self.shelterScore or 0)
    streamWriteFloat32(streamId, self.totalConsumedLitres or 0)
    streamWriteFloat32(streamId, self.totalConsumedGrassLitres or 0)
    streamWriteFloat32(streamId, self.totalConsumedBrowseLitres or 0)
    streamWriteFloat32(streamId, self.strawLitres or 0)
    streamWriteFloat32(streamId, self.strawBaleReserveLitres or 0)
    streamWriteUIntN(streamId, math.max(0, math.min(65535, math.floor(self.strawBaleCount or 0))), 16)
    streamWriteFloat32(streamId, self.dailyStrawDemandLitres or 0)
    streamWriteFloat32(streamId, self.dailyStrawUsedLitres or 0)
    streamWriteFloat32(streamId, self.totalStrawUsedLitres or 0)
    streamWriteFloat32(streamId, self.totalStrawAddedLitres or 0)
    streamWriteFloat32(streamId, self.lastStrawSupplyFactor or 1)
    streamWriteString(streamId, self.sourceTrailerName or "")
    streamWriteBool(streamId, self.syntheticClosure == true)
    streamWriteFloat32(streamId, self.gateGapDistance or 0)
    streamWriteBool(streamId, self.gateSecure ~= false)
    streamWriteBool(streamId, self.grazingPausedByGate == true)
    local polygon = self.polygon or {}
    streamWriteUIntN(streamId, math.min(65535, #polygon), 16)
    for i = 1, math.min(65535, #polygon) do
        streamWriteFloat32(streamId, polygon[i].x or 0)
        streamWriteFloat32(streamId, polygon[i].z or 0)
    end
    local snapshots = self.clusterSnapshots or {}
    streamWriteUIntN(streamId, math.min(65535, #snapshots), 16)
    for i = 1, math.min(65535, #snapshots) do fpMpWriteClusterSnapshot(streamId, snapshots[i]) end
end
function FreeformPasturesSessionStartEvent:run(connection)
    if connection:getIsServer() then DerwenFieldPastures:applyNetworkSessionStart(self) end
end

FreeformPasturesSessionStopEvent = {}
FreeformPasturesSessionStopEvent_mt = Class(FreeformPasturesSessionStopEvent, Event)
InitEventClass(FreeformPasturesSessionStopEvent, "FreeformPasturesSessionStopEvent")
function FreeformPasturesSessionStopEvent.emptyNew() return Event.new(FreeformPasturesSessionStopEvent_mt) end
function FreeformPasturesSessionStopEvent.new(fieldId)
    local self = FreeformPasturesSessionStopEvent.emptyNew(); self.fieldId = tonumber(fieldId) or 0; return self
end
function FreeformPasturesSessionStopEvent:readStream(streamId, connection) self.fieldId = streamReadInt32(streamId); self:run(connection) end
function FreeformPasturesSessionStopEvent:writeStream(streamId, connection) streamWriteInt32(streamId, math.floor(self.fieldId or 0)) end
function FreeformPasturesSessionStopEvent:run(connection)
    if connection:getIsServer() then DerwenFieldPastures:applyNetworkSessionStop(self.fieldId) end
end

FreeformPasturesSessionStateEvent = {}
FreeformPasturesSessionStateEvent_mt = Class(FreeformPasturesSessionStateEvent, Event)
InitEventClass(FreeformPasturesSessionStateEvent, "FreeformPasturesSessionStateEvent")
function FreeformPasturesSessionStateEvent.emptyNew() return Event.new(FreeformPasturesSessionStateEvent_mt) end
function FreeformPasturesSessionStateEvent.new(session)
    local self = FreeformPasturesSessionStateEvent.emptyNew()
    self.fieldId = tonumber(session.fieldId) or 0
    self.dailyFoodDemandLitres = tonumber(session.dailyFoodDemandLitres) or 0
    self.dailyWaterDemandLitres = tonumber(session.dailyWaterDemandLitres) or 0
    self.alpacaDemandAvailable = DerwenFieldPastures:hasVerifiedAlpacaDemand(session)
    self.remainingFeedLitres = tonumber(session.remainingFeedLitres) or 0
    self.grassFeedLitres = tonumber(session.grassFeedLitres) or 0
    self.remainingGrassFeedLitres = tonumber(session.remainingGrassFeedLitres) or self.remainingFeedLitres
    self.browseFeedLitres = tonumber(session.browseFeedLitres) or 0
    self.remainingBrowseFeedLitres = tonumber(session.remainingBrowseFeedLitres) or 0
    self.feedPercent = tonumber(session.feedPercent) or 0
    self.totalConsumedLitres = tonumber(session.totalConsumedLitres) or 0
    self.totalConsumedGrassLitres = tonumber(session.totalConsumedGrassLitres) or 0
    self.totalConsumedBrowseLitres = tonumber(session.totalConsumedBrowseLitres) or 0
    self.strawLitres = tonumber(session.strawLitres) or 0
    self.strawBaleReserveLitres = tonumber(session.strawBaleReserveLitres) or 0
    self.strawBaleCount = tonumber(session.strawBaleCount) or 0
    self.dailyStrawDemandLitres = tonumber(session.dailyStrawDemandLitres) or 0
    self.dailyStrawUsedLitres = tonumber(session.dailyStrawUsedLitres) or 0
    self.totalStrawUsedLitres = tonumber(session.totalStrawUsedLitres) or 0
    self.totalStrawAddedLitres = tonumber(session.totalStrawAddedLitres) or 0
    self.lastStrawSupplyFactor = tonumber(session.lastStrawSupplyFactor) or 1
    self.spwCondition = tonumber(session.spwCondition) or -1
    self.spwWetness = tonumber(session.spwWetness) or -1
    self.spwPoaching = tonumber(session.spwPoaching) or -1
    self.spwWelfare = tonumber(session.spwWelfare) or -1
    self.spwShelter = tonumber(session.spwShelter) or -1
    self.spwCapacityFactor = tonumber(session.spwCapacityFactor) or 1
    self.gateSecure = session.gateSecure ~= false
    self.grazingPausedByGate = session.grazingPausedByGate == true
    return self
end
function FreeformPasturesSessionStateEvent:readStream(streamId, connection)
    self.fieldId = streamReadInt32(streamId)
    self.dailyFoodDemandLitres = streamReadFloat32(streamId)
    self.dailyWaterDemandLitres = streamReadFloat32(streamId)
    self.alpacaDemandAvailable = streamReadBool(streamId)
    self.remainingFeedLitres = streamReadFloat32(streamId)
    self.grassFeedLitres = streamReadFloat32(streamId)
    self.remainingGrassFeedLitres = streamReadFloat32(streamId)
    self.browseFeedLitres = streamReadFloat32(streamId)
    self.remainingBrowseFeedLitres = streamReadFloat32(streamId)
    self.feedPercent = streamReadFloat32(streamId)
    self.totalConsumedLitres = streamReadFloat32(streamId)
    self.totalConsumedGrassLitres = streamReadFloat32(streamId)
    self.totalConsumedBrowseLitres = streamReadFloat32(streamId)
    self.strawLitres = streamReadFloat32(streamId)
    self.strawBaleReserveLitres = streamReadFloat32(streamId)
    self.strawBaleCount = streamReadUIntN(streamId, 16)
    self.dailyStrawDemandLitres = streamReadFloat32(streamId)
    self.dailyStrawUsedLitres = streamReadFloat32(streamId)
    self.totalStrawUsedLitres = streamReadFloat32(streamId)
    self.totalStrawAddedLitres = streamReadFloat32(streamId)
    self.lastStrawSupplyFactor = streamReadFloat32(streamId)
    self.spwCondition = streamReadFloat32(streamId)
    self.spwWetness = streamReadFloat32(streamId)
    self.spwPoaching = streamReadFloat32(streamId)
    self.spwWelfare = streamReadFloat32(streamId)
    self.spwShelter = streamReadFloat32(streamId)
    self.spwCapacityFactor = streamReadFloat32(streamId)
    self.gateSecure = streamReadBool(streamId)
    self.grazingPausedByGate = streamReadBool(streamId)
    self:run(connection)
end
function FreeformPasturesSessionStateEvent:writeStream(streamId, connection)
    streamWriteInt32(streamId, math.floor(self.fieldId or 0))
    streamWriteFloat32(streamId, self.dailyFoodDemandLitres or 0)
    streamWriteFloat32(streamId, self.dailyWaterDemandLitres or 0)
    streamWriteBool(streamId, self.alpacaDemandAvailable == true)
    streamWriteFloat32(streamId, self.remainingFeedLitres or 0)
    streamWriteFloat32(streamId, self.grassFeedLitres or 0)
    streamWriteFloat32(streamId, self.remainingGrassFeedLitres or 0)
    streamWriteFloat32(streamId, self.browseFeedLitres or 0)
    streamWriteFloat32(streamId, self.remainingBrowseFeedLitres or 0)
    streamWriteFloat32(streamId, self.feedPercent or 0)
    streamWriteFloat32(streamId, self.totalConsumedLitres or 0)
    streamWriteFloat32(streamId, self.totalConsumedGrassLitres or 0)
    streamWriteFloat32(streamId, self.totalConsumedBrowseLitres or 0)
    streamWriteFloat32(streamId, self.strawLitres or 0)
    streamWriteFloat32(streamId, self.strawBaleReserveLitres or 0)
    streamWriteUIntN(streamId, math.max(0, math.min(65535, math.floor(self.strawBaleCount or 0))), 16)
    streamWriteFloat32(streamId, self.dailyStrawDemandLitres or 0)
    streamWriteFloat32(streamId, self.dailyStrawUsedLitres or 0)
    streamWriteFloat32(streamId, self.totalStrawUsedLitres or 0)
    streamWriteFloat32(streamId, self.totalStrawAddedLitres or 0)
    streamWriteFloat32(streamId, self.lastStrawSupplyFactor or 1)
    streamWriteFloat32(streamId, self.spwCondition or -1)
    streamWriteFloat32(streamId, self.spwWetness or -1)
    streamWriteFloat32(streamId, self.spwPoaching or -1)
    streamWriteFloat32(streamId, self.spwWelfare or -1)
    streamWriteFloat32(streamId, self.spwShelter or -1)
    streamWriteFloat32(streamId, self.spwCapacityFactor or 1)
    streamWriteBool(streamId, self.gateSecure ~= false)
    streamWriteBool(streamId, self.grazingPausedByGate == true)
end
function FreeformPasturesSessionStateEvent:run(connection)
    if not connection:getIsServer() then return end
    local session = DerwenFieldPastures.sessions[self.fieldId]
    if session ~= nil then
        session.dailyFoodDemandLitres = self.dailyFoodDemandLitres
        session.dailyWaterDemandLitres = self.dailyWaterDemandLitres
        session.alpacaDemandAvailable = self.alpacaDemandAvailable
        session.remainingFeedLitres = self.remainingFeedLitres
        session.grassFeedLitres = self.grassFeedLitres
        session.remainingGrassFeedLitres = self.remainingGrassFeedLitres
        session.browseFeedLitres = self.browseFeedLitres
        session.remainingBrowseFeedLitres = self.remainingBrowseFeedLitres
        session.feedPercent = self.feedPercent
        session.totalConsumedLitres = self.totalConsumedLitres
        session.totalConsumedGrassLitres = self.totalConsumedGrassLitres
        session.totalConsumedBrowseLitres = self.totalConsumedBrowseLitres
        session.strawLitres = self.strawLitres
        session.strawBaleReserveLitres = self.strawBaleReserveLitres
        session.strawBaleCount = self.strawBaleCount
        session.dailyStrawDemandLitres = self.dailyStrawDemandLitres
        session.dailyStrawUsedLitres = self.dailyStrawUsedLitres
        session.totalStrawUsedLitres = self.totalStrawUsedLitres
        session.totalStrawAddedLitres = self.totalStrawAddedLitres
        session.lastStrawSupplyFactor = self.lastStrawSupplyFactor
        session.spwCondition = self.spwCondition
        session.spwWetness = self.spwWetness
        session.spwPoaching = self.spwPoaching
        session.spwWelfare = self.spwWelfare
        session.spwShelter = self.spwShelter
        session.spwCapacityFactor = self.spwCapacityFactor
        session.gateSecure = self.gateSecure
        session.grazingPausedByGate = self.grazingPausedByGate
    end
end

FreeformPasturesSessionSyncRequestEvent = {}
FreeformPasturesSessionSyncRequestEvent_mt = Class(FreeformPasturesSessionSyncRequestEvent, Event)
InitEventClass(FreeformPasturesSessionSyncRequestEvent, "FreeformPasturesSessionSyncRequestEvent")
function FreeformPasturesSessionSyncRequestEvent.emptyNew() return Event.new(FreeformPasturesSessionSyncRequestEvent_mt) end
function FreeformPasturesSessionSyncRequestEvent.new() return FreeformPasturesSessionSyncRequestEvent.emptyNew() end
function FreeformPasturesSessionSyncRequestEvent:readStream(streamId, connection) self:run(connection) end
function FreeformPasturesSessionSyncRequestEvent:writeStream(streamId, connection) end
function FreeformPasturesSessionSyncRequestEvent:run(connection)
    if not connection:getIsServer() then DerwenFieldPastures:sendSessionsToConnection(connection) end
end

function fpMpResolveRequestFarmId(connection, requestedFarmId)
    if connection ~= nil and g_currentMission ~= nil and g_currentMission.userManager ~= nil and g_farmManager ~= nil then
        local okUser, userId = pcall(g_currentMission.userManager.getUserIdByConnection, g_currentMission.userManager, connection)
        if okUser and userId ~= nil then
            local okFarm, farm = pcall(g_farmManager.getFarmByUserId, g_farmManager, userId)
            if okFarm and farm ~= nil and farm.farmId ~= nil then return tonumber(farm.farmId) or 0 end
        end
    end
    if connection ~= nil then
        if type(connection.getFarmId) == "function" then
            local ok, farmId = pcall(connection.getFarmId, connection)
            if ok and farmId ~= nil then return tonumber(farmId) or 0 end
        end
        if connection.farmId ~= nil then return tonumber(connection.farmId) or 0 end
        return 0
    end
    return tonumber(requestedFarmId) or 0
end

function fpMpGetVehicleOwnerFarmId(vehicle)
    if vehicle ~= nil and type(vehicle.getOwnerFarmId) == "function" then
        local ok, farmId = pcall(vehicle.getOwnerFarmId, vehicle)
        if ok then return tonumber(farmId) end
    end
    return vehicle ~= nil and tonumber(vehicle.ownerFarmId) or nil
end

function fpMpIsOwnedByFarm(x, z, farmId)
    return hasFarmAgriculturalAuthority(x, z, farmId)
end

function fpMpClusterListContains(clusters, target)
    for _, cluster in ipairs(clusters or {}) do
        if cluster == target then return true end
        if cluster ~= nil and target ~= nil and cluster.id ~= nil and target.id ~= nil and tostring(cluster.id) == tostring(target.id) then return true end
    end
    return false
end

function fpMpFindSessionAtTrailerPosition(manager, x, z)
    local session = findPaddockSessionAtPosition(manager, x, z)
    if session ~= nil then return session end
    local field = getFieldObjectAtWorldPosition(x, z)
    local fieldId = getFieldId(field)
    return fieldId ~= nil and manager.sessions[fieldId] or nil
end

function DerwenFieldPastures:onNetworkTransferResult(requestId, success, message)
    if self.transferRequestPending and tonumber(requestId) == tonumber(self.pendingTransferRequestId) then
        self.transferRequestPending = false
        self.transferRequestTimer = 0
        self.pendingTransferRequestId = nil
    end
    if success then
        showInfoMessage("Freeform Pastures: " .. tostring(message))
    else
        logWarning("Multiplayer Freeform Pastures action rejected: %s", tostring(message))
        showWarningMessage("Freeform Pastures: " .. tostring(message))
    end
end

function DerwenFieldPastures:applyNetworkSessionStart(event)
    local fieldId = tonumber(event.fieldId)
    if fieldId == nil or fieldId == 0 then return end
    local existing = self.sessions[fieldId]
    if existing ~= nil then deleteVisualSheep(existing) end
    local clusters = {}
    for index, snapshot in ipairs(event.clusterSnapshots or {}) do clusters[index] = fpMpMakeNetworkClusterProxy(snapshot, index) end
    local polygon = copyPaddockPolygon(event.polygon)
    local minX, maxX, minZ, maxZ = nil, nil, nil, nil
    if #polygon >= 3 then minX, maxX, minZ, maxZ = fpPaddockGetBounds(polygon) end
    local vegetationProfile = nil
    if event.hasVegetationProfile == true then
        vegetationProfile = {
            scanVersion = DerwenFieldPastures.VEGETATION_SCAN_VERSION or 1,
            treeCount = tonumber(event.vegetationTreeCount) or 0,
            treeCoverage = tonumber(event.vegetationTreeCoverage) or 0,
            bushRatio = tonumber(event.vegetationBushRatio) or 0,
            areaSqm = tonumber(event.totalAreaSqm) or 0,
            bushAreaSqm = tonumber(event.vegetationBushAreaSqm) or 0,
            bushBrowseCapacityLitres = tonumber(event.vegetationBushBrowseCapacityLitres) or 0,
            treeBrowseCapacityLitres = tonumber(event.vegetationTreeBrowseCapacityLitres) or 0,
            totalBrowseCapacityLitres = tonumber(event.vegetationTotalBrowseCapacityLitres) or 0,
            shelterScore = tonumber(event.shelterScore) or 0
        }
    end
    local session = {
        fieldId = fieldId,
        assessmentSiteId = type(event.assessmentSiteId) == "string" and event.assessmentSiteId or nil,
        farmId = tonumber(event.farmId) or 0,
        locationType = event.isPaddock and "paddock" or "field",
        isPaddock = event.isPaddock == true,
        paddockId = tonumber(event.paddockId) or nil,
        sheepCount = tonumber(event.sheepCount) or getAnimalCountFromClusters(clusters),
        areaHa = tonumber(event.areaHa) or 0,
        totalAreaSqm = tonumber(event.totalAreaSqm) or 0,
        forageAreaSqm = tonumber(event.forageAreaSqm) or 0,
        forageRatio = tonumber(event.forageRatio) or 0,
        ownedRatio = tonumber(event.ownedRatio) or 0,
        originX = tonumber(event.originX) or 0,
        originY = tonumber(event.originY) or 0,
        originZ = tonumber(event.originZ) or 0,
        searchRadius = tonumber(event.searchRadius) or 75,
        fruitTypeIndex = tonumber(event.fruitTypeIndex) or 0,
        fruitName = event.fruitName,
        sourceFruitName = event.sourceFruitName,
        growthState = tonumber(event.growthState) or 0,
        grazingMode = event.grazingMode,
        feedLitresPerHa = tonumber(event.feedLitresPerHa) or 0,
        feedMultiplier = tonumber(event.feedMultiplier) or 1,
        totalFeedLitres = tonumber(event.totalFeedLitres) or 0,
        remainingFeedLitres = tonumber(event.remainingFeedLitres) or 0,
        baseGrassFeedLitres = tonumber(event.grassFeedLitres) or 0,
        grassFeedLitres = tonumber(event.grassFeedLitres) or 0,
        remainingGrassFeedLitres = tonumber(event.remainingGrassFeedLitres) or 0,
        baseBrowseFeedLitres = tonumber(event.browseFeedLitres) or 0,
        browseFeedLitres = tonumber(event.browseFeedLitres) or 0,
        remainingBrowseFeedLitres = tonumber(event.remainingBrowseFeedLitres) or 0,
        feedPercent = tonumber(event.feedPercent) or 0,
        spwProfileId = tostring(event.spwProfileId or ""),
        spwCondition = tonumber(event.spwCondition) or -1,
        spwWetness = tonumber(event.spwWetness) or -1,
        spwPoaching = tonumber(event.spwPoaching) or -1,
        spwWelfare = tonumber(event.spwWelfare) or -1,
        spwShelter = tonumber(event.spwShelter) or -1,
        spwCapacityFactor = tonumber(event.spwCapacityFactor) or 1,
        shelterScore = vegetationProfile ~= nil and vegetationProfile.shelterScore or nil,
        vegetationProfile = vegetationProfile,
        hasVegetationSurvey = vegetationProfile ~= nil,
        totalConsumedLitres = tonumber(event.totalConsumedLitres) or 0,
        totalConsumedGrassLitres = tonumber(event.totalConsumedGrassLitres) or 0,
        totalConsumedBrowseLitres = tonumber(event.totalConsumedBrowseLitres) or 0,
        strawLitres = tonumber(event.strawLitres) or 0,
        strawBaleReserveLitres = tonumber(event.strawBaleReserveLitres) or 0,
        strawBaleCount = tonumber(event.strawBaleCount) or 0,
        dailyStrawDemandLitres = tonumber(event.dailyStrawDemandLitres) or 0,
        dailyStrawUsedLitres = tonumber(event.dailyStrawUsedLitres) or 0,
        dailyStrawDayIndex = getFieldPasturesDayIndex(),
        totalStrawUsedLitres = tonumber(event.totalStrawUsedLitres) or 0,
        totalStrawAddedLitres = tonumber(event.totalStrawAddedLitres) or 0,
        lastStrawSupplyFactor = tonumber(event.lastStrawSupplyFactor) or 1,
        dailyFoodDemandLitres = tonumber(event.dailyFoodDemandLitres) or 0,
        dailyWaterDemandLitres = tonumber(event.dailyWaterDemandLitres) or 0,
        alpacaDemandAvailable = event.alpacaDemandAvailable == true,
        dailyIntakeUsedLitres = 0,
        dailyIntakeDayIndex = getFieldPasturesDayIndex(),
        grazeTimer = 0,
        elapsedMs = 0,
        damagePatches = 0,
        weedPatches = 0,
        grazingBenefitProgress = 0,
        storedClusters = clusters,
        clusterCount = #clusters,
        sourceTrailer = nil,
        sourceTrailerName = event.sourceTrailerName,
        syntheticClosure = event.syntheticClosure == true,
        gateGapDistance = tonumber(event.gateGapDistance) or nil,
        gateSecure = event.gateSecure ~= false,
        grazingPausedByGate = event.grazingPausedByGate == true,
        gateDiagnostics = {},
        polygon = polygon,
        polygonBounds = minX ~= nil and {minX=minX, maxX=maxX, minZ=minZ, maxZ=maxZ} or nil,
        isNetworkReplica = true,
        containsRLRMAnimals = false
    }
    session.containsRLRMAnimals = sessionContainsRLRMAnimals(session)
    if g_server ~= nil then
        session.animalClusterSystem = select(1, DerwenFieldPastures.createNativePastureClusterSystem(session.farmId, session.storedClusters or {}))
    end
    self:refreshSessionSpeciesState(session)
    self:ensureSessionFoodPools(session)
    self.sessions[fieldId] = session
    if g_client ~= nil then spawnVisualSheep(session, clusters[1]) end
    local networkCount = tonumber(session.sheepCount) or 0
    logInfo("Multiplayer session received: %s animals=%d type=%s clusters=%d", getSessionLocationText(session), networkCount, self:getSessionAnimalLabel(session, networkCount), #clusters)
end

function DerwenFieldPastures:applyNetworkSessionStop(fieldId)
    fieldId = tonumber(fieldId)
    local session = fieldId ~= nil and self.sessions[fieldId] or nil
    if session ~= nil then
        deleteVisualSheep(session)
        self.sessions[fieldId] = nil
        logInfo("Multiplayer session cleared: %s", getSessionLocationText(session))
    end
end

function DerwenFieldPastures:broadcastSessionStart(session)
    if g_server ~= nil and session ~= nil then g_server:broadcastEvent(FreeformPasturesSessionStartEvent.new(session), false) end
end
function DerwenFieldPastures:broadcastSessionStop(fieldId)
    if g_server ~= nil then g_server:broadcastEvent(FreeformPasturesSessionStopEvent.new(fieldId), false) end
end
function DerwenFieldPastures:broadcastSessionState(session)
    if g_server ~= nil and session ~= nil then g_server:broadcastEvent(FreeformPasturesSessionStateEvent.new(session), false) end
end
function DerwenFieldPastures:broadcastLifecyclePopulation(session)
    if g_server ~= nil and session ~= nil and FreeformPasturesLifecyclePopulationEvent ~= nil then
        g_server:broadcastEvent(FreeformPasturesLifecyclePopulationEvent.new(session), false)
    end
end
function DerwenFieldPastures:refreshSessionAnimalVisuals(session)
    if session == nil then return end
    deleteVisualSheep(session)
    if g_client ~= nil and session.storedClusters ~= nil and #session.storedClusters > 0 then
        spawnVisualSheep(session, session.storedClusters[1])
    end
end
function DerwenFieldPastures:sendSessionsToConnection(connection)
    if g_server == nil or connection == nil then return end
    local count = 0
    for _, session in pairs(self.sessions or {}) do
        if session ~= nil and session.storedClusters ~= nil and #session.storedClusters > 0 then
            connection:sendEvent(FreeformPasturesSessionStartEvent.new(session))
            count = count + 1
        end
    end
    dbg("Sent %d active Freeform Pastures session(s) to joining client", count)
end

function DerwenFieldPastures:requestTransfer(mode, trailer, targetAnimalTypeIndex)
    if trailer == nil then return false, "No livestock trailer found" end
    if self.transferRequestPending then return false, "A Freeform Pastures action is already pending" end
    local farmId = getCurrentFarmId() or 0
    self.nextTransferRequestId = ((tonumber(self.nextTransferRequestId) or 0) + 1) % 65536
    local requestId = self.nextTransferRequestId
    if g_server ~= nil then
        local success, message = self:handleTransferRequest(trailer, mode, farmId, nil, targetAnimalTypeIndex)
        self:onNetworkTransferResult(requestId, success, message)
        return success, message
    end
    if g_client == nil or g_client.getServerConnection == nil then return false, "No multiplayer server connection" end
    self.transferRequestPending = true
    self.transferRequestTimer = 0
    self.pendingTransferRequestId = requestId
    g_client:getServerConnection():sendEvent(FreeformPasturesTransferRequestEvent.new(trailer, mode, farmId, requestId, targetAnimalTypeIndex))
    return true, "Transfer request sent to server"
end

function DerwenFieldPastures:handleTransferRequest(trailer, mode, requestedFarmId, connection, targetAnimalTypeIndex)
    if g_server == nil then return false, "Only the server may transfer livestock" end
    if trailer == nil or trailer.rootNode == nil or trailer.rootNode == 0 then return false, "The livestock trailer is no longer available" end
    if trailer.getIsSynchronized ~= nil and not trailer:getIsSynchronized() then return false, "The livestock trailer is not synchronized" end
    if self.serverTransferLocks[trailer] then return false, "This livestock trailer is already being transferred" end
    local farmId = fpMpResolveRequestFarmId(connection, requestedFarmId)
    if farmId == nil or farmId <= 0 then return false, "The server could not resolve the requesting player's farm" end
    local ownerFarmId = fpMpGetVehicleOwnerFarmId(trailer)
    if ownerFarmId ~= nil and ownerFarmId > 0 and ownerFarmId ~= farmId then return false, "You do not own this livestock trailer" end
    self.serverTransferLocks[trailer] = true
    local ok, success, message = pcall(function()
        if mode == "recover" then return FreeformRecovery.collect(trailer,farmId,connection,targetAnimalTypeIndex) end
        if mode == "load" then return self:performServerLoad(trailer, farmId, targetAnimalTypeIndex) end
        return self:performServerUnload(trailer, farmId)
    end)
    self.serverTransferLocks[trailer] = nil
    self.requestFarmIdOverride = nil
    if not ok then
        logWarning("Server livestock transfer failed unexpectedly: %s", tostring(success))
        return false, "The server could not complete the livestock transfer"
    end
    return success == true, tostring(message or "Livestock transfer finished")
end

function DerwenFieldPastures:prepareServerUnloadTarget(x, z, animalCount, farmId)
    local session = findPaddockSessionAtPosition(self, x, z)
    if session ~= nil then
        if tonumber(session.farmId) ~= nil and tonumber(session.farmId) > 0 and tonumber(session.farmId) ~= farmId then return false, "This paddock belongs to another farm" end
        local secure, reason = validatePaddockGateSecurity(session)
        if not secure then return false, "Close the paddock gate before unloading animals: " .. tostring(reason) end
        return true, session, false
    end

    local owned = fpMpIsOwnedByFarm(x, z, farmId)
    if owned then
        self.requestFarmIdOverride = farmId
        self.pendingPaddockScanOrigin = {x=x, z=z, source="server livestock trailer"}
        local okScan, scanResult = pcall(self.consoleCommandScanPaddock, self)
        self.requestFarmIdOverride = nil
        if not okScan then return false, "The server could not scan the paddock boundary" end
        local scan = getScannedPaddockAtPosition(self, x, z)
        if scan ~= nil then
            local okCreate, result = self:createPaddockSession(scan, x, z, animalCount, farmId)
            if not okCreate then return false, tostring(result) end
            return true, result, true
        end
        dbg("Server paddock scan did not find a secure enclosure: %s", tostring(scanResult))
    end

    local field = getFieldObjectAtWorldPosition(x, z)
    local fieldId = getFieldId(field)
    if fieldId == nil then return false, "The livestock trailer is not inside a secure owned/tenanted paddock or supported grass/alfalfa field" end
    session = self.sessions[fieldId]
    if session ~= nil then
        if tonumber(session.farmId) ~= nil and tonumber(session.farmId) > 0 and tonumber(session.farmId) ~= farmId then return false, "This grazing session belongs to another farm" end
        return true, session, false
    end
    local okCreate, result = self:createSession(field, x, z, animalCount, false, farmId)
    if not okCreate then return false, tostring(result) end
    return true, result, true
end

-- Transient visual IDs (including RLRM's shared "0-0") are not stock identity.
function DerwenFieldPastures:alpacaClusterListContains(clusters, target)
    for _, animal in ipairs(clusters or {}) do
        if animal == target then return true end
        if animal ~= nil and target ~= nil and animal.uniqueId ~= nil and target.uniqueId ~= nil
            and tostring(animal.uniqueId) == tostring(target.uniqueId)
            and tonumber(animal.farmId) ~= nil and tonumber(animal.farmId) == tonumber(target.farmId) then return true end
    end
    return false
end

function DerwenFieldPastures:rollbackAlpacaUnload(trailer, clusterSystem, session, previous, incoming, created, visualAttempted)
    if visualAttempted then deleteNativeFieldHusbandries(session) end
    local current = getClustersFromTrailer(trailer) or {}
    if type(clusterSystem.addPendingAddCluster) == "function" then
        for _, cluster in ipairs(incoming) do
            if not self:alpacaClusterListContains(current, cluster) then
                pcall(clusterSystem.addPendingAddCluster, clusterSystem, cluster)
            end
        end
        -- Flush even after a queue method throws: it may have queued before failing.
        pcall(clusterSystem.updateNow, clusterSystem)
    end
    local restored = getClustersFromTrailer(trailer) or {}
    local missing = {}
    for _, cluster in ipairs(incoming) do
        if not self:alpacaClusterListContains(restored, cluster) then missing[#missing + 1] = cluster end
    end
    for key in pairs(session) do session[key] = nil end
    for key, value in pairs(previous) do session[key] = value end
    if visualAttempted then
        session.nativeVisualHusbandries = nil
        session.usingNativeVisuals = false
    end
    if #missing == 0 then
        if created then self.sessions[session.fieldId] = nil
        elseif visualAttempted and #session.storedClusters > 0 then self:refreshSessionAnimalVisuals(session) end
        return false, "Alpaca transfer could not complete; animals remain in the trailer"
    end
    -- A failing third-party rollback cannot justify discarding removed stock.
    -- Retain exactly the objects/individual identities not observed in the trailer.
    for _, cluster in ipairs(missing) do session.storedClusters[#session.storedClusters + 1] = cluster end
    self:refreshSessionSpeciesState(session)
    session.animalClusterSystem = select(1, DerwenFieldPastures.createNativePastureClusterSystem(session.farmId, session.storedClusters))
    session.alpacaRecoveryRequired = true
    self:broadcastSessionStart(session)
    return false, "Alpaca transfer rollback incomplete; remaining stock retained in pasture. Load it into a compatible trailer"
end

function DerwenFieldPastures:performServerUnload(trailer, farmId)
    local clusters, clusterSystem = getClustersFromTrailer(trailer)
    if clusters == nil or #clusters == 0 then return false, "The livestock trailer contains no animals" end
    if clusterSystem == nil or clusterSystem.addPendingRemoveCluster == nil or clusterSystem.updateNow == nil then return false, "The trailer has no compatible server animal-cluster system" end

    local incomingAnimalTypeIndex, animalTypeError = self:getClusterListAnimalTypeIndex(clusters)
    if incomingAnimalTypeIndex == nil then return false, tostring(animalTypeError or "The trailer animal type is not supported") end

    local x, _, z = getWorldTranslation(trailer.rootNode)
    local animalCount = getAnimalCountFromClusters(clusters)
    if animalCount <= 0 then return false, "The trailer animals could not be counted" end
    local prepared, sessionOrMessage, created = self:prepareServerUnloadTarget(x, z, animalCount, farmId)
    if not prepared then return false, sessionOrMessage end
    local session = sessionOrMessage
    local supported, unsupportedReason = self:validateAlpacaTransfer(session, clusters)
    if not supported then
        if created then self.sessions[session.fieldId] = nil end
        return false, unsupportedReason
    end
    local previousSession = {}
    for key, value in pairs(session) do previousSession[key] = value end
    local previousClusters = {}
    for _, cluster in ipairs(session.storedClusters or {}) do previousClusters[#previousClusters + 1] = cluster end
    previousSession.storedClusters = previousClusters

    local storedAnimalType = getAnimalTypeFromCluster(clusters[1])
    if storedAnimalType == nil and trailer.getCurrentAnimalType ~= nil then
        local okType, animalType = pcall(trailer.getCurrentAnimalType, trailer)
        if okType then storedAnimalType = animalType end
    end
    local transferClusters = {}
    for _, cluster in ipairs(clusters) do transferClusters[#transferClusters + 1] = cluster end
    local queued, queuedCount = true, 0
    for _, cluster in ipairs(transferClusters) do
        local okQueue = pcall(clusterSystem.addPendingRemoveCluster, clusterSystem, cluster)
        if not okQueue then queued = false; break end
        queuedCount = queuedCount + 1
    end
    local updated = queuedCount == 0 or pcall(clusterSystem.updateNow, clusterSystem)
    local remainingClusters = getClustersFromTrailer(trailer)
    local remainingAnimals = getAnimalCountFromClusters(remainingClusters)
    if not queued or not updated or remainingAnimals > 0 then
        if self:isAlpacaType(incomingAnimalTypeIndex) then
            return self:rollbackAlpacaUnload(trailer, clusterSystem, session, previousSession, transferClusters, created, false)
        end
        if clusterSystem.addPendingAddCluster ~= nil then
            for _, cluster in ipairs(transferClusters) do
                if not fpMpClusterListContains(remainingClusters, cluster) then pcall(clusterSystem.addPendingAddCluster, clusterSystem, cluster) end
            end
            pcall(clusterSystem.updateNow, clusterSystem)
        end
        if created then self.sessions[session.fieldId] = nil end
        return false, "The server could not empty the livestock trailer safely"
    end

    session.storedClusters = session.storedClusters or {}
    for _, cluster in ipairs(transferClusters) do session.storedClusters[#session.storedClusters + 1] = cluster end
    session.clusterCount = #session.storedClusters
    session.sheepCount = getAnimalCountFromClusters(session.storedClusters)
    session.stockingDensity = session.sheepCount / math.max(0.01, tonumber(session.areaHa) or 1)
    session.sourceTrailer = trailer
    session.sourceTrailerName = trailer.getName ~= nil and trailer:getName() or tostring(trailer.xmlFilename or trailer.configFileName or trailer)
    session.storedAnimalType = storedAnimalType or session.storedAnimalType
    session.farmId = farmId
    session.containsRLRMAnimals = sessionContainsRLRMAnimals(session)
    local sheepAnimals, cattleAnimals = self:refreshSessionSpeciesState(session)
    if self:isAlpacaSession(session) then
        -- Native creation is transactional. Do not accept invisible alpacas or a
        -- sheep model fallback. A renderer/navmesh failure returns stock to trailer.
        local visualOk, visualCreated = pcall(createNativeFieldHusbandries, session)
        if not visualOk or not visualCreated then
            return self:rollbackAlpacaUnload(trailer, clusterSystem, session, previousSession, transferClusters, created, true)
        end
    end
    session.animalClusterSystem = select(1, DerwenFieldPastures.createNativePastureClusterSystem(session.farmId, session.storedClusters or {}))
    if self:isMixedSpeciesSession(session) then
        session.lastFoodSupplyFactor = 1
        session.lastWaterSupplyFactor = 1
        session.lastAnimalFactor = 1
        session.lastStrawSupplyFactor = 1
        session.spwCapacityApplied = false
        self:applySeasonalAvailability(session, session.seasonalAvailabilityInitialised ~= true)
        self:ensureSessionFoodPools(session)
        logInfo("Mixed-species occupancy enabled for %s: sheep/goats=%d cattle=%d. Shared forage/water/bedding active; mixed welfare/health effects remain deferred.",
            getSessionLocationText(session), sheepAnimals, cattleAnimals)
    elseif not self:isCowSession(session) then
        self:syncPastureWelfareSession(session, true)
        self:applySeasonalAvailability(session, session.seasonalAvailabilityInitialised ~= true)
    else
        session.cattleTransferOnly = false
        session.cattleGrazingEnabled = true
        session.lastFoodSupplyFactor = 1
        session.lastWaterSupplyFactor = 1
        session.lastAnimalFactor = 1
        session.lastStrawSupplyFactor = 1
        self:applySeasonalAvailability(session, session.seasonalAvailabilityInitialised ~= true)
        self:ensureSessionFoodPools(session)
    end
    if g_client ~= nil and not self:isAlpacaSession(session) then
        deleteVisualSheep(session)
        spawnVisualSheep(session, session.storedClusters[1])
    end
    self:broadcastSessionStart(session)
    local totalAnimals = tonumber(session.sheepCount) or animalCount
    local animalLabel = self:getAnimalLabelForType(incomingAnimalTypeIndex, animalCount)
    logInfo("Server-authoritative unload complete: trailer='%s' %s addedAnimals=%d addedClusters=%d totalAnimals=%d type=%s totalClusters=%d",
        tostring(session.sourceTrailerName), getSessionLocationText(session), animalCount, #transferClusters, totalAnimals, animalLabel, #session.storedClusters)
    if self:isCowSession(session) then
        logInfo(("Cattle grazing active for %s: native/RLRM food demand consumes ground forage, physical trough water is active, and generic "
            .. "optional bedding is active; browse, supplemental ring feed, cattle welfare/health effects, milk, manure and field-benefit effects are not simulated."),
            getSessionLocationText(session))
    end
    if created then
        return true, string.format("%d %s are now in %s", totalAnimals, self:getSessionAnimalLabel(session, totalAnimals), getSessionLocationText(session))
    end
    return true, string.format("Added %d %s to %s; %d %s now present", animalCount, animalLabel, getSessionLocationText(session), totalAnimals, self:getSessionAnimalLabel(session, totalAnimals))
end

function DerwenFieldPastures:performServerLoad(trailer, farmId, requestedAnimalTypeIndex)
    local x, _, z = getWorldTranslation(trailer.rootNode)
    local session = fpMpFindSessionAtTrailerPosition(self, x, z)
    if session == nil or session.storedClusters == nil or #session.storedClusters == 0 then return false, "No stored grazing animals were found at the trailer" end
    if tonumber(session.farmId) ~= nil and tonumber(session.farmId) > 0 and tonumber(session.farmId) ~= farmId then return false, "This grazing flock belongs to another farm" end

    local trailerClusters = select(1, getClustersFromTrailer(trailer)) or {}
    local targetAnimalTypeIndex = nil
    if #trailerClusters > 0 then
        targetAnimalTypeIndex = select(1, self:getClusterListAnimalTypeIndex(trailerClusters))
    end
    if targetAnimalTypeIndex == nil and requestedAnimalTypeIndex ~= nil and #trailerClusters == 0 then
        targetAnimalTypeIndex = tonumber(requestedAnimalTypeIndex)
    end
    if targetAnimalTypeIndex == nil then
        targetAnimalTypeIndex = self:getClusterAnimalTypeIndex(session.storedClusters[1])
    end
    if targetAnimalTypeIndex == nil or not self:isSupportedPastureAnimalTypeIndex(targetAnimalTypeIndex) then
        return false, "The pasture animal type to load could not be resolved"
    end
    local targetAnimalType = nil
    for _, cluster in ipairs(session.storedClusters) do
        if tonumber(self:getClusterAnimalTypeIndex(cluster)) == tonumber(targetAnimalTypeIndex) then
            targetAnimalType = getAnimalTypeFromCluster(cluster)
            break
        end
    end
    if targetAnimalType == nil then
        return false, "The selected animal type is no longer present in this pasture"
    end
    local current, max = getTrailerCapacityInfo(trailer, targetAnimalType)
    if trailer.getMaxNumOfAnimals ~= nil and max == nil then
        return false, string.format("This livestock trailer cannot transport %s", self:getAnimalLabelForType(targetAnimalTypeIndex, 2))
    end
    local totalAnimals = getAnimalCountFromClusters(session.storedClusters)
    local targetAnimals = 0
    for _, cluster in ipairs(session.storedClusters) do
        if tonumber(self:getClusterAnimalTypeIndex(cluster)) == tonumber(targetAnimalTypeIndex) then
            targetAnimals = targetAnimals + getClusterAnimalCount(cluster)
        end
    end
    local freeCapacity = max ~= nil and math.max(0, max - current) or targetAnimals
    if freeCapacity <= 0 then return false, "The livestock trailer has no free animal capacity" end

    local function setClusterCount(cluster, targetCount)
        if cluster == nil then return false end
        targetCount = math.max(0, math.floor(tonumber(targetCount) or 0))
        local currentCount = getClusterAnimalCount(cluster)
        if type(cluster.changeNumAnimals) == "function" then
            local ok = pcall(cluster.changeNumAnimals, cluster, targetCount - currentCount)
            return ok and getClusterAnimalCount(cluster) == targetCount
        end
        cluster.numAnimals = targetCount
        return getClusterAnimalCount(cluster) == targetCount
    end

    local transferClusters = {}
    local fullTransferSet = {}
    local splitSnapshots = {}
    local selectedAnimals = 0
    local capacityLeft = freeCapacity

    for _, cluster in ipairs(session.storedClusters) do
        if capacityLeft <= 0 then break end
        local clusterTypeIndex = self:getClusterAnimalTypeIndex(cluster)
        if tonumber(clusterTypeIndex) == tonumber(targetAnimalTypeIndex) then
        local clusterAnimals = getClusterAnimalCount(cluster)
        if clusterAnimals > 0 and clusterAnimals <= capacityLeft then
            transferClusters[#transferClusters + 1] = cluster
            fullTransferSet[cluster] = true
            selectedAnimals = selectedAnimals + clusterAnimals
            capacityLeft = capacityLeft - clusterAnimals
        elseif clusterAnimals > capacityLeft and capacityLeft > 0 and type(cluster.clone) == "function" then
            local okClone, splitCluster = pcall(cluster.clone, cluster)
            if okClone and splitCluster ~= nil and setClusterCount(splitCluster, capacityLeft) then
                local originalCount = clusterAnimals
                if setClusterCount(cluster, originalCount - capacityLeft) then
                    splitSnapshots[#splitSnapshots + 1] = {cluster = cluster, count = originalCount, splitCluster = splitCluster}
                    transferClusters[#transferClusters + 1] = splitCluster
                    selectedAnimals = selectedAnimals + capacityLeft
                    capacityLeft = 0
                else
                    setClusterCount(cluster, originalCount)
                end
            end
        end
        end
    end

    if selectedAnimals <= 0 or #transferClusters == 0 then
        return false, "The grazing animal clusters could not be fitted into the trailer's free capacity"
    end

    local beforeClusters, clusterSystem = getClustersFromTrailer(trailer)
    if clusterSystem == nil or clusterSystem.addPendingAddCluster == nil or clusterSystem.updateNow == nil then
        for _, snapshot in ipairs(splitSnapshots) do setClusterCount(snapshot.cluster, snapshot.count) end
        return false, "The trailer has no compatible server animal-cluster system"
    end
    local beforeCount = getAnimalCountFromClusters(beforeClusters)
    local beforeSnapshot = {}
    for _, cluster in ipairs(beforeClusters or {}) do beforeSnapshot[#beforeSnapshot + 1] = cluster end
    local queued, queuedCount = true, 0
    for _, cluster in ipairs(transferClusters) do
        local okQueue = pcall(clusterSystem.addPendingAddCluster, clusterSystem, cluster)
        if not okQueue then queued = false; break end
        queuedCount = queuedCount + 1
    end
    local updated = queuedCount == 0 or pcall(clusterSystem.updateNow, clusterSystem)
    local afterClusters = getClustersFromTrailer(trailer)
    local afterCount = getAnimalCountFromClusters(afterClusters)
    if not queued or not updated or afterCount < beforeCount + selectedAnimals then
        if self:isAlpacaType(targetAnimalTypeIndex) then
            if type(clusterSystem.addPendingRemoveCluster) == "function" then
                for _, cluster in ipairs(transferClusters) do
                    if self:alpacaClusterListContains(afterClusters, cluster) and not self:alpacaClusterListContains(beforeSnapshot, cluster) then
                        pcall(clusterSystem.addPendingRemoveCluster, clusterSystem, cluster)
                    end
                end
                pcall(clusterSystem.updateNow, clusterSystem)
            end
            local finalTrailer = getClustersFromTrailer(trailer) or {}
            for _, snapshot in ipairs(splitSnapshots) do
                if not self:alpacaClusterListContains(finalTrailer, snapshot.splitCluster) then setClusterCount(snapshot.cluster, snapshot.count) end
            end
            local retained = {}
            for _, cluster in ipairs(session.storedClusters) do
                if not fullTransferSet[cluster] or not self:alpacaClusterListContains(finalTrailer, cluster) then retained[#retained + 1] = cluster end
            end
            session.storedClusters = retained
            self:refreshSessionSpeciesState(session)
            session.animalClusterSystem = select(1, DerwenFieldPastures.createNativePastureClusterSystem(session.farmId, retained))
            session.alpacaRecoveryRequired = true
            self:refreshSessionAnimalVisuals(session)
            self:broadcastSessionStart(session)
            return false, "Alpaca load could not complete; stock reconciled between trailer and pasture. Retry with a compatible trailer"
        end
        if clusterSystem.addPendingRemoveCluster ~= nil then
            for _, cluster in ipairs(transferClusters) do
                if fpMpClusterListContains(afterClusters, cluster) and not fpMpClusterListContains(beforeClusters, cluster) then
                    pcall(clusterSystem.addPendingRemoveCluster, clusterSystem, cluster)
                end
            end
            pcall(clusterSystem.updateNow, clusterSystem)
        end
        for _, snapshot in ipairs(splitSnapshots) do setClusterCount(snapshot.cluster, snapshot.count) end
        return false, "The server could not load the grazing animals safely"
    end

    local remaining = {}
    for _, cluster in ipairs(session.storedClusters) do
        if not fullTransferSet[cluster] and getClusterAnimalCount(cluster) > 0 then remaining[#remaining + 1] = cluster end
    end
    session.storedClusters = remaining
    session.clusterCount = #remaining
    session.sheepCount = getAnimalCountFromClusters(remaining)
    session.stockingDensity = session.sheepCount / math.max(0.01, tonumber(session.areaHa) or 1)
    session.containsRLRMAnimals = sessionContainsRLRMAnimals(session)
    self:refreshSessionSpeciesState(session)
    if #remaining > 0 then
        session.animalClusterSystem = select(1, DerwenFieldPastures.createNativePastureClusterSystem(session.farmId, remaining))
    else
        session.animalClusterSystem = nil
    end

    local locationText = getSessionLocationText(session)
    self:refreshAfterDeparture(session)
    if #remaining == 0 or session.sheepCount <= 0 then
        logInfo("Server-authoritative reload complete: %s loadedAnimals=%d remainingAnimals=0 clusters=%d trailer='%s'", locationText, selectedAnimals,
            #transferClusters, tostring(trailer.getName ~= nil and trailer:getName() or trailer.xmlFilename))
        return true, string.format("%d %s loaded back from %s", selectedAnimals, self:getAnimalLabelForType(targetAnimalTypeIndex, selectedAnimals), locationText)
    end

    logInfo("Server-authoritative partial reload complete: %s loadedAnimals=%d remainingAnimals=%d remainingClusters=%d trailer='%s'", locationText,
        selectedAnimals, session.sheepCount, #session.storedClusters, tostring(trailer.getName ~= nil and trailer:getName() or trailer.xmlFilename))
    return true, string.format("%d %s loaded from %s; %d %s remain", selectedAnimals, self:getAnimalLabelForType(targetAnimalTypeIndex, selectedAnimals),
        locationText, session.sheepCount, self:getSessionAnimalLabel(session, session.sheepCount))
end


function DerwenFieldPastures:refreshAfterDeparture(session)
    local sessionKey = session.fieldId
    if session.sheepCount <= 0 then
        self:endPastureWelfareSession(session)
        deleteVisualSheep(session)
        self.sessions[sessionKey] = nil
        self:broadcastSessionStop(sessionKey)
        return
    end
    deleteVisualSheep(session)
    if self:isMixedSpeciesSession(session) then
        self:applySeasonalAvailability(session, false)
        self:ensureSessionFoodPools(session)
    elseif not self:isCowSession(session) then
        self:syncPastureWelfareSession(session, true)
        self:applySeasonalAvailability(session, false)
    else
        self:applySeasonalAvailability(session, false)
        self:ensureSessionFoodPools(session)
    end
    if g_client ~= nil then spawnVisualSheep(session, session.storedClusters[1]) end
    self:broadcastSessionStart(session)
end

DerwenFieldPastures.recoveryLocation = getSessionLocationText
function DerwenFieldPastures.recoverySite(session)
    local b = getSessionPolygonBounds(session)
    return string.format("%d/%.1f/%.1f/%.1f/%.1f",session.farmId,b.minX,b.minZ,b.maxX,b.maxZ)
end

function DerwenFieldPastures:removeEscapedHead(session,index,animal)
    local list = session.storedClusters
    if self.sessions[session.fieldId]~=session or list[index]~=animal then return false end
    local before = getClusterAnimalCount(animal)
    if before < 1 then return false end
    local system = session.animalClusterSystem
    local previous = {}
    for k,v in pairs(session) do previous[k]=v end
    local ok,err=pcall(function()
        if before>1 then
            animal:changeNumAnimals(-1)
            assert(getClusterAnimalCount(animal)==before-1, "animal split failed")
        else
            table.remove(list,index)
            if system and system.animals==list and system.updateIdMapping then
                system:updateIdMapping()
            elseif #list>0 then
                session.animalClusterSystem=assert(DerwenFieldPastures.createNativePastureClusterSystem(session.farmId,list))
            end
            if #list==0 then session.animalClusterSystem=nil end
        end
        session.clusterCount,session.sheepCount = #list,getAnimalCountFromClusters(list)
        session.stockingDensity = session.sheepCount/math.max(0.01,tonumber(session.areaHa) or 1)
        session.containsRLRMAnimals = sessionContainsRLRMAnimals(session)
        self:refreshSessionSpeciesState(session)
    end)
    if ok then return true end

    if before==1 then table.insert(list,index,animal)
    else
        local delta=before-getClusterAnimalCount(animal)
        if delta~=0 then pcall(animal.changeNumAnimals,animal,delta) end
    end
    for k in pairs(session) do if previous[k]==nil then session[k]=nil end end
    for k,v in pairs(previous) do session[k]=v end
    if system then
        for _,c in ipairs(list) do
            if c.setClusterSystem then pcall(c.setClusterSystem,c,system) end
        end
        if system.updateIdMapping then pcall(system.updateIdMapping,system) end
    end
    Logging.warning("[Freeform Pastures] Cancelled escape: %s",tostring(err))
    return false
end

function DerwenFieldPastures:getStrawFillTypeIndex()
    if FillType ~= nil and FillType.STRAW ~= nil then return FillType.STRAW end
    if g_fillTypeManager ~= nil and g_fillTypeManager.getFillTypeIndexByName ~= nil then
        local ok, value = pcall(g_fillTypeManager.getFillTypeIndexByName, g_fillTypeManager, "STRAW")
        if ok then return tonumber(value) end
    end
    return nil
end


function DerwenFieldPastures:getStrawBlowerImpactCandidates(vehicle, dischargeNode)
    local candidates = {}
    local function addCandidate(x, z, source)
        x = tonumber(x)
        z = tonumber(z)
        if x == nil or z == nil then return end
        for _, candidate in ipairs(candidates) do
            local dx = candidate.x - x
            local dz = candidate.z - z
            if dx * dx + dz * dz < 0.04 then
                return
            end
        end
        candidates[#candidates + 1] = { x = x, z = z, source = source or "unknown" }
    end

    if vehicle == nil or dischargeNode == nil then
        return candidates
    end

    -- Use the exact line GIANTS uses for tip-to-ground, not merely the vehicle or
    -- discharge-node origin. Sampling the full line makes the pasture decision robust
    -- for wide discharge effects and for blowers whose info node is offset from the
    -- visible nozzle.
    local info = dischargeNode.info
    if info ~= nil and info.node ~= nil and info.node ~= 0 and entityExists(info.node) then
        local zOffset = tonumber(info.zOffset) or 0
        local width = math.max(0, tonumber(info.width) or 0)

        local cx, _, cz = localToWorld(info.node, 0, 0, zOffset)
        addCandidate(cx, cz, "dischargeInfoCentre")

        if width > 0.01 then
            local sx, _, sz = localToWorld(info.node, -width, 0, zOffset)
            local ex, _, ez = localToWorld(info.node, width, 0, zOffset)
            addCandidate(sx, sz, "dischargeInfoStart")
            addCandidate(ex, ez, "dischargeInfoEnd")

            local q1x, _, q1z = localToWorld(info.node, -width * 0.5, 0, zOffset)
            local q3x, _, q3z = localToWorld(info.node, width * 0.5, 0, zOffset)
            addCandidate(q1x, q1z, "dischargeInfoQ1")
            addCandidate(q3x, q3z, "dischargeInfoQ3")
        end
    end

    -- Fallback/secondary sample for implements using the raycast distance directly.
    local raycast = dischargeNode.raycast
    local distance = tonumber(dischargeNode.dischargeDistance)
    if raycast ~= nil and raycast.node ~= nil and raycast.node ~= 0 and entityExists(raycast.node)
        and distance ~= nil and distance >= 0 and distance < math.huge then
        local x, y, z = getWorldTranslation(raycast.node)
        local yOffset = tonumber(raycast.yOffset) or 0
        y = y + yOffset
        local dx, dy, dz = 0, -1, 0
        if raycast.useWorldNegYDirection ~= true then
            dx, dy, dz = localDirectionToWorld(raycast.node, 0, -1, 0)
        end
        local hitDistance = distance + yOffset
        addCandidate(x + dx * hitDistance, z + dz * hitDistance, "raycastHit")
    end

    if dischargeNode.node ~= nil and dischargeNode.node ~= 0 and entityExists(dischargeNode.node) then
        local x, _, z = getWorldTranslation(dischargeNode.node)
        addCandidate(x, z, "dischargeNode")
    end

    return candidates
end

function DerwenFieldPastures:getStrawBlowerImpactPosition(vehicle, dischargeNode)
    local candidates = self:getStrawBlowerImpactCandidates(vehicle, dischargeNode)
    local candidate = candidates[1]
    if candidate ~= nil then
        return candidate.x, candidate.z, candidate.source
    end
    return nil, nil, "none"
end

function DerwenFieldPastures:isStrawBeddingDischargeVehicle(vehicle)
    if vehicle == nil or vehicle.spec_dischargeable == nil then
        return false
    end

    -- Native StrawBlower is definitive. Do not require the specialization function
    -- to appear as a raw instance member here: GIANTS resolves registered vehicle
    -- functions through the vehicle type, and attached implements may therefore not
    -- expose the method in the way an ordinary Lua table capability check expects.
    if vehicle.spec_strawBlower ~= nil then
        return true
    end

    -- Some implements that behave as straw blowers do not expose the specialization
    -- in the way we originally assumed. A bale-fed discharge FillUnit is the more
    -- useful capability test and keeps this generic without hard-coding Ravage.
    if ToolType ~= nil and ToolType.BALE ~= nil and vehicle.getFillUnitSupportsToolType ~= nil then
        for _, dischargeNode in ipairs(vehicle.spec_dischargeable.dischargeNodes or {}) do
            local fillUnitIndex = tonumber(dischargeNode.fillUnitIndex)
            if fillUnitIndex ~= nil then
                local ok, supports = pcall(vehicle.getFillUnitSupportsToolType, vehicle, fillUnitIndex, ToolType.BALE)
                if ok and supports == true then
                    return true
                end
            end
        end
    end

    return false
end

function DerwenFieldPastures:getStrawBlowerPastureTarget(vehicle, dischargeNode)
    if vehicle == nil or dischargeNode == nil or vehicle.spec_dischargeable == nil then
        return nil
    end

    local strawFillType = self:getStrawFillTypeIndex()
    if strawFillType == nil or vehicle.getDischargeFillType == nil then
        return nil
    end

    local okType, fillType = pcall(vehicle.getDischargeFillType, vehicle, dischargeNode)
    if not okType or fillType ~= strawFillType then
        return nil
    end

    local farmId = 0
    if vehicle.getActiveFarm ~= nil then
        local okFarm, value = pcall(vehicle.getActiveFarm, vehicle)
        if okFarm then farmId = tonumber(value) or 0 end
    end
    if farmId <= 0 and vehicle.getOwnerFarmId ~= nil then
        local okFarm, value = pcall(vehicle.getOwnerFarmId, vehicle)
        if okFarm then farmId = tonumber(value) or 0 end
    end

    local candidates = self:getStrawBlowerImpactCandidates(vehicle, dischargeNode)
    for _, candidate in ipairs(candidates) do
        local session = self:getFeedRingSessionAtPosition(candidate.x, candidate.z, farmId)
        if session ~= nil then
            return session, candidate.x, candidate.z, farmId, candidate.source
        end
    end

    local first = candidates[1]
    return nil,
        first ~= nil and first.x or nil,
        first ~= nil and first.z or nil,
        farmId,
        first ~= nil and first.source or "none"
end

function DerwenFieldPastures:applyStrawBlowerToPasture(vehicle, dischargeNode, emptyLiters, session, x, z, positionSource)
    if g_server == nil or vehicle == nil or dischargeNode == nil or session == nil or (tonumber(emptyLiters) or 0) <= 0 then
        return nil
    end

    local fillUnitIndex = tonumber(dischargeNode.fillUnitIndex)
    local strawFillType = self:getStrawFillTypeIndex()
    if fillUnitIndex == nil or strawFillType == nil or vehicle.addFillUnitFillLevel == nil then
        return nil
    end

    local sourceFillType = strawFillType
    if vehicle.getFillUnitFillType ~= nil then
        local okFill, valueFill = pcall(vehicle.getFillUnitFillType, vehicle, fillUnitIndex)
        if okFill and valueFill ~= nil then sourceFillType = valueFill end
    end
    if sourceFillType ~= strawFillType then
        return nil
    end

    local ownerFarmId = 0
    if vehicle.getOwnerFarmId ~= nil then
        local okOwner, valueOwner = pcall(vehicle.getOwnerFarmId, vehicle)
        if okOwner then ownerFarmId = tonumber(valueOwner) or 0 end
    end

    local unloadInfo = nil
    if vehicle.getFillVolumeUnloadInfo ~= nil and dischargeNode.unloadInfoIndex ~= nil then
        local okInfo, valueInfo = pcall(vehicle.getFillVolumeUnloadInfo, vehicle, dischargeNode.unloadInfoIndex)
        if okInfo then unloadInfo = valueInfo end
    end

    -- Keep GIANTS authoritative for the loaded physical bale: changing the native
    -- FillUnit causes StrawBlower:onFillUnitFillLevelChanged (or the equivalent
    -- bale-fed specialization) to reduce/delete the actual bale.
    local okDelta, delta = pcall(
        vehicle.addFillUnitFillLevel,
        vehicle,
        ownerFarmId,
        fillUnitIndex,
        -math.max(0, tonumber(emptyLiters) or 0),
        sourceFillType,
        ToolType ~= nil and ToolType.UNDEFINED or nil,
        unloadInfo
    )
    if not okDelta then
        logWarning(
            "Freeform straw-blower FillUnit removal failed for '%s': %s",
            tostring(vehicle.getName ~= nil and vehicle:getName() or vehicle.xmlFilename or "vehicle"),
            tostring(delta)
        )
        return nil
    end

    local removed = math.max(0, -(tonumber(delta) or 0))
    if removed <= 0.001 then
        return tonumber(delta) or 0
    end

    session.strawLitres = math.max(0, tonumber(session.strawLitres) or 0) + removed
    session.totalStrawAddedLitres = math.max(0, tonumber(session.totalStrawAddedLitres) or 0) + removed
    session.totalStrawBlownLitres = math.max(0, tonumber(session.totalStrawBlownLitres) or 0) + removed
    session.lastStrawBlowerX = x
    session.lastStrawBlowerZ = z
    self:broadcastSessionState(session)

    local now = g_currentMission ~= nil and tonumber(g_currentMission.time) or 0
    local lastLog = tonumber(vehicle.__freeformPasturesLastBlowerApplicationLogMs) or -100000
    if now - lastLog >= 2000 then
        vehicle.__freeformPasturesLastBlowerApplicationLogMs = now
        logInfo(
            "Straw blower '%s' applied %.1f L STRAW bedding to %s at %.1f, %.1f via %s; stored=%.1f L.",
            tostring(vehicle.getName ~= nil and vehicle:getName() or vehicle.xmlFilename or "vehicle"),
            removed,
            getSessionLocationText(session),
            tonumber(x) or 0,
            tonumber(z) or 0,
            tostring(positionSource or "unknown"),
            tonumber(session.strawLitres) or 0
        )
    end

    return tonumber(delta) or 0
end

function DerwenFieldPastures:patchStrawBlowerVehicle(vehicle)
    if vehicle == nil or vehicle.__freeformPasturesStrawBlowerPatched == true then
        return false
    end
    if not self:isStrawBeddingDischargeVehicle(vehicle) then
        return false
    end

    local originalDischargeToGround = vehicle.dischargeToGround
    if originalDischargeToGround == nil and Dischargeable ~= nil then
        originalDischargeToGround = Dischargeable.dischargeToGround
    end
    if originalDischargeToGround == nil then
        if vehicle.__freeformPasturesStrawBlowerPatchFailureLogged ~= true then
            vehicle.__freeformPasturesStrawBlowerPatchFailureLogged = true
            logWarning(
                "Unable to install STRAW ground-discharge bridge on '%s': no dischargeToGround function resolved.",
                tostring(vehicle.getName ~= nil and vehicle:getName() or vehicle.xmlFilename or "vehicle")
            )
        end
        return false
    end
    vehicle.__freeformPasturesOriginalDischargeToGround = originalDischargeToGround

    -- Hook the method that physically creates the terrain heap. GIANTS'
    -- Dischargeable:discharge() calls self:dischargeToGround() immediately before
    -- DensityMapHeightUtil.tipToGroundAroundLine(). Intercepting here guarantees that
    -- a successful Freeform bedding application cannot also leave a duplicate heap.
    vehicle.dischargeToGround = function(v, dischargeNode, emptyLiters)
        local strawFillType = DerwenFieldPastures:getStrawFillTypeIndex()
        local fillType = nil
        if strawFillType ~= nil and dischargeNode ~= nil and v.getDischargeFillType ~= nil then
            local okType, valueType = pcall(v.getDischargeFillType, v, dischargeNode)
            if okType then fillType = valueType end
        end

        if fillType == strawFillType then
            local session, x, z, farmId, positionSource = DerwenFieldPastures:getStrawBlowerPastureTarget(v, dischargeNode)
            if session ~= nil then
                local delta = DerwenFieldPastures:applyStrawBlowerToPasture(
                    v,
                    dischargeNode,
                    emptyLiters,
                    session,
                    x,
                    z,
                    positionSource
                )
                if delta ~= nil then
                    -- No material was tipped to the density-map heap, so there is no
                    -- minimum terrain-drop threshold to wait for.
                    return delta, false, true
                end
            else
                local now = g_currentMission ~= nil and tonumber(g_currentMission.time) or 0
                local lastLog = tonumber(v.__freeformPasturesLastBlowerMissLogMs) or -100000
                if now - lastLog >= 3000 then
                    v.__freeformPasturesLastBlowerMissLogMs = now
                    logInfo(
                        "Straw discharge '%s' reached direct ground bridge but no Freeform pasture matched at %.1f, %.1f via %s (farm=%s); native ground tipping retained.",
                        tostring(v.getName ~= nil and v:getName() or v.xmlFilename or "vehicle"),
                        tonumber(x) or 0,
                        tonumber(z) or 0,
                        tostring(positionSource or "unknown"),
                        tostring(farmId or 0)
                    )
                end
            end
        end

        return v.__freeformPasturesOriginalDischargeToGround(v, dischargeNode, emptyLiters)
    end

    vehicle.__freeformPasturesStrawBlowerPatched = true
    logInfo(
        "Direct STRAW ground-discharge bridge installed on bale-fed implement '%s'.",
        tostring(vehicle.getName ~= nil and vehicle:getName() or vehicle.xmlFilename or "vehicle")
    )
    return true
end

function DerwenFieldPastures:patchMissionStrawBlowers()
    if g_currentMission == nil then return 0 end

    -- FS25 stores loaded vehicles on VehicleSystem. Build one de-duplicated graph
    -- from that authoritative list and recursively include attached implements.
    local vehicles = {}
    local seen = {}
    self:addMissionVehicleGraph(vehicles, seen, 8)

    -- Keep the locally controlled root as a final fallback for unusual runtime
    -- arrangements and clients where the authoritative list is not yet populated.
    local controlledVehicle = select(1, getCurrentVehicleSafe())
    if controlledVehicle ~= nil then
        addVehicleAndAttached(vehicles, seen, controlledVehicle, 8)
    end

    local patched = 0
    for _, vehicle in ipairs(vehicles) do
        if self:patchStrawBlowerVehicle(vehicle) then
            patched = patched + 1
        end
    end
    return patched
end

function DerwenFieldPastures:consoleCommandStrawDebug(mode)
    local doPatch = string.lower(tostring(mode or "")) == "patch"
    local controlledVehicle, controlledSource = getCurrentVehicleSafe()

    local vehicles, seen = {}, {}
    local _, vehicleSystemCount, legacyMissionCount = self:addMissionVehicleGraph(vehicles, seen, 8)
    if controlledVehicle ~= nil then
        addVehicleAndAttached(vehicles, seen, controlledVehicle, 8)
    end

    logInfo("=== STRAW BLOWER DEBUG v%s ===", tostring(self.VERSION))
    logInfo("Authority: server=%s client=%s vehicleSystemVehicles=%d legacyMissionVehicles=%d controlledSource=%s controlled=%s",
        tostring(g_server ~= nil), tostring(g_client ~= nil), tonumber(vehicleSystemCount) or 0, tonumber(legacyMissionCount) or 0, tostring(controlledSource), tostring(controlledVehicle))
    logInfo("Discovery graph contains %d unique vehicle/implement object(s).", #vehicles)
    local interesting = 0
    local strawFillType = self:getStrawFillTypeIndex()

    for index, vehicle in ipairs(vehicles) do
        local name = nil
        if vehicle.getName ~= nil then
            local ok, value = pcall(vehicle.getName, vehicle)
            if ok then name = value end
        end
        name = tostring(name or vehicle.name or "unnamed")
        local config = tostring(vehicle.configFileName or vehicle.xmlFilename or "n/a")
        local typeName = tostring(vehicle.typeName or vehicle.vehicleType or "n/a")
        local lowerIdentity = string.lower(name .. " " .. config .. " " .. typeName)

        local hasStraw = vehicle.spec_strawBlower ~= nil
        local hasDischargeable = vehicle.spec_dischargeable ~= nil
        local hasFillUnit = vehicle.spec_fillUnit ~= nil
        local looksRelevant = hasStraw or hasDischargeable or string.find(lowerIdentity, "ravage", 1, true) ~= nil or string.find(lowerIdentity, "straw", 1, true) ~= nil

        if looksRelevant then
            interesting = interesting + 1
            local eligible = self:isStrawBeddingDischargeVehicle(vehicle)
            local rootText = "n/a"
            if vehicle.getRootVehicle ~= nil then
                local okRoot, root = pcall(vehicle.getRootVehicle, vehicle)
                if okRoot and root ~= nil then
                    local rootName = nil
                    if root.getName ~= nil then
                        local okName, valueName = pcall(root.getName, root)
                        if okName then rootName = valueName end
                    end
                    rootText = tostring(rootName or root.configFileName or root)
                end
            end

            logInfo("[%02d] name='%s' type=%s config=%s root=%s", index, name, typeName, config, rootText)
            logInfo("     specs: strawBlower=%s dischargeable=%s fillUnit=%s trailer=%s eligible=%s patched=%s patchFailureLogged=%s",
                tostring(hasStraw), tostring(hasDischargeable), tostring(hasFillUnit), tostring(vehicle.spec_trailer ~= nil),
                tostring(eligible), tostring(vehicle.__freeformPasturesStrawBlowerPatched == true), tostring(vehicle.__freeformPasturesStrawBlowerPatchFailureLogged == true))
            logInfo("     funcs: discharge=%s dischargeToGround=%s getDischargeFillType=%s getFillUnitSupportsToolType=%s addFillUnitFillLevel=%s getAttachedImplements=%s",
                tostring(type(vehicle.discharge)), tostring(type(vehicle.dischargeToGround)), tostring(type(vehicle.getDischargeFillType)),
                tostring(type(vehicle.getFillUnitSupportsToolType)), tostring(type(vehicle.addFillUnitFillLevel)), tostring(type(vehicle.getAttachedImplements)))

            if hasStraw then
                local spec = vehicle.spec_strawBlower
                local triggerCount = 0
                if type(spec.triggeredBales) == "table" then
                    for _, _ in pairs(spec.triggeredBales) do triggerCount = triggerCount + 1 end
                end
                local currentBaleLevel = nil
                local currentBaleFillType = nil
                if spec.currentBale ~= nil then
                    if spec.currentBale.getFillLevel ~= nil then
                        local okLevel, valueLevel = pcall(spec.currentBale.getFillLevel, spec.currentBale)
                        if okLevel then currentBaleLevel = valueLevel end
                    end
                    if spec.currentBale.getFillType ~= nil then
                        local okType, valueType = pcall(spec.currentBale.getFillType, spec.currentBale)
                        if okType then currentBaleFillType = valueType end
                    end
                end
                logInfo("     strawBlower: fillUnitIndex=%s currentBale=%s baleLevel=%s baleFillType=%s triggeredBales=%d triggerId=%s",
                    tostring(spec.fillUnitIndex), tostring(spec.currentBale ~= nil), tostring(currentBaleLevel), tostring(currentBaleFillType), triggerCount, tostring(spec.triggerId))
            end

            local fillUnits = hasFillUnit and vehicle.spec_fillUnit.fillUnits or nil
            if type(fillUnits) == "table" then
                for fillUnitIndex, _ in pairs(fillUnits) do
                    if type(fillUnitIndex) == "number" then
                        local level, fillType, supportsBale = nil, nil, nil
                        if vehicle.getFillUnitFillLevel ~= nil then
                            local ok, value = pcall(vehicle.getFillUnitFillLevel, vehicle, fillUnitIndex)
                            if ok then level = value end
                        end
                        if vehicle.getFillUnitFillType ~= nil then
                            local ok, value = pcall(vehicle.getFillUnitFillType, vehicle, fillUnitIndex)
                            if ok then fillType = value end
                        end
                        if vehicle.getFillUnitSupportsToolType ~= nil and ToolType ~= nil and ToolType.BALE ~= nil then
                            local ok, value = pcall(vehicle.getFillUnitSupportsToolType, vehicle, fillUnitIndex, ToolType.BALE)
                            if ok then supportsBale = value end
                        end
                        logInfo("     fillUnit[%s]: level=%s fillType=%s isSTRAW=%s supportsBALE=%s",
                            tostring(fillUnitIndex), tostring(level), tostring(fillType), tostring(fillType == strawFillType), tostring(supportsBale))
                    end
                end
            end

            if hasDischargeable then
                local spec = vehicle.spec_dischargeable
                local state = spec.currentDischargeState
                local currentIndex = nil
                if vehicle.getCurrentDischargeNodeIndex ~= nil then
                    local ok, value = pcall(vehicle.getCurrentDischargeNodeIndex, vehicle)
                    if ok then currentIndex = value end
                end
                logInfo("     dischargeable: state=%s currentIndex=%s nodes=%d isAllowed=%s asyncRaycast=%s",
                    tostring(state), tostring(currentIndex), #(spec.dischargeNodes or {}), tostring(spec.isDischargeAllowed), tostring(spec.isAsyncRaycastActive))

                for nodeIndex, dischargeNode in ipairs(spec.dischargeNodes or {}) do
                    local fillType = nil
                    if vehicle.getDischargeFillType ~= nil then
                        local ok, value = pcall(vehicle.getDischargeFillType, vehicle, dischargeNode)
                        if ok then fillType = value end
                    end
                    local infoX, infoZ, rayX, rayZ = nil, nil, nil, nil
                    if dischargeNode.info ~= nil and dischargeNode.info.node ~= nil and dischargeNode.info.node ~= 0 and entityExists(dischargeNode.info.node) then
                        infoX, _, infoZ = localToWorld(dischargeNode.info.node, 0, 0, tonumber(dischargeNode.info.zOffset) or 0)
                    end
                    if dischargeNode.raycast ~= nil and dischargeNode.raycast.node ~= nil and dischargeNode.raycast.node ~= 0 and entityExists(dischargeNode.raycast.node) then
                        rayX, _, rayZ = getWorldTranslation(dischargeNode.raycast.node)
                    end
                    local targetSession, targetX, targetZ, targetFarm, targetSource = self:getStrawBlowerPastureTarget(vehicle, dischargeNode)
                    logInfo("     dischargeNode[%d]: current=%s fillUnit=%s fillType=%s isSTRAW=%s canGround=%s hitTerrain=%s hit=%s distance=%s emptySpeed=%s",
                        nodeIndex, tostring(currentIndex == nodeIndex), tostring(dischargeNode.fillUnitIndex), tostring(fillType), tostring(fillType == strawFillType),
                        tostring(dischargeNode.canDischargeToGround), tostring(dischargeNode.dischargeHitTerrain), tostring(dischargeNode.dischargeHit),
                            tostring(dischargeNode.dischargeDistance), tostring(dischargeNode.emptySpeed))
                    logInfo("       info=(%s,%s) useRayHit=%s rayNode=(%s,%s) target=(%s,%s) source=%s farm=%s pasture=%s",
                        tostring(infoX), tostring(infoZ), tostring(dischargeNode.info ~= nil and dischargeNode.info.useRaycastHitPosition),
                        tostring(rayX), tostring(rayZ), tostring(targetX), tostring(targetZ), tostring(targetSource), tostring(targetFarm),
                        targetSession ~= nil and getSessionLocationText(targetSession) or "none")
                end
            end

            if doPatch then
                local okPatch, result = pcall(self.patchStrawBlowerVehicle, self, vehicle)
                logInfo("     manual patch attempt: ok=%s result=%s nowPatched=%s", tostring(okPatch), tostring(result), tostring(vehicle.__freeformPasturesStrawBlowerPatched == true))
            end
        end
    end

    if interesting == 0 then
        logWarning("STRAW blower debug found no vehicle/implement with strawBlower/dischargeable capability or a Ravage/straw identity.")
    end
    logInfo("=== STRAW BLOWER DEBUG END: interesting=%d total=%d patchMode=%s ===", interesting, #vehicles, tostring(doPatch))
    return string.format("STRAW blower debug: %d relevant object(s); see log.txt", interesting)
end

function DerwenFieldPastures:getCurrentActionState()
    if self.transferRequestPending then return nil, nil, nil, nil end
    local trailer = getFirstLivestockTrailerNearPlayer(true)
    if trailer ~= nil and trailer.rootNode ~= nil and trailer.rootNode ~= 0 then
        local x, _, z = getWorldTranslation(trailer.rootNode)
        local recovered = FreeformRecovery.nearest(getCurrentFarmId(), x, z)
        if recovered then return "recover", trailer, nil, recovered end
        local clusters = getClustersFromTrailer(trailer)
        local animalCount = clusters ~= nil and getAnimalCountFromClusters(clusters) or 0
        local paddockSession = findPaddockSessionAtPosition(self, x, z)
        local field = getFieldObjectAtWorldPosition(x, z)
        local fieldId = getFieldId(field)
        local fieldSession = fieldId ~= nil and self.sessions[fieldId] or nil

        -- A loaded trailer always means "add these animals". This lets the same
        -- grazing area accept any number of trailer trips without forcing the
        -- existing flock back into the trailer first.
        if animalCount > 0 then
            if paddockSession ~= nil and paddockSession.storedClusters ~= nil and #paddockSession.storedClusters > 0 then
                return "unloadPaddock", trailer, field, paddockSession
            end
            if fieldSession ~= nil and fieldSession.storedClusters ~= nil and #fieldSession.storedClusters > 0 then
                return "unloadField", trailer, field, fieldSession
            end

            local scan = getScannedPaddockAtPosition(self, x, z)
            if scan ~= nil then return "unloadPaddock", trailer, field, scan end
            if fieldId ~= nil then
                local owned = isOwnedByCurrentFarm(x, z)
                if owned then
                    local fruitTypeIndex, fruitName, growthState = getFruitInfoAtWorldPosition(x, z)
                    if validateGrazingWindow(fruitName, growthState, fruitTypeIndex) then return "unloadField", trailer, field, nil end
                end
            end
            local owned = isOwnedByCurrentFarm(x, z)
            if owned then return "scanPaddock", trailer, field, nil end
        else
            -- An empty trailer inside an existing session can load any compatible
            -- animal type present. Mixed pastures expose a local F1 selector.
            if paddockSession ~= nil and paddockSession.storedClusters ~= nil and #paddockSession.storedClusters > 0 then
                if #self:getSessionLoadAnimalTypeOptions(paddockSession, trailer) > 0 then
                    return "loadPaddock", trailer, nil, paddockSession
                end
            end
            if fieldSession ~= nil and fieldSession.storedClusters ~= nil and #fieldSession.storedClusters > 0 then
                if #self:getSessionLoadAnimalTypeOptions(fieldSession, trailer) > 0 then
                    return "loadField", trailer, field, fieldSession
                end
            end
        end
    end

    return nil, trailer, nil, nil
end

function DerwenFieldPastures:updateActionEventState()
    if self.actionEventIds == nil or #self.actionEventIds == 0 then return end
    local mode, trailer, field, context = self:getCurrentActionState()
    local text = nil
    local animalCount = 0
    if trailer ~= nil then
        local clusters = getClustersFromTrailer(trailer)
        animalCount = clusters ~= nil and getAnimalCountFromClusters(clusters) or 0
    end
    local trailerAnimalTypeIndex = nil
    if trailer ~= nil then
        local trailerClusters = getClustersFromTrailer(trailer)
        if trailerClusters ~= nil and trailerClusters[1] ~= nil then
            trailerAnimalTypeIndex = self:getClusterAnimalTypeIndex(trailerClusters[1])
        end
    end
    local trailerAnimalLabel = self:getAnimalLabelForType(trailerAnimalTypeIndex, animalCount)

    if mode == "recover" then
        text = "Collect recovered animal"
    elseif mode == "loadPaddock" or mode == "loadField" then
        local session = context
        local storedCount = session ~= nil and (tonumber(session.sheepCount) or 0) or 0
        if session ~= nil and trailer ~= nil and self:isMixedSpeciesSession(session) and animalCount == 0 then
            local selectedTypeIndex, options = self:getSelectedLoadAnimalTypeIndex(trailer, session)
            if selectedTypeIndex ~= nil then
                for _, option in ipairs(options or {}) do
                    if tonumber(option.animalTypeIndex) == tonumber(selectedTypeIndex) then
                        storedCount = option.count or 0
                        break
                    end
                end
                text = string.format("Load %d %s from %s", storedCount, self:getAnimalLabelForType(selectedTypeIndex, storedCount), getSessionLocationText(session))
            end
        end
        if text == nil then
            text = session ~= nil and string.format("Load %d %s from %s", storedCount, self:getSessionAnimalLabel(session, storedCount), getSessionLocationText(session)) or self.ACTION_TEXT_LOAD
        end
    elseif mode == "scanPaddock" then
        text = animalCount > 0 and string.format("Scan paddock and unload %d %s", animalCount, trailerAnimalLabel) or self.ACTION_TEXT_PADDOCK_SCAN
    elseif mode == "unloadPaddock" then
        local session = context ~= nil and context.storedClusters ~= nil and context or nil
        if animalCount > 0 and session ~= nil and #session.storedClusters > 0 then
            text = string.format("Add %d %s to %s (%d present)", animalCount, trailerAnimalLabel, getSessionLocationText(session), tonumber(session.sheepCount) or 0)
        else
            text = animalCount > 0 and string.format("Unload %d %s into fenced paddock", animalCount, trailerAnimalLabel) or self.ACTION_TEXT_UNLOAD
        end
    elseif mode == "unloadField" then
        local fieldId = getFieldId(field)
        local session = context ~= nil and context.storedClusters ~= nil and context or nil
        if fieldId ~= nil and animalCount > 0 and session ~= nil and #session.storedClusters > 0 then
            text = string.format("Add %d %s to field %s (%d present)", animalCount, trailerAnimalLabel, tostring(fieldId), tonumber(session.sheepCount) or 0)
        else
            text = fieldId ~= nil and animalCount > 0 and string.format("Unload %d %s into field %s", animalCount, trailerAnimalLabel, tostring(fieldId)) or self.ACTION_TEXT_UNLOAD
        end
    end
    local active = mode ~= nil
    for _, eventId in ipairs(self.actionEventIds) do setActionEventVisible(eventId, active, text) end
    self:updateAnimalTypeSelectorActionEvents(mode, trailer, context)
    self.lastActionMode = mode
end

function DerwenFieldPastures:onFieldGrazingAction()
    local mode, trailer, _, record = self:getCurrentActionState()
    if mode == "recover" then
        self:requestTransfer("recover", trailer, record.key)
        return
    end
    if mode == "loadPaddock" or mode == "loadField" then
        local _, _, _, session = self:getCurrentActionState()
        local selectedTypeIndex = nil
        if trailer ~= nil and session ~= nil then
            selectedTypeIndex = select(1, self:getSelectedLoadAnimalTypeIndex(trailer, session))
        end
        self:requestTransfer("load", trailer, selectedTypeIndex)
    elseif mode == "unloadPaddock" or mode == "unloadField" then
        self:consoleCommandUnloadTrailer()
    elseif mode == "scanPaddock" then
        if trailer ~= nil and trailer.rootNode ~= nil and trailer.rootNode ~= 0 then
            local tx, _, tz = getWorldTranslation(trailer.rootNode)
            self.pendingPaddockScanOrigin = {x=tx, z=tz, source="livestock trailer action"}
        end
        local result = self:consoleCommandScanPaddock()
        if self.lastPaddockScan ~= nil then self:consoleCommandUnloadTrailer() else logWarning("Paddock scan did not find a secure enclosure: %s", tostring(result)) end
    else
        showWarningMessage("Freeform Pastures: no valid pasture action is available here.")
    end
end

function DerwenFieldPastures:consoleCommandUnloadTrailer()
    local trailer = getFirstLoadedLivestockTrailer()
    if trailer == nil then return "No loaded livestock trailer found" end
    local _, message = self:requestTransfer("unload", trailer)
    return tostring(message)
end

function DerwenFieldPastures:consoleCommandLoadTrailer()
    local trailer = getFirstLivestockTrailerNearPlayer()
    if trailer == nil then return "No livestock trailer found" end
    local _, message = self:requestTransfer("load", trailer)
    return tostring(message)
end

function DerwenFieldPastures:consoleCommandSaveSafety()
    if g_server == nil then return "Freeform Pastures: this command is server-only in multiplayer" end
    local returnedSessions, returnedAnimals, failedSessions = self:runSaveSafety("manual command")
    return string.format("Save-safety returned %d animal(s) from %d session(s); failedSessions=%d", returnedAnimals or 0, returnedSessions or 0, failedSessions or 0)
end

function DerwenFieldPastures:consoleCommandTrailerScan()
    local vehicle, vehicleSource = getCurrentVehicleSafe()

    local vehicles = {}
    local seen = {}

    if vehicle ~= nil then
        dbg("Trailer scan starting from %s", tostring(vehicleSource))
        addVehicleAndAttached(vehicles, seen, vehicle, 4)
    else
        logWarning("No controlled vehicle reference found. Falling back to nearby vehicle scan around the player.")
    end

    local nearbyAdded = addNearbyVehicles(vehicles, seen, 35)
    if nearbyAdded > 0 then
        dbg("Trailer scan added %d nearby vehicle/implement candidate(s)", nearbyAdded)
    end

    if #vehicles == 0 then
        logWarning("No vehicle candidates found. Enter or stand beside a livestock trailer/tractor setup and try again.")
        return "No vehicle candidates"
    end

    local found = 0
    for _, v in ipairs(vehicles) do
        local info = getAnimalTrailerDebug(v)
        if info ~= nil then
            found = found + 1
            logInfo("Trailer scan: vehicle='%s' spec=%s animals=%s clusters=%s currentAnimalType=%s supportsSheep=%s supportsCattle=%s",
                tostring(info.vehicleName), tostring(info.specName), tostring(info.numAnimals), tostring(info.clusters), tostring(info.currentAnimalType),
                tostring(info.supportsSheep), tostring(info.supportsCattle))
        else
            dbg("Trailer scan ignored vehicle without livestock spec: %s", tostring(v.getName ~= nil and v:getName() or v.xmlFilename))
        end
    end

    if found == 0 then
        logWarning("No livestock trailer spec found on controlled vehicle, attached implements, or nearby vehicles.")
    end

    return string.format("Found %d livestock trailer candidate(s) from %d scanned vehicle(s)", found, #vehicles)
end


-- Animal Herding Lite compatibility provider ---------------------------------

function DerwenFieldPastures.fpHerdingSupportsAnimalType(animalTypeIndex)
    if animalTypeIndex == nil then return true end
    if AnimalType == nil or AnimalType.SHEEP == nil then return true end
    return tonumber(animalTypeIndex) == tonumber(AnimalType.SHEEP)
end

function DerwenFieldPastures:getHerdingSessionByKey(sessionKey, farmId)
    local key = tonumber(sessionKey)
    local session = key ~= nil and self.sessions[key] or nil
    if session == nil then return nil end
    if farmId ~= nil and tonumber(session.farmId) ~= tonumber(farmId) then return nil end
    if session.storedClusters == nil or #session.storedClusters == 0 then return nil end
    return session
end

function DerwenFieldPastures:getHerdingAnimalTypeIndex(session)
    if session == nil or self:isMixedSpeciesSession(session) or session.storedClusters == nil or session.storedClusters[1] == nil then return nil end
    local cluster = session.storedClusters[1]
    local animalType = getAnimalTypeFromCluster(cluster)
    return getAnimalTypeIndexFromCluster(cluster, animalType) or (animalType ~= nil and animalType.typeIndex or nil)
end

function DerwenFieldPastures:getHerdingSessionAtPosition(x, z, farmId, animalTypeIndex)
    if not DerwenFieldPastures.fpHerdingSupportsAnimalType(animalTypeIndex) then return nil end
    for _, session in pairs(self.sessions or {}) do
        if session ~= nil and not self:isMixedSpeciesSession(session) and session.storedClusters ~= nil and #session.storedClusters > 0 and tonumber(session.farmId) == tonumber(farmId) then
            local sessionType = self:getHerdingAnimalTypeIndex(session)
            if (animalTypeIndex == nil or sessionType == nil or tonumber(sessionType) == tonumber(animalTypeIndex)) and getIsPointInSession(session, x, z) then
                return session
            end
        end
    end
    return nil
end

function DerwenFieldPastures:getHerdingSessions(farmId, animalTypeIndex)
    local sessions = {}
    if not DerwenFieldPastures.fpHerdingSupportsAnimalType(animalTypeIndex) then return sessions end
    for _, session in pairs(self.sessions or {}) do
        if session ~= nil and not self:isMixedSpeciesSession(session) and session.storedClusters ~= nil and #session.storedClusters > 0
            and (farmId == nil or tonumber(session.farmId) == tonumber(farmId)) then
            local sessionType = self:getHerdingAnimalTypeIndex(session)
            if animalTypeIndex == nil or sessionType == nil or tonumber(sessionType) == tonumber(animalTypeIndex) then
                sessions[#sessions + 1] = session
            end
        end
    end
    return sessions
end

function DerwenFieldPastures:prepareHerdingStart(session)
    if g_server == nil or session == nil or session.storedClusters == nil or #session.storedClusters == 0 then
        return nil, "the grazing session has no stored animal clusters"
    end

    if self:isMixedSpeciesSession(session) then
        return nil, "mixed-species Freeform pastures are not detached through Animal Herding Lite"
    end
    local animalTypeIndex = self:getHerdingAnimalTypeIndex(session)
    if animalTypeIndex ~= nil and not DerwenFieldPastures.fpHerdingSupportsAnimalType(animalTypeIndex) then
        return nil, string.format("stored animal type %s is not sheep/goats", tostring(animalTypeIndex))
    end

    local records = {}

    for index, cluster in ipairs(session.storedClusters) do
        local visualData = getClusterVisualData(cluster)
        if visualData == nil or visualData.visualAnimalIndex == nil then
            return nil, string.format("visual data is unavailable for stored cluster %d", index)
        end

        local x, y, z = nil, nil, nil
        if session.usingNativeVisuals == true then
            x, z = getNativeVisualAnimalPosition(session, index)
        end
        if x == nil then
            x, z = getRandomPointInSession(session)
        end
        x = tonumber(x) or tonumber(session.originX) or 0
        z = tonumber(z) or tonumber(session.originZ) or 0
        y = tonumber(y) or getTerrainYSafe(x, z, tonumber(session.originY) or 0)

        records[#records + 1] = {
            cluster = cluster,
            animalTypeIndex = animalTypeIndex,
            visualAnimalIndex = visualData.visualAnimalIndex,
            tile = visualData.textureTile,
            x = x,
            y = y,
            z = z,
            rx = 0,
            ry = math.random() * math.pi * 2,
            rz = 0
        }
    end

    return records
end

function DerwenFieldPastures:detachHerdingSession(session)
    if session == nil then return false end
    -- Keep the welfare profile alive while the flock is in transit. The bridge
    -- finalises or ends it once the complete herding operation has settled.
    session.herdingBridgeWelfareDeferred = true
    deleteVisualSheep(session)
    self.sessions[session.fieldId] = nil
    self:broadcastSessionStop(session.fieldId)
    session.herdingBridgeOriginalSheepCount = tonumber(session.sheepCount) or getAnimalCountFromClusters(session.storedClusters)
    session.storedClusters = {}
    session.clusterCount = 0
    session.sheepCount = 0
    logInfo("Herding integration detached %s for manual movement.", getSessionLocationText(session))
    return true
end

function DerwenFieldPastures:finalizeHerdingOrigin(adapter)
    if adapter == nil then return true end
    local template = adapter.originTemplate or (adapter.descriptor ~= nil and adapter.descriptor.template or adapter.template)
    if template == nil or template.herdingBridgeWelfareDeferred ~= true then return true end

    if adapter.session == nil then
        self:endPastureWelfareSession(template)
    end
    template.herdingBridgeWelfareDeferred = nil
    adapter.originTemplate = nil
    return true
end

function DerwenFieldPastures:isHerdingPointInAdapter(adapter, x, z)
    if adapter == nil then return false end
    local descriptor = adapter.descriptor or {}
    local session = adapter.session or adapter.template or descriptor.session
    if session ~= nil then return getIsPointInSession(session, x, z) end
    if descriptor.kind == "field" and descriptor.fieldId ~= nil then
        return getIsSameField(x, z, descriptor.fieldId)
    end
    if descriptor.kind == "paddock" and descriptor.scan ~= nil then
        return pointInSessionPolygon(x, z, descriptor.scan.polygon)
    end
    return false
end

function DerwenFieldPastures:getHerdingDestinationDescriptor(x, z, farmId, animalTypeIndex, options)
    if not DerwenFieldPastures.fpHerdingSupportsAnimalType(animalTypeIndex) then return nil end

    local existing = self:getHerdingSessionAtPosition(x, z, farmId, animalTypeIndex)
    if existing ~= nil then
        return {
            key = existing.fieldId,
            session = existing,
            farmId = existing.farmId,
            animalTypeIndex = animalTypeIndex,
            originX = existing.originX,
            originY = existing.originY,
            originZ = existing.originZ,
            kind = isPaddockSession(existing) and "paddock" or "field"
        }
    end

    local field = getFieldObjectAtWorldPosition(x, z)
    local fieldId = getFieldId(field)
    if fieldId ~= nil and self.sessions[fieldId] == nil then
        local authorised = select(1, hasFarmAgriculturalAuthority(x, z, farmId))
        local fruitTypeIndex, fruitName, growthState = getFruitInfoAtWorldPosition(x, z)
        local allowed = validateGrazingWindow(fruitName, growthState, fruitTypeIndex)
        if authorised and allowed then
            return {
                key = fieldId,
                fieldId = fieldId,
                field = field,
                farmId = farmId,
                animalTypeIndex = animalTypeIndex,
                originX = x,
                originY = getTerrainYAtWorldPosition(x, z, 0),
                originZ = z,
                kind = "field"
            }
        end
    end

    if not select(1, hasFarmAgriculturalAuthority(x, z, farmId)) then return nil end

    self.requestFarmIdOverride = farmId
    self.pendingPaddockScanOrigin = { x = x, z = z, source = "shared herding integration" }
    self.pendingPaddockScanSilent = type(options) == "table" and options.silent == true
    local okScan = pcall(self.consoleCommandScanPaddock, self)
    self.requestFarmIdOverride = nil
    if not okScan then return nil end

    local scan = getScannedPaddockAtPosition(self, x, z)
    if scan == nil or scan.polygon == nil or #scan.polygon < 3 then return nil end
    local cx, cz = getPaddockPolygonCentroid(scan.polygon)
    local key = string.format("PENDING_%d_%d", math.floor((cx or x) * 10), math.floor((cz or z) * 10))
    return {
        key = key,
        scan = scan,
        farmId = farmId,
        animalTypeIndex = animalTypeIndex,
        originX = x,
        originY = getTerrainYAtWorldPosition(x, z, 0),
        originZ = z,
        kind = "paddock"
    }
end

function DerwenFieldPastures:acceptHerdingCluster(adapter, cluster)
    if g_server == nil or adapter == nil or cluster == nil then return false end
    local session = adapter.session
    local descriptor = adapter.descriptor or {}

    if session == nil and adapter.template ~= nil then
        session = adapter.template
        session.storedClusters = {}
        session.clusterCount = 0
        session.sheepCount = 0
        session.containsRLRMAnimals = false
        self.sessions[session.fieldId] = session
        adapter.newSession = true
    elseif session == nil and descriptor.kind == "field" then
        local created, result = self:createSession(descriptor.field, descriptor.originX, descriptor.originZ, 1, false, descriptor.farmId)
        if not created then return false, result end
        session = result
        session.storedClusters = {}
        session.clusterCount = 0
        session.sheepCount = 0
        adapter.newSession = true
    elseif session == nil and descriptor.kind == "paddock" then
        local created, result = self:createPaddockSession(descriptor.scan, descriptor.originX, descriptor.originZ, 1, descriptor.farmId)
        if not created then return false, result end
        session = result
        session.storedClusters = {}
        session.clusterCount = 0
        session.sheepCount = 0
        adapter.key = session.fieldId
        adapter.newSession = true
    end

    if session == nil then return false end
    session.storedClusters = session.storedClusters or {}
    session.storedClusters[#session.storedClusters + 1] = cluster
    session.storedAnimalType = session.storedAnimalType or getAnimalTypeFromCluster(cluster)
    adapter.session = session
    return session
end

function DerwenFieldPastures:finalizeHerdingAdapter(adapter)
    local session = adapter ~= nil and adapter.session or nil
    if session == nil or session.storedClusters == nil or #session.storedClusters == 0 then return false end

    deleteVisualSheep(session)
    session.clusterCount = #session.storedClusters
    session.sheepCount = getAnimalCountFromClusters(session.storedClusters)
    session.stockingDensity = session.sheepCount / math.max(0.01, tonumber(session.areaHa) or 1)
    session.containsRLRMAnimals = sessionContainsRLRMAnimals(session)
    session.lastGrazingGameTime = getFieldPasturesGameTime()
    session.lastGrazingMissionTime = getSafeMissionTime()
    self.sessions[session.fieldId] = session
    self:syncPastureWelfareSession(session, true)
    self:applySeasonalAvailability(session, session.seasonalAvailabilityInitialised ~= true)
    if g_client ~= nil then spawnVisualSheep(session, session.storedClusters[1]) end
    self:broadcastSessionStart(session)
    adapter.newSession = false
    logInfo("Herding integration settled %d animal(s) into %s.", session.sheepCount, getSessionLocationText(session))
    return true
end


function DerwenFieldPastures.fpCopyTransferClusters(source)
    local result = {}
    for _, cluster in ipairs(source or {}) do result[#result + 1] = cluster end
    return result
end

function DerwenFieldPastures:prepareHerdingTransferExport(adapter, clusters, context)
    if g_server == nil then return false, "only the server may prepare pasture exports" end
    if adapter == nil or adapter.provider ~= self then return false, "source adapter does not belong to Freeform Pastures" end
    if type(clusters) ~= "table" or #clusters == 0 then return false, "source export contains no clusters" end
    return { adapter = adapter, clusters = DerwenFieldPastures.fpCopyTransferClusters(clusters), context = context }
end

function DerwenFieldPastures:commitHerdingTransferExport(token, context, destinationCommitToken)
    if token == nil or token.adapter == nil then return false, "source export token is invalid" end
    return { committed = true, adapter = token.adapter }
end

function DerwenFieldPastures:prepareHerdingTransferImport(adapter, clusters, context)
    if g_server == nil then return false, "only the server may prepare pasture imports" end
    if adapter == nil or adapter.provider ~= self then return false, "destination adapter does not belong to Freeform Pastures" end
    if type(clusters) ~= "table" or #clusters == 0 then return false, "destination import contains no clusters" end

    local session = adapter.session or adapter.template
    local snapshot = nil
    if session ~= nil then
        snapshot = {
            session = session,
            storedClusters = DerwenFieldPastures.fpCopyTransferClusters(session.storedClusters),
            storedAnimalType = session.storedAnimalType,
            clusterCount = session.clusterCount,
            sheepCount = session.sheepCount,
            stockingDensity = session.stockingDensity,
            containsRLRMAnimals = session.containsRLRMAnimals,
            lastGrazingGameTime = session.lastGrazingGameTime,
            lastGrazingMissionTime = session.lastGrazingMissionTime,
            managerHadSession = self.sessions[session.fieldId] == session
        }
    end

    return {
        adapter = adapter,
        clusters = DerwenFieldPastures.fpCopyTransferClusters(clusters),
        adapterSession = adapter.session,
        adapterTemplate = adapter.template,
        adapterKey = adapter.key,
        adapterNewSession = adapter.newSession,
        descriptorSession = adapter.descriptor ~= nil and adapter.descriptor.session or nil,
        snapshot = snapshot,
        context = context
    }
end

function DerwenFieldPastures:rollbackHerdingTransferImport(token, context, commitToken, reason)
    if token == nil or token.adapter == nil then return false, "destination rollback token is invalid" end
    local adapter = token.adapter
    local currentSession = adapter.session
    local originalSession = token.snapshot ~= nil and token.snapshot.session or nil

    if currentSession ~= nil and currentSession ~= originalSession then
        deleteVisualSheep(currentSession)
        self.sessions[currentSession.fieldId] = nil
        self:endPastureWelfareSession(currentSession)
        self:broadcastSessionStop(currentSession.fieldId)
    end

    if originalSession ~= nil then
        deleteVisualSheep(originalSession)
        originalSession.storedClusters = DerwenFieldPastures.fpCopyTransferClusters(token.snapshot.storedClusters)
        originalSession.storedAnimalType = token.snapshot.storedAnimalType
        originalSession.clusterCount = token.snapshot.clusterCount
        originalSession.sheepCount = token.snapshot.sheepCount
        originalSession.stockingDensity = token.snapshot.stockingDensity
        originalSession.containsRLRMAnimals = token.snapshot.containsRLRMAnimals
        originalSession.lastGrazingGameTime = token.snapshot.lastGrazingGameTime
        originalSession.lastGrazingMissionTime = token.snapshot.lastGrazingMissionTime
        if token.snapshot.managerHadSession then
            self.sessions[originalSession.fieldId] = originalSession
        else
            self.sessions[originalSession.fieldId] = nil
        end
    end

    adapter.session = token.adapterSession
    adapter.template = token.adapterTemplate
    adapter.key = token.adapterKey
    adapter.newSession = token.adapterNewSession
    if adapter.descriptor ~= nil then adapter.descriptor.session = token.descriptorSession end

    if token.snapshot ~= nil and token.snapshot.managerHadSession and originalSession ~= nil and originalSession.storedClusters ~= nil and #originalSession.storedClusters > 0 then
        adapter.session = originalSession
        self:finalizeHerdingAdapter(adapter)
    end
    return true
end

function DerwenFieldPastures:commitHerdingTransferImport(token, context)
    if token == nil or token.adapter == nil then return false, "destination import token is invalid" end
    local adapter = token.adapter
    for _, cluster in ipairs(token.clusters or {}) do
        local session, reason = self:acceptHerdingCluster(adapter, cluster)
        if session == false or session == nil then
            self:rollbackHerdingTransferImport(token, context, nil, reason)
            return false, tostring(reason or "Freeform Pastures rejected a cluster")
        end
    end

    if not self:finalizeHerdingAdapter(adapter) then
        self:rollbackHerdingTransferImport(token, context, nil, "destination finalisation failed")
        return false, "Freeform Pastures could not finalise the imported flock"
    end

    return {
        session = adapter.session,
        adapter = adapter,
        clusterCount = #(token.clusters or {}),
        animalCount = adapter.session ~= nil and adapter.session.sheepCount or 0
    }
end

function DerwenFieldPastures:rollbackHerdingTransferExport(token, context, reason)
    if token == nil or token.adapter == nil then return false, "source rollback token is invalid" end
    local importToken, prepareReason = self:prepareHerdingTransferImport(token.adapter, token.clusters, context)
    if importToken == false or importToken == nil then return false, prepareReason end
    local commitToken, commitReason = self:commitHerdingTransferImport(importToken, context)
    if commitToken == false or commitToken == nil then return false, commitReason end
    return commitToken
end



fpPaddockInstallRuntimeFenceHooks = function()
    if Utils == nil or Utils.appendedFunction == nil then
        return
    end

    if PlaceableSystem ~= nil and PlaceableSystem.addPlaceable ~= nil and PlaceableSystem.__fieldPasturesFenceRegistryHooked ~= true then
        PlaceableSystem.addPlaceable = Utils.appendedFunction(PlaceableSystem.addPlaceable, function(_, placeable)
            fpPaddockRegisterRuntimeFence(placeable, "PlaceableSystem.addPlaceable")
        end)
        PlaceableSystem.__fieldPasturesFenceRegistryHooked = true
    end

    if Placeable ~= nil and Placeable.finalizePlacement ~= nil and Placeable.__fieldPasturesFenceFinalizeHooked ~= true then
        Placeable.finalizePlacement = Utils.appendedFunction(Placeable.finalizePlacement, function(placeable)
            fpPaddockRegisterRuntimeFence(placeable, "Placeable.finalizePlacement")
        end)
        Placeable.__fieldPasturesFenceFinalizeHooked = true
    end

    if PlaceableFence ~= nil and PlaceableFence.onLoad ~= nil and PlaceableFence.__fieldPasturesFenceOnLoadHooked ~= true then
        PlaceableFence.onLoad = Utils.appendedFunction(PlaceableFence.onLoad, function(placeable)
            fpPaddockRegisterRuntimeFence(placeable, "PlaceableFence.onLoad")
        end)
        PlaceableFence.__fieldPasturesFenceOnLoadHooked = true
    end

    if PlaceableFence ~= nil and PlaceableFence.addSegment ~= nil and PlaceableFence.__fieldPasturesFenceAddSegmentHooked ~= true then
        PlaceableFence.addSegment = Utils.appendedFunction(PlaceableFence.addSegment, function(placeable)
            fpPaddockRegisterRuntimeFence(placeable, "PlaceableFence.addSegment")
        end)
        PlaceableFence.__fieldPasturesFenceAddSegmentHooked = true
    end

    if PlaceableFence ~= nil and PlaceableFence.onDelete ~= nil and PlaceableFence.__fieldPasturesFenceDeleteHooked ~= true then
        PlaceableFence.onDelete = Utils.appendedFunction(PlaceableFence.onDelete, function(placeable)
            fpPaddockUnregisterRuntimeFence(placeable)
        end)
        PlaceableFence.__fieldPasturesFenceDeleteHooked = true
    end

    -- The current FS25 construction brush commits segments through FenceNewSegmentEvent
    -- to a singleton placeable exposing getFence(). Capture that parent directly.
    if FenceNewSegmentEvent ~= nil and FenceNewSegmentEvent.run ~= nil and FenceNewSegmentEvent.__fieldPasturesFenceEventHooked ~= true then
        FenceNewSegmentEvent.run = Utils.appendedFunction(FenceNewSegmentEvent.run, function(event)
            fpPaddockRegisterFenceCandidates(event, "FenceNewSegmentEvent.run", 4)
        end)
        FenceNewSegmentEvent.__fieldPasturesFenceEventHooked = true
    end

    if ConstructionBrushNewFence ~= nil and ConstructionBrushNewFence.initFence ~= nil and ConstructionBrushNewFence.__fieldPasturesInitFenceHooked ~= true then
        ConstructionBrushNewFence.initFence = Utils.appendedFunction(ConstructionBrushNewFence.initFence, function(brush)
            fpPaddockRegisterFenceCandidates(brush, "ConstructionBrushNewFence.initFence", 3)
        end)
        ConstructionBrushNewFence.__fieldPasturesInitFenceHooked = true
    end

    -- Placeable specialisation functions are registered before script mods load, so
    -- replacing PlaceableFence.addSegment alone does not alter every bound instance.
    -- Capture the actual placeable from the network event and construction screen too.
    if PlaceableFenceAddSegmentEvent ~= nil and PlaceableFenceAddSegmentEvent.run ~= nil and PlaceableFenceAddSegmentEvent.__fieldPasturesFenceEventHooked ~= true then
        PlaceableFenceAddSegmentEvent.run = Utils.appendedFunction(PlaceableFenceAddSegmentEvent.run, function(event)
            fpPaddockRegisterFenceCandidates(event, "PlaceableFenceAddSegmentEvent.run", 3)
        end)
        PlaceableFenceAddSegmentEvent.__fieldPasturesFenceEventHooked = true
    end

    if ConstructionScreen ~= nil and ConstructionScreen.setBrush ~= nil and ConstructionScreen.__fieldPasturesFenceSetBrushHooked ~= true then
        ConstructionScreen.setBrush = Utils.appendedFunction(ConstructionScreen.setBrush, function(screen)
            fpPaddockRegisterFenceCandidates(screen, "ConstructionScreen.setBrush", 4)
        end)
        ConstructionScreen.__fieldPasturesFenceSetBrushHooked = true
    end

    if ConstructionScreen ~= nil and ConstructionScreen.update ~= nil and ConstructionScreen.__fieldPasturesFenceUpdateHooked ~= true then
        ConstructionScreen.update = Utils.appendedFunction(ConstructionScreen.update, function(screen)
            fpPaddockRegisterFenceCandidates(screen, "ConstructionScreen.update", 4)
        end)
        ConstructionScreen.__fieldPasturesFenceUpdateHooked = true
    end
end

fpPaddockInstallRuntimeFenceHooks()

function DerwenFieldPastures:hookFieldPasturesSaveFunction(classTable, functionName, label)
    if classTable ~= nil and functionName ~= nil and classTable[functionName] ~= nil then
        local flagName = "__fieldPasturesSaveHooked_" .. tostring(functionName)
        if classTable[flagName] ~= true then
            classTable[functionName] = Utils.prependedFunction(classTable[functionName], function()
                DerwenFieldPastures._saveHookDepth = (DerwenFieldPastures._saveHookDepth or 0) + 1
                if DerwenFieldPastures._saveHookDepth ~= 1 then
                    return
                end

                -- Active pasture sessions are persisted directly. Saving must never
                -- perform a gameplay transfer or move animals back to a remote trailer.
                if g_server ~= nil and DerwenFieldPastures.loaded == true then
                    dbg("Direct pasture persistence active: leaving animals in their grazing session during save.")
                end
            end)
            classTable[functionName] = Utils.appendedFunction(classTable[functionName], function()
                DerwenFieldPastures._saveHookDepth = math.max(0, (DerwenFieldPastures._saveHookDepth or 1) - 1)
                if DerwenFieldPastures._saveHookDepth ~= 0 then
                    return
                end

                if g_server ~= nil and DerwenFieldPastures.loaded == true and DerwenFieldPastures.savePersistentSessions ~= nil then
                    DerwenFieldPastures:savePersistentSessions("game save hook")
                end
            end)
            classTable[flagName] = true
            dbg("Field Pastures hooked save function: %s.%s", tostring(label or "class"), tostring(functionName))
        end
    end
end

-- The mission-level save request can return before GIANTS has assigned the
-- write directory. Save alongside the native career files, once per write.
if FSCareerMissionInfo ~= nil and type(FSCareerMissionInfo.saveToXMLFile) == "function"
    and Utils ~= nil and Utils.appendedFunction ~= nil then
    FSCareerMissionInfo.saveToXMLFile = Utils.appendedFunction(FSCareerMissionInfo.saveToXMLFile, function(info)
        if g_server == nil or not DerwenFieldPastures.loaded or g_currentMission == nil
            or info == nil or info ~= g_currentMission.missionInfo or not info.isValid then
            return
        end
        DerwenFieldPastures:savePersistentSessions("career save")
        saveFieldPasturesSettings()
    end)
    DerwenFieldPastures.careerSaveHook = true
elseif Utils ~= nil and Utils.prependedFunction ~= nil and Utils.appendedFunction ~= nil then
    DerwenFieldPastures:hookFieldPasturesSaveFunction(FSBaseMission, "saveSavegame", "FSBaseMission")
    DerwenFieldPastures:hookFieldPasturesSaveFunction(Mission00, "saveSavegame", "Mission00")
    DerwenFieldPastures:hookFieldPasturesSaveFunction(BaseMission, "saveSavegame", "BaseMission")
end

if PlayerInputComponent ~= nil then
    PlayerInputComponent.registerGlobalPlayerActionEvents = Utils.appendedFunction(PlayerInputComponent.registerGlobalPlayerActionEvents, function(self)
        registerFieldGrazingActionEvent(DerwenFieldPastures, DerwenFieldPastures.onFieldGrazingAction)
        DerwenFieldPastures:registerAnimalTypeSelectorActionEvents()
    end)
end

-- Field Pastures uses the global player action event only.
-- Vehicle specialisation injection was removed after the R-key prompt proved stable.


addModEventListener(DerwenFieldPastures)

