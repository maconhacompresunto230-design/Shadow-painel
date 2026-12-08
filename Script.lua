local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local AMBIENT = Color3.fromRGB(195, 195, 195)
local OUTDOOR_AMBIENT = Color3.fromRGB(100, 100, 100)
local CLOCK_TIME = 14

local MAP_PRESETS = {
    ["Bank 2"]            = {L = 45, C = 20, X = 58, Y = 76, Z = 15},
    ["Biolab"]            = {L = 55, C = 15, X = 58, Y = 76, Z = 60},
    ["Factory"]           = {L = 45, C = 100, X = 58, Y = 76, Z = 100},
    ["Hospital 3"]        = {L = 41, C = 0, X = 58, Y = 76, Z = 55},
    ["Hotel 2"]           = {L = 30, C = 13, X = 58, Y = 75, Z = 33},
    ["House 2"]           = {L = 14, C = 66, X = 58, Y = 76, Z = 57},
    ["Mansion 2"]         = {L = 16, C = 0, X = 58, Y = 76, Z = 50},
    ["Mil Base"]          = {L = 10, C = 30, X = 58, Y = 76, Z = 100},
    ["Office 3"]          = {L = 0, C = 0, X = 58, Y = 76, Z = 73},
    ["Police Station"]    = {L = 66, C = 0, X = 58, Y = 76, Z = 12},
    ["Research Facility"] = {L = 30, C = 5, X = 58, Y = 76, Z = 60},
    ["Workplace"]         = {L = 15, C = 0, X = 58, Y = 76, Z = 25},
}

local MAP_SHADOW = {
    ["Bank 2"] = true,
    ["Biolab"] = true,
    ["Factory"] = true,
    ["Hospital 3"] = true,
    ["Hotel 2"] = false,
    ["House 2"] = true,
    ["Mansion 2"] = false,
    ["Mil Base"] = true,
    ["Office 3"] = true,
    ["Police Station"] = true,
    ["Research Facility"] = true,
    ["Workplace"] = true,
}

local MAP_GLOBALSHADOW = {
    ["Bank 2"] = false,
    ["Biolab"] = true,
    ["Factory"] = true,
    ["Hospital 3"] = false,
    ["Hotel 2"] = true,
    ["House 2"] = true,
    ["Mansion 2"] = true,
    ["Mil Base"] = true,
    ["Office 3"] = true,
    ["Police Station"] = true,
    ["Research Facility"] = true,
    ["Workplace"] = true,
}

local MAP_LIGHTS = {
    ["Bank 2"] = true,
    ["Biolab"] = true,
    ["Factory"] = true,
    ["Hospital 3"] = true,
    ["Hotel 2"] = true,
    ["House 2"] = false,
    ["Mansion 2"] = false,
    ["Mil Base"] = true,
    ["Office 3"] = false,
    ["Police Station"] = false,
    ["Research Facility"] = true,
    ["Workplace"] = false,
}

local MAP_KEYWORDS = {
    ["Bank 2"] = {"bank"},
    ["Biolab"] = {"biolab", "bio_lab", "bio lab", "lab"},
    ["Factory"] = {"factory"},
    ["Hospital 3"] = {"hospital"},
    ["Hotel 2"] = {"hotel"},
    ["House 2"] = {"house"},
    ["Mansion 2"] = {"mansion"},
    ["Mil Base"] = {"milbase", "mil_base", "mil base", "military"},
    ["Office 3"] = {"office"},
    ["Police Station"] = {"police"},
    ["Research Facility"] = {"research"},
    ["Workplace"] = {"workplace", "work place"},
}

pcall(function()
    Lighting.Technology = Enum.Technology.Voxel
end)

Lighting.Ambient = AMBIENT
Lighting.OutdoorAmbient = OUTDOOR_AMBIENT
Lighting.ClockTime = CLOCK_TIME

local ORIGINAL_BRIGHTNESS = Lighting.Brightness

local whiteIntensity = 100
local coloredIntensity = 100
local sunX = 58
local sunY = 76
local sunBrightness = 100

local currentMap = nil
local currentMapInstance = nil
local currentShadowState = false
local currentGlobalShadowState = false
local currentLightsState = true
local lastApplyTime = 0

local LightCache = {}

local function getMapInstance()
    for _, obj in ipairs(Workspace:GetChildren()) do
        local curr = obj

        while curr and curr ~= Workspace do
            local n = curr.Name:lower()

            for mapName, keywords in pairs(MAP_KEYWORDS) do
                for _, kw in ipairs(keywords) do
                    if n == kw or n:find(kw) then
                        return curr, mapName
                    end
                end
            end

            curr = curr.Parent
        end
    end

    return nil, nil
end

local function isColoredLight(col)
    local mx = math.max(col.R, col.G, col.B)
    local mn = math.min(col.R, col.G, col.B)

    return (mx - mn) > 0.15
end

local function RegistrarObjeto(obj)
    if obj:IsA("Light") and not LightCache[obj] then
        LightCache[obj] = {
            b = obj.Brightness,
            c = obj.Color
        }
    end
end

for _, obj in ipairs(Workspace:GetDescendants()) do
    RegistrarObjeto(obj)
end

Workspace.DescendantAdded:Connect(RegistrarObjeto)

local function applyAllLights()
    local fw = whiteIntensity / 100
    local fc = coloredIntensity / 100

    for obj, data in pairs(LightCache) do
        if obj and obj.Parent then
            if not currentLightsState then
                obj.Enabled = false
            else
                local isColor = isColoredLight(data.c)
                local factor = isColor and fc or fw

                obj.Color = data.c
                obj.Brightness = data.b * factor
                obj.Enabled = factor > 0.01
            end
        end
    end
end

local function applySun()
    Lighting.ClockTime = CLOCK_TIME
    Lighting.GeographicLatitude = ((sunY / 100) * 160) - 80
    Lighting.Brightness = ORIGINAL_BRIGHTNESS * (sunBrightness / 100)
    Lighting.Ambient = AMBIENT
    Lighting.OutdoorAmbient = OUTDOOR_AMBIENT
end

local SHADOW_IGNORE_NAMES = {
    "wall",
    "roof",
    "floor",
    "ceiling",
    "base",
    "map",
    "ground",
    "sky",
    "building",
    "structure"
}

local function shouldIgnoreShadow(part)
    if not part:IsA("BasePart") then
        return true
    end

    local s = part.Size

    if s.X >= 80 or s.Y >= 80 or s.Z >= 80 then
        return true
    end

    local name = part.Name:lower()

    for _, keyword in ipairs(SHADOW_IGNORE_NAMES) do
        if name:find(keyword) then
            return true
        end
    end

    return false
end

local function applyShadowToPart(part)
    if not part or not part.Parent or not part:IsA("BasePart") then
        return
    end

    part.CastShadow = currentShadowState and not shouldIgnoreShadow(part)
end

local function applyRealShadows()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            applyShadowToPart(obj)
        end
    end
end

local function applyMapPreset(mapName)
    local cfg = MAP_PRESETS[mapName]
    if not cfg then return end

    whiteIntensity = cfg.L
    coloredIntensity = cfg.C
    sunX = cfg.X
    sunY = cfg.Y
    sunBrightness = cfg.Z

    currentShadowState = MAP_SHADOW[mapName] or false
    currentGlobalShadowState = MAP_GLOBALSHADOW[mapName] or false
    currentLightsState = MAP_LIGHTS[mapName] == true

    applyAllLights()
    applySun()
    applyRealShadows()

    Lighting.GlobalShadows = currentGlobalShadowState
end

local function applyRealShadowsBatch()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            applyShadowToPart(obj)
        end
    end
end

local function checkAndApply(force)
    local inst, mapName = getMapInstance()
    if not inst then return end

    local now = os.clock()
    local instChanged = inst ~= currentMapInstance
    local timeExpired = (now - lastApplyTime) > 5

    if instChanged or force then
        currentMapInstance = inst
        currentMap = mapName

        applyMapPreset(mapName)

        lastApplyTime = now
    elseif timeExpired then
        lastApplyTime = now
    end
end

currentMapInstance = nil
currentMap = nil
lastApplyTime = 0

checkAndApply(true)

local newPartsQueue = {}
local processing = false

Workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") then
        table.insert(newPartsQueue, obj)

        if not processing then
            processing = true

            task.spawn(function()
                task.wait(0.2)

                for _, part in ipairs(newPartsQueue) do
                    applyShadowToPart(part)
                end

                newPartsQueue = {}
                processing = false
            end)
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(3)

        checkAndApply(false)

        if currentMap then
            applyRealShadowsBatch()

            if Lighting.GlobalShadows ~= currentGlobalShadowState then
                Lighting.GlobalShadows = currentGlobalShadowState
            end

            if Lighting.ClockTime ~= CLOCK_TIME then
                Lighting.ClockTime = CLOCK_TIME
            end

            if Lighting.Ambient ~= AMBIENT then
                Lighting.Ambient = AMBIENT
            end

            if Lighting.OutdoorAmbient ~= OUTDOOR_AMBIENT then
                Lighting.OutdoorAmbient = OUTDOOR_AMBIENT
            end
        end
    end
end)