local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local ALTURA = 40
local RAIO_GRADE = 440
local ESPACO = 4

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
    ["Bank 2"]            = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Biolab"]            = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Factory"]           = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Hospital 3"]        = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Hotel 2"]           = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["House 2"]           = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.50},
    ["Mansion 2"]         = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.50},
    ["Mil Base"]          = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Office 3"]          = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Police Station"]    = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Research Facility"] = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Workplace"]         = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.10},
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

local BIOLAB_SETTINGS = {
    CyanColor = Color3.fromRGB(0, 202, 255),
    GreenColor = Color3.fromRGB(0, 220, 170),
}

local ORIGINAL_SUN_BRIGHTNESS = Lighting.Brightness

pcall(function()
    Lighting.Technology = Enum.Technology.Voxel
end)

Lighting.Ambient = Color3.fromRGB(195, 195, 195)
Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)
Lighting.ShadowSoftness = 0

for _, c in ipairs(Lighting:GetChildren()) do
    if c:IsA("ColorCorrectionEffect") and c.Name == "OldLightRetro" then
        c:Destroy()
    end

    if c:IsA("ColorGradingEffect") and c.Name == "OldLightGrading" then
        c:Destroy()
    end
end

local retro = Instance.new("ColorCorrectionEffect")
retro.Name = "OldLightRetro"
retro.Brightness = -0.1
retro.Contrast = -0.2
retro.Saturation = -0.2
retro.Parent = Lighting

local currentMap = nil
local currentMapInstance = nil
local lastApplyTime = 0

local currentForceLight = 1
local currentSunBrightness = 1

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

local function isInBiolab(obj)
    local curr = obj.Parent

    while curr and curr ~= Workspace do
        local n = curr.Name:lower()

        if (n == "biolab" or n == "bio_lab" or n == "lab")
        and not n:find("outside")
        and not n:find("exterior")
        and not n:find("fora") then
            return true
        end

        curr = curr.Parent
    end

    return false
end

local LightCache = {}
local BioLabLights = {}

local function RegistrarObjeto(obj)
    if obj:IsA("Light") then
        if not LightCache[obj] then
            LightCache[obj] = {
                b = obj.Brightness,
                r = obj.Range,
                c = obj.Color,
                s = obj.Shadows
            }
        end

        if isInBiolab(obj) and not table.find(BioLabLights, obj) then
            local col = obj.Color

            local isRed = col.R > 0.6
                and col.G < 0.2
                and col.B < 0.2

            if not isRed then
                table.insert(BioLabLights, obj)
            end
        end
    end
end

for _, obj in pairs(Workspace:GetDescendants()) do
    RegistrarObjeto(obj)
end

Workspace.DescendantAdded:Connect(RegistrarObjeto)

local function applyAllLights()
    for obj, data in pairs(LightCache) do
        if obj and obj.Parent then
            if table.find(BioLabLights, obj) then
                local origCol = data.c

                local isGreen = origCol.G > origCol.R
                    and origCol.G > origCol.B

                local isCyan = origCol.B > origCol.R
                    and origCol.B > origCol.G

                local isRed = origCol.R > 0.6
                    and origCol.G < 0.2
                    and origCol.B < 0.2

                if isRed then
                    obj.Color = origCol
                elseif isGreen then
                    obj.Color = BIOLAB_SETTINGS.GreenColor
                elseif isCyan then
                    obj.Color = BIOLAB_SETTINGS.CyanColor
                else
                    obj.Color = origCol
                end

                obj.Brightness = data.b * currentForceLight
                obj.Enabled = true
            else
                obj.Color = data.c
                obj.Brightness = data.b * currentForceLight
                obj.Enabled = currentForceLight > 0.01
            end
        end
    end
end

local function applySun()
    Lighting.Brightness = ORIGINAL_SUN_BRIGHTNESS * currentSunBrightness
end

local function applyRealShadows()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local s = obj.Size

            if CeilingParts[obj] then
                obj.CastShadow = false
            else
                if s.X >= 80 or s.Y >= 80 or s.Z >= 80 then
                    obj.CastShadow = false
                else
                    obj.CastShadow = true
                end
            end
        end
    end
end

local function applyMapPreset(mapName)
    local cfg = MAP_PRESETS[mapName]
    if not cfg then return end

    Lighting.Ambient = Color3.fromRGB(195, 195, 195)
    Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)

    currentForceLight = cfg.FORCA_LUZ
    currentSunBrightness = cfg.BRILHO_SOL

    applyAllLights()
    applySun()
    applyRealShadows()

    task.spawn(applyCeilingShadows)
end

local function applyRealShadowsBatch()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local s = obj.Size

            if CeilingParts[obj] then
                obj.CastShadow = false
            elseif not (s.X >= 80 or s.Y >= 80 or s.Z >= 80) then
                if not obj.CastShadow then
                    obj.CastShadow = true
                end
            end
        end
    end
end

local function checkAndApply(force)
    local inst, mapName = getMapInstance()
    if not inst then return end

    local now = os.clock()
    local instChanged = (inst ~= currentMapInstance)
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
    if not currentMap then return end

    if obj:IsA("BasePart") then
        table.insert(newPartsQueue, obj)

        if not processing then
            processing = true

            task.spawn(function()
                task.wait(0.2)

                for _, part in ipairs(newPartsQueue) do
                    if part and part.Parent then
                        local s = part.Size

                        if CeilingParts[part] then
                            part.CastShadow = false
                        elseif not (s.X >= 80 or s.Y >= 80 or s.Z >= 80) then
                            part.CastShadow = true
                        end
                    end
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
        end
    end
end)