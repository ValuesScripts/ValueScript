
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/chromatiks/evenesce/refs/heads/main/library.lua"))()

local Window = Library:Window({
    Name = "YAMI",
    Icon = "74643671263769"
})
Window:Watermark()

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage= game:GetService("ReplicatedStorage")
local Lighting         = game:GetService("Lighting")

local LP     = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local CachedConfig = nil
local ConfigValues = {
    AutoLoad         = false,
    MaxStamina       = 1000000000,
    DefaultFOV       = 70,
    DefaultWalkSpeed = 16,
    DefaultJumpPower = 40,
    SprintWalkSpeed  = 90,
    CrouchWalkSpeed  = 10,
    HipHeight        = 0,
    MinZoomDistance  = 0.5,
    MaxZoomDistance  = 10,
    JumpStaminaUsage = 0,
    JumpCooldownTime = 0,
    StaminaRegenWait = 0,
}

local function applyConfig()
    if not CachedConfig then return end
    for k, v in pairs(ConfigValues) do
        pcall(function() CachedConfig[k] = v end)
    end
end

local function findConfig()
    for _, obj in pairs(getgc(true)) do
        if type(obj) == "table"
            and rawget(obj, "MaxStamina") == 100
            and rawget(obj, "JumpCooldownTime") == 1
            and rawget(obj, "StaminaRegenWait") == 2
            and rawget(obj, "SprintWalkSpeed") == 30 then
            CachedConfig = obj
            applyConfig()
            return true
        end
    end
    for _, obj in pairs(getgc(true)) do
        if type(obj) == "table"
            and rawget(obj, "MaxStamina") ~= nil
            and rawget(obj, "JumpCooldownTime") ~= nil
            and rawget(obj, "StaminaRegenWait") ~= nil
            and rawget(obj, "SprintWalkSpeed") ~= nil
            and rawget(obj, "DefaultWalkSpeed") ~= nil
            and rawget(obj, "CrouchWalkSpeed") ~= nil
            and rawget(obj, "DefaultJumpPower") ~= nil
            and rawget(obj, "CacheParts") ~= nil then
            CachedConfig = obj
            applyConfig()
            return true
        end
    end
    return false
end

task.spawn(function()
    while not findConfig() do task.wait(1) end
    Library:Notification({
        Name = "The Revenant",
        Description = "Config table patched!",
        Icon = "check", Duration = 4
    })
    while task.wait(3) do
        if CachedConfig then applyConfig() end
    end
end)

local InfStaminaEnabled = false
task.spawn(function()
    while task.wait(0.05) do
        if InfStaminaEnabled then
            local ev = ReplicatedStorage:FindFirstChild("Events")
            if ev then
                local sig = ev:FindFirstChild("I__NFSTA_AXDLOL")
                if sig then
                    pcall(function() firesignal(sig.OnClientEvent, true, 2) end)
                end
            end
        end
    end
end)

local function setScreenshakeDisabled(disabled)
    pcall(function()
        local mains = LP.PlayerScripts:WaitForChild("Mains", 5)
        if mains then
            local ss = mains:WaitForChild("Screenshake", 5)
            if ss then ss.Disabled = disabled end
        end
    end)
end
setScreenshakeDisabled(false)

local Aimbot = {
    Enabled = false, Smooth = 0, FOV = 150,
    ShowCircle = false, Circle = nil, Holding = false,
}

local hasDrawing = pcall(function()
    local c = Drawing.new("Circle"); c:Remove(); return true
end)

if hasDrawing then
    pcall(function()
        Aimbot.Circle = Drawing.new("Circle")
        Aimbot.Circle.Visible       = false
        Aimbot.Circle.Transparency  = 1
        Aimbot.Circle.Thickness     = 2
        Aimbot.Circle.Filled        = false
        Aimbot.Circle.Color         = Color3.fromRGB(248, 164, 255)
    end)
end

UserInputService.InputBegan:Connect(function(input, gp)
    if not gp and input.UserInputType == Enum.UserInputType.MouseButton2 then
        Aimbot.Holding = true
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        Aimbot.Holding = false
    end
end)

RunService.RenderStepped:Connect(function(dt)
    local cam = workspace.CurrentCamera
    if not cam then return end

    if Aimbot.Circle then
        Aimbot.Circle.Visible  = Aimbot.ShowCircle
        Aimbot.Circle.Position = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
        Aimbot.Circle.Radius   = Aimbot.FOV
    end

    if not (Aimbot.Enabled and Aimbot.Holding) then return end

    local npcs = workspace:FindFirstChild("NPCs")
    local rev  = npcs and npcs:FindFirstChild("Revenant")
    local head = rev  and rev:FindFirstChild("Head")
    if not (head and head:IsA("BasePart")) then return end

    local pos, onScreen = cam:WorldToViewportPoint(head.Position)
    if not onScreen then return end

    local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
    if (Vector2.new(pos.X, pos.Y) - center).Magnitude > Aimbot.FOV then return end

    local targetCF = CFrame.new(cam.CFrame.Position, head.Position)
    if Aimbot.Smooth <= 0 then
        cam.CFrame = targetCF
    else
        local a = math.clamp(1 - math.exp(-Aimbot.Smooth * dt), 0, 1)
        cam.CFrame = cam.CFrame:Lerp(targetCF, a)
    end
end)

local InfAmmoEnabled = false
local SupportedGuns = {
    ["Glock-19"]      = true,
    ["SPAS-12"]       = true,
    ["Colt Anaconda"] = true,
    ["SCAR-H"]        = true,
    ["M1 Garand"]     = true,
}

task.spawn(function()
    while task.wait(0.2) do
        if InfAmmoEnabled then
            local char = LP.Character
            local tool = char and char:FindFirstChildOfClass("Tool")
            if tool and SupportedGuns[tool.Name] then
                local sig = tool:FindFirstChild("Signal")
                if sig then
                    pcall(function()
                        firesignal(sig.OnClientEvent, "HandleAmmo", {Type = "ToMax"})
                    end)
                end
            end
        end
    end
end)

local FastFireEnabled = false
local FastFireRate    = 25
local FastFireToggleRunning = false

local function fastFireLoop()
    if FastFireToggleRunning then return end
    FastFireToggleRunning = true
    task.spawn(function()
        while FastFireEnabled do
            local char = LP.Character
            local tool = char and char:FindFirstChildOfClass("Tool")
            if tool and SupportedGuns[tool.Name] then
                pcall(function() tool:Activate() end)
            end
            task.wait(1 / math.max(FastFireRate, 1))
        end
        FastFireToggleRunning = false
    end)
end

local HitboxEnabled = false
local HitboxSize    = 8
local HitboxOrig    = {}   -- [part] = original Size

local function setHitboxExpanded(enabled)
    HitboxEnabled = enabled
    local npcs = workspace:FindFirstChild("NPCs")
    local rev  = npcs and npcs:FindFirstChild("Revenant")
    if not rev then return end

    local parts = {}
    for _, n in ipairs({"Head", "HumanoidRootPart", "UpperTorso", "LowerTorso"}) do
        local p = rev:FindFirstChild(n)
        if p and p:IsA("BasePart") then table.insert(parts, p) end
    end

    if enabled then
        for _, p in ipairs(parts) do
            if not HitboxOrig[p] then HitboxOrig[p] = p.Size end
            p.Size = HitboxOrig[p] * HitboxSize
            p.Transparency = math.min(p.Transparency, 0.4)
        end
    else
        for _, p in ipairs(parts) do
            if HitboxOrig[p] then
                pcall(function()
                    p.Size = HitboxOrig[p]
                    p.Transparency = 0
                end)
                HitboxOrig[p] = nil
            end
        end
    end
end

task.spawn(function()
    while task.wait(1) do
        if HitboxEnabled then
            local npcs = workspace:FindFirstChild("NPCs")
            local rev  = npcs and npcs:FindFirstChild("Revenant")
            if rev then
                for _, n in ipairs({"Head", "HumanoidRootPart", "UpperTorso", "LowerTorso"}) do
                    local p = rev:FindFirstChild(n)
                    if p and p:IsA("BasePart") and not HitboxOrig[p] then
                        HitboxOrig[p] = p.Size
                        p.Size = p.Size * HitboxSize
                        p.Transparency = math.min(p.Transparency, 0.4)
                    end
                end
            end
        end
    end
end)

local ESP = {
    Player = {
        Enabled = false, Box = true, FillBox = true, FillTransparency = 0.7,
        Name = true, Distance = true, Health = true, Tracer = true, Chams = false,
        BoxColor = Color3.fromRGB(255,255,255), FillColor = Color3.fromRGB(255,255,255),
        NameColor = Color3.fromRGB(255,255,255), DistanceColor = Color3.fromRGB(255,255,255),
        HealthColor = Color3.fromRGB(0,255,0), TracerColor = Color3.fromRGB(255,255,255),
        ChamsColor = Color3.fromRGB(255,255,255),
    },
    Revenant = {
        Enabled = false, Box = true, FillBox = true, FillTransparency = 0.7,
        Name = true, Distance = true, Health = true, Tracer = true, Chams = false,
        BoxColor = Color3.fromRGB(248,164,255), FillColor = Color3.fromRGB(248,164,255),
        NameColor = Color3.fromRGB(248,164,255), DistanceColor = Color3.fromRGB(248,164,255),
        HealthColor = Color3.fromRGB(255,0,0), TracerColor = Color3.fromRGB(248,164,255),
        ChamsColor = Color3.fromRGB(248,164,255),
    },
}

if hasDrawing then
    local ESP_Drawings    = {}
    local Chams_Instances = {}

    local function makeESP()
        return {
            box    = Drawing.new("Square"),
            fill   = Drawing.new("Square"),
            name   = Drawing.new("Text"),
            dist   = Drawing.new("Text"),
            hpBg   = Drawing.new("Square"),
            hpHp   = Drawing.new("Square"),
            tracer = Drawing.new("Line"),
        }
    end
    local function removeESP(e)
        for _, d in pairs(e) do pcall(function() d:Remove() end) end
    end

    local function updateESP(character, isRevenant)
        if not character then return end
        local hum  = character:FindFirstChildOfClass("Humanoid")
        local hrp  = character:FindFirstChild("HumanoidRootPart")
        local head = character:FindFirstChild("Head")
        local cfg  = isRevenant and ESP.Revenant or ESP.Player

        local dead = (not hum) or hum.Health <= 0
        local skip = (not isRevenant) and character == LP.Character

        if dead or not cfg.Enabled or not (hrp and head) or skip then
            local e = ESP_Drawings[character]
            if e then removeESP(e); ESP_Drawings[character] = nil end
            return
        end

        local e = ESP_Drawings[character]
        if not e then e = makeESP(); ESP_Drawings[character] = e end

        local headPos, hVis = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
        local footPos, fVis = Camera:WorldToViewportPoint(hrp.Position  - Vector3.new(0, 3,   0))
        if not (hVis or fVis) then
            for _, d in pairs(e) do pcall(function() d.Visible = false end) end
            return
        end

        local top    = headPos.Y
        local bottom = footPos.Y
        local height = math.max(math.abs(bottom - top), 5)
        local width  = height * 0.6
        local left   = headPos.X - width / 2

        e.box.Visible = cfg.Box
        if cfg.Box then
            e.box.Position, e.box.Size = Vector2.new(left, top), Vector2.new(width, height)
            e.box.Color, e.box.Thickness, e.box.Filled, e.box.Transparency =
                cfg.BoxColor, 1, false, 1
        end

        e.fill.Visible = cfg.FillBox
        if cfg.FillBox then
            e.fill.Position, e.fill.Size = Vector2.new(left, top), Vector2.new(width, height)
            e.fill.Color, e.fill.Filled, e.fill.Transparency =
                cfg.FillColor, true, cfg.FillTransparency
        end

        e.name.Visible = cfg.Name
        if cfg.Name then
            e.name.Text         = isRevenant and "REVENANT" or character.Name
            e.name.Size         = 14
            e.name.Center       = true
            e.name.Outline      = true
            e.name.Color        = cfg.NameColor
            e.name.Position     = Vector2.new(left + width / 2, top - 18)
            e.name.Transparency = 1
        end

        e.dist.Visible = cfg.Distance
        if cfg.Distance then
            local dist = (Camera.CFrame.Position - hrp.Position).Magnitude
            e.dist.Text         = math.floor(dist) .. "m"
            e.dist.Size         = 12
            e.dist.Center       = true
            e.dist.Outline      = true
            e.dist.Color        = cfg.DistanceColor
            e.dist.Position     = Vector2.new(left + width / 2, bottom + 4)
            e.dist.Transparency = 1
        end

        e.hpBg.Visible, e.hpHp.Visible = cfg.Health, cfg.Health
        if cfg.Health then
            local ratio = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
            e.hpBg.Position     = Vector2.new(left - 6, top)
            e.hpBg.Size         = Vector2.new(3, height)
            e.hpBg.Color        = Color3.fromRGB(40, 40, 40)
            e.hpBg.Filled       = true
            e.hpBg.Transparency = 0.5
            e.hpHp.Position     = Vector2.new(left - 6, top + height * (1 - ratio))
            e.hpHp.Size         = Vector2.new(3, math.max(height * ratio, 1))
            e.hpHp.Color        = cfg.HealthColor
            e.hpHp.Filled       = true
            e.hpHp.Transparency = 0.3
        end

        e.tracer.Visible = cfg.Tracer
        if cfg.Tracer then
            e.tracer.From         = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
            e.tracer.To           = Vector2.new(left + width / 2, bottom)
            e.tracer.Color        = cfg.TracerColor
            e.tracer.Thickness    = 1
            e.tracer.Transparency = 1
        end
    end

    local function updateChams(character, isRevenant)
        if not character then return end
        local cfg = isRevenant and ESP.Revenant or ESP.Player
        local hl  = Chams_Instances[character]

        if not cfg.Chams then
            if hl then pcall(function() hl:Destroy() end); Chams_Instances[character] = nil end
            return
        end

        if not hl or not hl.Parent then
            hl = Instance.new("Highlight")
            hl.FillColor        = cfg.ChamsColor
            hl.OutlineColor     = cfg.ChamsColor
            hl.FillTransparency = 0.5
            hl.Parent           = character
            Chams_Instances[character] = hl
        else
            hl.FillColor    = cfg.ChamsColor
            hl.OutlineColor = cfg.ChamsColor
        end
    end

    RunService.Heartbeat:Connect(function()
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                updateESP(p.Character, false)
                updateChams(p.Character, false)
            end
        end
        local npcs = workspace:FindFirstChild("NPCs")
        local rev  = npcs and npcs:FindFirstChild("Revenant")
        if rev then
            updateESP(rev, true); updateChams(rev, true)
        end
        for char, e in pairs(ESP_Drawings) do
            if not char.Parent then removeESP(e); ESP_Drawings[char] = nil end
        end
        for char, hl in pairs(Chams_Instances) do
            if not char.Parent then pcall(function() hl:Destroy() end); Chams_Instances[char] = nil end
        end
    end)
else
    Library:Notification({
        Name = "Warning",
        Description = "Drawing API not available — ESP disabled.",
        Icon = "alert-triangle", Duration = 6,
    })
end

local FB_Orig = nil
if not getgenv().__FB_Connected then
    getgenv().__FB_Connected = true
    local function lock(prop, val)
        Lighting:GetPropertyChangedSignal(prop):Connect(function()
            if getgenv().__FB_Active then pcall(function() Lighting[prop] = val end) end
        end)
    end
    lock("Brightness", 2)
    lock("ClockTime", 12)
    lock("FogEnd", 100000)
    lock("GlobalShadows", false)
    lock("Ambient", Color3.fromRGB(255, 255, 255))
end

local function setFullBright(on)
    getgenv().__FB_Active = on
    if on then
        if not FB_Orig then
            FB_Orig = {
                Brightness    = Lighting.Brightness,
                ClockTime     = Lighting.ClockTime,
                FogEnd        = Lighting.FogEnd,
                GlobalShadows = Lighting.GlobalShadows,
                Ambient       = Lighting.Ambient,
            }
        end
        Lighting.Brightness    = 2
        Lighting.ClockTime     = 12
        Lighting.FogEnd        = 100000
        Lighting.GlobalShadows = false
        Lighting.Ambient       = Color3.fromRGB(255, 255, 255)
    elseif FB_Orig then
        Lighting.Brightness    = FB_Orig.Brightness
        Lighting.ClockTime     = FB_Orig.ClockTime
        Lighting.FogEnd        = FB_Orig.FogEnd
        Lighting.GlobalShadows = FB_Orig.GlobalShadows
        Lighting.Ambient       = FB_Orig.Ambient
        FB_Orig = nil
    end
end

local AmmoBoxPrompt = nil
local AmmoBoxLog = {}

local function pushAmmoBoxLog(text)
    table.insert(AmmoBoxLog, 1, os.date("%H:%M:%S") .. " | " .. text)
    while #AmmoBoxLog > 10 do table.remove(AmmoBoxLog) end
    print("[AmmoBox]", text)
end

task.spawn(function()
    while not AmmoBoxPrompt do
        local ok, prompt = pcall(function()
            return workspace.MAP.MAIN.Structures.Shop.AmmoBox.PromptPart.ProximityPrompt
        end)
        if ok and prompt then AmmoBoxPrompt = prompt break end
        task.wait(2)
    end

    AmmoBoxPrompt.Triggered:Connect(function(player)
        pushAmmoBoxLog("Triggered by " .. player.Name .. " (" .. player.UserId .. ")")
        Library:Notification({
            Name = "Ammo Box",
            Description = player.Name .. " used the ammo box",
            Icon = "box", Duration = 5,
        })
    end)
    AmmoBoxPrompt.TriggerEnded:Connect(function(player)
        pushAmmoBoxLog("Trigger ENDED by " .. player.Name)
    end)
    AmmoBoxPrompt:GetPropertyChangedSignal("Enabled"):Connect(function()
        pushAmmoBoxLog("Enabled -> " .. tostring(AmmoBoxPrompt.Enabled))
    end)

    print("[AmmoBox] Prompt monitor connected")
end)

local function getChar()
    local c = LP.Character or LP.CharacterAdded:Wait()
    return c, c:WaitForChild("HumanoidRootPart"), c:WaitForChild("Humanoid")
end

local function tpTo(cf, lookVec)
    local char, hrp, hum = getChar()
    hrp.AssemblyLinearVelocity  = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
    hum.PlatformStand = true
    if lookVec then
        hum.AutoRotate = false
        hrp.CFrame = cf
        hrp.CFrame = CFrame.new(hrp.Position, hrp.Position + lookVec)
    else
        hrp.CFrame = cf
    end
    task.wait(0.05)
    hum.PlatformStand = false
    hum.AutoRotate    = true
end

local CombatTab = Window:Tab({ Name = "Combat", Icon = "crosshair" })
local CombatSub = CombatTab:SubSection({ Name = "Combat", Default = true })

local AimbotSec = CombatSub:Section({ Name = "Aimbot" })
AimbotSec:Toggle({
    Name = "Enable aimbot (hold Right Mouse)",
    Flag = "AimEnable", Default = false,
    Callback = function(v) Aimbot.Enabled = v end,
})
AimbotSec:Slider({
    Name = "Smoothness (0 = instant)",
    Min = 0, Max = 15, Float = 0.1, Default = 0,
    Flag = "AimSmooth",
    Callback = function(v) Aimbot.Smooth = v end,
})
AimbotSec:Slider({
    Name = "FOV size", Min = 10, Max = 1000, Default = 150, Suffix = "px",
    Flag = "AimFOV",
    Callback = function(v) Aimbot.FOV = v end,
})
AimbotSec:Toggle({
    Name = "Show FOV circle", Flag = "AimCircle", Default = false,
    Callback = function(v) Aimbot.ShowCircle = v end,
})
AimbotSec:Colorpicker({
    Name = "FOV circle color", Flag = "AimFOVColor",
    Default = Color3.fromRGB(248, 164, 255),
    Callback = function(c) if Aimbot.Circle then Aimbot.Circle.Color = c end end,
})

local HitboxSec = CombatSub:Section({ Name = "Hitbox Expander (silent-aim alt)", Side = "Right" })
HitboxSec:Label("No hooks. Expands Revenant hitbox locally.")
HitboxSec:Toggle({
    Name = "Expand Revenant hitbox",
    Flag = "HitboxEnabled", Default = false,
    Callback = function(v) setHitboxExpanded(v) end,
})
HitboxSec:Slider({
    Name = "Expand multiplier",
    Min = 1, Max = 30, Float = 1, Default = 8,
    Flag = "HitboxSize",
    Callback = function(v)
        HitboxSize = v
        if HitboxEnabled then
            setHitboxExpanded(false)
            task.wait(0.05)
            setHitboxExpanded(true)
        end
    end,
})

local FireSec = CombatSub:Section({ Name = "Fast Fire (client-side only)" })
FireSec:Label("Spams tool:Activate. May bypass client debounce only.")
FireSec:Toggle({
    Name = "Fast fire (tool:Activate spam)",
    Flag = "FastFire", Default = false,
    Callback = function(v)
        FastFireEnabled = v
        if v then fastFireLoop() end
    end,
})
FireSec:Slider({
    Name = "Fire rate", Min = 1, Max = 60, Default = 25, Suffix = "/s",
    Flag = "FastFireRate",
    Callback = function(v) FastFireRate = v end,
})

local AmmoSec = CombatSub:Section({ Name = "Infinite Ammo", Side = "Right" })
AmmoSec:Toggle({
    Name = "Enable infinite ammo", Flag = "InfAmmo", Default = false,
    Callback = function(v) InfAmmoEnabled = v end,
})
AmmoSec:Button({
    Name = "Show supported guns",
    Callback = function()
        Library:Notification({
            Name = "Supported Guns",
            Description = "Glock-19, SPAS-12, Colt Anaconda, SCAR-H, M1 Garand",
            Icon = "info", Duration = 6,
        })
    end,
})

local VisualTab = Window:Tab({ Name = "Visual", Icon = "eye" })
local VisualSub = VisualTab:SubSection({ Name = "ESP", Default = true })

local PlayerESP = VisualSub:Section({ Name = "Player ESP" })
local function plrToggle(name, flag, key, def)
    PlayerESP:Toggle({ Name = name, Flag = flag, Default = def,
        Callback = function(v) ESP.Player[key] = v end })
end
local function plrColor(name, flag, key, def)
    PlayerESP:Colorpicker({ Name = name, Flag = flag, Default = def,
        Callback = function(c) ESP.Player[key] = c end })
end

plrToggle("Master (enable player ESP)", "PlrESP", "Enabled", false)
plrToggle("Box",                       "PlrBox", "Box",     true)
plrToggle("Fill box",                  "PlrFill","FillBox", true)
plrToggle("Name",                      "PlrName","Name",    true)
plrToggle("Distance",                  "PlrDist","Distance",true)
plrToggle("Health bar",                "PlrHp",  "Health",  true)
plrToggle("Tracer",                    "PlrTracer","Tracer",true)
plrToggle("Chams (highlight)",         "PlrChams","Chams",  false)

PlayerESP:Slider({
    Name = "Fill box transparency", Min = 0, Max = 1, Float = 0.05, Default = 0.7,
    Flag = "PlrFillTrans",
    Callback = function(v) ESP.Player.FillTransparency = v end,
})

plrColor("Box color",      "PlrBoxColor",   "BoxColor",      Color3.fromRGB(255,255,255))
plrColor("Fill color",     "PlrFillColor",  "FillColor",     Color3.fromRGB(255,255,255))
plrColor("Name color",     "PlrNameColor",  "NameColor",     Color3.fromRGB(255,255,255))
plrColor("Distance color", "PlrDistColor",  "DistanceColor", Color3.fromRGB(255,255,255))
plrColor("Health color",   "PlrHpColor",    "HealthColor",   Color3.fromRGB(0,255,0))
plrColor("Tracer color",   "PlrTracerColor","TracerColor",   Color3.fromRGB(255,255,255))
plrColor("Chams color",    "PlrChamsColor", "ChamsColor",    Color3.fromRGB(255,255,255))

local RevESP = VisualSub:Section({ Name = "Revenant ESP", Side = "Right" })
local function revToggle(name, flag, key, def)
    RevESP:Toggle({ Name = name, Flag = flag, Default = def,
        Callback = function(v) ESP.Revenant[key] = v end })
end
local function revColor(name, flag, key, def)
    RevESP:Colorpicker({ Name = name, Flag = flag, Default = def,
        Callback = function(c) ESP.Revenant[key] = c end })
end

revToggle("Master (enable revenant ESP)", "RevESP",  "Enabled", false)
revToggle("Box",                          "RevBox",  "Box",     true)
revToggle("Fill box",                     "RevFill", "FillBox", true)
revToggle("Name",                         "RevName", "Name",    true)
revToggle("Distance",                     "RevDist", "Distance",true)
revToggle("Health bar",                   "RevHp",   "Health",  true)
revToggle("Tracer",                       "RevTracer","Tracer", true)
revToggle("Chams (highlight)",            "RevChams","Chams",   false)

RevESP:Slider({
    Name = "Fill box transparency", Min = 0, Max = 1, Float = 0.05, Default = 0.7,
    Flag = "RevFillTrans",
    Callback = function(v) ESP.Revenant.FillTransparency = v end,
})

revColor("Box color",      "RevBoxColor",   "BoxColor",      Color3.fromRGB(248,164,255))
revColor("Fill color",     "RevFillColor",  "FillColor",     Color3.fromRGB(248,164,255))
revColor("Name color",     "RevNameColor",  "NameColor",     Color3.fromRGB(248,164,255))
revColor("Distance color", "RevDistColor",  "DistanceColor", Color3.fromRGB(248,164,255))
revColor("Health color",   "RevHpColor",    "HealthColor",   Color3.fromRGB(255,0,0))
revColor("Tracer color",   "RevTracerColor","TracerColor",   Color3.fromRGB(248,164,255))
revColor("Chams color",    "RevChamsColor", "ChamsColor",    Color3.fromRGB(248,164,255))

local ScreenSub = VisualTab:SubSection({ Name = "Screen", OneColumn = true })
local ScreenSec = ScreenSub:Section({ Name = "Screen effects" })
ScreenSec:Toggle({
    Name = "Full bright", Flag = "FullBright", Default = false,
    Callback = setFullBright,
})
ScreenSec:Toggle({
    Name = "Disable screenshake", Flag = "NoShake", Default = false,
    Callback = setScreenshakeDisabled,
})

local PlayerTab = Window:Tab({ Name = "Player", Icon = "user" })
local PlayerSub = PlayerTab:SubSection({ Name = "Player", Default = true })

local TeleportSec = PlayerSub:Section({ Name = "Teleports" })
TeleportSec:Button({
    Name = "Shop",
    Callback = function()
        pcall(function()
            local trap = workspace.MAP.MAIN.Structures.Shop.ShopTrapDoor
            if trap then tpTo(trap.CFrame + Vector3.new(3, 3, 5), Vector3.new(-1, 0, -1)) end
        end)
    end,
})
TeleportSec:Button({
    Name = "Main Zone",
    Callback = function()
        pcall(function()
            tpTo(CFrame.new(Vector3.new(118, 21, -140) + Vector3.new(0, 3, 0)), Vector3.new(0, 0, -1))
        end)
    end,
})
TeleportSec:Button({
    Name = "Tree in front of cave",
    Callback = function()
        pcall(function()
            local tree = workspace.MAP.GREENERY.Trees:GetChildren()[331]
            if not tree then return end
            local extra, leaves, bark = tree:GetChildren()[3], tree:FindFirstChild("Leaves"), tree:FindFirstChild("Bark")
            if extra  then extra:Destroy()  end
            if leaves then leaves:Destroy() end
            if not bark then return end
            local char, hrp, hum = getChar()
            hum.PlatformStand = true
            hum.Sit = true
            hrp.CFrame = CFrame.new(bark.Position + Vector3.new(0, 25, 0))
            bark.Size  = Vector3.new(6.7153868675232, 5.4375600814819, 42.97847366333)
            task.wait(0.2)
            hum.Sit = false
            hum.PlatformStand = false
        end)
    end,
})

local ScrapSec = PlayerSub:Section({ Name = "Scraps", Side = "Right" })
local ScrapTargets = {
    Scrap1 = { "ScrapBuilding", "6" }, Scrap2 = { "Church", "3" },
    Scrap3 = { "Bunker", "3" },        Scrap4 = { "Bunker", "5" },
    Scrap5 = { "Bunker", "6" },        Scrap6 = { "BrokenBuilding", "3" },
}

ScrapSec:Dropdown({
    Name = "Teleport to scrap",
    Options = { "Scrap1", "Scrap2", "Scrap3", "Scrap4", "Scrap5", "Scrap6" },
    Default = "", Flag = "ScrapPick",
    Callback = function(v)
        local t = ScrapTargets[v]
        if not t then return end
        pcall(function()
            local part = workspace.MAP.Scraps[t[1]][t[2]]
            if part then tpTo(part.CFrame + Vector3.new(0, 3, 0)) end
        end)
    end,
})
ScrapSec:Button({
    Name = "Sell all scrap",
    Callback = function()
        pcall(function()
            ReplicatedStorage.Events.ShopSignal:InvokeServer("Scraps", { Type = "Sell" })
        end)
    end,
})

local StaminaSec = PlayerSub:Section({ Name = "Stamina", OneColumn = true })
StaminaSec:Toggle({
    Name = "Infinite stamina (signal method)",
    Flag = "InfStamina", Default = false,
    Callback = function(v) InfStaminaEnabled = v end,
})

local MonitorSec = PlayerSub:Section({ Name = "Ammo Box Monitor", OneColumn = true })
MonitorSec:Button({
    Name = "Print recent triggers to console",
    Callback = function()
        if #AmmoBoxLog == 0 then print("[AmmoBox] No events logged yet."); return end
        for _, line in ipairs(AmmoBoxLog) do print("[AmmoBox]", line) end
    end,
})
MonitorSec:Button({
    Name = "Clear log",
    Callback = function() AmmoBoxLog = {}; print("[AmmoBox] Log cleared") end,
})
MonitorSec:Label("Triggered only fires for your own triggers client-side.")

local ConfigSec = PlayerSub:Section({ Name = "Character Config (from FRM)" })
local function addCfgSlider(name, flag, key, min, max, float)
    ConfigSec:Slider({
        Name = name, Flag = flag,
        Min = min, Max = max, Float = float, Default = ConfigValues[key],
        Callback = function(v)
            ConfigValues[key] = v
            applyConfig()
        end,
    })
end
addCfgSlider("Max Stamina",         "CfgMaxStamina",     "MaxStamina",       100, 1000000000, 100)
addCfgSlider("Default FOV",         "CfgDefaultFOV",     "DefaultFOV",       50,  120,       1)
addCfgSlider("Default WalkSpeed",   "CfgDefaultWalkSpeed","DefaultWalkSpeed",16,  200,       1)
addCfgSlider("Default JumpPower",   "CfgDefaultJumpPower","DefaultJumpPower",40,  500,       1)
addCfgSlider("Sprint WalkSpeed",    "CfgSprintWalkSpeed", "SprintWalkSpeed", 16,  200,       1)
addCfgSlider("Crouch WalkSpeed",    "CfgCrouchWalkSpeed", "CrouchWalkSpeed", 1,   50,        1)
addCfgSlider("Hip Height",          "CfgHipHeight",       "HipHeight",       -5,  20,        0.1)
addCfgSlider("Min Zoom Distance",   "CfgMinZoom",         "MinZoomDistance", 0.1, 10,        0.1)
addCfgSlider("Max Zoom Distance",   "CfgMaxZoom",         "MaxZoomDistance", 1,   50,        0.5)
addCfgSlider("Jump Stamina Usage",  "CfgJumpStamina",     "JumpStaminaUsage",0,   50,        1)
addCfgSlider("Jump Cooldown Time",  "CfgJumpCooldown",    "JumpCooldownTime",0,   5,         0.1)
addCfgSlider("Stamina Regen Wait",  "CfgStaminaRegen",    "StaminaRegenWait",0,   10,        0.1)

ConfigSec:Toggle({
    Name = "AutoLoad", Flag = "CfgAutoLoad", Default = false,
    Callback = function(v)
        ConfigValues.AutoLoad = v
        applyConfig()
    end,
})

Library:Notification({
    Name = "The Revenant | Sunrisen",
    Description = "Loaded (0 hooks). Aimbot + hitbox expander + fast-fire via Activate.",
    Icon = "check", Duration = 6,
})
