local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer

local ALTURA = 40
local RAIO_GRADE = 440
local ESPACO = 4

local MAP_PRESETS = {
    ["Bank 2"] = {
        BRILHO_SOL = 2,

        LIGHTS = function(mapInstance)
            local FORCA_LUZ = 0.4

            for _, obj in ipairs(mapInstance:GetDescendants()) do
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
        BRILHO_SOL = 2,

        LIGHTS = function(mapInstance)
            local FORCA_LUZ = 0.4

            for _, obj in ipairs(mapInstance:GetDescendants()) do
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
        BRILHO_SOL = 2.2,

        LIGHTS = function(mapInstance)
            local FORCA_LUZ = 0.2

            for _, obj in ipairs(mapInstance:GetDescendants()) do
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

    ["Hospital 3"] = {
        BRILHO_SOL = 2,

        LIGHTS = function(mapInstance)
            local FORCA_LUZ = 0.4

            for _, obj in ipairs(mapInstance:GetDescendants()) do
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
        BRILHO_SOL = 2,

        LIGHTS = function(mapInstance)
            local FORCA_LUZ = 0.4

            for _, obj in ipairs(mapInstance:GetDescendants()) do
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

    ["House 2"] = {
        BRILHO_SOL = 1.50,

        LIGHTS = function(mapInstance)
            local FORCA_LUZ = 0.4

            for _, obj in ipairs(mapInstance:GetDescendants()) do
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

        LIGHTS = function(mapInstance)
            local FORCA_LUZ = 0.4

            for _, obj in ipairs(mapInstance:GetDescendants()) do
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
        BRILHO_SOL = 2.2,

        LIGHTS = function(mapInstance)
            local FORCA_LUZ = 0.2

            for _, obj in ipairs(mapInstance:GetDescendants()) do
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
        BRILHO_SOL = 2,

        LIGHTS = function(mapInstance)
            local FORCA_LUZ = 0.4

            for _, obj in ipairs(mapInstance:GetDescendants()) do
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

        LIGHTS = function(mapInstance)
            local FORCA_LUZ = 0.4

            for _, obj in ipairs(mapInstance:GetDescendants()) do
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

    ["Research Facility"] = {
        BRILHO_SOL = 2,

        LIGHTS = function(mapInstance)
            local FORCA_LUZ = 0.4

            for _, obj in ipairs(mapInstance:GetDescendants()) do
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
        BRILHO_SOL = 1.10,

        LIGHTS = function(mapInstance)
            local FORCA_LUZ = 0.4

            for _, obj in ipairs(mapInstance:GetDescendants()) do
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

local MAP_GLOBAL_SHADOW = {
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

pcall(function()
    Lighting.Technology = Enum.Technology.Voxel
end)

Lighting.ClockTime = 14

local currentMap = nil
local currentMapInstance = nil

local function getMapInstance()
    for _, obj in ipairs(Workspace:GetChildren()) do
        local curr = obj

        while curr and curr ~= Workspace do
            local name = curr.Name:lower()

            for mapName, keywords in pairs(MAP_KEYWORDS) do
                for _, keyword in ipairs(keywords) do
                    if name == keyword or name:find(keyword, 1, true) then
                        return curr, mapName
                    end
                end
            end

            curr = curr.Parent
        end
    end

    return nil, nil
end

local function applyShadows(enable, mapInstance)
    for _, obj in ipairs(mapInstance:GetDescendants()) do
        if obj:IsA("BasePart") then
            local size = obj.Size

            if enable and not (
                size.X >= 80 or
                size.Y >= 80 or
                size.Z >= 80
            ) then
                obj.CastShadow = true
            else
                obj.CastShadow = false
            end
        end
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
    local direcao = Vector3.new(0, ALTURA, 0)

    local tetosEncontrados = {}

    for x = -RAIO_GRADE, RAIO_GRADE, ESPACO do
        for z = -RAIO_GRADE, RAIO_GRADE, ESPACO do
            local origem = origemBase + Vector3.new(x, 0, z)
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

local function applyMapPreset(mapName, mapInstance)
    local cfg = MAP_PRESETS[mapName]
    if not cfg then return end

    Lighting.ClockTime = 14
    Lighting.Brightness = cfg.BRILHO_SOL

    local shadow = MAP_SHADOW[mapName] == true
    local globalShadow = MAP_GLOBAL_SHADOW[mapName] == true

    Lighting.GlobalShadows = globalShadow

    cfg.LIGHTS(mapInstance)

    applyShadows(shadow, mapInstance)

    task.spawn(applyCeilingShadows)
end

local function checkAndApply()
    local inst, mapName = getMapInstance()

    if not inst then return end

    if inst ~= currentMapInstance or mapName ~= currentMap then
        currentMapInstance = inst
        currentMap = mapName

        applyMapPreset(mapName, inst)
    end
end

checkAndApply()

Workspace.DescendantAdded:Connect(function(obj)
    if not currentMapInstance then return end
    if not obj:IsDescendantOf(currentMapInstance) then return end

    local cfg = MAP_PRESETS[currentMap]
    if not cfg then return end

    if obj:IsA("Light") then
        cfg.LIGHTS(currentMapInstance)

    elseif obj:IsA("BasePart") then
        local size = obj.Size
        local shadow = MAP_SHADOW[currentMap] == true

        if shadow and not (
            size.X >= 80 or
            size.Y >= 80 or
            size.Z >= 80
        ) then
            obj.CastShadow = true
        else
            obj.CastShadow = false
        end
    end
end)

player.CharacterAdded:Connect(function()
    task.wait(1)

    if currentMap then
        task.spawn(applyCeilingShadows)
    end
end)

task.spawn(function()
    while true do
        task.wait(3)

        checkAndApply()

        if Lighting.ClockTime ~= 14 then
            Lighting.ClockTime = 14
        end

        if currentMap then
            local globalShadow = MAP_GLOBAL_SHADOW[currentMap] == true

            if Lighting.GlobalShadows ~= globalShadow then
                Lighting.GlobalShadows = globalShadow
            end
        end
    end
end)