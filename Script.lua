local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

Lighting.Technology = Enum.Technology.Voxel

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")

player.CharacterAdded:Connect(function(newCharacter)
    character = newCharacter
    hrp = newCharacter:WaitForChild("HumanoidRootPart")
end)

local ALTURA = 40
local RAIO_GRADE = 1000
local ESPACO = 4
local HORARIO = 14

local MAP_CONFIG = {
    ["Bank 2"] = {
        BRILHO_SOL = 1.50,
        FORCA_LUZ = 0.5,
        LIGHTS_ENABLED = true,
    },

    ["Biolab"] = {
        BRILHO_SOL = 2,
        FORCA_LUZ = 0.5,
        LIGHTS_ENABLED = true,
    },

    ["Factory"] = {
        BRILHO_SOL = 2,
        FORCA_LUZ = 0.3,
        LIGHTS_ENABLED = true,
    },

    ["Hospital 3"] = {
        BRILHO_SOL = 1.50,
        FORCA_LUZ = 0.4,
        LIGHTS_ENABLED = true,
    },

    ["Hotel 2"] = {
        BRILHO_SOL = 2,
        FORCA_LUZ = 0.5,
        LIGHTS_ENABLED = false,
    },

    ["House 2"] = {
        BRILHO_SOL = 1.50,
        FORCA_LUZ = 0.4,
        LIGHTS_ENABLED = false,
    },

    ["Mansion 2"] = {
        BRILHO_SOL = 1.50,
        FORCA_LUZ = 0.4,
        LIGHTS_ENABLED = false,
    },

    ["Mil Base"] = {
        BRILHO_SOL = 2,
        FORCA_LUZ = 0.3,
        LIGHTS_ENABLED = true,
    },

    ["Office 3"] = {
        BRILHO_SOL = 2,
        FORCA_LUZ = 0.4,
        LIGHTS_ENABLED = true,
    },

    ["Police Station"] = {
        BRILHO_SOL = 2,
        FORCA_LUZ = 0.5,
        LIGHTS_ENABLED = false,
    },

    ["Research Facility"] = {
        BRILHO_SOL = 2,
        FORCA_LUZ = 0.4,
        LIGHTS_ENABLED = true,
    },

    ["Workplace"] = {
        BRILHO_SOL = 1.10,
        FORCA_LUZ = 0.4,
        LIGHTS_ENABLED = false,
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
local ceilingScanId = 0

local function applyMapLights(mapName)
    local cfg = MAP_CONFIG[mapName]
    if not cfg then return end

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Light") then
            obj.Enabled = cfg.FORCA_LUZ > 0 and cfg.LIGHTS_ENABLED
            obj.Brightness = cfg.FORCA_LUZ
        end
    end
end

local function applyCeilingShadows()
    ceilingScanId += 1
    local scanId = ceilingScanId

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude

    local origemBase = hrp.Position
    local count = 0

    for x = -RAIO_GRADE, RAIO_GRADE, ESPACO do
        for z = -RAIO_GRADE, RAIO_GRADE, ESPACO do
            if scanId ~= ceilingScanId then
                return
            end

            local origem = origemBase + Vector3.new(x, 0, z)
            local limiteY = origem.Y + ALTURA

            local excluidos = {character}
            params.FilterDescendantsInstances = excluidos

            for tetoIndex = 1, 2 do
                local resultado = Workspace:Raycast(
                    origem,
                    Vector3.new(0, limiteY - origem.Y, 0),
                    params
                )

                if not resultado then
                    break
                end

                local teto = resultado.Instance

                if teto:IsA("BasePart") then
                    teto.CastShadow = false
                end

                table.insert(excluidos, teto)
                params.FilterDescendantsInstances = excluidos

                origem = resultado.Position + Vector3.new(0, 0.05, 0)

                if origem.Y >= limiteY then
                    break
                end
            end

            count += 1

            if count % 500 == 0 then
                task.wait()
            end
        end
    end
end

local function applyMapConfig(mapName)
    local cfg = MAP_CONFIG[mapName]
    if not cfg then return end

    Lighting.Brightness = cfg.BRILHO_SOL
    Lighting.ClockTime = HORARIO

    applyMapLights(mapName)

    task.spawn(applyCeilingShadows)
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

checkAndApply(true)

task.spawn(function()
    while true do
        task.wait(3)
        checkAndApply(false)
    end
end)