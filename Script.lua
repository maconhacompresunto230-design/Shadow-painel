local Lighting2 = game:GetService("Lighting")
    local Workspace2 = game:GetService("Workspace")

    local MAP_PRESETS = {
        ["Bank 2"]            = {L = 45,  C = 20,  X = 100, Y = 76, Z = 15},
        ["Biolab"]            = {L = 55,  C = 15,  X = 100, Y = 76, Z = 60},
        ["Factory"]           = {L = 45,  C = 100, X = 100, Y = 76, Z = 100},
        ["Hospital 3"]        = {L = 41,  C = 0,   X = 100, Y = 76, Z = 55},
        ["Hotel 2"]           = {L = 15,  C = 13,  X = 100, Y = 75, Z = 33},
        ["House 2"]           = {L = 14,  C = 66,  X = 100, Y = 76, Z = 57},
        ["Mansion 2"]         = {L = 20,  C = 0,   X = 100, Y = 76, Z = 55},
        ["Mil Base"]          = {L = 10,  C = 30,  X = 100, Y = 76, Z = 100},
        ["Office 3"]          = {L = 0,   C = 0,   X = 100, Y = 76, Z = 73},
        ["Police Station"]    = {L = 66,  C = 0,   X = 100, Y = 76, Z = 12},
        ["Research Facility"] = {L = 30,  C = 5,   X = 100, Y = 76, Z = 55},
        ["Workplace"]         = {L = 15,  C = 0,   X = 100, Y = 76, Z = 25},
    }
    local MAP_SHADOW = {
        ["Bank 2"]=true,["Biolab"]=true,["Factory"]=true,["Hospital 3"]=true,
        ["Hotel 2"]=true,["House 2"]=true,["Mansion 2"]=true,["Mil Base"]=true,
        ["Office 3"]=true,["Police Station"]=true,["Research Facility"]=true,["Workplace"]=true,
    }
    local MAP_GLOBALSHADOW = {
        ["Bank 2"]=false,["Biolab"]=true,["Factory"]=true,["Hospital 3"]=true,
        ["Hotel 2"]=true,["House 2"]=true,["Mansion 2"]=true,["Mil Base"]=true,
        ["Office 3"]=true,["Police Station"]=true,["Research Facility"]=true,["Workplace"]=true,
    }
    local MAP_KEYWORDS = {
        ["Bank 2"]={"bank"},["Biolab"]={"biolab","bio_lab","bio lab"},["Factory"]={"factory"},
        ["Hospital 3"]={"hospital"},["Hotel 2"]={"hotel"},["House 2"]={"house"},["Mansion 2"]={"mansion"},
        ["Mil Base"]={"milbase","mil_base","mil base","military","milbase","mil-base"},["Office 3"]={"office"},
        ["Police Station"]={"police"},["Research Facility"]={"research"},["Workplace"]={"workplace","work place"},
    }
    local BIOLAB_SETTINGS = {
        CyanColor = Color3.fromRGB(0, 202, 255),
        GreenColor = Color3.fromRGB(0, 220, 170),
        CyanBrightness = 1.4,
        GreenBrightness = 0.3,
    }
    local ORIGINAL_SUN_SETTINGS = {
        Brightness = Lighting2.Brightness,
        ClockTime = Lighting2.ClockTime,
        GeographicLatitude = Lighting2.GeographicLatitude,
        GlobalShadows = Lighting2.GlobalShadows,
        Technology = Lighting2.Technology,
    }
    pcall(function() Lighting2.Technology = Enum.Technology.Voxel end)
    for _, c in ipairs(Lighting2:GetChildren()) do
        if c:IsA("ColorCorrectionEffect") and c.Name == "OldLightRetro" then c:Destroy() end
        if c:IsA("ColorGradingEffect") and c.Name == "OldLightGrading" then c:Destroy() end
    end
    local whiteI, colorI, sunX, sunY, sunB = 100, 100, 58, 76, 100
    local currentMapInst, currentMap, currentShadow, currentGlobal = nil, nil, false, false
    local LightCache = {}
    local BioLights = {}

    local function isColored(c)
        local mx = math.max(c.R,c.G,c.B); local mn = math.min(c.R,c.G,c.B)
        return (mx-mn) > 0.15
    end
    local function inBiolab(o)
        local cur = o.Parent
        while cur and cur ~= Workspace2 do
            local n = cur.Name:lower()
            if (n=="biolab" or n=="bio_lab" or n=="lab") and not n:find("outside") and not n:find("exterior") and not n:find("fora") then return true end
            cur = cur.Parent
        end
        return false
    end
    local function reg(o)
        if o:IsA("Light") then
            if not LightCache[o] then LightCache[o] = {b = o.Brightness, c = o.Color} end
            if inBiolab(o) and not table.find(BioLights, o) then
                local col = o.Color
                local isRed = col.R > 0.6 and col.G < 0.2 and col.B < 0.2
                if not isRed then table.insert(BioLights, o) end
            end
        end
    end
    for _, o in pairs(Workspace2:GetDescendants()) do reg(o) end
    Workspace2.DescendantAdded:Connect(reg)

    local function applyAll()
        for o, data in pairs(LightCache) do
            if o and o.Parent then
                if table.find(BioLights, o) then
                    local oc = data.c
                    local isGreen = oc.G > oc.R and oc.G > oc.B
                    local isCyan  = oc.B > oc.R and oc.B > oc.G
                    local isRed   = oc.R > 0.6 and oc.G < 0.2 and oc.B < 0.2
                    if isRed then o.Color = oc; o.Brightness = data.b * (whiteI/100)
                    elseif isGreen then o.Color = BIOLAB_SETTINGS.GreenColor; o.Brightness = data.b * (colorI/100) * BIOLAB_SETTINGS.GreenBrightness
                    elseif isCyan then o.Color = BIOLAB_SETTINGS.CyanColor; o.Brightness = data.b * (colorI/100) * BIOLAB_SETTINGS.CyanBrightness
                    else o.Color = oc; o.Brightness = data.b * (whiteI/100) end
                    o.Enabled = true
                else
                    local f = isColored(data.c) and (colorI/100) or (whiteI/100)
                    o.Color = data.c; o.Brightness = data.b * f
                    o.Enabled = f > 0.01
                end
            end
        end
    end
    local function applySun()
        Lighting2.ClockTime = (sunX/100) * 24
        Lighting2.GeographicLatitude = ((sunY/100) * 160) - 80
        Lighting2.Brightness = ORIGINAL_SUN_SETTINGS.Brightness * (sunB/100)
    end
    local function applyShadows(en)
        for _, o in ipairs(Workspace2:GetDescendants()) do
            if o:IsA("BasePart") then
                local s = o.Size
                if en then o.CastShadow = not (s.X >= 80 or s.Y >= 80 or s.Z >= 80)
                else o.CastShadow = false end
            end
        end
    end
    local function getMapInst()
        for _, o in ipairs(Workspace2:GetChildren()) do
            local cur = o
            while cur and cur ~= Workspace2 do
                local n = cur.Name:lower()
                for mapName, kws in pairs(MAP_KEYWORDS) do
                    for _, kw in ipairs(kws) do
                        if n == kw or n:find(kw) then return cur, mapName end
                    end
                end
                cur = cur.Parent
            end
        end
        return nil, nil
    end
    local function applyPreset(name)
        local cfg = MAP_PRESETS[name]; if not cfg then return end
        whiteI = cfg.L; colorI = cfg.C; sunX = cfg.X; sunY = cfg.Y; sunB = cfg.Z
        currentShadow = MAP_SHADOW[name] or false
        currentGlobal = MAP_GLOBALSHADOW[name] or false
        applyAll(); applySun(); applyShadows(currentShadow)
        Lighting2.GlobalShadows = currentGlobal
    end
    local function checkApply(force)
        local inst, name = getMapInst(); if not inst then return end
        if (inst ~= currentMapInst) or force then
            currentMapInst = inst; currentMap = name
            applyPreset(name)
        end
    end
    checkApply(true)
    task.spawn(function()
        while getgenv().OldLightAtivo ~= false do
            task.wait(3)
            checkApply(false)
            if currentMap then
                local s = MAP_GLOBALSHADOW[currentMap] or false
                if Lighting2.GlobalShadows ~= s then Lighting2.GlobalShadows = s end
            end
        end
    end)
    getgenv().OldLightAtivo = true
end,
function()
    getgenv().OldLightAtivo = false
    local Lighting2 = game:GetService("Lighting")
    local Workspace2 = game:GetService("Workspace")
    for _, o in ipairs(Workspace2:GetDescendants()) do
        if o:IsA("BasePart") then o.CastShadow = true end
    end
    Lighting2.GlobalShadows = true
    local retro = Lighting2:FindFirstChild("OldLightRetro"); if retro then retro:Destroy() end
    local grading = Lighting2:FindFirstChild("OldLightGrading"); if grading then grading:Destroy() end