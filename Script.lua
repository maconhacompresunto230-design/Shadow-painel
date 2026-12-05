local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

Lighting.Technology = Enum.Technology.Voxel
Lighting.ClockTime = 14

local MAP_PRESETS = {

    ["Bank 2"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 2,

        APPLY_LIGHTS = function(cfg)
            local FORCA_LUZ = cfg.FORCA_LUZ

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

    ["Biolab"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 2,

        APPLY_LIGHTS = function(cfg)
            local FORCA_LUZ = cfg.FORCA_LUZ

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
        FORCA_LUZ = 0.2,
        BRILHO_SOL = 2,

        APPLY_LIGHTS = function(cfg)
            local FORCA_LUZ = cfg.FORCA_LUZ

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
        BRILHO_SOL = 2,

        APPLY_LIGHTS = function(cfg)
            local FORCA_LUZ = cfg.FORCA_LUZ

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
        BRILHO_SOL = 2,

        APPLY_LIGHTS = function(cfg)
            local FORCA_LUZ = cfg.FORCA_LUZ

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

        APPLY_LIGHTS = function(cfg)
            local FORCA_LUZ = cfg.FORCA_LUZ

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

        APPLY_LIGHTS = function(cfg)
            local FORCA_LUZ = cfg.FORCA_LUZ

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

        APPLY_LIGHTS = function(cfg)
            local FORCA_LUZ = cfg.FORCA_LUZ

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

        APPLY_LIGHTS = function(cfg)
            local FORCA_LUZ = cfg.FORCA_LUZ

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

        APPLY_LIGHTS = function(cfg)
            local FORCA_LUZ = cfg.FORCA_LUZ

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

        APPLY_LIGHTS = function(cfg)
            local FORCA_LUZ = cfg.FORCA_LUZ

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

    ["Workplace"] = {
        FORCA_LUZ = 0.4,
        BRILHO_SOL = 1.10,

        APPLY_LIGHTS = function(cfg)
            local FORCA_LUZ = cfg.FORCA_LUZ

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
local currentShadowState = true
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

local function applyRealShadows(enable)
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local s = obj.Size

            if enable then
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

local function applyRealShadowsBatch()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local s = obj.Size

            if not (s.X >= 80 or s.Y >= 80 or s.Z >= 80) then
                if not obj.CastShadow then
                    obj.CastShadow = true
                end
            end
        end
    end
end

local function applyMapPreset(mapName)
    local cfg = MAP_PRESETS[mapName]
    if not cfg then return end

    currentShadowState = MAP_SHADOW[mapName]
    currentGlobalShadowState = MAP_GLOBALSHADOW[mapName] or false

    Lighting.ClockTime = 14
    Lighting.Brightness = cfg.BRILHO_SOL

    cfg.APPLY_LIGHTS(cfg)

    applyRealShadows(currentShadowState)
    Lighting.GlobalShadows = currentGlobalShadowState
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

checkAndApply(true)

Workspace.DescendantAdded:Connect(function(obj)
    if not currentMap then return end

    local cfg = MAP_PRESETS[currentMap]
    if not cfg then return end

    if obj:IsA("Light") then
        local FORCA_LUZ = cfg.FORCA_LUZ

        if FORCA_LUZ <= 0 then
            obj.Enabled = false
        else
            obj.Enabled = true
            obj.Brightness = FORCA_LUZ
        end
    end

    if obj:IsA("BasePart") and currentShadowState then
        local s = obj.Size

        if not (s.X >= 80 or s.Y >= 80 or s.Z >= 80) then
            obj.CastShadow = true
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
            if Lighting.GlobalShadows ~= currentGlobalShadowState then
                Lighting.GlobalShadows = currentGlobalShadowState
            end

            if Lighting.ClockTime ~= 14 then
                Lighting.ClockTime = 14
            end
        end
    end
end)