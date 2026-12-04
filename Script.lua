local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local ALTURA = 40
local RAIO_GRADE = 440
local ESPACO = 4

local HORARIO = 14
local LIGHTS_ENABLED = true

local AMBIENT = Color3.fromRGB(195, 195, 195)
local OUTDOOR_AMBIENT = Color3.fromRGB(100, 100, 100)

local CeilingParts = setmetatable({}, {__mode = "k"})

local function applyCeilingShadows()
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.IgnoreWater = true

    local ignorados = {}

    for x = -RAIO_GRADE, RAIO_GRADE, ESPACO do
        for z = -RAIO_GRADE, RAIO_GRADE, ESPACO do
            local origem = Vector3.new(x, 5, z)
            local direcao = Vector3.new(0, ALTURA, 0)

            params.FilterDescendantsInstances = ignorados

            local result = Workspace:Raycast(origem, direcao, params)

            if result and result.Instance:IsA("BasePart") then
                local teto = result.Instance
                teto.CastShadow = false
                CeilingParts[teto] = true
                table.insert(ignorados, teto)
            end
        end

        task.wait()
    end
end

local MAP_PRESETS = {
    ["Bank 2"]            = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.50},
    ["Biolab"]            = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Factory"]           = {FORCA_LUZ = 0.3, BRILHO_SOL = 2},
    ["Hospital 3"]        = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.50},
    ["Hotel 2"]           = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["House 2"]            = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.40},
    ["Mansion 2"]          = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.40},
    ["Mil Base"]           = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Office 3"]           = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Police Station"]     = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Research Facility"]  = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Workplace"]          = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.10},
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

Lighting.ClockTime = HORARIO
Lighting.Ambient = AMBIENT
Lighting.OutdoorAmbient = OUTDOOR_AMBIENT
Lighting.ShadowSoftness = 0.3

for _, c in ipairs(Lighting:GetChildren()) do
    if c:IsA("ColorCorrectionEffect") and c.Name == "OldLightRetro" then
        c:Destroy()
    end

    if c:IsA("ColorGradingEffect") and c.Name == "OldLightGrading" then
        c:Destroy()
    end
end

local ORIGINAL_SUN_BRIGHTNESS = Lighting.Brightness

local currentMap = nil
local currentMapInstance = nil
local lastApplyTime = 0

local currentForceLight = 0.5
local currentSunBrightness = 1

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

local LightCache = {}

local function RegistrarObjeto(obj)
    if obj:IsA("Light") and not LightCache[obj] then
        LightCache[obj] = {
            b = obj.Brightness,
            r = obj.Range,
            c = obj.Color,
            s = obj.Shadows
        }
    end
end

for _, obj in ipairs(Workspace:GetDescendants()) do
    RegistrarObjeto(obj)
end

Workspace.DescendantAdded:Connect(RegistrarObjeto)

local function applyAllLights()
    for obj, data in pairs(LightCache) do
        if obj and obj.Parent then
            obj.Color = data.c
            obj.Brightness = data.b * currentForceLight
            obj.Enabled = LIGHTS_ENABLED
        end
    end
end

local function applySun()
    Lighting.Brightness = ORIGINAL_SUN_BRIGHTNESS * currentSunBrightness
end

local function applyMapPreset(mapName)
    local cfg = MAP_PRESETS[mapName]
    if not cfg then return end

    Lighting.ClockTime = HORARIO
    Lighting.Ambient = AMBIENT
    Lighting.OutdoorAmbient = OUTDOOR_AMBIENT

    currentForceLight = cfg.FORCA_LUZ
    currentSunBrightness = cfg.BRILHO_SOL

    applyAllLights()
    applySun()
end

local function checkAndApply(force)
    local inst, mapName = getMapInstance()
    if not inst then return end

    if inst ~= currentMapInstance or force then
        currentMapInstance = inst
        currentMap = mapName

        applyMapPreset(mapName)
        lastApplyTime = os.clock()
    end
end

checkAndApply(true)

Workspace.DescendantAdded:Connect(function(obj)
    if not currentMap then return end

    if obj:IsA("Light") then
        RegistrarObjeto(obj)

        local data = LightCache[obj]
        if data then
            obj.Color = data.c
            obj.Brightness = data.b * currentForceLight
            obj.Enabled = LIGHTS_ENABLED
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(3)
        checkAndApply(false)
    end
end)

task.spawn(applyCeilingShadows)