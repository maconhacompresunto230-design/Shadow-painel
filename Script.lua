local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local ALTURA = 40
local RAIO_GRADE = 240
local ESPACO = 4

local CeilingParts = setmetatable({}, {__mode = "k"})

local function applyCeilingShadows()
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.IgnoreWater = true

    local ignorados = {}

    for x = -RAIO_GRADE, RAIO_GRADE, ESPACO do
        for z = -RAIO_GRADE, RAIO_GRADE, ESPACO do
            local origem = Vector3.new(x, ALTURA, z)
            local direcao = Vector3.new(0, -ALTURA, 0)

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
    ["Bank 2"]            = {L = 55, C = 20, X = 100, Y = 76, Z = 100},
    ["Biolab"]            = {L = 60, C = 20, X = 100, Y = 76, Z = 100},
    ["Factory"]           = {L = 55, C = 30, X = 100, Y = 76, Z = 100},
    ["Hospital 3"]        = {L = 55, C = 15, X = 100, Y = 76, Z = 100},
    ["Hotel 2"]           = {L = 50, C = 20, X = 100, Y = 75, Z = 100},
    ["House 2"]           = {L = 45, C = 20, X = 100, Y = 76, Z = 100},
    ["Mansion 2"]         = {L = 45, C = 15, X = 100, Y = 76, Z = 100},
    ["Mil Base"]          = {L = 45, C = 20, X = 100, Y = 76, Z = 100},
    ["Office 3"]          = {L = 45, C = 15, X = 100, Y = 76, Z = 100},
    ["Police Station"]    = {L = 60, C = 15, X = 100, Y = 76, Z = 100},
    ["Research Facility"] = {L = 50, C = 15, X = 100, Y = 76, Z = 100},
    ["Workplace"]         = {L = 45, C = 15, X = 100, Y = 76, Z = 100},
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
    ["Bank 2"] = false,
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

local BIOLAB_SETTINGS = {
    CyanColor = Color3.fromRGB(0, 202, 255),
    GreenColor = Color3.fromRGB(0, 220, 170),
    CyanBrightness = 1.4,
    GreenBrightness = 0.3,
}

local ORIGINAL_SUN_SETTINGS = {
    Brightness = Lighting.Brightness,
    ExposureCompensation = Lighting.ExposureCompensation,
    ClockTime = Lighting.ClockTime,
    GeographicLatitude = Lighting.GeographicLatitude,
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    FogColor = Lighting.FogColor,
    FogStart = Lighting.FogStart,
    FogEnd = Lighting.FogEnd,
    GlobalShadows = Lighting.GlobalShadows,
    ShadowSoftness = Lighting.ShadowSoftness,
    Technology = Lighting.Technology,
}

pcall(function()
    Lighting.Technology = Enum.Technology.Voxel
end)

Lighting.Ambient = Color3.fromRGB(195, 195, 195)
Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)
Lighting.ShadowSoftness = 0.3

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
retro.TintColor = Color3.fromRGB(255, 248, 238)
retro.Parent = Lighting

Lighting.ColorShift_Top = Color3.fromRGB(200, 200, 200)
Lighting.ColorShift_Bottom = Color3.fromRGB(190, 190, 190)

local whiteIntensity = 100
local coloredIntensity = 100
local sunX = 100
local sunY = 76
local sunBrightness = 100

local currentMap = nil
local currentMapInstance = nil
local currentShadowState = false
local currentGlobalShadowState = false
local lastApplyTime = 0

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

local function isColoredLight(col)
    local mx = math.max(col.R, col.G, col.B)
    local mn = math.min(col.R, col.G, col.B)

    return (mx - mn) > 0.15
end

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
    local fw = whiteIntensity / 100
    local fc = coloredIntensity / 100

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
                    obj.Brightness = data.b * fw
                elseif isGreen then
                    obj.Color = BIOLAB_SETTINGS.GreenColor
                    obj.Brightness = data.b * fc * BIOLAB_SETTINGS.GreenBrightness
                elseif isCyan then
                    obj.Color = BIOLAB_SETTINGS.CyanColor
                    obj.Brightness = data.b * fc * BIOLAB_SETTINGS.CyanBrightness
                else
                    obj.Color = origCol
                    obj.Brightness = data.b * fw
                end

                obj.Enabled = true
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
    Lighting.ClockTime = (sunX / 100) * 14
    Lighting.GeographicLatitude = ((sunY / 100) * 160) - 80
    Lighting.Brightness = ORIGINAL_SUN_SETTINGS.Brightness * (sunBrightness / 100)
end

local function applyRealShadows(enable)
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local s = obj.Size

            if CeilingParts[obj] then
                obj.CastShadow = false
            elseif enable then
                if s.X >= 80 or s.Y >= 80 or s.Z >= 80 then
                    obj.CastShadow = false
                else
                    obj.CastShadow = true
                end
            else
                obj.CastShadow = false
            end
        end
    end
end

local function applyMapPreset(mapName)
    local cfg = MAP_PRESETS[mapName]
    if not cfg then return end

    Lighting.Ambient = Color3.fromRGB(195, 195, 195)
    Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)

    whiteIntensity = cfg.L
    coloredIntensity = cfg.C
    sunX = cfg.X
    sunY = cfg.Y
    sunBrightness = cfg.Z

    currentShadowState = MAP_SHADOW[mapName] or false
    currentGlobalShadowState = MAP_GLOBALSHADOW[mapName] or false

    applyAllLights()
    applySun()
    applyRealShadows(currentShadowState)

    Lighting.GlobalShadows = currentGlobalShadowState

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
    if not currentMap or not currentShadowState then return end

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

        if currentMap and currentShadowState then
            applyRealShadowsBatch()
        end

        if currentMap then
            local shouldGlobal = currentGlobalShadowState

            if Lighting.GlobalShadows ~= shouldGlobal then
                Lighting.GlobalShadows = shouldGlobal
            end
        end
    end
end)