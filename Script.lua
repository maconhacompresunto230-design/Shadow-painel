local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local ORIGINAL_BRIGHTNESS = Lighting.Brightness

Lighting.Technology = Enum.Technology.Voxel
Lighting.Ambient = Color3.fromRGB(195, 195, 195)
Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)
Lighting.ClockTime = 14

local MAP_PRESETS = {

    ["Bank 2"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 1.50,

        APPLY_LIGHTS = function(FORCA_LUZ)
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = true
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end
    },

    ["Biolab"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 2,

        APPLY_LIGHTS = function(FORCA_LUZ)
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = true
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end
    },

    ["Factory"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 2,

        APPLY_LIGHTS = function(FORCA_LUZ)
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = true
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end
    },

    ["Hospital 3"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 1.50,

        APPLY_LIGHTS = function(FORCA_LUZ)
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = true
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end
    },

    ["Hotel 2"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 1.80,

        APPLY_LIGHTS = function(FORCA_LUZ)
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = true
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end
    },

    ["House 2"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 1.40,

        APPLY_LIGHTS = function(FORCA_LUZ)
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = false
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end
    },

    ["Mansion 2"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 1.50,

        APPLY_LIGHTS = function(FORCA_LUZ)
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = false
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end
    },

    ["Mil Base"] = {
        FORCA_LUZ = 0.2,
        BRILHO_SOL = 2,

        APPLY_LIGHTS = function(FORCA_LUZ)
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = true
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end
    },

    ["Office 3"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 2,

        APPLY_LIGHTS = function(FORCA_LUZ)
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = true
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end
    },

    ["Police Station"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 2,

        APPLY_LIGHTS = function(FORCA_LUZ)
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = false
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end
    },

    ["Research Facility"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 2,

        APPLY_LIGHTS = function(FORCA_LUZ)
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = false
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end
    },

    ["Workplace"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 1.10,

        APPLY_LIGHTS = function(FORCA_LUZ)
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("Light") then
                    if FORCA_LUZ <= 0 then
                        obj.Enabled = false
                    else
                        obj.Enabled = false
                        obj.Brightness = FORCA_LUZ
                    end
                end
            end
        end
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

local MAP_GLOBALSHADOW = {
    ["Bank 2"] = false,
    ["Biolab"] = true,
    ["Factory"] = true,
    ["Hospital 3"] = false,
    ["Hotel 2"] = false,
    ["House 2"] = true,
    ["Mansion 2"] = false,
    ["Mil Base"] = true,
    ["Office 3"] = false,
    ["Police Station"] = false,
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
local currentShadowState = true
local currentGlobalShadowState = false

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

local function applyPartShadow(obj)
    if not obj:IsA("BasePart") then return end

    if currentShadowState then
        local s = obj.Size

        obj.CastShadow = not (
            s.X >= 80 or
            s.Y >= 80 or
            s.Z >= 80
        )
    else
        obj.CastShadow = false
    end
end

local function applyMapPreset(mapName)
    local cfg = MAP_PRESETS[mapName]
    if not cfg then return end

    currentMap = mapName

    currentShadowState = MAP_SHADOW[mapName]
    currentGlobalShadowState = MAP_GLOBALSHADOW[mapName] or false

    Lighting.ClockTime = 14
    Lighting.Brightness = ORIGINAL_BRIGHTNESS * (cfg.BRILHO_SOL / 100)

    Lighting.Ambient = Color3.fromRGB(195, 195, 195)
    Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)

    Lighting.GlobalShadows = currentGlobalShadowState

    cfg.APPLY_LIGHTS(cfg.FORCA_LUZ)

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            applyPartShadow(obj)
        end
    end
end

local function checkAndApply()
    local inst, mapName = getMapInstance()

    if not inst then return end

    if inst ~= currentMapInstance then
        currentMapInstance = inst
        applyMapPreset(mapName)
    end
end

Workspace.DescendantAdded:Connect(function(obj)
    if not currentMap then return end

    if obj:IsA("BasePart") then
        applyPartShadow(obj)
    elseif obj:IsA("Light") then
        local cfg = MAP_PRESETS[currentMap]
        if cfg then
            local FORCA_LUZ = cfg.FORCA_LUZ

            if FORCA_LUZ <= 0 then
                obj.Enabled = false
            else
                obj.Enabled = true
                obj.Brightness = FORCA_LUZ
            end
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(3)

        checkAndApply()

        if currentMap then
            Lighting.ClockTime = 14
            Lighting.Ambient = Color3.fromRGB(195, 195, 195)
            Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)

            if Lighting.GlobalShadows ~= currentGlobalShadowState then
                Lighting.GlobalShadows = currentGlobalShadowState
            end

            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("BasePart") then
                    applyPartShadow(obj)
                end
            end
        end
    end
end)

checkAndApply()