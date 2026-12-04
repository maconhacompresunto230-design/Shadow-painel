local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local ALTURA = 40
local RAIO_GRADE = 440
local ESPACO = 4

Lighting.Technology = Enum.Technology.Voxel
Lighting.ClockTime = 14
Lighting.Ambient = Color3.fromRGB(195, 195, 195)
Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)

local MAP_PRESETS = {
    ["Bank 2"]            = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.50},
    ["Biolab"]            = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Factory"]           = {FORCA_LUZ = 0.3, BRILHO_SOL = 2},
    ["Hospital 3"]        = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.50},
    ["Hotel 2"]           = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["House 2"]           = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.50},
    ["Mansion 2"]         = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.50},
    ["Mil Base"]          = {FORCA_LUZ = 0.2, BRILHO_SOL = 2},
    ["Office 3"]          = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Police Station"]    = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Research Facility"] = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Workplace"]         = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.10},
}

local MAP_SHADOW = {
    ["Bank 2"] = true,
    ["Biolab"] = true,
    ["Factory"] = true,
    ["Hospital 3"] = true,
    ["Hotel 2"] = true,
    ["House 2"] = true,
    ["Mansion 2"] = true,
    ["Mil Base"] = true,
    ["Office 3"] = true,
    ["Police Station"] = true,
    ["Research Facility"] = true,
    ["Workplace"] = true,
}

local MAP_GLOBALSHADOW = {
    ["Bank 2"] = true,
    ["Biolab"] = true,
    ["Factory"] = true,
    ["Hospital 3"] = true,
    ["Hotel 2"] = true,
    ["House 2"] = true,
    ["Mansion 2"] = true,
    ["Mil Base"] = true,
    ["Office 3"] = true,
    ["Police Station"] = true,
    ["Research Facility"] = true,
    ["Workplace"] = true,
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

local currentMap = nil
local currentMapInstance = nil
local currentShadowState = false
local currentGlobalShadowState = false
local lastApplyTime = 0

local LightCache = {}

local function RegistrarObjeto(obj)
    if obj:IsA("Light") and not LightCache[obj] then
        LightCache[obj] = {
            b = obj.Brightness
        }
    end
end

for _, obj in ipairs(Workspace:GetDescendants()) do
    RegistrarObjeto(obj)
end

Workspace.DescendantAdded:Connect(RegistrarObjeto)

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

local function applyAllLights(cfg)
    for obj, data in pairs(LightCache) do
        if obj and obj.Parent then
            obj.Brightness = cfg.FORCA_LUZ
            obj.Enabled = cfg.FORCA_LUZ > 0
        end
    end
end

local function applySun(cfg)
    Lighting.ClockTime = 14
    Lighting.Brightness = cfg.BRILHO_SOL
end

local function applyCeilingShadows(enable)
    if not enable then
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("BasePart") then
                obj.CastShadow = false
            end
        end
        return
    end

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            obj.CastShadow = true
        end
    end

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.IgnoreWater = true

    for x = -RAIO_GRADE, RAIO_GRADE, ESPACO do
        for z = -RAIO_GRADE, RAIO_GRADE, ESPACO do

            local origem = Vector3.new(x, ALTURA, z)
            local direcao = Vector3.new(0, ALTURA, 0)

            local ignoradosLocal = {}

            for i = 1, 2 do
                params.FilterDescendantsInstances = ignoradosLocal

                local resultado = Workspace:Raycast(
                    origem,
                    direcao,
                    params
                )

                if resultado then
                    local teto = resultado.Instance

                    if teto:IsA("BasePart") then
                        CeilingParts[teto] = true
                        teto.CastShadow = false

                        table.insert(ignoradosLocal, teto)
                    else
                        break
                    end
                else
                    break
                end
            end
        end

        task.wait()
    end
end

local function applyMapPreset(mapName)
    local cfg = MAP_PRESETS[mapName]
    if not cfg then return end

    currentShadowState = MAP_SHADOW[mapName] or false
    currentGlobalShadowState = MAP_GLOBALSHADOW[mapName] or false

    applyAllLights(cfg)
    applySun(cfg)

    task.spawn(function()
        applyCeilingShadows(currentShadowState)
    end)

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

task.spawn(function()
    while true do
        task.wait(3)

        checkAndApply(false)

        if currentMap then
            Lighting.ClockTime = 14
            Lighting.Ambient = Color3.fromRGB(195, 195, 195)
            Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)

            if Lighting.GlobalShadows ~= currentGlobalShadowState then
                Lighting.GlobalShadows = currentGlobalShadowState
            end
        end
    end
end)