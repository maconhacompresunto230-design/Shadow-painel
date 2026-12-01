
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer

-- CONFIGURAÇÕES DOS TETOS
local ALTURA = 60
local RAIO_GRADE = 600
local ESPACO = 6

local MAP_CONFIG = {
    ["Bank 2"] = {GLOBAL_SHADOWS = true},
    ["Biolab"] = {GLOBAL_SHADOWS = true},
    ["Factory"] = {GLOBAL_SHADOWS = true},
    ["Hospital 3"] = {GLOBAL_SHADOWS = true},
    ["Hotel 2"] = {GLOBAL_SHADOWS = true},
    ["House 2"] = {GLOBAL_SHADOWS = true},
    ["Mansion 2"] = {GLOBAL_SHADOWS = true},
    ["Mil Base"] = {GLOBAL_SHADOWS = true},
    ["Office 3"] = {GLOBAL_SHADOWS = true},
    ["Police Station"] = {GLOBAL_SHADOWS = true},
    ["Research Facility"] = {GLOBAL_SHADOWS = true},
    ["Workplace"] = {GLOBAL_SHADOWS = true},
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

for _, v in ipairs(Lighting:GetChildren()) do
    if v:IsA("Atmosphere")
    or v:IsA("BloomEffect")
    or v:IsA("SunRaysEffect")
    or v:IsA("ColorCorrectionEffect")
    or v:IsA("DepthOfFieldEffect") then
        v:Destroy()
    end
end

Lighting.Technology = Enum.Technology.Voxel
Lighting.GlobalShadows = false

Lighting.Brightness = 2.25
Lighting.ClockTime = 14
Lighting.ExposureCompensation = 0

Lighting.Ambient = Color3.fromRGB(195, 195, 195)
Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)

Lighting.FogStart = 100000
Lighting.FogEnd = 100000
Lighting.FogColor = Color3.fromRGB(255, 255, 255)

Lighting.EnvironmentDiffuseScale = 0
Lighting.EnvironmentSpecularScale = 0

pcall(function()
    Lighting.ColorShift_Top = Color3.new(0, 0, 0)
    Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
end)

Lighting.ChildAdded:Connect(function(obj)
    if obj:IsA("Atmosphere")
    or obj:IsA("BloomEffect")
    or obj:IsA("SunRaysEffect")
    or obj:IsA("ColorCorrectionEffect")
    or obj:IsA("DepthOfFieldEffect") then
        task.wait()
        if obj.Parent then
            obj:Destroy()
        end
    end
end)

local function disableLights()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("PointLight")
        or obj:IsA("SpotLight")
        or obj:IsA("SurfaceLight") then
            obj.Enabled = true
        end
    end
end

disableLights()

Workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("PointLight")
    or obj:IsA("SpotLight")
    or obj:IsA("SurfaceLight") then
        obj.Enabled = false
    end
end)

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

local currentMap = nil
local currentMapInstance = nil

local function applyMapConfig(mapName)
    local cfg = MAP_CONFIG[mapName]
    if not cfg then return end

    Lighting.GlobalShadows = cfg.GLOBAL_SHADOWS
end

local function checkAndApply(force)
    local inst, mapName = getMapInstance()

    if not inst then return end

    if inst ~= currentMapInstance or force then
        currentMapInstance = inst
        currentMap = mapName

        applyMapConfig(mapName)
    end
end

local function applyCeilingShadows()
    local character = player.Character
    if not character then return end

    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local params = RaycastParams.new()
    params.FilterDescendantsInstances = {character}
    params.FilterType = Enum.RaycastFilterType.Exclude

    local origemBase = hrp.Position
    local direcao = Vector3.new(0, 10, 0)

    local tetosEncontrados = {}
    local count = 0

    for x = -RAIO_GRADE, RAIO_GRADE, ESPACO do
        for z = -RAIO_GRADE, RAIO_GRADE, ESPACO do

            local origem = origemBase + Vector3.new(x, 5, z)
            local result = Workspace:Raycast(origem, direcao, params)

            if result and result.Instance:IsA("BasePart") then
                local teto = result.Instance

                if not tetosEncontrados[teto] then
                    tetosEncontrados[teto] = true
                    teto.CastShadow = false
                end
            end

            count += 1

            if count % 1000 == 0 then
                task.wait()
            end
        end
    end
end

checkAndApply(true)

task.spawn(function()
    while true do
        task.wait(3)
        checkAndApply(false)
    end
end)

Workspace.ChildAdded:Connect(function()
    task.delay(0.5, function()
        checkAndApply(true)
        applyCeilingShadows()
    end)
end)

Workspace.ChildRemoved:Connect(function()
    task.delay(0.5, function()
        checkAndApply(true)
    end)
end)

player.CharacterAdded:Connect(function()
    task.wait(1)
    applyCeilingShadows()
end)

task.spawn(applyCeilingShadows)