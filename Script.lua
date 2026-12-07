local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local MAP_PRESETS = {
    ["Bank 2"]            = {L = 45, Z = 15},
    ["Biolab"]            = {L = 55, Z = 60},
    ["Factory"]           = {L = 45, Z = 100},
    ["Hospital 3"]        = {L = 41, Z = 55},
    ["Hotel 2"]           = {L = 30, Z = 33},
    ["House 2"]           = {L = 14, Z = 57},
    ["Mansion 2"]         = {L = 16, Z = 50},
    ["Mil Base"]          = {L = 10, Z = 100},
    ["Office 3"]          = {L = 0, Z = 73},
    ["Police Station"]    = {L = 66, Z = 12},
    ["Research Facility"] = {L = 30, Z = 60},
    ["Workplace"]         = {L = 15, Z = 25},
}

local MAP_SHADOW = {
    ["Bank 2"]            = false,
    ["Biolab"]            = false,
    ["Factory"]           = false,
    ["Hospital 3"]        = false,
    ["Hotel 2"]           = false,
    ["House 2"]           = false,
    ["Mansion 2"]         = false,
    ["Mil Base"]          = false,
    ["Office 3"]          = false,
    ["Police Station"]    = false,
    ["Research Facility"] = false,
    ["Workplace"]         = false,
}

local MAP_GLOBALSHADOW = {
    ["Bank 2"]            = false,
    ["Biolab"]            = true,
    ["Factory"]           = true,
    ["Hospital 3"]        = true,
    ["Hotel 2"]           = true,
    ["House 2"]           = true,
    ["Mansion 2"]         = true,
    ["Mil Base"]          = true,
    ["Office 3"]          = true,
    ["Police Station"]    = true,
    ["Research Facility"] = true,
    ["Workplace"]         = true,
}

local MAP_KEYWORDS = {
    ["Bank 2"]            = {"bank"},
    ["Biolab"]            = {"biolab", "bio_lab", "bio lab", "lab"},
    ["Factory"]           = {"factory"},
    ["Hospital 3"]        = {"hospital"},
    ["Hotel 2"]           = {"hotel"},
    ["House 2"]           = {"house"},
    ["Mansion 2"]         = {"mansion"},
    ["Mil Base"]          = {"milbase", "mil_base", "mil base", "military"},
    ["Office 3"]          = {"office"},
    ["Police Station"]    = {"police"},
    ["Research Facility"] = {"research"},
    ["Workplace"]         = {"workplace", "work place"},
}

local ORIGINAL_BRIGHTNESS = Lighting.Brightness

pcall(function()
    Lighting.Technology = Enum.Technology.Voxel
end)

Lighting.ClockTime = 14
Lighting.ColorShift_Top = Color3.new(0, 0, 0)
Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)

for _, c in ipairs(Lighting:GetChildren()) do
    if c:IsA("ColorCorrectionEffect") and c.Name == "OldLightRetro" then
        c:Destroy()
    end

    if c:IsA("ColorGradingEffect") and c.Name == "OldLightGrading" then
        c:Destroy()
    end
end

local currentMap = nil
local currentMapInstance = nil
local currentMapPreset = nil
local currentShadowState = false
local currentGlobalShadowState = false
local lastApplyTime = 0

local LightCache = {}

local function getMapInstance()
    for _, obj in ipairs(Workspace:GetChildren()) do
        local curr = obj

        while curr and curr ~= Workspace do
            local n = curr.Name:lower()

            for mapName, keywords in pairs(MAP_KEYWORDS) do
                for _, kw in ipairs(keywords) do
                    if n == kw or n:find(kw, 1, true) then
                        return curr, mapName
                    end
                end
            end

            curr = curr.Parent
        end
    end

    return nil, nil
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
    if not currentMapPreset then return end

    local fw = currentMapPreset.L / 100

    for obj, data in pairs(LightCache) do
        if obj and obj.Parent then
            obj.Color = data.c
            obj.Brightness = data.b * fw
            obj.Enabled = fw > 0.01
        end
    end
end

local function applyRealShadows(enable)
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            obj.CastShadow = false
        end
    end
end

local function applyMapPreset(mapName)
    local cfg = MAP_PRESETS[mapName]
    if not cfg then return end

    currentMapPreset = cfg

    currentShadowState = MAP_SHADOW[mapName]
    currentGlobalShadowState = MAP_GLOBALSHADOW[mapName] or false

    Lighting.ClockTime = 14

    Lighting.Brightness = ORIGINAL_BRIGHTNESS * (cfg.Z / 100)

    applyAllLights()
    applyRealShadows(false)

    Lighting.GlobalShadows = currentGlobalShadowState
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

checkAndApply(true)

Workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("BasePart") then
        obj.CastShadow = false
    end
end)

task.spawn(function()
    while true do
        task.wait(3)

        checkAndApply(false)

        if currentMap and currentMapPreset then
            Lighting.ClockTime = 14

            local shouldBrightness =
                ORIGINAL_BRIGHTNESS * (currentMapPreset.Z / 100)

            if Lighting.Brightness ~= shouldBrightness then
                Lighting.Brightness = shouldBrightness
            end

            if Lighting.GlobalShadows ~= currentGlobalShadowState then
                Lighting.GlobalShadows = currentGlobalShadowState
            end
        end
    end
end)