local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

Lighting.Technology = Enum.Technology.Voxel
Lighting.Ambient = Color3.fromRGB(200, 195, 185)
Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")

local ALTURA = 60
local RAIO_GRADE = 240
local ESPACO = 4

local HORARIO = 14

local MAP_CONFIG = {
    ["Bank 2"] = {
        BRILHO_SOL = 1.80,

        LIGHTS = function()
            local FORCA_LUZ = 0.5

            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = true
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end,
    },

    ["Biolab"] = {
        BRILHO_SOL = 2.10,

        LIGHTS = function()
            local FORCA_LUZ = 0.5

            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = true
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end,
    },

    ["Factory"] = {
        BRILHO_SOL = 3,

        LIGHTS = function()
            local FORCA_LUZ = 0.5

            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = true
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end,
    },

    ["Hospital 3"] = {
        BRILHO_SOL = 1.80,

        LIGHTS = function()
            local FORCA_LUZ = 0.5

            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = false
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end,
    },

    ["Hotel 2"] = {
        BRILHO_SOL = 3,

        LIGHTS = function()
            local FORCA_LUZ = 0.5

            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = false
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end,
    },

    ["House 2"] = {
        BRILHO_SOL = 1.50,

        LIGHTS = function()
            local FORCA_LUZ = 0.5

            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = false
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end,
    },

    ["Mansion 2"] = {
        BRILHO_SOL = 1.50,

        LIGHTS = function()
            local FORCA_LUZ = 0.5

            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = false
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end,
    },

    ["Mil Base"] = {
        BRILHO_SOL = 3,

        LIGHTS = function()
            local FORCA_LUZ = 0.5

            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = true
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end,
    },

    ["Office 3"] = {
        BRILHO_SOL = 2.10,

        LIGHTS = function()
            local FORCA_LUZ = 0.5

            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = false
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end,
    },

    ["Police Station"] = {
        BRILHO_SOL = 2,

        LIGHTS = function()
            local FORCA_LUZ = 0.5

            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = true
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end,
    },

    ["Research Facility"] = {
        BRILHO_SOL = 2.10,

        LIGHTS = function()
            local FORCA_LUZ = 0.5

            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = true
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end,
    },

    ["Workplace"] = {
        BRILHO_SOL = 1.20,

        LIGHTS = function()
            local FORCA_LUZ = 0.5

            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = false
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end,
    },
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

    if not cfg then
        return
    end

    Lighting.Brightness = cfg.BRILHO_SOL
    Lighting.ClockTime = HORARIO

    cfg.LIGHTS()
end

local function checkAndApply(force)
    local inst, mapName = getMapInstance()

    if not inst then
        return
    end

    if inst ~= currentMapInstance or force then
        currentMapInstance = inst
        currentMap = mapName

        applyMapConfig(mapName)
    end
end

checkAndApply(true)

task.spawn(function()
    while true do
        task.wait(3)
        checkAndApply(false)
    end
end)

local function applyCeilingShadows()
    local params = RaycastParams.new()
    params.FilterDescendantsInstances = {character}
    params.FilterType = Enum.RaycastFilterType.Exclude

    local origemBase = hrp.Position
    local direcao = Vector3.new(0, 10, 0)

    local tetosEncontrados = {}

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
        end
    end
end

task.spawn(applyCeilingShadows)