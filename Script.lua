local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local MAP_PRESETS = {
    ["Bank 2"]            = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Biolab"]            = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Factory"]           = {FORCA_LUZ = 0.2, BRILHO_SOL = 2},
    ["Hospital 3"]        = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Hotel 2"]            = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["House 2"]            = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.50},
    ["Mansion 2"]          = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.50},
    ["Mil Base"]           = {FORCA_LUZ = 0.2, BRILHO_SOL = 2},
    ["Office 3"]           = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Police Station"]     = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Research Facility"]  = {FORCA_LUZ = 0.4, BRILHO_SOL = 2},
    ["Workplace"]          = {FORCA_LUZ = 0.4, BRILHO_SOL = 1.10},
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

Lighting.Ambient = Color3.fromRGB(195, 195, 195)
Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)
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

local function applyShadows(enable)
    for _, obj in ipairs(Workspace:GetDescendants()) do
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

local function applyLights(force)
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Light") then
            if force <= 0 then
                obj.Enabled = true
            else
                obj.Enabled = true
                obj.Brightness = force
            end
        end
    end
end

local function applyMapPreset(mapName)
    local cfg = MAP_PRESETS[mapName]
    if not cfg then return end

    Lighting.Ambient = Color3.fromRGB(195, 195, 195)
    Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)
    Lighting.ClockTime = 14
    Lighting.Brightness = cfg.BRILHO_SOL

    local shadow = MAP_SHADOW[mapName] == true
    local globalShadow = MAP_GLOBAL_SHADOW[mapName] == true

    Lighting.GlobalShadows = globalShadow

    applyLights(cfg.FORCA_LUZ)
    applyShadows(shadow)
end

local function checkAndApply()
    local inst, mapName = getMapInstance()

    if not inst then return end

    if inst ~= currentMapInstance or mapName ~= currentMap then
        currentMapInstance = inst
        currentMap = mapName

        applyMapPreset(mapName)
    end
end

checkAndApply()

Workspace.DescendantAdded:Connect(function(obj)
    if not currentMap then return end

    local cfg = MAP_PRESETS[currentMap]
    if not cfg then return end

    if obj:IsA("Light") then
        if cfg.FORCA_LUZ <= 0 then
            obj.Enabled = true
        else
            obj.Enabled = true
            obj.Brightness = cfg.FORCA_LUZ
        end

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

task.spawn(function()
    while true do
        task.wait(3)

        checkAndApply()

        if Lighting.ClockTime ~= 14 then
            Lighting.ClockTime = 14
        end

        if Lighting.Ambient ~= Color3.fromRGB(195, 195, 195) then
            Lighting.Ambient = Color3.fromRGB(195, 195, 195)
        end

        if Lighting.OutdoorAmbient ~= Color3.fromRGB(100, 100, 100) then
            Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)
        end

        if currentMap then
            local globalShadow = MAP_GLOBAL_SHADOW[currentMap] == true

            if Lighting.GlobalShadows ~= globalShadow then
                Lighting.GlobalShadows = globalShadow
            end
        end
    end
end)