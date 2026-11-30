local Players         = game:GetService("Players")
local RunService      = game:GetService("RunService")
local UIS             = game:GetService("UserInputService")
local LP              = Players.LocalPlayer
local Camera          = workspace.CurrentCamera
local HttpService     = game:GetService("HttpService")
local RS              = game:GetService("ReplicatedStorage")
local Tween           = game:GetService("TweenService")
local VU              = game:GetService("VirtualUser")
local Lighting        = game:GetService("Lighting")
local TeleportSvc     = game:GetService("TeleportService")
local CollectionService = game:GetService("CollectionService")

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/chromatiks/evenesce/refs/heads/main/library.lua"))()

_G.Win = Library:Window({
    Name    = "RUTHLESS HUB",
    Icon    = "74643671263769",
    Keybind = "LeftControl",
})
_G.Win:Watermark()
pcall(function() _G.Win:SetKeybind(Enum.KeyCode.LeftControl) end)

function _G.Notify(t, d, _, _, dur)
    Library:Notification({ Name = t, Description = tostring(d), Icon = "check", Duration = dur or 3 })
end

_G.WalkSpeed = 16
_G.GlitchSpeed = 35
_G.JumpPower = 50
_G.FlySpeed = 50
_G.FlyEnabled = false
_G.NoclipEnabled = false
_G.SpeedGlitchEnabled = false
_G.EasyGlitch = false
_G.ExtremeFlingEnabled = false
_G.NamesESP = false
_G.BoxESP = false
_G.RoleESP = false
_G.TracerESP = false
_G.HighlightEnabled = false
_G.DistanceESP = false
_G.GunEspEnabled = false
_G.XrayEnabled = false
_G.WeatherRain = false
_G.RainAmount = 4
_G.RainSpeed = 150
_G.WeatherThunder = false
_G.FlashMin = 3
_G.FlashMax = 8
_G.HitboxExpanderEnabled = false
_G.HitboxExpanderSize = 10
_G.HitboxExpanderTransparency = 0.7
_G.SilentAimEnabled = false
_G.SilentAimOffset = 2.8
_G.SilentAimPart = "Torso"
_G.SilentAimPingMult = 1
_G.AimbotSticky = false
_G.AimbotPrediction = true
_G.AimbotVisibleCheck = false
_G.AimbotScreenCenter = false
_G.AimbotSmoothness = 1
_G.AimbotFOV = 250
_G.AimbotMaxDistance = 400
_G.AimbotPredictionStrength = 8
_G.AimbotDrawFOV = false
_G.AimbotEnabled = false
_G.AutoPredictionSA = false
_G.AutoPredictionAim = false
_G.KnifeAuraEnabled = false
_G.KnifeAuraRange = 20
_G.KnifeSilentAimEnabled = false
_G.GrabKeyEnabled = false
_G.GrabKey = Enum.KeyCode.G
_G.AutoGrabEnabled = false
_G.CharAuraEnabled = false
_G.CharAuraColor = "Cyan"
_G.CharAuraTransparency = 0.5
_G.CharAuraSize = 2
_G.KorbloxEnabled = false
_G.HeadlessEnabled = false
_G.GodmodeEnabled = false
_G.AntiAfkEnabled = true
_G.AntiFlingEnabled = false
_G.AntiTrapEnabled = false
_G.RoundTimer = false
_G.SayRoleEnabled = false
_G.WhitelistEnabled = false
_G.WhitelistFriends = false
_G.WhitelistPlayers = {}
_G.LockMobileButtons = false
_G.SilentAimSize = 85
_G.KnifeSize = 85
_G.GrabGunSize = 85
_G.AimbotMobileSize = 85
_G.BombJumpSize = 55
_G.FlingMurdererSize = 70
_G.FlingSheriffSize = 70
_G.NoclipMobileSize = 85
_G.FlyMobileSize = 85
_G.SpeedGlitchMobileSize = 85
_G.WallHopMobileSize = 70
_G.TimeOfDay = 14
_G.FogEnabled = false
_G.FogDensity = 50
_G.FogColor = "White"
_G.PermanentAnimation = false
_G.SelectedAnim = nil
_G.SilentAimMobile = false
_G.KnifeMobileEnabled = false
_G.GrabGunMobile = false
_G.FlingMurdererMobile = false
_G.FlingSheriffMobile = false
_G.AimbotMobile = false
_G.NoclipMobile = false
_G.FlyMobile = false
_G.SpeedGlitchMobile = false
_G.WallHopMobileEnabled = false
_G.AntiFlingKeyEnabled = false
_G.AntiFlingKey = Enum.KeyCode.T
_G.WallHopKeyEnabled = false
_G.WallHopKey = Enum.KeyCode.V
_G.WallHopInProgress = false
_G.WallHopLastUse = 0
_G.WallHopCooldown = 0.2
_G.WallHopRayLength = 4
_G.WallHopVelocity = 14
_G.FOV = 70
_G.CtrlTeleportEnabled = false
_G._spectateEnabled = false

_G.TriggerbotEnabled       = false
_G.TriggerbotFOV           = 60
_G.TriggerbotDelay         = 0.18
_G.TriggerbotLastFire      = 0
_G.TriggerbotConn          = nil
_G.TriggerbotVisibleCheck  = false

_G.KnifeHitboxMult     = 1
_G.ShowKnifeHitbox     = false
_G.KnifeHitboxSphere   = nil
_G.KnifeHitboxSphereConn = nil
_G.KnifeHitboxConns    = {}
_G.KnifeAutoStab       = false

_G.SelectedStabTarget  = ""
_G.SpamFlingEnabled    = false
_G.SpamFlingTarget     = ""
_G.SpamFlingThread     = nil
_G.FlingAllRunning     = false



_G.PerfTextures        = false
_G.PerfParticles       = false
_G.PerfAnimations      = false
_G.PerfLighting        = false
_G.PerfTerrain         = false
_G.PerfStash           = { parts = {}, fx = {}, posts = {}, light = nil, terrain = nil }

_G.HopOnDead           = true
_G.HopMinPlayers       = 2
_G.HopGrace            = 15
_G.HopMonitorThread    = nil
_G.HopLowTime          = 0
_G.KillAllWhenBagFull  = false
_G.FlingMurdererDone   = false
_G.GunDropSound        = true

_G._onyxButtons = {}


_G.MobileButtonPositions = {
    SilentAim = UDim2.new(0.85, 0, 0.5, -50), KnifeAim = UDim2.new(0.85, 0, 0.5, -150),
    GrabGun = UDim2.new(0.85, 0, 0.5, 80), BombJump = UDim2.new(0.12, 0, 0.12, 0),
    FlingMurderer = UDim2.new(0.5, 0, 0.5, 100), FlingSheriff = UDim2.new(0.5, 0, 0.5, -100),
    AimbotMobile = UDim2.new(0.85, 0, 0.5, -250), Noclip = UDim2.new(0.15, 0, 0.5, -50),
    Fly = UDim2.new(0.15, 0, 0.5, -150), SpeedGlitch = UDim2.new(0.15, 0, 0.5, 80),
    WallHop = UDim2.new(0.85, 0, 0.5, 150),
}
_G.DefaultMobilePositions = {}
for k, v in pairs(_G.MobileButtonPositions) do _G.DefaultMobilePositions[k] = v end

_G.BombJump = { Enabled = false, MobileButton = false, Cooldown = 22, JumpPower = 53 }
_G.KrisisFarm = {
    Enabled = false,
    Speed = 19,
    FlyMode = "normal",
    AutoResetOnFull = true,
    SafeDistance = 50,
    ResetCooldown = 3,
    thread = nil,
    lastMap = nil,
    sawCoins = false,
    currentTarget = nil,
    targetStartTime = 0,
    stuckCoin = nil,
    stuckCheckTime = 0,
    tween = nil,
    gyroActive = false,
    coinFails = {},
    coinSkips = {},
    farmClipWas = {},
    collectedCoins = {},
}
_G.RoleCache, _G.PlayerRoleInfo, _G.Roles, _G.ESPCache, _G.DroppedGuns, _G.Conns = {}, {}, {}, {}, {}, {}
function _G.TrackConn(n, c) _G.Conns[n] = c end
function _G.KillConn(n) if _G.Conns[n] then _G.Conns[n]:Disconnect(); _G.Conns[n] = nil end end

local cfgFile = "RuthlessHub_Evenesce.json"

function _G.SaveSettings()
    if not writefile then return end
    local data = {}
    for k, v in pairs(_G) do
        local typ = type(v)
        if typ == "string" or typ == "number" or typ == "boolean" then data[k] = v
        elseif typ == "table" and k == "WhitelistPlayers" then
            local list = {}
            for name in pairs(v) do table.insert(list, name) end
            data.WhitelistPlayers = list
        elseif typ == "table" and k == "MobileButtonPositions" then
            local positions = {}
            for name, pos in pairs(v) do positions[name] = { pos.X.Scale, pos.X.Offset, pos.Y.Scale, pos.Y.Offset } end
            data.MobileButtonPositions = positions
        elseif typ == "table" and k == "BombJump" then
            data.BombJump = { Enabled = v.Enabled, MobileButton = v.MobileButton, Cooldown = v.Cooldown, JumpPower = v.JumpPower }
        elseif typ == "table" and k == "KrisisFarm" then
            data.KrisisFarm = {
                Speed = v.Speed, FlyMode = v.FlyMode, AutoResetOnFull = v.AutoResetOnFull,
                SafeDistance = v.SafeDistance, ResetCooldown = v.ResetCooldown,
            }
        elseif typ == "userdata" and typeof(v) == "Color3" then data[k] = { v.R, v.G, v.B }
        elseif k == "SelectedAnim" and typ == "table" then
            local a = {}
            for kk, vv in pairs(v) do if type(vv) == "string" then a[kk] = vv end end
            data[k] = a
        end
    end
    writefile(cfgFile, HttpService:JSONEncode(data))
end

function _G.LoadSettings()
    if not readfile or not isfile or not isfile(cfgFile) then return false end
    local ok, s = pcall(readfile, cfgFile)
    if not ok then return false end
    local ok2, data = pcall(HttpService.JSONDecode, HttpService, s)
    if not ok2 then return false end
    for k, v in pairs(data) do
        if k == "WhitelistPlayers" then
            local t = {}
            for _, n in ipairs(v) do t[n] = true end
            _G.WhitelistPlayers = t
        elseif k == "MobileButtonPositions" then
            local p = {}
            for n, a in pairs(v) do p[n] = UDim2.new(a[1], a[2], a[3], a[4]) end
            _G.MobileButtonPositions = p
        elseif k == "BombJump" and type(v) == "table" then for kk, vv in pairs(v) do _G.BombJump[kk] = vv end
        elseif k == "KrisisFarm" and type(v) == "table" then
            for kk, vv in pairs(v) do _G.KrisisFarm[kk] = vv end
            _G.KrisisFarm.Enabled = false
        elseif k == "SelectedAnim" then _G.SelectedAnim = v
        elseif type(v) == "table" and #v == 3 then _G[k] = Color3.new(v[1], v[2], v[3])
        else _G[k] = v end
    end
    return true
end

function _G.ResetAllSettings()
    local defaults = {
        WalkSpeed = 16, GlitchSpeed = 35, JumpPower = 50, FlySpeed = 50,
        FlyEnabled = false, NoclipEnabled = false, SpeedGlitchEnabled = false,
        EasyGlitch = false, ExtremeFlingEnabled = false,
        NamesESP = false, BoxESP = false, RoleESP = false, TracerESP = false,
        HighlightEnabled = false, DistanceESP = false, GunEspEnabled = false, XrayEnabled = false,
        WeatherRain = false, RainAmount = 4, RainSpeed = 150, WeatherThunder = false,
        FlashMin = 3, FlashMax = 8,
        HitboxExpanderEnabled = false, HitboxExpanderSize = 10, HitboxExpanderTransparency = 0.7,
        SilentAimEnabled = false, SilentAimOffset = 0.4, SilentAimPart = "Head", SilentAimPingMult = 1,
        AimbotSticky = false, AimbotPrediction = true, AimbotVisibleCheck = false,
        AimbotScreenCenter = false, AimbotSmoothness = 1, AimbotFOV = 250,
        AimbotMaxDistance = 400, AimbotPredictionStrength = 8, AimbotDrawFOV = false,
        AimbotEnabled = false, AutoPredictionSA = false, AutoPredictionAim = false,
        KnifeAuraEnabled = false, KnifeAuraRange = 20, KnifeSilentAimEnabled = false,
        GrabKeyEnabled = false, AutoGrabEnabled = false, CharAuraEnabled = false,
        CharAuraColor = "Cyan", CharAuraTransparency = 0.5, CharAuraSize = 2,
        KorbloxEnabled = false, HeadlessEnabled = false, GodmodeEnabled = false,
        AntiAfkEnabled = true, AntiFlingEnabled = false, AntiTrapEnabled = false, RoundTimer = false,
        SayRoleEnabled = false, WhitelistEnabled = false, WhitelistFriends = false,
        LockMobileButtons = false, SilentAimSize = 85, KnifeSize = 85,
        GrabGunSize = 85, AimbotMobileSize = 85, BombJumpSize = 55,
        FlingMurdererSize = 70, FlingSheriffSize = 70, NoclipMobileSize = 85,
        FlyMobileSize = 85, SpeedGlitchMobileSize = 85, WallHopMobileSize = 70,
        SilentAimMobile = false, KnifeMobileEnabled = false, GrabGunMobile = false,
        FlingMurdererMobile = false, FlingSheriffMobile = false, AimbotMobile = false,
        NoclipMobile = false, FlyMobile = false, SpeedGlitchMobile = false, WallHopMobileEnabled = false,
        AntiFlingKeyEnabled = false, WhitelistPlayers = {},
        WallHopKeyEnabled = false, WallHopKey = Enum.KeyCode.V,
        PermanentAnimation = false, SelectedAnim = nil,
        FOV = 70, CtrlTeleportEnabled = false, _spectateEnabled = false,
        TriggerbotEnabled = false, TriggerbotFOV = 60, TriggerbotDelay = 0.18,
        TriggerbotVisibleCheck = false,
        KnifeHitboxMult = 1, ShowKnifeHitbox = false, KnifeAutoStab = false,
        SelectedStabTarget = "", SpamFlingEnabled = false, SpamFlingTarget = "",
        PerfTextures = false, PerfParticles = false, PerfAnimations = false,
        PerfLighting = false, PerfTerrain = false,
        HopOnDead = true, HopMinPlayers = 2, HopGrace = 15,
        KillAllWhenBagFull = false, FlingMurdererDone = false, GunDropSound = true,
    }
    for k, v in pairs(defaults) do _G[k] = v end
    local posDefaults = {}
    for name, pos in pairs(_G.DefaultMobilePositions) do posDefaults[name] = pos end
    _G.MobileButtonPositions = posDefaults
    _G.SaveSettings()
end

function _G.GetPlayerNames()
    local n = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then table.insert(n, p.Name) end
    end
    table.sort(n)
    return n
end

function _G.IsWhitelisted(player)
    if not _G.WhitelistEnabled then return false end
    if _G.WhitelistFriends then
        local ok, r = pcall(function() return LP:IsFriendsWith(player.UserId) end)
        if ok and r then return true end
    end
    return _G.WhitelistPlayers[player.Name] == true
end

function _G.IsAlive(player)
    for n, i in pairs(_G.Roles) do
        if n == player.Name then return not i.Killed and not i.Dead end
    end
    return false
end

function _G.GetMyRole()
    return _G.RoleCache[LP.Name] or (_G.PlayerRoleInfo[LP.Name] and _G.PlayerRoleInfo[LP.Name].Role) or "Unknown"
end

function _G.FindPlayerByRole(role)
    local aliases = { Murderer = true, Infection = true, Infect = true, Infected = true, Zombie = true, Killer = true }
    local req = aliases[role]
    local function m(r)
        if r == role then return true end
        if req and aliases[r] then return true end
        return false
    end
    for name, data in pairs(_G.Roles) do
        local rn = (type(data) == "table" and data.Role) or data
        if m(rn) then local p = Players:FindFirstChild(name); if p and p ~= LP then return p end end
    end
    for name, r in pairs(_G.RoleCache) do
        if m(r) then local p = Players:FindFirstChild(name); if p and p ~= LP then return p end end
    end
    if req then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LP and p.Character then
                local bp = p:FindFirstChild("Backpack")
                if p.Character:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife")) then return p end
            end
        end
    end
end
_G.FadeRemote, _G.PlayEmoteRemote, _G.GetTimerRemote = nil, nil, nil
pcall(function()
    _G.FadeRemote = RS:WaitForChild("Remotes"):WaitForChild("Gameplay"):WaitForChild("Fade")
end)

local function _findPlayEmote()
    if _G.PlayEmoteRemote and _G.PlayEmoteRemote.Parent then return _G.PlayEmoteRemote end
    local remotes = RS:FindFirstChild("Remotes")
    if not remotes then return nil end
    for _, path in ipairs({ {"Misc","PlayEmote"}, {"Gameplay","PlayEmote"}, {"Misc","Emote"}, {"Gameplay","Emote"} }) do
        local current, found = remotes, true
        for _, child in ipairs(path) do
            current = current:FindFirstChild(child)
            if not current then found = false; break end
        end
        if found and current then _G.PlayEmoteRemote = current; return current end
    end
    return nil
end
pcall(_findPlayEmote)

pcall(function()
    _G.GetTimerRemote = RS:WaitForChild("Remotes"):WaitForChild("Extras"):WaitForChild("GetTimer", 5)
end)

function _G.HopRandom()
    local ok, s = pcall(function()
        return HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
    end)
    if not ok or not s or not s.data then return _G.Notify("Server", "Failed to fetch servers", "Error", nil, 2) end
    local servers = {}
    for _, srv in ipairs(s.data) do
        if srv.playing < srv.maxPlayers and srv.id ~= game.JobId then table.insert(servers, srv) end
    end
    if #servers == 0 then return _G.Notify("Server", "No available servers", "Error", nil, 2) end
    local chosen = servers[math.random(1, #servers)]
    _G.Notify("Server", "Joining random server...", "Info", nil, 2)
    TeleportSvc:TeleportToPlaceInstance(game.PlaceId, chosen.id, LP)
end

function _G.JoinSmallest()
    local ok, s = pcall(function()
        return HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
    end)
    if not ok or not s or not s.data then return _G.Notify("Server", "Failed to fetch servers", "Error", nil, 2) end
    local best, bestPlayers = nil, math.huge
    for _, srv in ipairs(s.data) do
        if srv.playing < srv.maxPlayers and srv.id ~= game.JobId and srv.playing < bestPlayers then best = srv; bestPlayers = srv.playing end
    end
    if best then
        _G.Notify("Server", "Joining smallest server (" .. bestPlayers .. " players)", "Info", nil, 2)
        TeleportSvc:TeleportToPlaceInstance(game.PlaceId, best.id, LP)
    else _G.Notify("Server", "No small server found", "Error", nil, 2) end
end

local roundTimerGui, roundTimerLabel, roundTimerThread, lastTimerEventValue = nil, nil, nil, nil

function _G.ToggleRoundTimer(on)
    _G.RoundTimer = on
    if not on then
        if roundTimerGui then roundTimerGui.Enabled = false end
        if roundTimerThread then task.cancel(roundTimerThread); roundTimerThread = nil end
        return
    end
    if not roundTimerGui then
        roundTimerGui = Instance.new("ScreenGui")
        roundTimerGui.Name = "RuthlessRoundTimer"
        roundTimerGui.ResetOnSpawn = false
        roundTimerGui.IgnoreGuiInset = true
        roundTimerGui.DisplayOrder = 999
        local okP = pcall(function() roundTimerGui.Parent = game:GetService("CoreGui") end)
        if not okP then roundTimerGui.Parent = LP.PlayerGui end
        roundTimerLabel = Instance.new("TextLabel")
        roundTimerLabel.Size = UDim2.new(0, 240, 0, 40)
        roundTimerLabel.Position = UDim2.new(0.5, -120, 0, 12)
        roundTimerLabel.BackgroundTransparency = 1
        roundTimerLabel.BorderSizePixel = 0
        roundTimerLabel.Font = Enum.Font.GothamBold
        roundTimerLabel.Text = "Round Time: --:--"
        roundTimerLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        roundTimerLabel.TextSize = 24
        roundTimerLabel.TextStrokeTransparency = 0
        roundTimerLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        roundTimerLabel.Parent = roundTimerGui
    end
    roundTimerGui.Enabled = true
    local remotes  = RS:FindFirstChild("Remotes")
    local extras   = remotes and remotes:FindFirstChild("Extras")
    local gameplay = remotes and remotes:FindFirstChild("Gameplay")
    local function findRemote(parent, names)
        if not parent then return nil end
        for _, n in ipairs(names) do local r = parent:FindFirstChild(n); if r then return r end end
    end
    local invokeRemote = (gameplay and findRemote(gameplay, {"GetTimer","GetRoundTimer","GetTime"}))
        or (extras and findRemote(extras, {"GetTimer","GetRoundTimer","GetTime"}))
        or (remotes and findRemote(remotes, {"GetTimer","GetRoundTimer","GetTime"}))
    local eventRemote = (gameplay and findRemote(gameplay, {"TimerUpdate","UpdateTimer","RoundTime","TimeUpdate","Timer"}))
        or (extras and findRemote(extras, {"TimerUpdate","UpdateTimer","RoundTime","TimeUpdate","Timer"}))
        or (remotes and findRemote(remotes, {"TimerUpdate","UpdateTimer","RoundTime","TimeUpdate","Timer"}))
    if eventRemote and eventRemote:IsA("RemoteEvent") then
        eventRemote.OnClientEvent:Connect(function(v) if type(v) == "number" then lastTimerEventValue = v end end)
    end
    local function extractTime(v)
        if type(v) == "number" then return v end
        if type(v) == "string" then
            local m, s = v:match("^(%d+):(%d+)$")
            if m then return tonumber(m) * 60 + tonumber(s) end
            local n = tonumber(v); if n then return n end
        end
        if type(v) == "table" then return extractTime(v.Time or v.time or v.Value or v.value or v.TimeLeft or v.Seconds) end
        return nil
    end
    if roundTimerThread then task.cancel(roundTimerThread) end
    roundTimerThread = task.spawn(function()
        while _G.RoundTimer do
            local v = lastTimerEventValue
            if v == nil and invokeRemote then pcall(function() v = extractTime(invokeRemote:InvokeServer()) end) end
            if v == nil then
                for _, attr in ipairs({"Time","RoundTime","TimeLeft","Timer","GameTime"}) do
                    local a = LP:GetAttribute(attr) or workspace:GetAttribute(attr)
                    local n = extractTime(a)
                    if n then v = n; break end
                end
            end
            if type(v) == "number" and v >= 0 then
                local m, s = math.floor(v / 60), math.floor(v % 60)
                roundTimerLabel.Text = string.format("Round Time: %02d:%02d", m, s)
                roundTimerLabel.TextColor3 = v <= 30 and Color3.fromRGB(255, 80, 80)
                    or v <= 60 and Color3.fromRGB(255, 200, 60) or Color3.fromRGB(255, 255, 255)
            else
                roundTimerLabel.Text = "Round Time: --:--"
                roundTimerLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
            end
            task.wait(0.5)
        end
    end)
end

local function getSafeParent()
    local ok, hui = pcall(function() if gethui then return gethui() end return nil end)
    if ok and hui then return hui end
    local ok2, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok2 and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end

local espFillGui = Instance.new("ScreenGui")
espFillGui.Name = "RuthlessESP"
espFillGui.ResetOnSpawn = false
espFillGui.IgnoreGuiInset = true
espFillGui.DisplayOrder = 50
espFillGui.Parent = getSafeParent()

local fovFrame = Instance.new("Frame")
fovFrame.Name = "FOVCircle"
fovFrame.BackgroundTransparency = 1
fovFrame.BorderSizePixel = 0
fovFrame.AnchorPoint = Vector2.new(0.5, 0.5)
fovFrame.Visible = false
fovFrame.Parent = espFillGui
Instance.new("UICorner", fovFrame).CornerRadius = UDim.new(1, 0)
local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromRGB(255, 255, 255)
fovStroke.Thickness = 1
fovStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
fovStroke.Parent = fovFrame

local _espPulseStart = tick()
RunService.RenderStepped:Connect(function()
    local pulse = 0.35 + math.sin((tick() - _espPulseStart) * 2.5) * 0.10
    for _, esp in pairs(_G.ESPCache) do
        if esp.FillFrame and esp.FillFrame.Visible then esp.FillFrame.BackgroundTransparency = pulse end
    end
end)

function _G.GetESP(player)
    if _G.ESPCache[player] then return _G.ESPCache[player] end
    local container = Instance.new("Frame")
    container.Name = player.Name .. "_ESP"
    container.BackgroundTransparency = 1
    container.BorderSizePixel = 0
    container.ClipsDescendants = false
    container.Size = UDim2.fromScale(1, 1)
    container.Parent = espFillGui
    local fillFrame = Instance.new("Frame")
    fillFrame.Name = "Fill"
    fillFrame.BackgroundColor3 = Color3.fromRGB(3, 25, 98)
    fillFrame.BackgroundTransparency = 0.35
    fillFrame.BorderSizePixel = 0
    fillFrame.Visible = false
    fillFrame.ZIndex = 1
    fillFrame.Parent = container
    local corners = {}
    for i = 1, 8 do
        local c = Instance.new("Frame")
        c.Name = "Corner" .. i
        c.BackgroundColor3 = Color3.new(1, 1, 1)
        c.BorderSizePixel = 0
        c.Visible = false
        c.Parent = container
        corners[i] = c
    end
    local tracer = Instance.new("Frame")
    tracer.Name = "Tracer"
    tracer.AnchorPoint = Vector2.new(0.5, 0.5)
    tracer.BackgroundColor3 = Color3.new(1, 1, 1)
    tracer.BorderSizePixel = 0
    tracer.Visible = false
    tracer.Parent = container
    local text = Instance.new("TextLabel")
    text.Name = "Label"
    text.BackgroundTransparency = 1
    text.Font = Enum.Font.Roboto
    text.TextSize = 14
    text.TextXAlignment = Enum.TextXAlignment.Center
    text.TextColor3 = Color3.new(1, 1, 1)
    text.TextStrokeTransparency = 0
    text.TextStrokeColor3 = Color3.new(0, 0, 0)
    text.AnchorPoint = Vector2.new(0.5, 0)
    text.Text = ""
    text.Visible = false
    text.Parent = container
    _G.ESPCache[player] = { Container = container, FillFrame = fillFrame, Corners = corners, Tracer = tracer, Text = text }
    return _G.ESPCache[player]
end

Players.PlayerRemoving:Connect(function(p)
    if _G.ESPCache[p] then
        pcall(function() if _G.ESPCache[p].Container then _G.ESPCache[p].Container:Destroy() end end)
        _G.ESPCache[p] = nil
    end
end)

function _G.UpdateESP()
    local myChar = LP.Character
    if not myChar then return end
    local myRoot = myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local Murder, Sheriff, Hero
    for n, i in pairs(_G.Roles) do
        local r = i.Role or i
        if r == "Murderer" then Murder = n
        elseif r == "Sheriff" then Sheriff = n
        elseif r == "Hero" then Hero = n end
    end
    for _, player in ipairs(Players:GetPlayers()) do
        if player == LP then continue end
        local esp = _G.ESPCache[player]
        local char = player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local function hideAll()
            if not esp then return end
            esp.FillFrame.Visible = false
            for i = 1, 8 do esp.Corners[i].Visible = false end
            esp.Tracer.Visible = false
            esp.Text.Visible = false
        end
        if not char or not hum or hum.Health <= 0 or not char:FindFirstChild("Head") or not char:FindFirstChild("HumanoidRootPart") then
            hideAll()
            local h = char and char:FindFirstChild("Highlight")
            if h then h.Enabled = false end
            continue
        end
        local head, root = char.Head, char.HumanoidRootPart
        local footPos = root.Position - Vector3.new(0, 3, 0)
        local fill, rt = Color3.fromRGB(0, 225, 0), "INNOCENT"
        if player.Name == Murder and _G.IsAlive(player) then fill = Color3.fromRGB(225, 0, 0); rt = "MURDERER"
        elseif player.Name == Sheriff and _G.IsAlive(player) then fill = Color3.fromRGB(0, 0, 225); rt = "SHERIFF"
        elseif player.Name == Hero and _G.IsAlive(player) then fill = Color3.fromRGB(255, 250, 0); rt = "HERO" end
        if _G.HighlightEnabled then
            local h = char:FindFirstChild("Highlight")
            if not h then h = Instance.new("Highlight"); h.Name = "Highlight"; h.Parent = char end
            h.FillColor, h.FillTransparency = fill, 0.5
            h.OutlineColor, h.OutlineTransparency = Color3.fromRGB(255, 255, 255), 0.3
            h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            h.Enabled = true
        else
            local h = char:FindFirstChild("Highlight")
            if h then h.Enabled = false end
        end
        local hS = cam:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
        local fS = cam:WorldToViewportPoint(footPos)
        if hS.Z > 0 and fS.Z > 0 then
            if not esp then esp = _G.GetESP(player) end
            local height = math.abs(fS.Y - hS.Y)
            local width = height * 0.6
            if height > 0 and height < 5000 and width > 0 and width < 5000 then
                local x, y = hS.X - width / 2, hS.Y
                if _G.BoxESP then
                    esp.FillFrame.Position = UDim2.fromOffset(math.floor(x), math.floor(y))
                    esp.FillFrame.Size = UDim2.fromOffset(math.floor(width), math.floor(height))
                    esp.FillFrame.Visible = true
                    local len, th = width * 0.25, 2
                    local cs = esp.Corners
                    cs[1].Position = UDim2.fromOffset(x, y); cs[1].Size = UDim2.fromOffset(len, th)
                    cs[2].Position = UDim2.fromOffset(x, y); cs[2].Size = UDim2.fromOffset(th, len)
                    cs[3].Position = UDim2.fromOffset(x + width - len, y); cs[3].Size = UDim2.fromOffset(len, th)
                    cs[4].Position = UDim2.fromOffset(x + width - th, y); cs[4].Size = UDim2.fromOffset(th, len)
                    cs[5].Position = UDim2.fromOffset(x, y + height - th); cs[5].Size = UDim2.fromOffset(len, th)
                    cs[6].Position = UDim2.fromOffset(x, y + height - len); cs[6].Size = UDim2.fromOffset(th, len)
                    cs[7].Position = UDim2.fromOffset(x + width - len, y + height - th); cs[7].Size = UDim2.fromOffset(len, th)
                    cs[8].Position = UDim2.fromOffset(x + width - th, y + height - len); cs[8].Size = UDim2.fromOffset(th, len)
                    for i = 1, 8 do cs[i].BackgroundColor3 = Color3.new(1, 1, 1); cs[i].Visible = true end
                else
                    esp.FillFrame.Visible = false
                    for i = 1, 8 do esp.Corners[i].Visible = false end
                end
                if _G.TracerESP then
                    local sx, sy = cam.ViewportSize.X / 2, cam.ViewportSize.Y
                    local dx, dy = hS.X - sx, hS.Y - sy
                    local tlen = math.sqrt(dx * dx + dy * dy)
                    esp.Tracer.Position = UDim2.fromOffset((sx + hS.X) / 2, (sy + hS.Y) / 2)
                    esp.Tracer.Size = UDim2.fromOffset(tlen, 1)
                    esp.Tracer.Rotation = math.deg(math.atan2(dy, dx))
                    esp.Tracer.BackgroundColor3 = fill
                    esp.Tracer.Visible = true
                else esp.Tracer.Visible = false end
                if _G.NamesESP or _G.RoleESP or _G.DistanceESP then
                    local parts = {}
                    if _G.NamesESP then table.insert(parts, player.Name) end
                    if _G.RoleESP then table.insert(parts, "[" .. rt .. "]") end
                    if _G.DistanceESP then table.insert(parts, "[" .. math.floor((myRoot.Position - root.Position).Magnitude) .. "]") end
                    esp.Text.Position = UDim2.fromOffset(x + width / 2, y - 18)
                    esp.Text.Size = UDim2.fromOffset(240, 16)
                    esp.Text.Text = table.concat(parts, " ")
                    esp.Text.TextColor3 = fill
                    esp.Text.Visible = true
                else esp.Text.Visible = false end
            else hideAll() end
        else hideAll() end
    end
end
RunService.RenderStepped:Connect(function() pcall(_G.UpdateESP) end)

task.spawn(function()
    while true do
        task.wait(1)
        pcall(function()
            local ok, data = pcall(function() return RS:FindFirstChild("GetPlayerData", true):InvokeServer() end)
            if ok and data and next(data) then
                _G.Roles = data
                for n, i in pairs(data) do
                    if i.Role then _G.RoleCache[n] = i.Role end
                    _G.PlayerRoleInfo[n] = i
                end
            else
                for _, p in ipairs(Players:GetPlayers()) do
                    local c = p.Character
                    if c then
                        local bp = p:FindFirstChild("Backpack")
                        if c:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife")) then _G.RoleCache[p.Name] = "Murderer"
                        elseif c:FindFirstChild("Gun") or (bp and bp:FindFirstChild("Gun")) then _G.RoleCache[p.Name] = "Sheriff"
                        else _G.RoleCache[p.Name] = nil end
                    else _G.RoleCache[p.Name] = nil end
                end
            end
        end)
    end
end)

if _G.FadeRemote then
    _G.FadeRemote.OnClientEvent:Connect(function(d)
        if type(d) == "table" then
            _G.RoleCache = {}
            local my = "Unknown"
            for n, i in pairs(d) do
                if type(i) == "table" and i.Role then
                    _G.RoleCache[n] = i.Role
                    if n == LP.Name then my = i.Role end
                end
            end
            if _G.SayRoleEnabled then _G.Notify("Round Started", "Your role: " .. my, "Info", nil, 5) end
            _G.KrisisFarm.coinFails = {}
            _G.KrisisFarm.coinSkips = {}
        end
    end)
end

_G.ActiveAura = nil
local AURA_COLORS = {
    Cyan = Color3.fromRGB(0, 255, 255), Red = Color3.fromRGB(255, 0, 0),
    Green = Color3.fromRGB(0, 255, 0), Yellow = Color3.fromRGB(255, 255, 0),
    Purple = Color3.fromRGB(200, 100, 255), White = Color3.fromRGB(255, 255, 255),
    Pink = Color3.fromRGB(255, 150, 200), Orange = Color3.fromRGB(255, 150, 50),
}

function _G.UpdateCharAura()
    if not _G.CharAuraEnabled then
        if _G.ActiveAura and _G.ActiveAura.Parent then _G.ActiveAura:Destroy(); _G.ActiveAura = nil end
        return
    end
    local c = LP.Character
    if not c then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    if not _G.ActiveAura or not _G.ActiveAura.Parent then
        local e = Instance.new("ParticleEmitter")
        e.Name = "PulseAura"
        e.Texture = "rbxassetid://243660364"
        e.LightEmission, e.LightInfluence = 1, 1
        e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, _G.CharAuraSize), NumberSequenceKeypoint.new(1, 0) })
        e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1 - _G.CharAuraTransparency), NumberSequenceKeypoint.new(1, 1) })
        e.Lifetime = NumberRange.new(0.6, 1.2)
        e.Rate, e.Speed = 60, NumberRange.new(2, 5)
        e.SpreadAngle, e.Rotation = Vector2.new(180, 180), NumberRange.new(0, 360)
        e.Color = ColorSequence.new(AURA_COLORS[_G.CharAuraColor] or AURA_COLORS.Cyan)
        e.Parent = root
        _G.ActiveAura = e
    else
        local e = _G.ActiveAura
        e.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, _G.CharAuraSize), NumberSequenceKeypoint.new(1, 0) })
        e.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1 - _G.CharAuraTransparency), NumberSequenceKeypoint.new(1, 1) })
        e.Color = ColorSequence.new(AURA_COLORS[_G.CharAuraColor] or AURA_COLORS.Cyan)
    end
end
RunService.RenderStepped:Connect(_G.UpdateCharAura)

function _G.UpdateMovement()
    local c = LP.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if not h or h.Health <= 0 then return end
    local falling = h:GetState() == Enum.HumanoidStateType.Freefall or h:GetState() == Enum.HumanoidStateType.Jumping
    h.WalkSpeed = _G.SpeedGlitchEnabled and (falling and _G.GlitchSpeed or _G.WalkSpeed) or _G.WalkSpeed
    h.JumpPower = _G.JumpPower
    h.UseJumpPower = true
end

RunService.Heartbeat:Connect(function()
    local c = LP.Character
    if not c then return end
    local h = c:FindFirstChildOfClass("Humanoid")
    if not h or h.Health <= 0 then return end
    if _G.SpeedGlitchEnabled then
        local state = h:GetState()
        local falling = state == Enum.HumanoidStateType.Freefall or state == Enum.HumanoidStateType.Jumping
        local target = falling and _G.GlitchSpeed or _G.WalkSpeed
        if h.WalkSpeed ~= target then h.WalkSpeed = target end
    else
        if h.WalkSpeed ~= _G.WalkSpeed then h.WalkSpeed = _G.WalkSpeed end
    end
    if h.JumpPower ~= _G.JumpPower or not h.UseJumpPower then h.JumpPower = _G.JumpPower; h.UseJumpPower = true end
end)

function _G.ToggleNoclip(on)
    _G.NoclipEnabled = on
    _G.KillConn("noclip")
    if on then
        _G.Conns.noclip = RunService.Stepped:Connect(function()
            if LP.Character then
                for _, p in pairs(LP.Character:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            end
        end)
    end
end

function _G.ToggleAntiAfk(on)
    _G.AntiAfkEnabled = on
    _G.KillConn("antiafk")
    if on then
        _G.Conns.antiafk = LP.Idled:Connect(function() VU:CaptureController(); VU:ClickButton2(Vector2.new()) end)
    end
end

local flyBV, flyBG
function _G.ToggleFly(on)
    _G.FlyEnabled = on
    local c = LP.Character
    if not c then return end
    local torso = c:FindFirstChild("Torso") or c:FindFirstChild("UpperTorso")
    if not torso then return end
    if on then
        local h = c:FindFirstChildOfClass("Humanoid")
        if h then
            h.PlatformStand = true
            h:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
            h:ChangeState(Enum.HumanoidStateType.Swimming)
        end
        local anim = c:FindFirstChild("Animate")
        if anim then anim.Disabled = true end
        flyBG = Instance.new("BodyGyro")
        flyBG.P = 9e4; flyBG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        flyBG.CFrame = torso.CFrame; flyBG.Parent = torso
        flyBV = Instance.new("BodyVelocity")
        flyBV.MaxForce = Vector3.new(9e9, 9e9, 9e9); flyBV.Parent = torso
        _G.Conns.fly = RunService.RenderStepped:Connect(function()
            if not _G.FlyEnabled or not c.Parent or not torso.Parent then _G.ToggleFly(false); return end
            local cam = Camera
            local fwd, rgt = cam.CFrame.LookVector, cam.CFrame.RightVector
            local up = Vector3.new(0, 1, 0)
            local md = h.MoveDirection
            local v = (fwd * md:Dot(fwd) + rgt * md:Dot(rgt)) * _G.FlySpeed
            if UIS:IsKeyDown(Enum.KeyCode.Space) then v = v + up * _G.FlySpeed end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then v = v - up * _G.FlySpeed end
            if md.Magnitude == 0 and not UIS:IsKeyDown(Enum.KeyCode.Space) and not UIS:IsKeyDown(Enum.KeyCode.LeftControl) then v = Vector3.zero end
            flyBV.Velocity = v
            flyBG.CFrame = cam.CFrame
        end)
    else
        if _G.Conns.fly then _G.Conns.fly:Disconnect(); _G.Conns.fly = nil end
        if flyBV then flyBV:Destroy(); flyBV = nil end
        if flyBG then flyBG:Destroy(); flyBG = nil end
        local h = c:FindFirstChildOfClass("Humanoid")
        if h then h.PlatformStand = false; h:ChangeState(Enum.HumanoidStateType.Running) end
        local anim = c:FindFirstChild("Animate")
        if anim then anim.Disabled = false end
    end
end

function _G.DoWallHop()
    if _G.WallHopInProgress then return end
    if os.clock() - _G.WallHopLastUse < _G.WallHopCooldown then return end
    local character = LP.Character
    if not character then return end
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local function findWall(char, root)
        local rp = RaycastParams.new()
        pcall(function() rp.FilterType = Enum.RaycastFilterType.Exclude end)
        rp.FilterDescendantsInstances = { char }
        for _, dir in ipairs({ root.CFrame.LookVector, root.CFrame.RightVector, -root.CFrame.RightVector }) do
            local hit = workspace:Raycast(root.Position, dir * _G.WallHopRayLength, rp)
            if hit and hit.Instance and hit.Instance.CanCollide then return hit end
        end
        return nil
    end

    if not findWall(character, hrp) then
        _G.Notify("Wall Hop", "Stand next to a wall first.", "Warning", nil, 1.5)
        return
    end

    _G.WallHopInProgress = true

    task.spawn(function()
        local function release()
            _G.WallHopInProgress = false
            _G.WallHopLastUse = os.clock()
        end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then release(); return end
        local wall = findWall(char, root)
        if not wall then release(); return end
        local n = -wall.Normal
        local flat = Vector3.new(n.X, 0, n.Z)
        if flat.Magnitude < 0.05 then release(); return end
        local dir = flat.Unit

        local function jump()
            pcall(function()
                root.AssemblyLinearVelocity = Vector3.new(dir.X * _G.WallHopVelocity, root.AssemblyLinearVelocity.Y, dir.Z * _G.WallHopVelocity)
            end)
            hum.Jump = true
            pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
        end

        local function flick(part, direction, angleDeg, duration)
            if UIS.MouseBehavior == Enum.MouseBehavior.LockCenter then
                RunService:BindToRenderStep("RuthlessWallFlick", Enum.RenderPriority.Camera.Value + 1, function()
                    local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
                    if not r then return end
                    r.CFrame = CFrame.lookAt(r.Position, r.Position + direction) * CFrame.Angles(0, math.rad(angleDeg), 0)
                end)
                task.wait(duration)
                pcall(function() RunService:UnbindFromRenderStep("RuthlessWallFlick") end)
                pcall(function() part.CFrame = CFrame.lookAt(part.Position, part.Position + direction) end)
            else
                pcall(function() part.CFrame = CFrame.lookAt(part.Position, part.Position + direction) * CFrame.Angles(0, math.rad(angleDeg), 0) end)
                task.wait(duration)
                pcall(function() part.CFrame = CFrame.lookAt(part.Position, part.Position + direction) end)
            end
        end

        jump()
        task.wait(0.12)
        flick(root, dir, 60, 0.08)
        release()
    end)
end

function _G.SetupWallHopKeybind()
    _G.KillConn("wallhopkey")
    if _G.WallHopKeyEnabled then
        _G.Conns.wallhopkey = UIS.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.KeyCode == _G.WallHopKey then _G.DoWallHop() end
        end)
    end
end

function _G.ToggleEasyGlitch(enabled)
    _G.EasyGlitch = enabled
    if not enabled then return end
    local function canGlitch()
        local c = LP.Character
        if not c or not c:FindFirstChild("HumanoidRootPart") then return false end
        local look = c.HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)
        return workspace:Raycast(c.HumanoidRootPart.Position, look.Unit * 0.4) ~= nil
    end
    local function doGlitch()
        local c = LP.Character
        if not c or not c:FindFirstChild("HumanoidRootPart") then return end
        c.HumanoidRootPart.Position = c.HumanoidRootPart.Position + c.HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1).Unit * 1.2
    end
    local function setupToolEquip(char)
        for _, child in pairs(char:GetChildren()) do
            if child:IsA("Tool") then
                child.Equipped:Connect(function() if _G.EasyGlitch and canGlitch() then doGlitch() end end)
            end
        end
    end
    if LP.Character then setupToolEquip(LP.Character) end
    LP.CharacterAdded:Connect(setupToolEquip)
end

local extremeFlingCoroutine = nil
function _G.ToggleExtremeFling(enabled)
    _G.ExtremeFlingEnabled = enabled
    if enabled then
        if extremeFlingCoroutine then coroutine.close(extremeFlingCoroutine) end
        extremeFlingCoroutine = coroutine.create(function()
            local direction = 0.1
            while _G.ExtremeFlingEnabled do
                RunService.Heartbeat:Wait()
                local c = LP.Character
                local root = c and c:FindFirstChild("HumanoidRootPart")
                if root then
                    local vel = root.Velocity
                    root.Velocity = vel * 10000 + Vector3.new(0, 10000, 0)
                    RunService.RenderStepped:Wait()
                    if root then root.Velocity = vel end
                    RunService.Stepped:Wait()
                    if root then root.Velocity = vel + Vector3.new(0, direction, 0); direction = -direction end
                end
            end
        end)
        coroutine.resume(extremeFlingCoroutine)
        _G.Notify("Extreme Fling", "ON", "Success", nil, 2)
    else
        if extremeFlingCoroutine then coroutine.close(extremeFlingCoroutine) end
        local c = LP.Character
        if c then
            local root = c:FindFirstChild("HumanoidRootPart")
            if root then root.Velocity = Vector3.zero; root.RotVelocity = Vector3.zero end
        end
        _G.Notify("Extreme Fling", "OFF", "Info", nil, 2)
    end
end

function _G.ToggleAntiFling(on)
    _G.AntiFlingEnabled = on
    _G.KillConn("af1")
    _G.KillConn("af2")
    if on then
        _G.Conns.af1 = RunService.Heartbeat:Connect(function()
            for _, p in ipairs(Players:GetPlayers()) do
                if p.Character and p.Character.PrimaryPart then
                    local av = p.Character.PrimaryPart.AssemblyAngularVelocity.Magnitude
                    local lv = p.Character.PrimaryPart.AssemblyLinearVelocity.Magnitude
                    if av > 50 or lv > 100 then
                        for _, pt in ipairs(p.Character:GetDescendants()) do
                            if pt:IsA("BasePart") then
                                pt.CanCollide = false
                                pt.AssemblyAngularVelocity = Vector3.zero
                                pt.AssemblyLinearVelocity = Vector3.zero
                                pt.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0)
                            end
                        end
                    end
                end
            end
        end)
        _G.Conns.af2 = RunService.Heartbeat:Connect(function()
            if LP.Character and LP.Character.PrimaryPart then
                local pp = LP.Character.PrimaryPart
                if pp.AssemblyLinearVelocity.Magnitude > 250 or pp.AssemblyAngularVelocity.Magnitude > 250 then
                    pp.AssemblyLinearVelocity = Vector3.zero
                    pp.AssemblyAngularVelocity = Vector3.zero
                    if _G._oldPos then pp.CFrame = _G._oldPos end
                else _G._oldPos = pp.CFrame end
            end
        end)
    end
end

function _G.ToggleAntiTrap(on)
    _G.AntiTrapEnabled = on
    _G.KillConn("antitrap")
    if on then
        _G.Conns.antitrap = RunService.Heartbeat:Connect(function()
            local c = LP.Character
            if c and c:FindFirstChildOfClass("Humanoid") and c:FindFirstChildOfClass("Humanoid").WalkSpeed == 0.01 then
                c:FindFirstChildOfClass("Humanoid").WalkSpeed = _G.WalkSpeed
            end
        end)
    end
end

function _G.SetupAntiFlingKeybind()
    _G.KillConn("antiflingkey")
    if _G.AntiFlingKeyEnabled then
        _G.Conns.antiflingkey = UIS.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.KeyCode == _G.AntiFlingKey then _G.ToggleAntiFling(not _G.AntiFlingEnabled) end
        end)
    end
end

function _G.ToggleGodmode(on)
    _G.GodmodeEnabled = on
    _G.KillConn("godmode")
    if on then
        _G.Conns.godmode = RunService.Heartbeat:Connect(function()
            local c = LP.Character
            local h = c and c:FindFirstChildOfClass("Humanoid")
            if h and h.Health > 0 and h.Health < h.MaxHealth then h.Health = h.MaxHealth end
        end)
        _G.Notify("Godmode", "Enabled", "Success", nil, 2)
    else _G.Notify("Godmode", "Disabled", "Info", nil, 2) end
end

function _G.CreateFakeKnife()
    local c = LP.Character
    local bp = LP:FindFirstChild("Backpack")
    if not c or not bp then return _G.Notify("Fake Knife", "No character/backpack", "Error", nil, 2) end
    if bp:FindFirstChild("Knife") or c:FindFirstChild("Knife") then return _G.Notify("Fake Knife", "Already have knife", "Warning", nil, 2) end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local k = p.Character:FindFirstChild("Knife") or (p:FindFirstChild("Backpack") and p:FindFirstChild("Backpack"):FindFirstChild("Knife"))
            if k then
                local clone = k:Clone()
                clone.Name = "Knife"
                clone.Parent = bp
                return _G.Notify("Fake Knife", "Cloned visual knife", "Success", nil, 2)
            end
        end
    end
    _G.Notify("Fake Knife", "No reference knife", "Error", nil, 2)
end

function _G.SendRoleNames()
    local murderer = _G.FindPlayerByRole("Murderer")
    local sheriff = _G.FindPlayerByRole("Sheriff")
    local msg = string.format("Murderer: %s | Sheriff: %s", murderer and murderer.Name or "Unknown", sheriff and sheriff.Name or "Unknown")
    pcall(function()
        local chatService = game:GetService("TextChatService")
        if chatService.ChatVersion == Enum.ChatVersion.TextChatService then
            local channel = chatService:FindFirstChild("RBXGeneral")
            if channel then channel:SendAsync(msg) end
        else
            local chatEvent = RS:FindFirstChild("DefaultChatSystemChatEvents")
            if chatEvent then
                local say = chatEvent:FindFirstChild("SayMessageRequest")
                if say then say:FireServer(msg, "All") end
            end
        end
    end)
    _G.Notify("Roles", msg, "Info", nil, 10)
end

function _G.LayOnBack()
    local c = LP.Character
    if not c then return end
    local h = c:FindFirstChildOfClass("Humanoid")
    local root = c:FindFirstChild("HumanoidRootPart")
    if not h or not root then return end
    h.PlatformStand = true
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(9e9, 9e9, 9e9); bv.Velocity = Vector3.zero; bv.Parent = root
    local bg = Instance.new("BodyGyro")
    bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9); bg.CFrame = CFrame.new(root.Position) * CFrame.Angles(math.rad(-90), 0, 0); bg.Parent = root
    task.delay(3, function()
        if bv then bv:Destroy() end
        if bg then bg:Destroy() end
        if h and h.Health > 0 then h.PlatformStand = false; h:ChangeState(Enum.HumanoidStateType.Running) end
    end)
    _G.Notify("Emote", "Laying on back", "Info", nil, 2)
end

function _G.PlayEmote(emoteName)
    local remote = _findPlayEmote()
    if not remote then return _G.Notify("Emote", "PlayEmote remote not found", "Error", nil, 3) end
    local c = LP.Character
    local hum = c and c:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return _G.Notify("Emote", "You must be alive to emote", "Warning", nil, 2) end
    local names = { emoteName, emoteName:sub(1,1):upper() .. emoteName:sub(2) }
    local sent = false
    for _, name in ipairs(names) do
        if pcall(function() remote:FireServer(name) end) then sent = true end
    end
    _G.Notify("Emote", sent and ("Playing: " .. emoteName) or "Failed", sent and "Success" or "Error", nil, 2)
end

function _G._doApplyAnimation(idle1, idle2, walk, run, jump, climb, fall, swimIdle, swim)
    local c = LP.Character
    if not c then return end
    local an = c:FindFirstChild("Animate")
    if not an then return _G.Notify("Animation", "Animate script not found", "Error", nil, 2) end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if hum then
        local animator = hum:FindFirstChildOfClass("Animator")
        if animator then
            for _, track in ipairs(animator:GetPlayingAnimationTracks()) do pcall(function() track:Stop(0) end) end
        end
    end
    if idle1 and an:FindFirstChild("idle") then
        local idle = an.idle
        if idle:FindFirstChild("Animation1") then idle.Animation1.AnimationId = idle1 end
        if idle:FindFirstChild("Animation2") then idle.Animation2.AnimationId = idle2 or idle1 end
    end
    if walk and an:FindFirstChild("walk") and an.walk:FindFirstChild("WalkAnim") then an.walk.WalkAnim.AnimationId = walk end
    if run and an:FindFirstChild("run") and an.run:FindFirstChild("RunAnim") then an.run.RunAnim.AnimationId = run end
    if jump and an:FindFirstChild("jump") and an.jump:FindFirstChild("JumpAnim") then an.jump.JumpAnim.AnimationId = jump end
    if climb and an:FindFirstChild("climb") and an.climb:FindFirstChild("ClimbAnim") then an.climb.ClimbAnim.AnimationId = climb end
    if fall and an:FindFirstChild("fall") and an.fall:FindFirstChild("FallAnim") then an.fall.FallAnim.AnimationId = fall end
    if swimIdle and an:FindFirstChild("swimidle") and an.swimidle:FindFirstChild("SwimIdle") then an.swimidle.SwimIdle.AnimationId = swimIdle end
    if swim and an:FindFirstChild("swim") and an.swim:FindFirstChild("Swim") then an.swim.Swim.AnimationId = swim end
    pcall(function()
        local parent = an.Parent
        an.Parent = nil
        task.wait()
        if parent and parent.Parent then an.Parent = parent end
    end)
end

function _G.ApplyAnimation(idle1, idle2, walk, run, jump, climb, fall, swimIdle, swim)
    _G.SelectedAnim = {
        idle1 = idle1 or "", idle2 = idle2 or "", walk = walk or "", run = run or "",
        jump = jump or "", climb = climb or "", fall = fall or "", swimIdle = swimIdle or "", swim = swim or "",
    }
    _G._doApplyAnimation(idle1, idle2, walk, run, jump, climb, fall, swimIdle, swim)
    _G.SaveSettings()
    _G.Notify("Animation", "Applied", "Success", nil, 2)
end

LP.CharacterAdded:Connect(function(char)
    if not _G.PermanentAnimation or not _G.SelectedAnim then return end
    task.wait(0.5)
    local a = _G.SelectedAnim
    _G._doApplyAnimation(a.idle1, a.idle2, a.walk, a.run, a.jump, a.climb, a.fall, a.swimIdle, a.swim)
end)

task.spawn(function()
    while true do
        task.wait(1)
        if _G.PermanentAnimation and _G.SelectedAnim then
            local c = LP.Character
            if c then
                local a = _G.SelectedAnim
                local an = c:FindFirstChild("Animate")
                if an then
                    local idle = an:FindFirstChild("idle")
                    if idle and idle:FindFirstChild("Animation1") and a.idle1 and a.idle1 ~= "" and idle.Animation1.AnimationId ~= a.idle1 then
                        _G._doApplyAnimation(a.idle1, a.idle2, a.walk, a.run, a.jump, a.climb, a.fall, a.swimIdle, a.swim)
                    end
                end
            end
        end
    end
end)

local function findTool(toolNames)
    local char = LP.Character
    if not char then return nil end
    for _, name in ipairs(toolNames) do
        local tool = char:FindFirstChild(name) or (LP.Backpack and LP.Backpack:FindFirstChild(name))
        if tool then return tool end
    end
    return nil
end

local function equipAndRun(toolNames, callback)
    local char = LP.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local tool, wasEquipped = nil, false
    for _, name in ipairs(toolNames) do
        local t = char:FindFirstChild(name) or (LP.Backpack and LP.Backpack:FindFirstChild(name))
        if t then
            if t.Parent ~= char then hum:EquipTool(t); task.wait(0.1); wasEquipped = true end
            tool = t
            break
        end
    end
    callback(tool)
    if tool and wasEquipped and tool.Parent == char then tool.Parent = LP.Backpack end
end
local _clamp = function(v, mn, mx) return math.max(mn, math.min(mx, v)) end
local _num = function(v, def, mn, mx)
    if type(v) ~= "number" or v ~= v then return def end
    return _clamp(v, mn, mx)
end

local _trackers = setmetatable({}, { __mode = "k" })
local TRACKER = { EMA_ALPHA_INIT = 0.55, EMA_ALPHA = 0.25, MAX_DT = 0.25, TELEPORT_DIST = 150, MAX_ACCEL = 500, ACCEL_DAMPING = 0.15, STARTUP_SAMPLES = 5, MAX_VEL = 60, REST_IDLE_SPEED = 2, REST_SAMPLES_MAX = 40 }
local AIMBOT = { TAU_SCALE = 0.012, MAX_DT_CLAMP = 0.1, STICKY_TAU_MULT = 0.6, ROLE_CACHE_TIME = 0.1, HEAD_OFFSET_MIN = 0.5, HEAD_OFFSET_MAX = 3.0 }

local function updateTracker(rootPart, now)
    local t = _trackers[rootPart]
    if not t then
        _trackers[rootPart] = { lastPos = rootPart.Position, lastVel = rootPart.AssemblyLinearVelocity, smoothVel = rootPart.AssemblyLinearVelocity,
            smoothAccel = Vector3.zero, restOffset = nil, offsetSamples = 0, lastAimPart = nil, lastTime = now, samples = 0 }
        return _trackers[rootPart]
    end
    local dt = now - t.lastTime
    if dt <= 0 or dt > TRACKER.MAX_DT then
        t.lastPos, t.lastVel = rootPart.Position, rootPart.AssemblyLinearVelocity
        t.smoothVel, t.smoothAccel = rootPart.AssemblyLinearVelocity, Vector3.zero
        t.lastTime, t.samples = now, 0
        return t
    end
    local pos, rawVel = rootPart.Position, rootPart.AssemblyLinearVelocity
    if (pos - t.lastPos).Magnitude > TRACKER.TELEPORT_DIST then
        t.smoothVel, t.smoothAccel = rawVel, Vector3.zero
        t.lastPos, t.lastVel, t.lastTime, t.samples = pos, rawVel, now, 0
        return t
    end
    local instVel = (pos - t.lastPos) / dt
    local blended = rawVel * 0.85 + instVel * 0.15
    local alpha = (t.samples < TRACKER.STARTUP_SAMPLES) and TRACKER.EMA_ALPHA_INIT or TRACKER.EMA_ALPHA
    t.smoothVel = t.smoothVel:Lerp(blended, alpha)
    if t.smoothVel.Magnitude > TRACKER.MAX_VEL then t.smoothVel = t.smoothVel.Unit * TRACKER.MAX_VEL end
    local accel = (blended - t.lastVel) / dt
    if accel.Magnitude > TRACKER.MAX_ACCEL then accel = accel.Unit * TRACKER.MAX_ACCEL end
    t.smoothAccel = t.smoothAccel:Lerp(accel, alpha * TRACKER.ACCEL_DAMPING)
    t.lastPos, t.lastVel, t.lastTime, t.samples = pos, blended, now, t.samples + 1
    return t
end

function _G.ComputeAimbotPrediction(targetPart, originPos, useAutoStrength)
    if not targetPart or not targetPart.Parent then return nil end
    local char = targetPart.Parent
    if not char:IsA("Model") then return nil end
    local rootPart = char:FindFirstChild("HumanoidRootPart")
    if not rootPart then return nil end
    local now = tick()
    local tracker = updateTracker(rootPart, now)
    local aimBase
    if targetPart == rootPart then aimBase = rootPart.Position
    else
        local rawOffset = targetPart.Position - rootPart.Position
        if tracker.lastAimPart ~= targetPart then
            tracker.restOffset = nil; tracker.offsetSamples = 0; tracker.lastAimPart = targetPart
        end
        if not tracker.restOffset then
            local clampedY = _clamp(rawOffset.Y, AIMBOT.HEAD_OFFSET_MIN, AIMBOT.HEAD_OFFSET_MAX)
            tracker.restOffset = Vector3.new(rawOffset.X, clampedY, rawOffset.Z)
            tracker.offsetSamples = 1
        else
            local speed = tracker.smoothVel.Magnitude
            if speed < TRACKER.REST_IDLE_SPEED then
                tracker.offsetSamples = math.min(tracker.offsetSamples + 1, TRACKER.REST_SAMPLES_MAX)
                tracker.restOffset = tracker.restOffset:Lerp(rawOffset, 1 / tracker.offsetSamples)
            elseif tracker.offsetSamples < 5 then
                tracker.restOffset = tracker.restOffset:Lerp(rawOffset, 0.15)
                tracker.offsetSamples = tracker.offsetSamples + 1
            end
        end
        aimBase = rootPart.Position + tracker.restOffset
    end
    local distance = (aimBase - originPos).Magnitude
    local ping = 0
    pcall(function() ping = LP:GetNetworkPing() end)
    ping = _num(ping, 0, 0, 1) * _num(_G.SilentAimPingMult, 1, 0.1, 5)
    local strength = (useAutoStrength and _G.AutoPredictionAim) and _clamp(ping * 1000 * 0.4, 0, 40)
        or _num(_G.AimbotPredictionStrength, 8, 1, 40)
    local predDir = tracker.smoothVel.Magnitude > 0.1 and tracker.smoothVel.Unit or Vector3.zero
    if tracker.smoothAccel.Magnitude > 0.5 then
        predDir = (predDir + tracker.smoothAccel.Unit * 0.15).Unit
    end
    return aimBase + predDir * (strength * 0.2), distance
end

local function isValidTarget(player)
    if not player or player == LP then return false end
    local char = player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    return hum and hum.Health > 0
end

local function getTargetPart(player, partName)
    local char = player.Character
    if not char then return nil end
    return char:FindFirstChild(partName) or char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
end

local _murdererCache, _murdererCacheTime = nil, 0
local function getMurdererCached(now)
    if now - _murdererCacheTime > AIMBOT.ROLE_CACHE_TIME then
        _murdererCache = _G.FindPlayerByRole("Murderer")
        _murdererCacheTime = now
    end
    if _murdererCache and not isValidTarget(_murdererCache) then _murdererCache = nil; _murdererCacheTime = 0 end
    return _murdererCache
end

local _lockedTarget, _lockedPart = nil, nil
local function selectTarget(camera, now)
    local camPos = camera.CFrame.Position
    local center = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
    local partName = _G.SilentAimPart or "Head"
    local maxDistance = _num(_G.AimbotMaxDistance, 400, 50, 1000)
    local fov = _num(_G.AimbotFOV, 250, 10, 800)
    local ignoreFOV = _G.AimbotScreenCenter
    local function partPasses(part)
        if (part.Position - camPos).Magnitude > maxDistance then return false end
        local screen, onScreen = camera:WorldToViewportPoint(part.Position)
        if not onScreen or screen.Z <= 0 then return false end
        if not ignoreFOV and (Vector2.new(screen.X, screen.Y) - center).Magnitude > fov then return false end
        return true
    end
    if _G.AimbotSticky and _lockedTarget and _lockedPart then
        local stillValid = isValidTarget(_lockedTarget) and not _G.IsWhitelisted(_lockedTarget)
            and _lockedPart.Parent and _lockedPart:IsDescendantOf(_lockedTarget.Character) and partPasses(_lockedPart)
        if stillValid then return _lockedTarget, _lockedPart end
        _lockedTarget, _lockedPart = nil, nil
    end
    local murderer = getMurdererCached(now)
    if murderer and isValidTarget(murderer) and not _G.IsWhitelisted(murderer) then
        local part = getTargetPart(murderer, partName)
        if part and partPasses(part) then _lockedTarget, _lockedPart = murderer, part; return murderer, part end
    end
    for _, player in ipairs(Players:GetPlayers()) do
        if isValidTarget(player) and not _G.IsWhitelisted(player) then
            local char = player.Character
            local bp = player:FindFirstChild("Backpack")
            if char:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife")) then
                local part = getTargetPart(player, partName)
                if part and partPasses(part) then _lockedTarget, _lockedPart = player, part; return player, part end
            end
        end
    end
    _lockedTarget, _lockedPart = nil, nil
    return nil, nil
end

local function isVisible(camera, part, targetChar)
    if not _G.AimbotVisibleCheck then return true end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = { LP.Character, targetChar }
    params.IgnoreWater = true
    return workspace:Raycast(camera.CFrame.Position, part.Position - camera.CFrame.Position, params) == nil
end

local function computeAlpha(smoothness, dt, sticky)
    smoothness = _num(smoothness, 1, 1, 20)
    if smoothness <= 1.001 then return 1 end
    local tau = (smoothness - 1) * AIMBOT.TAU_SCALE
    if sticky then tau = tau * AIMBOT.STICKY_TAU_MULT end
    if tau <= 0.0001 then return 1 end
    dt = _clamp(dt, 0.001, AIMBOT.MAX_DT_CLAMP)
    return _clamp(1 - math.exp(-dt / tau), 0.001, 1)
end

local _aimConn = nil
function _G.ToggleAimbot(enabled)
    _G.AimbotEnabled = enabled
    if _aimConn then _aimConn:Disconnect(); _aimConn = nil end
    _lockedTarget, _lockedPart = nil, nil
    if not enabled then return end
    _aimConn = RunService.RenderStepped:Connect(function(dt)
        if not _G.AimbotEnabled or not LP.Character then return end
        local camera = workspace.CurrentCamera
        if not camera then return end
        local target, part = selectTarget(camera, tick())
        if not target or not part then return end
        if not isVisible(camera, part, target.Character) then return end
        local predicted = _G.ComputeAimbotPrediction(part, camera.CFrame.Position, true)
        if not predicted then return end
        local currentCF = camera.CFrame
        local desiredCF = CFrame.lookAt(currentCF.Position, predicted)
        local alpha = computeAlpha(_G.AimbotSmoothness, dt, _G.AimbotSticky)
        if alpha >= 1 then camera.CFrame = desiredCF
        else camera.CFrame = currentCF:Lerp(desiredCF, alpha) end
    end)
end

_G.SATracker = setmetatable({}, { __mode = "k" })
_G.SASelf = { pos = nil, lastPos = nil, smoothVel = Vector3.zero, smoothAccel = Vector3.zero, lastTime = 0, samples = 0, pingHistory = {} }

local SA_CFG = {
    GRAVITY = 196.2, MAX_DT = 0.15, TELEPORT_THRESHOLD = 100,
    SMOOTH_ALPHA = 0.35, FAST_ALPHA = 0.70,
    PING_SAMPLES = 12, PING_SAFETY_MULT = 1.20, PING_BUFFER = 0.008, FIXED_PROCESSING = 0.005,
    STRAFE_THRESHOLD = 8.0, MULTI_FIRE_TORSO = true, MAX_LEAD_STUDS = 80,
}

local function _getSelfPing()
    local ping = 0.05
    pcall(function()
        local p = LP:GetNetworkPing()
        if type(p) == "number" and p > 0 then ping = p end
    end)
    table.insert(_G.SASelf.pingHistory, ping)
    if #_G.SASelf.pingHistory > SA_CFG.PING_SAMPLES then table.remove(_G.SASelf.pingHistory, 1) end
    local maxPing = ping
    for _, p in ipairs(_G.SASelf.pingHistory) do if p > maxPing then maxPing = p end end
    return math.max(ping, maxPing * 0.95, 0.003)
end

local function _updateSASelf(now)
    local s = _G.SASelf
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    if not s.pos then
        s.pos, s.lastPos = root.Position, root.Position
        s.smoothVel, s.smoothAccel = root.AssemblyLinearVelocity, Vector3.zero
        s.lastTime = now; return
    end
    local dt = now - s.lastTime
    if dt <= 0 or dt > SA_CFG.MAX_DT or (root.Position - s.lastPos).Magnitude > SA_CFG.TELEPORT_THRESHOLD then
        s.pos, s.lastPos = root.Position, root.Position
        s.smoothVel, s.smoothAccel = root.AssemblyLinearVelocity, Vector3.zero
        s.lastTime, s.samples = now, 0
        return
    end
    local pos = root.Position
    local blended = root.AssemblyLinearVelocity * 0.6 + ((pos - s.lastPos) / dt) * 0.4
    local alpha = s.samples < 3 and SA_CFG.FAST_ALPHA or SA_CFG.SMOOTH_ALPHA
    s.smoothVel = s.smoothVel:Lerp(blended, alpha)
    s.smoothAccel = s.smoothAccel:Lerp((blended - s.smoothVel) / math.max(dt, 0.001), alpha * 0.5)
    s.pos, s.lastPos, s.lastTime, s.samples = pos, pos, now, s.samples + 1
end

local function _updateSATracker(player, now)
    local char = player.Character
    if not char then return nil end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local t = _G.SATracker[player]
    if not t then
        t = {
            pos = root.Position, lastPos = root.Position,
            smoothVel = root.AssemblyLinearVelocity, smoothAccel = Vector3.zero,
            vertVel = root.AssemblyLinearVelocity.Y,
            horizVel = Vector3.new(root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z),
            airborne = false, strafing = false, lastTime = now, samples = 0, history = {},
        }
        _G.SATracker[player] = t
        return t
    end
    local dt = now - t.lastTime
    if dt <= 0 or dt > SA_CFG.MAX_DT or (root.Position - t.lastPos).Magnitude > SA_CFG.TELEPORT_THRESHOLD then
        t.pos, t.lastPos = root.Position, root.Position
        t.smoothVel, t.smoothAccel = root.AssemblyLinearVelocity, Vector3.zero
        t.lastTime, t.samples, t.history = now, 0, {}
        return t
    end
    local pos, rawVel = root.Position, root.AssemblyLinearVelocity
    local blended = rawVel * 0.55 + ((pos - t.lastPos) / dt) * 0.45
    local alpha = t.samples < 3 and SA_CFG.FAST_ALPHA or SA_CFG.SMOOTH_ALPHA
    local oldVel = t.smoothVel
    t.smoothVel = t.smoothVel:Lerp(blended, alpha)
    t.smoothAccel = t.smoothAccel:Lerp((t.smoothVel - oldVel) / math.max(dt, 0.001), alpha * 0.6)
    t.vertVel, t.horizVel = t.smoothVel.Y, Vector3.new(t.smoothVel.X, 0, t.smoothVel.Z)
    local hum = char:FindFirstChildOfClass("Humanoid")
    local state = hum and hum:GetState()
    t.airborne = state == Enum.HumanoidStateType.Jumping or state == Enum.HumanoidStateType.Freefall
        or state == Enum.HumanoidStateType.FallingDown or math.abs(t.vertVel) > 8
    t.strafing = t.horizVel.Magnitude > 3 and t.smoothAccel.Magnitude > SA_CFG.STRAFE_THRESHOLD
    table.insert(t.history, { pos = pos, time = now, vel = blended })
    if #t.history > 24 then table.remove(t.history, 1) end
    t.pos, t.lastPos, t.lastTime, t.samples = pos, pos, now, t.samples + 1
    return t
end

local function _predictSATarget(tracker, offset, t)
    if not tracker then return nil end
    local pred = tracker.pos + offset + tracker.smoothVel * t
    if tracker.airborne then pred = pred + Vector3.new(0, -0.5 * SA_CFG.GRAVITY * t * t, 0) end
    if tracker.strafing then pred = pred + 0.5 * tracker.smoothAccel * t * t end
    return pred
end

_G.SA_ShootOffset      = _G.SA_ShootOffset      or 2.8
_G.SA_OffsetToPingMult = _G.SA_OffsetToPingMult or 1
_G.SA_InstakillShoot   = _G.SA_InstakillShoot   or false

local function _SA_FindMurderer()
    local aliases = { Murderer=true, Infection=true, Infect=true, Infected=true, Zombie=true, Killer=true }
    for name, data in pairs(_G.Roles) do
        local rn = (type(data) == "table" and data.Role) or data
        if aliases[rn] then
            local p = Players:FindFirstChild(name)
            if p and p ~= LP then return p end
        end
    end
    for name, rn in pairs(_G.RoleCache) do
        if aliases[rn] then
            local p = Players:FindFirstChild(name)
            if p and p ~= LP then return p end
        end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then
            local bp = p:FindFirstChild("Backpack")
            if bp and bp:FindFirstChild("Knife") then return p end
        end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character and p.Character:FindFirstChild("Knife") then return p end
    end
    return nil
end

local function _SA_FindSheriffNotMe()
    local aliases = { Sheriff=true, Hero=true }
    for name, data in pairs(_G.Roles) do
        local rn = (type(data) == "table" and data.Role) or data
        if aliases[rn] then
            local p = Players:FindFirstChild(name)
            if p and p ~= LP then return p end
        end
    end
    for name, rn in pairs(_G.RoleCache) do
        if aliases[rn] then
            local p = Players:FindFirstChild(name)
            if p and p ~= LP then return p end
        end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then
            local bp = p:FindFirstChild("Backpack")
            if bp and bp:FindFirstChild("Gun") then return p end
        end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character and p.Character:FindFirstChild("Gun") then return p end
    end
    return nil
end

local function _SA_GetPredictedPosition(player, shootOffset)
    local char = player.Character
    if not char then return Vector3.zero end
    local hrp = char:FindFirstChild("UpperTorso") or char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChild("Humanoid")
    if not hrp or not hum then return Vector3.zero end

    local velocity            = hrp.AssemblyLinearVelocity
    local playerMoveDirection = hum.MoveDirection

    local lead = (velocity * Vector3.new(0.75, 0.5, 0.75)) * (shootOffset / 15)
               + playerMoveDirection * shootOffset

    local ping = 0
    pcall(function() ping = LP:GetNetworkPing() end)
    local pingScalar = (ping * 1000) * ((_G.SA_OffsetToPingMult - 1) * 0.01)
    lead = lead * (1 + pingScalar)

    return hrp.Position + lead
end
function _G.SilentAimShoot()
    local role     = _G.GetMyRole()
    local char     = LP.Character
    local bp       = LP:FindFirstChild("Backpack")
    local isSheriffRole = (role == "Sheriff" or role == "Hero")
    local hasGun        = (bp and bp:FindFirstChild("Gun"))
                       or (char and char:FindFirstChild("Gun"))

    if not char then
        _G.Notify("Shoot murderer", "No character.", "Error", nil, 2)
        return
    end
    if not isSheriffRole and not hasGun then
        _G.Notify("Shoot murderer", "You're not sheriff/hero.", "Error", nil, 2)
        return
    end

    local target = _SA_FindMurderer() or _SA_FindSheriffNotMe()
    if not target then
        _G.Notify("Shoot murderer", "No murderer (or sheriff) to shoot.", "Error", nil, 2)
        return
    end
    local targetHRP = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
    if not targetHRP then
        _G.Notify("Shoot murderer", "Could not find the murderer's HumanoidRootPart.", "Error", nil, 2)
        return
    end

    if not char:FindFirstChild("Gun") then
        local hum   = char:FindFirstChildOfClass("Humanoid")
        local bpGun = bp and bp:FindFirstChild("Gun")
        if bpGun and hum then
            hum:EquipTool(bpGun)
            task.wait(0.1)
        else
            _G.Notify("Shoot murderer", "You don't have the gun..?", "Error", nil, 2)
            return
        end
    end

    local args
    if _G.SA_InstakillShoot then
        args = {
            CFrame.new(targetHRP.Position + Vector3.new(0, 1, 0)),
            CFrame.new(targetHRP.Position),
        }
    else
        local predicted = _SA_GetPredictedPosition(target, _G.SA_ShootOffset)
        local rightHand = char:FindFirstChild("RightHand") or char:FindFirstChild("Right Arm")
        local originPos = (rightHand and rightHand.Position)
                       or (char:FindFirstChild("HumanoidRootPart") and char.HumanoidRootPart.Position)
                       or Vector3.zero
        args = {
            CFrame.new(originPos),
            CFrame.new(predicted),
        }
    end

    local gun = char:WaitForChild("Gun", 2)
    if not gun then
        _G.Notify("Shoot murderer", "Gun tool missing", "Error", nil, 2)
        return
    end
    local shootRemote = gun:WaitForChild("Shoot", 2)
    if not shootRemote then
        _G.Notify("Shoot murderer", "Gun.Shoot remote missing", "Error", nil, 2)
        return
    end

    shootRemote:FireServer(unpack(args))
    _G.Notify("Shoot murderer", "Shot fired at " .. target.Name, "Success", nil, 1.5)
end
function _G.ThrowKnife()
    local c = LP.Character
    if not c then return end

    local bp = LP:FindFirstChild("Backpack")
    local knife = c:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife"))
    if not knife then
        _G.Notify("Throw Knife", "You don't have the knife.", "Error", nil, 2)
        return
    end
    local hrp = c:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local nearest, nearestD = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local thrp = p.Character:FindFirstChild("HumanoidRootPart")
            if thrp then
                local d = (hrp.Position - thrp.Position).Magnitude
                if d < nearestD then nearest = p; nearestD = d end
            end
        end
    end
    if not nearest or not nearest.Character then
        _G.Notify("Throw Knife", "No one nearby to throw at.", "Error", nil, 2)
        return
    end
    local rightHand = c:FindFirstChild("RightHand") or hrp
    if not rightHand then return end
    if _G.AimbotVisibleCheck then
        local rp = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Exclude
        rp.FilterDescendantsInstances = { c }
        rp.RespectCanCollide = true
        local points = {}
        for _, name in ipairs({ "HumanoidRootPart", "Head", "UpperTorso", "Torso", "LeftFoot", "RightFoot" }) do
            local part = nearest.Character:FindFirstChild(name)
            if part then table.insert(points, part.Position) end
        end
        if #points == 0 and nearest.Character.PrimaryPart then
            table.insert(points, nearest.Character.PrimaryPart.Position)
        end
        local blocked = true
        for _, pos in ipairs(points) do
            local hit = workspace:Raycast(rightHand.Position, pos - rightHand.Position, rp)
            if not hit or hit.Instance:IsDescendantOf(nearest.Character) or hit.Instance.Transparency > 0.5 or hit.Instance.CanCollide == false then
                blocked = false
                break
            end
        end
        if blocked then
            _G.Notify("Throw Knife", nearest.Name .. " is behind a wall.", "Error", nil, 2)
            return
        end
    end
    local knife = c:FindFirstChild("Knife")
    if not knife then
        local bp = LP:FindFirstChild("Backpack")
        local bk = bp and bp:FindFirstChild("Knife")
        if bk then
            local hum = c:FindFirstChildOfClass("Humanoid")
            if hum then
                hum:EquipTool(bk)
                task.wait(0.1)
                knife = c:FindFirstChild("Knife")
            end
        end
    end
    if not knife then return end
    local targetChar = nearest.Character
    local targetTorso = targetChar:FindFirstChild("UpperTorso") or targetChar:FindFirstChild("HumanoidRootPart")
    if not targetTorso then return end
    local targetPos = targetTorso.Position
    local targetVel = targetTorso.AssemblyLinearVelocity or Vector3.zero
    local myTorso = c:FindFirstChild("UpperTorso") or hrp
    local predicted = targetPos
    if myTorso then
        local dist = (targetPos - myTorso.Position).Magnitude
        if dist >= 1 then predicted = targetPos + targetVel * math.min(dist / 600 * 0.95, 0.5) end
    end
    local throwRem = knife:FindFirstChild("Throw") or (knife:FindFirstChild("Events") and knife:FindFirstChild("Events"):FindFirstChild("KnifeThrown"))
    if not throwRem or not throwRem:IsA("RemoteEvent") then
        _G.Notify("Throw Knife", "Throw remote not found", "Error", nil, 2)
        return
    end
    throwRem:FireServer(CFrame.new(rightHand.Position), CFrame.new(predicted))
    pcall(function()
        local hum = c:FindFirstChildOfClass("Humanoid")
        local animator = hum and hum:FindFirstChildOfClass("Animator")
        local anim = knife:FindFirstChild("ThrowKnife", true)
        if animator and anim then animator:LoadAnimation(anim):Play(0.1, 6, 1) end
    end)
end

function _G.ToggleKnifeAura(on)
    _G.KnifeAuraEnabled = on
    _G.KillConn("knifeaura")
    if on then
        _G.Conns.knifeaura = RunService.Heartbeat:Connect(function()
            local c = LP.Character
            if not c then return end
            local knife = c:FindFirstChild("Knife") or (LP.Backpack and LP.Backpack:FindFirstChild("Knife"))
            if not knife then return end
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and p.Character and not _G.IsWhitelisted(p) then
                    local root = p.Character:FindFirstChild("HumanoidRootPart")
                    if root and (root.Position - c.HumanoidRootPart.Position).Magnitude < _G.KnifeAuraRange then
                        if knife.Parent ~= c then c.Humanoid:EquipTool(knife) end
                        local stab = knife:FindFirstChild("Stab")
                        if stab then stab:FireServer("Down") end
                        firetouchinterest(root, knife.Handle, 1)
                        firetouchinterest(root, knife.Handle, 0)
                    end
                end
            end
        end)
    end
end

function _G.ToggleHitbox(on)
    _G.HitboxExpanderEnabled = on
    _G.KillConn("hitbox")
    _G._hitboxOrig = _G._hitboxOrig or {}
    if on then
        _G.Conns.hitbox = RunService.Heartbeat:Connect(function()
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and not _G.IsWhitelisted(p) and p.Character then
                    local h = p.Character:FindFirstChildOfClass("Humanoid")
                    if h and h.Health > 0 then
                        for _, pn in ipairs({ "Head", "Torso", "UpperTorso", "LowerTorso", "HumanoidRootPart" }) do
                            local pt = p.Character:FindFirstChild(pn)
                            if pt and pt:IsA("BasePart") then
                                if not _G._hitboxOrig[pt] then
                                    _G._hitboxOrig[pt] = { size = pt.Size, transparency = pt.Transparency, canCollide = pt.CanCollide }
                                end
                                pt.Size = Vector3.new(_G.HitboxExpanderSize, _G.HitboxExpanderSize, _G.HitboxExpanderSize)
                                pt.Transparency = _G.HitboxExpanderTransparency
                                pt.CanCollide = false
                            end
                        end
                    end
                end
            end
        end)
    else
        for part, d in pairs(_G._hitboxOrig or {}) do
            if part and part.Parent then
                pcall(function() part.Size = d.size; part.Transparency = d.transparency; part.CanCollide = d.canCollide end)
            end
        end
        _G._hitboxOrig = {}
    end
end

local function _tbFindTarget(fovPx)
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local cam = workspace.CurrentCamera
    if not cam then return nil end
    local center = cam.ViewportSize / 2
    local best, bestD = nil, math.huge
    local murderer = _G.FindPlayerByRole("Murderer")
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and not _G.IsWhitelisted(p) and p.Character then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and hrp then
                local bp = p:FindFirstChild("Backpack")
                local isMurd = (p == murderer) or p.Character:FindFirstChild("Knife") or (bp and bp:FindFirstChild("Knife"))
                if isMurd then
                    local sp, onScreen = cam:WorldToViewportPoint(hrp.Position)
                    if onScreen and sp.Z > 0 then
                        local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                        if d <= fovPx and d < bestD then best = p; bestD = d end
                    end
                end
            end
        end
    end
    return best
end

function _G.ToggleTriggerbot(on)
    _G.TriggerbotEnabled = on
    if _G.TriggerbotConn then _G.TriggerbotConn:Disconnect(); _G.TriggerbotConn = nil end
    if not on then return end
    _G.TriggerbotConn = RunService.Heartbeat:Connect(function()
        if not _G.TriggerbotEnabled then return end
        if tick() - _G.TriggerbotLastFire < _G.TriggerbotDelay then return end
        local char = LP.Character
        if not char then return end
        local gun = char:FindFirstChild("Gun")
        if not gun then return end
        local shoot = gun:FindFirstChild("Shoot") or gun:FindFirstChild("Fire")
        if not shoot then return end
        local target = _tbFindTarget(_G.TriggerbotFOV)
        if not target then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local targetPart = target.Character:FindFirstChild("Head") or target.Character:FindFirstChild("HumanoidRootPart")
        if not root or not targetPart then return end
        if _G.TriggerbotVisibleCheck then
            local rp = RaycastParams.new()
            rp.FilterType = Enum.RaycastFilterType.Exclude
            rp.FilterDescendantsInstances = { char, target.Character }
            rp.RespectCanCollide = true
            rp.IgnoreWater = true
            if workspace:Raycast(root.Position, targetPart.Position - root.Position, rp) then return end
        end
        _G.TriggerbotLastFire = tick()
        local attach = root:FindFirstChild("GunRaycastAttachment")
        local origin = attach and attach.WorldCFrame or CFrame.new(root.Position)
        pcall(function() shoot:FireServer(origin, CFrame.new(targetPart.Position)) end)
    end)
end

function _G.InstallKnifeHitbox()
    for _, c in ipairs(_G.KnifeHitboxConns) do pcall(function() c:Disconnect() end) end
    _G.KnifeHitboxConns = {}
    if _G.KnifeHitboxMult <= 1.001 then return end

    local function processKnife(knife)
        if not knife:IsA("Tool") then return end
        local handle = knife:FindFirstChild("Handle")
        local events = knife:FindFirstChild("Events")
        local handleTouched = events and events:FindFirstChild("HandleTouched")
        if not handleTouched then return end
        local function isEquipped()
            local parent = knife.Parent
            if not parent then return false end
            local hum = parent:FindFirstChildOfClass("Humanoid")
            return hum ~= nil and hum.Health > 0
        end
        local function stabAllInRange()
            if not _G.KnifeHitboxMult or _G.KnifeHitboxMult <= 1.001 then return end
            if not handle or not handle.Parent then return end
            if not isEquipped() then return end
            local radius = 1.5 * _G.KnifeHitboxMult
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and p.Character and not _G.IsWhitelisted(p) then
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if hrp and hum and hum.Health > 0 and (hrp.Position - handle.Position).Magnitude <= radius then
                        pcall(function() handleTouched:FireServer(hrp) end)
                    end
                end
            end
        end
        table.insert(_G.KnifeHitboxConns, knife.Activated:Connect(stabAllInRange))
        table.insert(_G.KnifeHitboxConns, UIS.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                if isEquipped() then stabAllInRange() end
            end
        end))
        if _G.KnifeAutoStab then
            table.insert(_G.KnifeHitboxConns, RunService.Heartbeat:Connect(function()
                if not _G.KnifeAutoStab then return end
                if isEquipped() then stabAllInRange() end
            end))
        end
    end

    local function checkChar(char)
        for _, t in ipairs(char:GetChildren()) do
            if t:IsA("Tool") and t.Name == "Knife" then processKnife(t) end
        end
        table.insert(_G.KnifeHitboxConns, char.ChildAdded:Connect(function(c)
            if c:IsA("Tool") and c.Name == "Knife" then task.wait(0.1); processKnife(c) end
        end))
    end
    if LP.Character then checkChar(LP.Character) end
    table.insert(_G.KnifeHitboxConns, LP.CharacterAdded:Connect(checkChar))

    table.insert(_G.KnifeHitboxConns, CollectionService:GetInstanceAddedSignal("ThrowingKnife"):Connect(function(throwingKnife)
        if not _G.KnifeHitboxMult or _G.KnifeHitboxMult <= 1.001 then return end
        task.spawn(function()
            local handleLink = throwingKnife:WaitForChild("HandleLink", 3)
            handleLink = handleLink and handleLink.Value
            handleLink = handleLink and handleLink.Parent
            local char = LP.Character
            if not (handleLink and char and handleLink:IsDescendantOf(char)) then return end

            local events = handleLink:FindFirstChild("Events")
            local knifeStabbed = events and events:FindFirstChild("KnifeStabbed")
            local handleTouched = events and events:FindFirstChild("HandleTouched")
            if not handleTouched then return end

            local stabbed = {}
            while throwingKnife.Parent and _G.KnifeHitboxMult and _G.KnifeHitboxMult > 1.001 do
                local position = nil
                if throwingKnife:IsA("BasePart") then
                    position = throwingKnife.Position
                elseif throwingKnife:IsA("Model") then
                    local ok, pivot = pcall(function() return throwingKnife:GetPivot().Position end)
                    if ok then position = pivot end
                end
                if position then
                    local radius = 1.5 * _G.KnifeHitboxMult
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p ~= LP and not _G.IsWhitelisted(p) and not stabbed[p] and p.Character then
                            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                            local hum = p.Character:FindFirstChildOfClass("Humanoid")
                            if hrp and hum and hum.Health > 0 and (hrp.Position - position).Magnitude <= radius then
                                stabbed[p] = true
                                pcall(function() handleTouched:FireServer(hrp) end)
                                if knifeStabbed then
                                    pcall(function() knifeStabbed:FireServer() end)
                                end
                            end
                        end
                    end
                end
                task.wait(0.03)
            end
        end)
    end))
end

function _G.ToggleKnifeHitboxSphere(on)
    _G.ShowKnifeHitbox = on
    if _G.KnifeHitboxSphere then _G.KnifeHitboxSphere:Destroy(); _G.KnifeHitboxSphere = nil end
    if _G.KnifeHitboxSphereConn then _G.KnifeHitboxSphereConn:Disconnect(); _G.KnifeHitboxSphereConn = nil end
    if not on then return end

    local sphere = Instance.new("Part")
    sphere.Name = "KnifeHitboxSphere"
    sphere.Shape = Enum.PartType.Ball
    sphere.Anchored, sphere.CanCollide, sphere.CanTouch, sphere.CanQuery, sphere.CastShadow = true, false, false, false, false
    sphere.Material = Enum.Material.Neon
    sphere.Color = Color3.fromRGB(255, 90, 90)
    sphere.Transparency = 0.85
    sphere.Size = Vector3.one * 3 * (_G.KnifeHitboxMult or 1)
    sphere.Parent = workspace.CurrentCamera
    _G.KnifeHitboxSphere = sphere

    _G.KnifeHitboxSphereConn = RunService.RenderStepped:Connect(function()
        if not _G.ShowKnifeHitbox or not sphere.Parent then return end
        local char = LP.Character
        if not char then return end
        local position = nil

        for _, v in ipairs(CollectionService:GetTagged("ThrowingKnife")) do
            local handleLink = v:FindFirstChild("HandleLink")
            local value = handleLink and handleLink.Value
            local parent = value and value.Parent
            if parent and parent:IsDescendantOf(char) then
                position = v:IsA("BasePart") and v.Position or v:IsA("Model") and v:GetPivot().Position
                if position then
                    sphere.Transparency = 0.85
                    break
                end
            end
        end

        if not position then
            local knife = char:FindFirstChild("Knife") or (LP.Backpack and LP.Backpack:FindFirstChild("Knife"))
            local handle = knife and knife:FindFirstChild("Handle")
            if handle then
                position = handle.Position
                sphere.Transparency = 0.85
            end
        end

        if not position then
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                position = hrp.Position
                sphere.Transparency = 0.92
            end
        end

        if position then
            sphere.Size = Vector3.one * 3 * (_G.KnifeHitboxMult or 1)
            sphere.CFrame = CFrame.new(position)
        end
    end)
end

function _G.StabTarget(targetName)
    if not targetName or targetName == "" then return _G.Notify("Stab", "No target selected", "Error", nil, 2) end
    if _G.GetMyRole() ~= "Murderer" then return _G.Notify("Stab", "Must be murderer", "Error", nil, 2) end
    local target = Players:FindFirstChild(targetName)
    if not target or not target.Character then return _G.Notify("Stab", "Target not found", "Error", nil, 2) end
    local c = LP.Character
    if not c then return end
    local knife = c:FindFirstChild("Knife") or (LP.Backpack and LP.Backpack:FindFirstChild("Knife"))
    if not knife then return _G.Notify("Stab", "No knife", "Error", nil, 2) end
    local h = c:FindFirstChildOfClass("Humanoid")
    if knife.Parent == LP.Backpack then h:EquipTool(knife); task.wait(0.1); knife = c:FindFirstChild("Knife") end
    if not knife then return end
    local events = knife:FindFirstChild("Events")
    if not events then return end
    local handleTouched = events:FindFirstChild("HandleTouched")
    if not handleTouched then return end
    local hrp = target.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    pcall(function() handleTouched:FireServer(hrp) end)
    _G.Notify("Stab", "Stabbed " .. targetName, "Success", nil, 2)
end

function _G.FlingAll()
    if _G.FlingAllRunning then
        _G.FlingAllRunning = false
        _G.Notify("Fling All", "Stopped", "Info", nil, 2)
        return
    end
    _G.FlingAllRunning = true
    task.spawn(function()
        _G.Notify("Fling All", "Flinging everyone...", "Info", nil, 2)
        for _, p in ipairs(Players:GetPlayers()) do
            if _G.FlingAllRunning and p ~= LP and p.Character and not _G.IsWhitelisted(p) then
                pcall(function() _G.FlingPlayer(p) end)
                task.wait(1.2)
            end
        end
        _G.FlingAllRunning = false
        _G.Notify("Fling All", "Done", "Success", nil, 2)
    end)
end

function _G.ToggleSpamFling(on, targetName)
    _G.SpamFlingEnabled = on
    if targetName then _G.SpamFlingTarget = targetName end
    if _G.SpamFlingThread then pcall(task.cancel, _G.SpamFlingThread); _G.SpamFlingThread = nil end
    if not on then return end
    _G.SpamFlingThread = task.spawn(function()
        while _G.SpamFlingEnabled do
            local t = _G.SpamFlingTarget ~= "" and Players:FindFirstChild(_G.SpamFlingTarget)
            if t and t.Character then pcall(function() _G.FlingPlayer(t) end); task.wait(1.2)
            else task.wait(0.4) end
        end
    end)
end



function _G.PerfStripTextures(on)
    _G.PerfTextures = on
    if on then
        for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("Decal") or d:IsA("Texture") then
                if _G.PerfStash.parts[d] == nil then _G.PerfStash.parts[d] = true; d.Transparency = 1 end
            elseif d:IsA("BasePart") and not d:IsA("Terrain") then
                if _G.PerfStash.parts[d] == nil then
                    _G.PerfStash.parts[d] = { mat = d.Material, shadow = d.CastShadow, refl = d.Reflectance }
                    d.Material = Enum.Material.SmoothPlastic
                    d.CastShadow, d.Reflectance = false, 0
                end
            end
        end
    else
        for d, v in pairs(_G.PerfStash.parts) do
            if d.Parent then
                pcall(function()
                    if v == true then d.Transparency = 0
                    else d.Material = v.mat; d.CastShadow = v.shadow; d.Reflectance = v.refl end
                end)
            end
        end
        _G.PerfStash.parts = {}
    end
end

function _G.PerfStripParticles(on)
    _G.PerfParticles = on
    if on then
        for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Smoke") or d:IsA("Fire")
                or d:IsA("Sparkles") or d:IsA("Beam") or d:IsA("PointLight") or d:IsA("SpotLight") or d:IsA("SurfaceLight") then
                if _G.PerfStash.fx[d] == nil then _G.PerfStash.fx[d] = d.Enabled; d.Enabled = false end
            end
        end
    else
        for d, v in pairs(_G.PerfStash.fx) do if d.Parent then pcall(function() d.Enabled = v end) end end
        _G.PerfStash.fx = {}
    end
end

function _G.PerfStripLighting(on)
    _G.PerfLighting = on
    local L = Lighting
    if on then
        if not _G.PerfStash.light then
            _G.PerfStash.light = { shadows = L.GlobalShadows, diffuse = L.EnvironmentDiffuseScale,
                spec = L.EnvironmentSpecularScale, soft = L.ShadowSoftness }
        end
        L.GlobalShadows, L.EnvironmentDiffuseScale = false, 0
        L.EnvironmentSpecularScale, L.ShadowSoftness = 0, 0
        for _, ch in ipairs(L:GetChildren()) do
            if ch:IsA("PostEffect") then
                if _G.PerfStash.posts[ch] == nil then _G.PerfStash.posts[ch] = ch.Enabled; ch.Enabled = false end
            elseif ch:IsA("Atmosphere") then
                if _G.PerfStash.posts[ch] == nil then _G.PerfStash.posts[ch] = ch.Parent; ch.Parent = nil end
            end
        end
    else
        local sl = _G.PerfStash.light
        if sl then
            L.GlobalShadows = sl.shadows; L.EnvironmentDiffuseScale = sl.diffuse
            L.EnvironmentSpecularScale = sl.spec; L.ShadowSoftness = sl.soft
            _G.PerfStash.light = nil
        end
        for ch, v in pairs(_G.PerfStash.posts) do
            if typeof(v) == "boolean" then pcall(function() ch.Enabled = v end)
            elseif v then pcall(function() ch.Parent = v end) end
        end
        _G.PerfStash.posts = {}
    end
end

function _G.PerfStripTerrain(on)
    _G.PerfTerrain = on
    local T = workspace.Terrain
    local props = { "Decoration", "WaterWaveSize", "WaterWaveSpeed", "WaterReflectance", "WaterTransparency" }
    if on then
        if not _G.PerfStash.terrain then _G.PerfStash.terrain = {} end
        for _, p in ipairs(props) do if _G.PerfStash.terrain[p] == nil then _G.PerfStash.terrain[p] = T[p] end end
        pcall(function() T.Decoration = false; T.WaterWaveSize = 0; T.WaterWaveSpeed = 0; T.WaterReflectance = 0; T.WaterTransparency = 1 end)
    else
        if _G.PerfStash.terrain then
            for p, v in pairs(_G.PerfStash.terrain) do pcall(function() T[p] = v end) end
            _G.PerfStash.terrain = nil
        end
    end
end

function _G.PerfStripAnimations(on)
    _G.PerfAnimations = on
    for _, p in ipairs(Players:GetPlayers()) do
        local ch = p.Character
        if ch then
            local anim = ch:FindFirstChild("Animate")
            if anim then anim.Disabled = on end
            if on then
                local hum = ch:FindFirstChildOfClass("Humanoid")
                if hum then
                    local an = hum:FindFirstChildOfClass("Animator")
                    if an then
                        for _, tr in ipairs(an:GetPlayingAnimationTracks()) do pcall(function() tr:Stop(0) end) end
                    end
                end
            end
        end
    end
end

function _G.StartHopMonitor()
    if _G.HopMonitorThread then return end
    _G.HopMonitorThread = task.spawn(function()
        while true do
            task.wait(3)
            if not _G.HopOnDead then _G.HopLowTime = 0
            else
                if #Players:GetPlayers() < _G.HopMinPlayers then
                    _G.HopLowTime = _G.HopLowTime + 3
                    if _G.HopLowTime >= _G.HopGrace then
                        _G.Notify("Server Hop", "Server empty — hopping...", "Info", nil, 3)
                        local ok = pcall(function() TeleportSvc:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end)
                        if ok then _G.HopLowTime = 0 end
                    end
                else _G.HopLowTime = 0 end
            end
        end
    end)
end

function _G.DoBombJump()
    local c = LP.Character
    if not c then return end
    local h = c:FindFirstChildOfClass("Humanoid")
    if not h then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local bomb = c:FindFirstChild("FakeBomb") or (LP.Backpack and LP.Backpack:FindFirstChild("FakeBomb"))
    if not bomb then
        pcall(function() RS.Remotes.Extras.ReplicateToy:InvokeServer("FakeBomb") end)
        bomb = LP.Backpack:WaitForChild("FakeBomb", 5)
        if not bomb then return _G.Notify("Bomb Jump", "Failed to get fake bomb", "Error", nil, 2) end
    end
    if bomb.Parent == LP.Backpack then h:EquipTool(bomb); task.wait(0.1); bomb = c:FindFirstChild("FakeBomb"); if not bomb then return end end
    h.JumpPower = _G.BombJump.JumpPower
    h:ChangeState(Enum.HumanoidStateType.Jumping)
    task.wait(0.2)
    local rem = bomb:FindFirstChild("Remote")
    if rem then rem:FireServer(root.CFrame * CFrame.new(0, -3, 0), 50) end
    task.wait(0.1)
    if bomb and bomb.Parent == c then bomb.Parent = LP.Backpack end
    task.wait(0.1)
    if h and h.Health > 0 then h.JumpPower = _G.BombJump.JumpPower; h:ChangeState(Enum.HumanoidStateType.Jumping) end
    task.wait(0.1)
    if h then h.JumpPower = 51 end
end

function _G.FlingPlayer(target)
    if not target or target == LP then return end
    local char = LP.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = hum and hum.RootPart
    if not char or not root then return end
    local targetChar = target.Character
    if not targetChar then return end
    local targetHum = targetChar:FindFirstChildOfClass("Humanoid")
    local targetRoot = targetHum and targetHum.RootPart
    local targetHead = targetChar:FindFirstChild("Head")
    if not targetHum or not targetRoot or targetHum.Sit then return end
    if root.Velocity.Magnitude < 50 then _G._flingOldPos = root.CFrame end
    local oldSubject = Camera.CameraSubject
    if targetHead then Camera.CameraSubject = targetHead elseif targetHum then Camera.CameraSubject = targetHum end
    if _G._origFPDH == nil then _G._origFPDH = workspace.FallenPartsDestroyHeight end
    workspace.FallenPartsDestroyHeight = 0 / 0
    hum:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
    local angle = 0
    local basePart = targetHead or targetRoot
    local function FPos(BasePart, Pos, Ang)
        root.CFrame = CFrame.new(BasePart.Position) * Pos * Ang
        char:SetPrimaryPartCFrame(CFrame.new(BasePart.Position) * Pos * Ang)
        root.Velocity = Vector3.new(9e7, 9e7 * 10, 9e7)
        root.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
    end
    local Time = tick()
    repeat
        if root and targetHum then
            if basePart.Velocity.Magnitude < 50 then
                angle = angle + 100
                FPos(basePart, CFrame.new(0, 1.5, 0) + targetHum.MoveDirection * basePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(angle), 0, 0))
                task.wait()
                FPos(basePart, CFrame.new(0, -1.5, 0) + targetHum.MoveDirection * basePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(angle), 0, 0))
                task.wait()
                FPos(basePart, CFrame.new(2.25, 1.5, -2.25) + targetHum.MoveDirection * basePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(angle), 0, 0))
                task.wait()
                FPos(basePart, CFrame.new(-2.25, -1.5, 2.25) + targetHum.MoveDirection * basePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(angle), 0, 0))
                task.wait()
            else
                FPos(basePart, CFrame.new(0, 1.5, targetHum.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0)); task.wait()
                FPos(basePart, CFrame.new(0, -1.5, -targetHum.WalkSpeed), CFrame.Angles(0, 0, 0)); task.wait()
                FPos(basePart, CFrame.new(0, 1.5, targetRoot.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0)); task.wait()
            end
        else break end
    until basePart.Velocity.Magnitude > 500 or basePart.Parent ~= targetChar or tick() > Time + 2
    local BV = Instance.new("BodyVelocity")
    BV.Parent = root
    BV.Velocity = Vector3.new(9e8, 9e8, 9e8)
    BV.MaxForce = Vector3.new(1 / 0, 1 / 0, 1 / 0)
    BV:Destroy()
    hum:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
    workspace.FallenPartsDestroyHeight = _G._origFPDH or -500
    if oldSubject and oldSubject.Parent then Camera.CameraSubject = oldSubject else Camera.CameraSubject = hum end
    if _G._flingOldPos then
        local attempts = 0
        repeat
            root.CFrame = _G._flingOldPos * CFrame.new(0, 0.5, 0)
            char:SetPrimaryPartCFrame(_G._flingOldPos * CFrame.new(0, 0.5, 0))
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.Velocity = Vector3.zero; part.RotVelocity = Vector3.zero end
            end
            task.wait()
            attempts += 1
        until (root.Position - _G._flingOldPos.p).Magnitude < 25 or attempts > 50
    end
    hum.PlatformStand = false
    hum:ChangeState(Enum.HumanoidStateType.Running)
    task.wait(0.1)
    hum.WalkSpeed = _G.WalkSpeed or 16
end

function _G.KillEveryone()
    if _G.GetMyRole() ~= "Murderer" then return _G.Notify("Kill All", "Must be murderer", "Error", nil, 2) end
    local c = LP.Character
    if not c then return end
    local knife = c:FindFirstChild("Knife") or (LP.Backpack and LP.Backpack:FindFirstChild("Knife"))
    if not knife then return _G.Notify("Kill All", "No knife", "Error", nil, 2) end
    local h = c:FindFirstChildOfClass("Humanoid")
    if knife.Parent == LP.Backpack then h:EquipTool(knife); task.wait(0.1); knife = c:FindFirstChild("Knife") end
    if not knife then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local anchored = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local pr = p.Character:FindFirstChild("HumanoidRootPart")
            if pr then pr.Anchored = true; pr.CFrame = root.CFrame + root.CFrame.LookVector * 2; table.insert(anchored, pr) end
        end
    end
    local stab = knife:FindFirstChild("Stab")
    if stab then stab:FireServer("Slash") end
    task.delay(1, function()
        for _, pr in ipairs(anchored) do if pr and pr.Parent then pr.Anchored = false end end
    end)
end

function _G.HoldHostage()
    if _G.GetMyRole() ~= "Murderer" then return _G.Notify("Hostage", "Must be murderer", "Error", nil, 2) end
    local c = LP.Character
    if not c then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local anchored = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local pr = p.Character:FindFirstChild("HumanoidRootPart")
            if pr then pr.Anchored = true; pr.CFrame = root.CFrame + root.CFrame.LookVector * 5; table.insert(anchored, pr) end
        end
    end
    task.delay(5, function()
        for _, pr in ipairs(anchored) do if pr and pr.Parent then pr.Anchored = false end end
    end)
end

function _G.GrabGun(silent)
    if LP:GetAttribute("Alive") == false then
        if not silent then _G.Notify("Grab Gun", "You are dead", "Error", nil, 2) end
        return
    end
    local c = LP.Character
    if not c then return end
    local root = c:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local nearest, bestD = nil, math.huge
    for gun in pairs(_G.DroppedGuns) do
        if gun and gun.Parent then
            local pos = gun:IsA("Model") and gun:GetPivot().Position or gun.Position
            local d = (pos - root.Position).Magnitude
            if d < bestD then nearest = gun; bestD = d end
        end
    end
    if nearest then
        if nearest:IsA("Model") then nearest:PivotTo(root.CFrame * CFrame.new(0, 2, 3))
        else nearest.CFrame = root.CFrame * CFrame.new(0, 2, 3) end
        task.wait(0.1)
        firetouchinterest(root, nearest, 0); task.wait(); firetouchinterest(root, nearest, 1)
        _G.DroppedGuns[nearest] = nil
        _G.Notify("Grab Gun", "Grabbed", "Success", nil, 2)
    elseif not silent then _G.Notify("Grab Gun", "No gun found", "Error", nil, 2) end
end

function _G.CreateGunBillboard(gun)
    if gun:FindFirstChild("GunDropBillboard") then return end
    local bb = Instance.new("BillboardGui")
    bb.Name = "GunDropBillboard"; bb.Parent = gun; bb.AlwaysOnTop = true; bb.MaxDistance = 500
    bb.StudsOffset = Vector3.new(0, 3, 0); bb.Size = UDim2.new(4.6, 0, 1.6, 0)
    local f = Instance.new("Frame", bb)
    f.Size = UDim2.fromScale(1, 1)
    f.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    f.BackgroundTransparency = 0.5
    f.BorderSizePixel = 0
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 10)
    local st = Instance.new("UIStroke", f)
    st.Color = Color3.fromRGB(255, 215, 0); st.Thickness = 1.5; st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    local t = Instance.new("TextLabel", f)
    t.Size = UDim2.fromScale(1, 1); t.BackgroundTransparency = 1; t.Font = Enum.Font.GothamBold
    t.Text = "GUN ON MAP"; t.TextColor3 = Color3.fromRGB(255, 215, 0); t.TextScaled = true
end

function _G.OnGunDrop(obj)
    if obj.Name == "GunDrop" then
        _G.DroppedGuns[obj] = true
        _G.CreateGunBillboard(obj)
        if _G.GunDropSound then
            pcall(function()
                local ss = game:GetService("SoundService")
                local folder = ss:FindFirstChild("RuthlessSFX") or Instance.new("Folder")
                folder.Name = "RuthlessSFX"; folder.Parent = ss
                local s = Instance.new("Sound")
                s.SoundId = "rbxassetid://131390520971848"
                s.Volume = 0.75
                s.Parent = folder
                s:Play()
                game:GetService("Debris"):AddItem(s, 3)
            end)
            _G.Notify("Gun Dropped!", "The sheriff died — the gun is on the floor.", "Info", nil, 5)
        end
    end
end

for _, o in ipairs(workspace:GetDescendants()) do _G.OnGunDrop(o) end
workspace.DescendantAdded:Connect(_G.OnGunDrop)
workspace.DescendantRemoving:Connect(function(o) if _G.DroppedGuns[o] then _G.DroppedGuns[o] = nil end end)

_G._grabHolding = false

function _G.SetupGrabKeybind()
    _G.KillConn("grabkey")
    _G.KillConn("grabkeyEnd")
    if not _G.GrabKeyEnabled then _G._grabHolding = false; return end
    _G.Conns.grabkeyEnd = UIS.InputEnded:Connect(function(input)
        if input.KeyCode == _G.GrabKey then _G._grabHolding = false end
    end)
    _G.Conns.grabkey = UIS.InputBegan:Connect(function(input, gp)
        if gp or input.KeyCode ~= _G.GrabKey or _G._grabHolding then return end
        _G._grabHolding = true

        pcall(function() _G.GrabGun(true) end)

        task.spawn(function()
            while _G._grabHolding and _G.GrabKeyEnabled do
                task.wait(0.05)
                pcall(function() _G.GrabGun(true) end)
            end
            _G._grabHolding = false
        end)
    end)
end

task.spawn(function()
    while true do
        task.wait(0.4)
        if _G.AutoGrabEnabled then
            local char = LP.Character
            local hasGun = char and (char:FindFirstChild("Gun") or (LP.Backpack and LP.Backpack:FindFirstChild("Gun")))
            if not hasGun then
                pcall(function() _G.GrabGun(true) end)
            end
        end
    end
end)

function _G.KrisisFarm.inLobbyNow()
    local pg = LP:FindFirstChild("PlayerGui")
    local mainGUI = pg and pg:FindFirstChild("MainGUI")
    local gameUI = mainGUI and mainGUI:FindFirstChild("Game")
    if not gameUI then return true end
    return gameUI:FindFirstChild("Inventory") == nil
end

function _G.KrisisFarm.getRoundTime()
    local rtp = workspace:FindFirstChild("RoundTimerPart")
    if rtp then return tonumber(rtp:GetAttribute("Time")) or 0 end
    return 0
end

function _G.KrisisFarm.getCoinCount()
    local ok, result = pcall(function()
        local container
        if not _G.KrisisFarm.inLobbyNow() then
            container = LP.PlayerGui.MainGUI.Game.CoinBags.Container
        else
            container = LP.PlayerGui.MainGUI.Lobby.Dock.CoinBags.Container
        end
        if not container then return 0 end
        local found = nil
        for _, child in ipairs(container:GetChildren()) do
            if child:IsA("GuiObject") and child:FindFirstChild("CurrencyFrame") then
                if child.Visible then found = child; break
                elseif child.Name == "Coin" and not found then found = child end
            end
        end
        if not found then return 0 end
        local full = found:FindFirstChild("Full")
        if full and full.Visible then return 999 end
        local cf = found:FindFirstChild("CurrencyFrame")
        cf = cf and cf:FindFirstChild("Icon")
        cf = cf and cf:FindFirstChild("Coins")
        cf = cf and cf.Text
        if cf and (string.lower(cf):find("full") or string.lower(cf):find("max")) then return 999 end
        return tonumber(cf) or 0
    end)
    if ok then return result end
    return 0
end

function _G.KrisisFarm.getMap()
    for _, v in ipairs(workspace:GetChildren()) do
        if v:FindFirstChild("CoinAreas") or v:FindFirstChild("CoinContainer") then return v end
    end
    return nil
end

function _G.KrisisFarm.isAlive()
    local char = LP.Character
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    local ok, data = pcall(function()
        local r = RS:FindFirstChild("Remotes")
        r = r and r:FindFirstChild("Extras")
        local gpd = r and r:FindFirstChild("GetPlayerData")
        return gpd and gpd:InvokeServer()
    end)
    if ok and data then
        local rec = data[LP.Name]
        if rec then return not rec.Dead and not rec.Killed end
    end
    return true
end

function _G.KrisisFarm.nearestCoin(hrp, map)
    if not map then return nil end
    local container = map:FindFirstChild("CoinContainer")
    if not container then return nil end
    local best, bestDist = nil, math.huge
    local now = tick()
    local murder = _G.FindPlayerByRole("Murderer")
    local mRoot = murder and murder.Character and murder.Character:FindFirstChild("HumanoidRootPart")
    for _, coin in ipairs(container:GetChildren()) do
        if coin.Name == "Coin_Server" and not coin:GetAttribute("Collected") then
            local skip = _G.KrisisFarm.coinSkips[coin]
            if not skip or now > skip then
                local d = (hrp.Position - coin.Position).Magnitude
                if mRoot and _G.KrisisFarm.SafeDistance then
                    local dm = (coin.Position - mRoot.Position).Magnitude
                    if dm < _G.KrisisFarm.SafeDistance then d = d + 1000 end
                end
                if d < bestDist then best = coin; bestDist = d end
            end
        end
    end
    return best
end

function _G.KrisisFarm.coinFailed(coin)
    local fails = (_G.KrisisFarm.coinFails[coin] or 0) + 1
    _G.KrisisFarm.coinFails[coin] = fails
    if fails >= 2 then _G.KrisisFarm.coinSkips[coin] = tick() + 20 end
end

function _G.KrisisFarm.underMapCF(map)
    if not map then return nil end
    local spawns = map:FindFirstChild("Spawns")
    local pos = nil
    if spawns then
        for _, c in ipairs(spawns:GetChildren()) do
            if c:IsA("BasePart") then pos = c.Position; break end
        end
    end
    if not pos then
        local ok, pivot = pcall(function() return map:GetPivot() end)
        if ok and pivot then pos = pivot.Position end
    end
    if not pos then return nil end
    return CFrame.new(pos.X, pos.Y - 15, pos.Z)
end

function _G.KrisisFarm.setClip(on)
    _G.KillConn("farmclip")
    if on then
        _G.Conns.farmclip = RunService.Stepped:Connect(function()
            local char = LP.Character
            if char then
                for _, v in ipairs(char:GetDescendants()) do
                    if v:IsA("BasePart") and v.CanCollide then
                        if _G.KrisisFarm.farmClipWas[v] == nil then _G.KrisisFarm.farmClipWas[v] = true end
                        v.CanCollide = false
                    end
                end
            end
        end)
    else
        for part in pairs(_G.KrisisFarm.farmClipWas) do
            if part.Parent then pcall(function() part.CanCollide = true end) end
        end
        _G.KrisisFarm.farmClipWas = {}
    end
end

function _G.KrisisFarm.setupGyro(on)
    local char = LP.Character
    if not char then return end
    local torso = char:FindFirstChild("UpperTorso")
    if not torso then return end
    local gyro = torso:FindFirstChild("RuthlessFarmGyro")
    local bv = torso:FindFirstChild("RuthlessFarmBV")
    if on then
        if gyro or bv then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local cf = hrp.CFrame
        local cf2 = CFrame.new(cf.X, cf.Y, cf.Z) * CFrame.Angles(math.pi/2, 0, math.pi/2)
        _G.KrisisFarm.setClip(true)
        gyro = Instance.new("BodyGyro")
        gyro.Name = "RuthlessFarmGyro"
        gyro.Parent = torso
        gyro.P = 90000
        gyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        gyro.CFrame = cf2
        bv = Instance.new("BodyVelocity")
        bv.Name = "RuthlessFarmBV"
        bv.Parent = torso
        bv.Velocity = Vector3.zero
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        hrp.CFrame = cf2
        hum.PlatformStand = true
        _G.KrisisFarm.gyroActive = true
    else
        if gyro then gyro:Destroy() end
        if bv then bv:Destroy() end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = false end
        _G.KrisisFarm.setClip(false)
        _G.KrisisFarm.gyroActive = false
    end
end

function _G.KrisisFarm.teleportToSpawn(map)
    if not map then return end
    local spawns = map:FindFirstChild("Spawns")
    if not spawns then return end
    local part = nil
    for _, c in ipairs(spawns:GetChildren()) do
        if c:IsA("BasePart") and (c.Name == "Spawn" or c.Name == "PlayerSpawn" or c.Name == "SpawnLocation") then
            part = c; break
        end
    end
    if not part then
        for _, c in ipairs(spawns:GetChildren()) do
            if c:IsA("BasePart") then part = c; break end
        end
    end
    if not part then return end
    local char = LP.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local cf = part.CFrame
    hrp.Velocity = Vector3.zero
    hrp.CFrame = CFrame.new(cf.X, cf.Y + 5, cf.Z)
end

function _G.KrisisFarm.resetTween()
    if _G.KrisisFarm.tween then pcall(function() _G.KrisisFarm.tween:Cancel() end); _G.KrisisFarm.tween = nil end
    _G.KrisisFarm.setupGyro(false)
    _G.KrisisFarm.currentTarget = nil
    _G.KrisisFarm.sawCoins = false
    _G.KrisisFarm.stuckCoin = nil
    _G.KrisisFarm.stuckCheckTime = 0
    _G.KrisisFarm.targetStartTime = 0
end

function _G.StartFarm()
    if _G.KrisisFarm.thread then return end
    _G.KrisisFarm.Enabled = true
    _G.KrisisFarm.lastMap = nil
    _G.KrisisFarm.sawCoins = false
    _G.KrisisFarm.currentTarget = nil
    _G.KrisisFarm.coinFails = {}
    _G.KrisisFarm.coinSkips = {}

    _G.KrisisFarm.thread = task.spawn(function()
        while _G.KrisisFarm.Enabled do
            task.wait(0.1)
            pcall(function()
                local char = LP.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                local map = _G.KrisisFarm.getMap()
                if map ~= _G.KrisisFarm.lastMap then
                    _G.KrisisFarm.lastMap = map
                    _G.KrisisFarm.sawCoins = false
                    _G.KrisisFarm.currentTarget = nil
                    _G.KrisisFarm.coinFails = {}
                    _G.KrisisFarm.coinSkips = {}
                end

                if _G.KrisisFarm.getRoundTime() <= 0 then
                    _G.KrisisFarm.resetTween()
                    return
                end

                if not _G.KrisisFarm.isAlive() then return end

                local count = _G.KrisisFarm.getCoinCount()
                local threshold = (LP:GetAttribute("Elite") and 50) or 40

                if count >= threshold then
                    _G.KrisisFarm.resetTween()
                    if _G.KillAllWhenBagFull and _G.GetMyRole() == "Murderer" then
                        _G.KillAllWhenBagFull = false
                        pcall(function() _G.KillEveryone() end)
                    end
                    if _G.FlingMurdererDone then
                        _G.FlingMurdererDone = false
                        local m = _G.FindPlayerByRole("Murderer")
                        if m and m ~= LP then pcall(function() _G.FlingPlayer(m) end) end
                    end
                    if _G.KrisisFarm.AutoResetOnFull then
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then hum.Health = 0 end
                        task.wait(_G.KrisisFarm.ResetCooldown or 3)
                    end
                    return
                end

                if map and not _G.KrisisFarm.sawCoins then
                    local probe = _G.KrisisFarm.nearestCoin(hrp, map)
                    if not probe then
                        local under = _G.KrisisFarm.underMapCF(map)
                        if under then
                            _G.KrisisFarm.setupGyro(true)
                            if (hrp.Position - under.Position).Magnitude > 5 then
                                hrp.Velocity = Vector3.zero
                                hrp.CFrame = under
                            end
                        end
                        return
                    end
                end

                local coin = _G.KrisisFarm.nearestCoin(hrp, map)
                if not coin then
                    if _G.KrisisFarm.sawCoins and _G.KrisisFarm.AutoResetOnFull then
                        _G.KrisisFarm.resetTween()
                        local hum = char:FindFirstChildOfClass("Humanoid")
                        if hum then hum.Health = 0 end
                        task.wait(_G.KrisisFarm.ResetCooldown or 3)
                    end
                    return
                end

                _G.KrisisFarm.sawCoins = true

                if coin ~= _G.KrisisFarm.currentTarget or coin:GetAttribute("Collected") then
                    _G.KrisisFarm.currentTarget = coin
                    _G.KrisisFarm.targetStartTime = tick()
                    if _G.KrisisFarm.tween then pcall(function() _G.KrisisFarm.tween:Cancel() end); _G.KrisisFarm.tween = nil end
                    _G.KrisisFarm.setupGyro(true)

                    local coinCF = coin.CFrame
                    local speed = _G.KrisisFarm.Speed or 19
                    local dur = (hrp.Position - coin.Position).Magnitude / speed
                    if dur > 15 then dur = 3 end
                    if dur < 0.05 then dur = 0.05 end

                    local targetY = coinCF.Y - 3.5
                    if _G.KrisisFarm.FlyMode == "down" then targetY = targetY - 2 end

                    hrp.Velocity = Vector3.zero
                    _G.KrisisFarm.tween = Tween:Create(hrp, TweenInfo.new(dur, Enum.EasingStyle.Linear), {
                        CFrame = CFrame.new(coinCF.X, targetY, coinCF.Z) * CFrame.Angles(math.pi/2, 0, math.pi/2),
                    })
                    _G.KrisisFarm.tween:Play()
                    hrp.Velocity = Vector3.zero
                else
                    local dist = (hrp.Position - coin.Position).Magnitude
                    if dist <= 6 and not coin:GetAttribute("Collected") then
                        coin.CFrame = CFrame.new(hrp.Position + Vector3.new(math.random(-80, 80) / 100, math.random(-50, 300) / 100, math.random(-80, 80) / 100))
                        if (coin.Position - hrp.Position).Magnitude > 0.1 then
                            hrp.CFrame = hrp.CFrame * CFrame.new(0, math.random(-20, 20) / 100, math.random(-20, 20) / 100)
                        end
                        if _G.KrisisFarm.stuckCoin ~= coin then
                            _G.KrisisFarm.stuckCoin = coin
                            _G.KrisisFarm.stuckCheckTime = tick()
                        end
                        if tick() - _G.KrisisFarm.stuckCheckTime > 2 then
                            _G.KrisisFarm.stuckCoin = nil
                            _G.KrisisFarm.stuckCheckTime = 0
                            _G.KrisisFarm.currentTarget = nil
                        end
                    elseif dist > 6 then
                        if tick() - _G.KrisisFarm.targetStartTime > 4 then
                            _G.KrisisFarm.coinFailed(coin)
                            _G.KrisisFarm.currentTarget = nil
                            _G.KrisisFarm.stuckCoin = nil
                            _G.KrisisFarm.stuckCheckTime = 0
                        end
                    end
                end
            end)
        end
        _G.KrisisFarm.thread = nil
    end)

    _G.Notify("Coin Farm", "Started (Speed: " .. (_G.KrisisFarm.Speed or 19) .. ")", "Success", nil, 3)
end

function _G.StopFarm()
    _G.KrisisFarm.Enabled = false
    _G.KrisisFarm.resetTween()
    _G.KrisisFarm.lastMap = nil
    _G.Notify("Coin Farm", "Stopped", "Info", nil, 2)
end

function _G.MakeDraggable(btn, key)
    local dragging, dragInput, dragStart, startPos
    btn.InputBegan:Connect(function(inp)
        if _G.LockMobileButtons then return end
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging, dragStart, startPos = true, inp.Position, btn.Position
            inp.Changed:Connect(function()
                if inp.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    if key and _G.MobileButtonPositions then
                        _G.MobileButtonPositions[key] = btn.Position
                        _G.SaveSettings()
                    end
                end
            end)
        end
    end)
    btn.InputChanged:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
            dragInput = inp
        end
    end)
    UIS.InputChanged:Connect(function(inp)
        if inp == dragInput and dragging then
            local d = inp.Position - dragStart
            btn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end

function _G.EquipAndFire(toolNames, action)
    local c = LP.Character
    if not c then return action() end
    local h = c:FindFirstChildOfClass("Humanoid")
    if not h then return action() end
    local was, tool = false, nil
    for _, tn in ipairs(toolNames) do
        local t = c:FindFirstChild(tn) or (LP.Backpack and LP.Backpack:FindFirstChild(tn))
        if t then
            if t.Parent ~= c then h:EquipTool(t); task.wait(0.1); was = true end
            tool = t
            break
        end
    end
    action()
    task.wait(0.05)
    if tool and was and tool.Parent == c then tool.Parent = LP.Backpack end
end

local ONYX_ICONS = {
    crosshair = "rbxassetid://134242818164054",
    hand      = "rbxassetid://130703864968637",
    sword     = "rbxassetid://124448418211665",
    bomb      = "http://www.roblox.com/Thumbs/Asset.ashx?format=png&width=250&height=250&assetId=342187115",
    target    = "rbxassetid://87563802520297",
    climb     = "rbxassetid://100467452364672",
    skull     = "rbxassetid://137726256442333",
    plane     = "rbxassetid://126985561580989",
    ghost     = "rbxassetid://113822048130017",
    badge     = "rbxassetid://116620312917084",
    xray      = "rbxassetid://340313896",
}

local function _blendColor(c, alpha)
    return Color3.new(
        c.R + (1 - c.R) * alpha,
        c.G + (1 - c.G) * alpha,
        c.B + (1 - c.B) * alpha
    )
end

local function _applyOnyxScale(btn, comp, size)
    size = math.max(40, size or 84)
    local k = size / 84
    btn.Size = UDim2.fromOffset(size, size)
    local corner = btn:FindFirstChildOfClass("UICorner")
    if corner then corner.CornerRadius = UDim.new(0, math.max(8, math.floor(16 * k))) end
    local plateSize = math.max(18, math.floor(34 * k))
    comp.plate.Size = UDim2.fromOffset(plateSize, plateSize)
    comp.plate.Position = UDim2.new(0.5, 0, 0, math.floor(30 * k))
    local plateCorner = comp.plate:FindFirstChildOfClass("UICorner")
    if plateCorner then plateCorner.CornerRadius = UDim.new(0, math.max(6, math.floor(11 * k))) end
    local iconSize = math.max(12, math.floor(23 * k))
    comp.icon.Size = UDim2.fromOffset(iconSize, iconSize)
    comp.label.Size = UDim2.new(1, -10, 0, math.max(12, math.floor(24 * k)))
    comp.label.Position = UDim2.new(0.5, 0, 1, -math.max(4, math.floor(7 * k)))
    comp.label.TextSize = math.max(8, math.floor(10 * k))
    comp.stroke.Thickness = math.max(1, 1.5 * k)
    comp.plateStroke.Thickness = math.max(0.5, 1 * k)
end

local function _mkOnyxBtn(parentGui, size, accent, iconKey, labelText, key, activeAccent)
    size = math.max(40, size or 84)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.fromOffset(size, size)
    btn.Position = _G.MobileButtonPositions[key] or UDim2.new(0.5, 0, 0.5, 0)
    btn.AnchorPoint = Vector2.new(0.5, 0.5)
    btn.BackgroundColor3 = Color3.fromRGB(10, 10, 13)
    btn.BackgroundTransparency = 0.18
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    btn.Text = ""
    btn.TextTransparency = 1
    btn.ZIndex = 2
    btn.Parent = parentGui
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 16)
    local stroke = Instance.new("UIStroke", btn)
    stroke.Thickness = 1.5
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Color = accent
    stroke.Transparency = 0.15
    local plate = Instance.new("Frame")
    plate.Name = "Plate"
    plate.AnchorPoint = Vector2.new(0.5, 0.5)
    plate.BackgroundColor3 = accent
    plate.BackgroundTransparency = 0.82
    plate.BorderSizePixel = 0
    plate.ZIndex = 3
    plate.Parent = btn
    Instance.new("UICorner", plate).CornerRadius = UDim.new(0, 11)
    local plateStroke = Instance.new("UIStroke", plate)
    plateStroke.Thickness = 1
    plateStroke.Color = accent
    plateStroke.Transparency = 0.55
    local icon = Instance.new("ImageLabel")
    icon.Name = "Icon"
    icon.Position = UDim2.fromScale(0.5, 0.5)
    icon.AnchorPoint = Vector2.new(0.5, 0.5)
    icon.BackgroundTransparency = 1
    icon.Image = ONYX_ICONS[iconKey] or ONYX_ICONS.crosshair
    icon.ImageColor3 = _blendColor(accent, 0.55)
    icon.ZIndex = 5
    icon.Parent = plate
    local label = Instance.new("TextLabel")
    label.Name = "Label"
    label.AnchorPoint = Vector2.new(0.5, 1)
    label.BackgroundTransparency = 1
    label.Text = labelText
    label.Font = Enum.Font.GothamBold
    label.TextColor3 = Color3.fromRGB(146, 146, 158)
    label.TextStrokeTransparency = 1
    label.TextWrapped = true
    label.LineHeight = 1.1
    label.ZIndex = 6
    label.Parent = btn
    local comp = {
        stroke = stroke, plate = plate, plateStroke = plateStroke,
        icon = icon, label = label,
        accent = accent, activeAccent = activeAccent or accent,
    }
    _G._onyxButtons[key] = { btn = btn, comp = comp }
    _applyOnyxScale(btn, comp, size)
    return btn, comp
end

local function _setOnyxState(comp, on)
    if not comp then return end
    local col = on and (comp.activeAccent or comp.accent) or comp.accent
    pcall(function()
        Tween:Create(comp.stroke, TweenInfo.new(0.18), { Transparency = on and 0 or 0.15, Color = col }):Play()
        Tween:Create(comp.plate, TweenInfo.new(0.18), { BackgroundTransparency = on and 0.35 or 0.82, BackgroundColor3 = col }):Play()
        Tween:Create(comp.plateStroke, TweenInfo.new(0.18), { Transparency = on and 0.15 or 0.55, Color = col }):Play()
        Tween:Create(comp.icon, TweenInfo.new(0.18), { ImageColor3 = _blendColor(col, on and 0.8 or 0.55) }):Play()
        Tween:Create(comp.label, TweenInfo.new(0.18), { TextColor3 = on and Color3.fromRGB(240, 240, 246) or Color3.fromRGB(146, 146, 158) }):Play()
    end)
end

local function _rescaleOnyxBtn(key, newSize)
    local entry = _G._onyxButtons[key]
    if not entry then return end
    if not entry.btn or not entry.btn.Parent or not entry.comp then return end
    _applyOnyxScale(entry.btn, entry.comp, newSize)
end

local function _clickBounce(btn)
    local base = btn.Size
    local b = UDim2.new(base.X.Scale, math.floor(base.X.Offset * 0.9), base.Y.Scale, math.floor(base.Y.Offset * 0.9))
    pcall(function()
        Tween:Create(btn, TweenInfo.new(0.06), { Size = b }):Play()
        task.delay(0.07, function()
            if btn.Parent then Tween:Create(btn, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Size = base }):Play() end
        end)
    end)
end

function _G.CreateSilentBtn()
    if LP.PlayerGui:FindFirstChild("SilentAimStandalone") then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "SilentAimStandalone"; gui.Parent = LP.PlayerGui; gui.ResetOnSpawn = false
    local btn = _mkOnyxBtn(gui, _G.SilentAimSize or 85, Color3.fromHex("#257AF7"), "crosshair", "SHOOT\nMURDERER", "SilentAim")
    _G.MakeDraggable(btn, "SilentAim")
    btn.MouseButton1Click:Connect(function() _clickBounce(btn); _G.EquipAndFire({ "Gun", "Revolver", "Pistol" }, _G.SilentAimShoot) end)
end

function _G.CreateKnifeBtn()
    if LP.PlayerGui:FindFirstChild("KnifeMobileStandalone") then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "KnifeMobileStandalone"; gui.Parent = LP.PlayerGui; gui.ResetOnSpawn = false
    local btn = _mkOnyxBtn(gui, _G.KnifeSize or 85, Color3.fromHex("#EF4444"), "sword", "THROW\nKNIFE", "KnifeAim")
    _G.MakeDraggable(btn, "KnifeAim")
    btn.MouseButton1Click:Connect(function() _clickBounce(btn); _G.EquipAndFire({ "Knife" }, _G.ThrowKnife) end)
end

function _G.CreateAimbotBtn()
    if LP.PlayerGui:FindFirstChild("AimbotMobileStandalone") then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "AimbotMobileStandalone"; gui.Parent = LP.PlayerGui; gui.ResetOnSpawn = false
    local btn, comp = _mkOnyxBtn(gui, _G.AimbotMobileSize or 85, Color3.fromHex("#2DD4BF"), "target", "AIMBOT\nOFF", "AimbotMobile", Color3.fromRGB(0, 235, 90))
    _G.MakeDraggable(btn, "AimbotMobile")
    local lastState = nil
    task.spawn(function()
        while btn.Parent do
            local on = _G.AimbotEnabled == true
            if on ~= lastState then
                lastState = on
                _setOnyxState(comp, on)
                comp.label.Text = on and "AIMBOT\nON" or "AIMBOT\nOFF"
            end
            task.wait(0.15)
        end
    end)
    btn.MouseButton1Click:Connect(function() _clickBounce(btn); _G.ToggleAimbot(not _G.AimbotEnabled) end)
end

function _G.CreateGrabBtn()
    if LP.PlayerGui:FindFirstChild("GrabGunMobileStandalone") then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "GrabGunMobileStandalone"; gui.Parent = LP.PlayerGui; gui.ResetOnSpawn = false
    local btn = _mkOnyxBtn(gui, _G.GrabGunSize or 85, Color3.fromHex("#10C550"), "hand", "GRAB\nGUN", "GrabGun")
    _G.MakeDraggable(btn, "GrabGun")
    btn.MouseButton1Click:Connect(function() _clickBounce(btn); _G.GrabGun() end)
end

function _G.CreateBombBtn()
    if LP.PlayerGui:FindFirstChild("BombJumpStandalone") then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "BombJumpStandalone"; gui.Parent = LP.PlayerGui; gui.ResetOnSpawn = false
    local btn = _mkOnyxBtn(gui, _G.BombJumpSize or 55, Color3.fromHex("#F97316"), "bomb", "BOMB\nJUMP", "BombJump")
    local cd = Instance.new("TextLabel", btn)
    cd.Size = UDim2.fromScale(1, 1)
    cd.BackgroundTransparency = 1
    cd.Font = Enum.Font.GothamBlack
    cd.Text = ""
    cd.TextColor3 = Color3.new(1, 1, 1)
    cd.TextScaled = true
    cd.TextStrokeTransparency = 0
    cd.ZIndex = 10
    cd.Visible = false
    _G.MakeDraggable(btn, "BombJump")
    local onCD = false
    btn.MouseButton1Click:Connect(function()
        if onCD then _G.Notify("Bomb Jump", "On cooldown!", "Warning", nil, 1); return end
        _clickBounce(btn)
        onCD, cd.Visible = true, true
        local total = _G.BombJump.Cooldown or 22
        local start = tick()
        task.spawn(function()
            while onCD do
                local remain = math.ceil(total - (tick() - start))
                if remain <= 0 then break end
                cd.Text = tostring(remain)
                task.wait(0.1)
            end
            cd.Text, cd.Visible, onCD = "", false, false
        end)
        task.spawn(function() _G.DoBombJump() end)
    end)
end

function _G.CreateFlingMBtn()
    if LP.PlayerGui:FindFirstChild("FlingMurdererStandalone") then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "FlingMurdererStandalone"; gui.Parent = LP.PlayerGui; gui.ResetOnSpawn = false
    local btn = _mkOnyxBtn(gui, _G.FlingMurdererSize or 70, Color3.fromHex("#DC2626"), "skull", "FLING\nMURDERER", "FlingMurderer")
    _G.MakeDraggable(btn, "FlingMurderer")
    btn.MouseButton1Click:Connect(function()
        _clickBounce(btn)
        local m = _G.FindPlayerByRole("Murderer")
        if m then task.spawn(function() _G.FlingPlayer(m) end)
        else _G.Notify("Fling", "No murderer found!", "Error", nil, 2) end
    end)
end

function _G.CreateFlingSBtn()
    if LP.PlayerGui:FindFirstChild("FlingSheriffStandalone") then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "FlingSheriffStandalone"; gui.Parent = LP.PlayerGui; gui.ResetOnSpawn = false
    local btn = _mkOnyxBtn(gui, _G.FlingSheriffSize or 70, Color3.fromHex("#38BDF8"), "skull", "FLING\nSHERIFF", "FlingSheriff")
    _G.MakeDraggable(btn, "FlingSheriff")
    btn.MouseButton1Click:Connect(function()
        _clickBounce(btn)
        local s = _G.FindPlayerByRole("Sheriff")
        if s then task.spawn(function() _G.FlingPlayer(s) end)
        else _G.Notify("Fling", "No sheriff found!", "Error", nil, 2) end
    end)
end

function _G.CreateNoclipBtn()
    if LP.PlayerGui:FindFirstChild("NoclipStandalone") then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "NoclipStandalone"; gui.Parent = LP.PlayerGui; gui.ResetOnSpawn = false
    local btn, comp = _mkOnyxBtn(gui, _G.NoclipMobileSize or 85, Color3.fromHex("#94A3B8"), "ghost", "NOCLIP\nOFF", "Noclip", Color3.fromRGB(0, 235, 90))
    _G.MakeDraggable(btn, "Noclip")
    local lastState = nil
    task.spawn(function()
        while btn.Parent do
            local on = _G.NoclipEnabled == true
            if on ~= lastState then
                lastState = on
                _setOnyxState(comp, on)
                comp.label.Text = on and "NOCLIP\nON" or "NOCLIP\nOFF"
            end
            task.wait(0.15)
        end
    end)
    btn.MouseButton1Click:Connect(function() _clickBounce(btn); _G.ToggleNoclip(not _G.NoclipEnabled) end)
end

function _G.CreateFlyBtn()
    if LP.PlayerGui:FindFirstChild("FlyStandalone") then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "FlyStandalone"; gui.Parent = LP.PlayerGui; gui.ResetOnSpawn = false
    local btn, comp = _mkOnyxBtn(gui, _G.FlyMobileSize or 85, Color3.fromHex("#38BDF8"), "plane", "FLY\nOFF", "Fly", Color3.fromRGB(0, 235, 90))
    _G.MakeDraggable(btn, "Fly")
    local lastState = nil
    task.spawn(function()
        while btn.Parent do
            local on = _G.FlyEnabled == true
            if on ~= lastState then
                lastState = on
                _setOnyxState(comp, on)
                comp.label.Text = on and "FLY\nON" or "FLY\nOFF"
            end
            task.wait(0.15)
        end
    end)
    btn.MouseButton1Click:Connect(function() _clickBounce(btn); _G.ToggleFly(not _G.FlyEnabled) end)
end

function _G.CreateSpeedGlitchBtn()
    if LP.PlayerGui:FindFirstChild("SpeedGlitchStandalone") then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "SpeedGlitchStandalone"; gui.Parent = LP.PlayerGui; gui.ResetOnSpawn = false
    local btn, comp = _mkOnyxBtn(gui, _G.SpeedGlitchMobileSize or 85, Color3.fromHex("#A855F7"), "climb", "SPEED\nOFF", "SpeedGlitch", Color3.fromRGB(0, 235, 90))
    _G.MakeDraggable(btn, "SpeedGlitch")
    local lastState = nil
    task.spawn(function()
        while btn.Parent do
            local on = _G.SpeedGlitchEnabled == true
            if on ~= lastState then
                lastState = on
                _setOnyxState(comp, on)
                comp.label.Text = on and "SPEED\nON" or "SPEED\nOFF"
            end
            task.wait(0.15)
        end
    end)
    btn.MouseButton1Click:Connect(function() _clickBounce(btn); _G.SpeedGlitchEnabled = not _G.SpeedGlitchEnabled end)
end

function _G.CreateWallHopBtn()
    if LP.PlayerGui:FindFirstChild("WallHopStandalone") then return end
    local gui = Instance.new("ScreenGui")
    gui.Name = "WallHopStandalone"; gui.Parent = LP.PlayerGui; gui.ResetOnSpawn = false
    local btn = _mkOnyxBtn(gui, _G.WallHopMobileSize or 70, Color3.fromHex("#A855F7"), "climb", "WALL\nHOP", "WallHop")
    _G.MakeDraggable(btn, "WallHop")
    btn.MouseButton1Click:Connect(function() _clickBounce(btn); _G.DoWallHop() end)
end

local MainTab = _G.Win:Tab({ Name = "Main", Icon = "house" })
local MainSub = MainTab:SubSection({ Name = "Main Features", Default = true })
local VisualTab = _G.Win:Tab({ Name = "Visual", Icon = "eye" })
local VisualSub = VisualTab:SubSection({ Name = "Visual Settings", Default = true })
local MoveTab = _G.Win:Tab({ Name = "Movement", Icon = "footprints" })
local MoveSub = MoveTab:SubSection({ Name = "Movement Settings", Default = true })
local CombatTab = _G.Win:Tab({ Name = "Combat", Icon = "crosshair" })
local CombatSub = CombatTab:SubSection({ Name = "Combat Settings", Default = true })
local AnimTab = _G.Win:Tab({ Name = "Animations", Icon = "play" })
local AnimSub = AnimTab:SubSection({ Name = "Animation Settings", Default = true })
local TeleportTab = _G.Win:Tab({ Name = "Teleport", Icon = "player" })
local TeleportSub = TeleportTab:SubSection({ Name = "Teleport Settings", Default = true })
local MiscTab = _G.Win:Tab({ Name = "Misc", Icon = "wrench" })
local MiscSub = MiscTab:SubSection({ Name = "Misc Settings", Default = true })
local MobileTab = _G.Win:Tab({ Name = "Mobile", Icon = "smartphone" })
local MobileSub = MobileTab:SubSection({ Name = "Mobile Settings", Default = true })
local FarmTab = _G.Win:Tab({ Name = "Autofarm", Icon = "crop" })
local FarmSub = FarmTab:SubSection({ Name = "Farm Settings", Default = true, OneColumn = true })

local Prot = MainSub:Section({ Name = "Protection", Side = "Left" })
Prot:Toggle({ Name = "Anti-Fling", Flag = "AntiFling", Callback = function(v) _G.ToggleAntiFling(v); _G.SaveSettings() end })
local AFKeyToggle = Prot:Toggle({ Name = "Anti-Fling Toggle Key", Flag = "AntiFlingKeyToggle", Callback = function(v) _G.AntiFlingKeyEnabled = v; _G.SetupAntiFlingKeybind(); _G.SaveSettings() end })
AFKeyToggle:Keybind({ Name = "Anti-Fling Key", Flag = "AntiFlingKey", Default = Enum.KeyCode.T, Callback = function(key) _G.AntiFlingKey = key; _G.SetupAntiFlingKeybind(); _G.SaveSettings() end })
Prot:Toggle({ Name = "Anti-Trap", Flag = "AntiTrap", Callback = function(v) _G.ToggleAntiTrap(v); _G.SaveSettings() end })

local WLSec = MainSub:Section({ Name = "Whitelist", Side = "Right" })
WLSec:Toggle({ Name = "Enable", Flag = "WhitelistOn", Callback = function(v) _G.WhitelistEnabled = v; _G.SaveSettings() end })
WLSec:Toggle({ Name = "Friends", Flag = "WhitelistFriends", Callback = function(v) _G.WhitelistFriends = v; _G.SaveSettings() end })
WLSec:Dropdown({ Name = "Players", MultiSelect = true, Options = _G.GetPlayerNames(), Default = {}, Flag = "WhitelistPlayers", Callback = function(v) local t = {} for _, n in ipairs(v) do t[n] = true end _G.WhitelistPlayers = t; _G.SaveSettings() end })

local AAS = MainSub:Section({ Name = "Anti AFK", Side = "Left" })
AAS:Toggle({ Name = "Anti AFK", Flag = "AntiAfk", Default = true, Callback = function(v) _G.ToggleAntiAfk(v); _G.SaveSettings() end })
AAS:Toggle({ Name = "Say Role On Start", Flag = "SayRole", Callback = function(v) _G.SayRoleEnabled = v; _G.SaveSettings() end })

local TimerSec = MainSub:Section({ Name = "Round Timer", Side = "Left" })
TimerSec:Toggle({ Name = "Show Round Timer", Flag = "RoundTimer", Default = false, Callback = function(v) _G.ToggleRoundTimer(v); _G.SaveSettings() end })

local Srv = MainSub:Section({ Name = "Server Actions", Side = "Right" })
Srv:Button({ Name = "Rejoin", Callback = function() TeleportSvc:TeleportToPlaceInstance(game.PlaceId, game.JobId, LP) end })
Srv:Button({ Name = "Server Hop (Random)", Callback = function() _G.HopRandom() end })
Srv:Button({ Name = "Join Small Server", Callback = function() _G.JoinSmallest() end })

local EspLeft = VisualSub:Section({ Name = "ESP Options", Side = "Left" })
EspLeft:Toggle({ Name = "Highlight", Flag = "Highlight", Callback = function(v) _G.HighlightEnabled = v; _G.SaveSettings() end })
EspLeft:Toggle({ Name = "Box ESP", Flag = "BoxESP", Callback = function(v) _G.BoxESP = v; _G.SaveSettings() end })
EspLeft:Toggle({ Name = "Tracer ESP", Flag = "TracerESP", Callback = function(v) _G.TracerESP = v; _G.SaveSettings() end })
EspLeft:Toggle({ Name = "Name ESP", Flag = "NamesESP", Callback = function(v) _G.NamesESP = v; _G.SaveSettings() end })
EspLeft:Toggle({ Name = "Distance ESP", Flag = "DistanceESP", Callback = function(v) _G.DistanceESP = v; _G.SaveSettings() end })
EspLeft:Toggle({ Name = "Gun Drop ESP", Flag = "GunESP", Callback = function(v) _G.GunEspEnabled = v; _G.SaveSettings() end })
EspLeft:Toggle({ Name = "Role ESP", Flag = "RoleESP", Callback = function(v) _G.RoleESP = v; _G.SaveSettings() end })

local CamSec = VisualSub:Section({ Name = "Camera", Side = "Right" })
CamSec:Slider({ Name = "FOV", Min = 30, Max = 120, Default = 70, Flag = "FOV", Callback = function(v) _G.FOV = v; Camera.FieldOfView = v; _G.SaveSettings() end })
CamSec:Toggle({ Name = "X-Ray", Flag = "Xray", Callback = function(v)
    _G.XrayEnabled = v
    local function apply(o, t)
        for _, ch in ipairs(o:GetChildren()) do
            if ch:IsA("BasePart") and not ch.Parent:FindFirstChild("Humanoid") then ch.LocalTransparencyModifier = t end
            apply(ch, t)
        end
    end
    apply(workspace, v and 0.9 or 0)
end })

local AuraMain = VisualSub:Section({ Name = "Character Aura", Side = "Left" })
local AuraToggle = AuraMain:Toggle({ Name = "Enable Aura", Flag = "CharAuraEnabled", Callback = function(v) _G.CharAuraEnabled = v; _G.SaveSettings() end })
local AuraExtra = AuraToggle:Extra()
AuraExtra:Dropdown({ Name = "Color", Options = { "Cyan", "Red", "Green", "Yellow", "Purple", "White", "Pink", "Orange" }, Default = "Cyan", Flag = "CharAuraColor", Callback = function(v) _G.CharAuraColor = v; _G.SaveSettings() end })
AuraExtra:Slider({ Name = "Transparency", Min = 0, Max = 1, Float = 0.05, Default = 0.5, Flag = "CharAuraTrans", Callback = function(v) _G.CharAuraTransparency = v; _G.SaveSettings() end })
AuraExtra:Slider({ Name = "Size", Min = 1, Max = 5, Float = 0.1, Default = 2, Flag = "CharAuraSize", Callback = function(v) _G.CharAuraSize = v; _G.SaveSettings() end })

local VMS = VisualSub:Section({ Name = "Visual Mods", Side = "Right" })
VMS:Toggle({ Name = "Korblox Legs", Flag = "Korblox", Callback = function(v)
    _G.KorbloxEnabled = v
    _G.KillConn("korblox")
    if v then
        _G.Conns.korblox = RunService.Heartbeat:Connect(function()
            local c = LP.Character
            if not c then return end
            local ll = c:FindFirstChild("RightLowerLeg")
            if ll then ll.MeshId = "http://www.roblox.com/asset/?id=902942093"; ll.Transparency = 1 end
            local ul = c:FindFirstChild("RightUpperLeg")
            if ul then ul.MeshId = "http://www.roblox.com/asset/?id=902942096"; ul.TextureID = "http://www.roblox.com/asset/?id=902843398" end
            local rf = c:FindFirstChild("RightFoot")
            if rf then rf.MeshId = "http://www.roblox.com/asset/?id=902942089"; rf.Transparency = 1 end
        end)
    end
end })
VMS:Toggle({ Name = "Headless", Flag = "Headless", Callback = function(v)
    _G.HeadlessEnabled = v
    _G.KillConn("headless")
    if v then
        _G.Conns.headless = RunService.Heartbeat:Connect(function()
            local c = LP.Character
            if not c then return end
            local h = c:FindFirstChild("Head"); if h then h.Transparency = 1 end
        end)
    end
end })

local PerfSec = VisualSub:Section({ Name = "Performance Mode", Side = "Right" })
PerfSec:Toggle({ Name = "Remove Textures", Flag = "PerfTex", Callback = function(v) _G.PerfStripTextures(v); _G.SaveSettings() end })
PerfSec:Toggle({ Name = "Remove Particles & Effects", Flag = "PerfParticles", Callback = function(v) _G.PerfStripParticles(v); _G.SaveSettings() end })
PerfSec:Toggle({ Name = "Remove Animations", Flag = "PerfAnim", Callback = function(v) _G.PerfStripAnimations(v); _G.SaveSettings() end })
PerfSec:Toggle({ Name = "Remove Shadows & Lighting FX", Flag = "PerfLight", Callback = function(v) _G.PerfStripLighting(v); _G.SaveSettings() end })
PerfSec:Toggle({ Name = "Flat Terrain & Water", Flag = "PerfTerrain", Callback = function(v) _G.PerfStripTerrain(v); _G.SaveSettings() end })
PerfSec:Toggle({ Name = "Gun Drop Sound", Flag = "GunDropSound", Default = true, Callback = function(v) _G.GunDropSound = v; _G.SaveSettings() end })

local EnvSec = VisualSub:Section({ Name = "Environment Controls", Side = "Right" })
local origClockTime = Lighting.ClockTime
local origFogStart = Lighting.FogStart
local origFogEnd = Lighting.FogEnd
local origFogColor = Lighting.FogColor
local FOG_COLORS = {
    White = Color3.fromRGB(255, 255, 255), Gray = Color3.fromRGB(128, 128, 128),
    Black = Color3.fromRGB(0, 0, 0), Blue = Color3.fromRGB(100, 150, 255),
    Red = Color3.fromRGB(255, 80, 80), Green = Color3.fromRGB(80, 255, 80),
    Purple = Color3.fromRGB(200, 100, 255), Orange = Color3.fromRGB(255, 180, 50),
}
function _G.UpdateFog()
    if _G.FogEnabled then
        Lighting.FogStart = 0
        Lighting.FogEnd = 1000 - _G.FogDensity * 10
        Lighting.FogColor = FOG_COLORS[_G.FogColor] or Color3.fromRGB(255, 255, 255)
    else
        Lighting.FogStart, Lighting.FogEnd, Lighting.FogColor = origFogStart, origFogEnd, origFogColor
    end
end

EnvSec:Slider({ Name = "Time of Day", Min = 0, Max = 24, Float = 0.5, Default = Lighting.ClockTime, Flag = "TimeOfDay", Callback = function(v) _G.TimeOfDay = v; Lighting.ClockTime = v; _G.SaveSettings() end })
EnvSec:Toggle({ Name = "Enable Fog", Flag = "Fog", Callback = function(v) _G.FogEnabled = v; _G.UpdateFog(); _G.SaveSettings() end })
EnvSec:Slider({ Name = "Fog Density", Min = 0, Max = 100, Default = 50, Flag = "FogDensity", Callback = function(v) _G.FogDensity = v; if _G.FogEnabled then _G.UpdateFog() end; _G.SaveSettings() end })
EnvSec:Dropdown({ Name = "Fog Color", Options = { "White", "Gray", "Black", "Blue", "Red", "Green", "Purple", "Orange" }, Default = "White", Flag = "FogColor", Callback = function(v) _G.FogColor = v; if _G.FogEnabled then _G.UpdateFog() end; _G.SaveSettings() end })
EnvSec:Button({ Name = "Reset Environment", Callback = function()
    Lighting.ClockTime, Lighting.FogStart, Lighting.FogEnd, Lighting.FogColor = origClockTime, origFogStart, origFogEnd, origFogColor
    _G.FogEnabled, _G.FogDensity, _G.FogColor = false, 50, "White"
    _G.Notify("Environment", "Reset to defaults", "Info", nil, 2)
end })

local Wthr = VisualSub:Section({ Name = "Weather", Side = "Left" })
local RainToggle = Wthr:Toggle({ Name = "Heavy Rain", Flag = "WeatherRain", Callback = function(v) _G.WeatherRain = v; _G.SaveSettings() end })
local RainExtra = RainToggle:Extra()
RainExtra:Slider({ Name = "Rain Speed", Min = 50, Max = 500, Default = 150, Flag = "RainSpeed", Callback = function(v) _G.RainSpeed = v; _G.SaveSettings() end })
RainExtra:Slider({ Name = "Rain Amount", Min = 1, Max = 50, Default = 4, Flag = "RainAmount", Callback = function(v) _G.RainAmount = v; _G.SaveSettings() end })
local ThunderToggle = Wthr:Toggle({ Name = "Thunder Flashes", Flag = "WeatherThunder", Callback = function(v) _G.WeatherThunder = v; _G.SaveSettings() end })
local ThunderExtra = ThunderToggle:Extra()
ThunderExtra:Slider({ Name = "Flash Min (s)", Min = 1, Max = 60, Default = 3, Flag = "FlashMin", Callback = function(v) _G.FlashMin = v; _G.SaveSettings() end })
ThunderExtra:Slider({ Name = "Flash Max (s)", Min = 2, Max = 60, Default = 8, Flag = "FlashMax", Callback = function(v) _G.FlashMax = v; _G.SaveSettings() end })

task.spawn(function()
    while true do
        task.wait(0.1)
        if _G.WeatherRain then
            local c = LP.Character
            local root = c and c:FindFirstChild("HumanoidRootPart")
            if root then
                for i = 1, _G.RainAmount do
                    local drop = Instance.new("Part")
                    drop.Size = Vector3.new(0.1, 5, 0.1)
                    drop.Color = Color3.fromRGB(150, 200, 255)
                    drop.Transparency = 0.4
                    drop.Anchored = true
                    drop.CanCollide = false
                    drop.CFrame = root.CFrame * CFrame.new(math.random(-25, 25), math.random(20, 40), math.random(-25, 25))
                    drop.Parent = workspace
                    task.spawn(function()
                        local conn
                        conn = RunService.RenderStepped:Connect(function(dt)
                            if not _G.WeatherRain or not drop.Parent then conn:Disconnect(); drop:Destroy(); return end
                            drop.CFrame = drop.CFrame * CFrame.new(0, -_G.RainSpeed * dt, 0)
                            if drop.Position.Y < root.Position.Y - 15 then conn:Disconnect(); drop:Destroy() end
                        end)
                    end)
                end
            end
        end
    end
end)
task.spawn(function()
    while true do
        task.wait(math.random(_G.FlashMin, _G.FlashMax))
        if _G.WeatherThunder then
            local o = Lighting.Brightness
            Lighting.Brightness = 5
            task.delay(0.08, function() Lighting.Brightness = o end)
        end
    end
end)
local MainMove = MoveSub:Section({ Name = "Movement", Side = "Left" })
MainMove:Slider({ Name = "Walk Speed", Min = 16, Max = 200, Default = 16, Flag = "WalkSpeed", Callback = function(v) _G.WalkSpeed = v; _G.UpdateMovement(); _G.SaveSettings() end })
MainMove:Slider({ Name = "Jump Power", Min = 50, Max = 300, Default = 50, Flag = "JumpPower", Callback = function(v) _G.JumpPower = v; _G.UpdateMovement(); _G.SaveSettings() end })
local SpeedToggle = MainMove:Toggle({ Name = "Speed Glitch", Flag = "SpeedGlitch", Callback = function(v) _G.SpeedGlitchEnabled = v; _G.SaveSettings(); _G.Notify("Speed Glitch", v and "Enabled" or "Disabled", v and "Success" or "Info", nil, 2) end })
SpeedToggle:Keybind({ Name = "Speed Glitch", Flag = "SpeedGlitchKey", Default = Enum.KeyCode.X, Mode = "Toggle", Callback = function(key) _G.Notify("Speed Glitch Keybind", "Set to " .. tostring(key), "Info", nil, 2) end })
local SpeedExtra = SpeedToggle:Extra()
SpeedExtra:Slider({ Name = "Glitch Speed", Min = 16, Max = 300, Default = 35, Flag = "GlitchSpeed", Callback = function(v) _G.GlitchSpeed = v; _G.SaveSettings() end })
MainMove:Toggle({ Name = "Easy Glitch", Flag = "EasyGlitch", Callback = function(v) _G.ToggleEasyGlitch(v); _G.SaveSettings() end })

local FlySec = MoveSub:Section({ Name = "Fly & Noclip", Side = "Right" })
local FlyToggle = FlySec:Toggle({ Name = "Fly", Flag = "Fly", Callback = function(v) _G.ToggleFly(v); _G.SaveSettings(); _G.Notify("Fly", v and "Enabled" or "Disabled", v and "Success" or "Info", nil, 2) end })
FlyToggle:Keybind({ Name = "Fly", Flag = "FlyKey", Default = Enum.KeyCode.F, Mode = "Toggle", Callback = function(key) _G.Notify("Fly Keybind", "Set to " .. tostring(key), "Info", nil, 2) end })
local FlyExtra = FlyToggle:Extra()
FlyExtra:Slider({ Name = "Fly Speed", Min = 10, Max = 200, Default = 50, Flag = "FlySpeed", Callback = function(v) _G.FlySpeed = v; _G.SaveSettings() end })
FlySec:Toggle({ Name = "Noclip", Flag = "Noclip", Callback = function(v) _G.ToggleNoclip(v); _G.SaveSettings(); _G.Notify("Noclip", v and "Enabled" or "Disabled", v and "Success" or "Info", nil, 2) end })
FlySec:Toggle({ Name = "Extreme Fling (self)", Flag = "ExtremeFling", Callback = function(v) _G.ToggleExtremeFling(v); _G.SaveSettings() end })

local BombMain = MoveSub:Section({ Name = "Bomb Jump", Side = "Left" })
BombMain:Toggle({ Name = "Enable Bomb Jump", Flag = "BombJumpEnabled", Default = false, Callback = function(v) _G.BombJump.Enabled = v; _G.SaveSettings() end })
local BombTrigger = BombMain:Toggle({ Name = "Bomb Jump Key", Flag = "BombJumpTrigger", Default = false, Callback = function(v) if v and _G.BombJump.Enabled then _G.DoBombJump() end end })
BombTrigger:Keybind({ Name = "Bomb Jump", Flag = "BombKeybind", Default = Enum.KeyCode.B, Mode = "Hold", Callback = function(key) _G.Notify("Bomb Jump Keybind", "Set to " .. tostring(key), "Info", nil, 2) end })
local BombExtra = BombTrigger:Extra()
BombExtra:Slider({ Name = "Cooldown (s)", Min = 5, Max = 60, Default = 22, Flag = "BombCooldown", Callback = function(v) _G.BombJump.Cooldown = v; _G.SaveSettings() end })

local WallHopSec = MoveSub:Section({ Name = "Wall Hop", Side = "Left" })
WallHopSec:Button({ Name = "Wall Hop Now", Callback = function() _G.DoWallHop() end })
local WallHopKeyToggle = WallHopSec:Toggle({ Name = "Enable Wall Hop Keybind", Flag = "WallHopKeyToggle", Callback = function(v)
    _G.WallHopKeyEnabled = v
    _G.SetupWallHopKeybind()
    _G.SaveSettings()
    _G.Notify("Wall Hop Key", v and "Enabled" or "Disabled", v and "Success" or "Info", nil, 2)
end })
WallHopKeyToggle:Keybind({ Name = "Wall Hop Key", Flag = "WallHopKeyBind", Default = Enum.KeyCode.V, Mode = "Press", Callback = function(key)
    _G.WallHopKey = key
    _G.SetupWallHopKeybind()
    _G.SaveSettings()
    _G.Notify("Wall Hop Key", "Set to " .. tostring(key), "Info", nil, 2)
end })

local AimSec = CombatSub:Section({ Name = "Silent Aim & Aimbot (Sheriff)", Side = "Left" })
AimSec:Toggle({ Name = "Enable Silent Aim", Flag = "SilentAimEnabled", Default = false, Callback = function(v) _G.SilentAimEnabled = v; _G.SaveSettings(); _G.Notify("Silent Aim", v and "Enabled" or "Disabled", v and "Success" or "Info", nil, 2) end })
local SATrigger = AimSec:Toggle({ Name = "Silent Aim Key", Flag = "SilentAimTrigger", Default = false, Callback = function(v) if v and _G.SilentAimEnabled then _G.Notify("Silent Aim", "Keybind Triggered", "Info", nil, 1); task.spawn(function() _G.EquipAndFire({ "Gun", "Revolver", "Pistol" }, _G.SilentAimShoot) end) end end })
SATrigger:Keybind({ Name = "Silent Aim", Flag = "SilentKey", Default = Enum.KeyCode.E, Mode = "Hold", Callback = function(key) _G.Notify("Silent Aim Keybind", "Set to " .. tostring(key), "Info", nil, 2) end })
local SAExtra = SATrigger:Extra()
SAExtra:Toggle({ Name = "Auto Prediction (Ping)", Flag = "AutoPredictionSA", Callback = function(v) _G.AutoPredictionSA = v; _G.SaveSettings() end })
SAExtra:Slider({ Name = "Prediction Offset", Min = 0, Max = 40, Float = 0.1, Default = 0.4, Flag = "SilentOffset", Callback = function(v) _G.SilentAimOffset = v; _G.SaveSettings() end })
SAExtra:Slider({ Name = "Ping Multiplier", Min = 0.5, Max = 3, Float = 0.1, Default = 1, Flag = "PingMult", Callback = function(v) _G.SilentAimPingMult = v; _G.SaveSettings() end })
AimSec:Dropdown({ Name = "Target Body", Options = { "Head", "HumanoidRootPart", "Torso", "UpperTorso", "LowerTorso" }, Default = "Head", Flag = "SilentAimPart", Callback = function(v) _G.SilentAimPart = v; _G.SaveSettings() end })

local AimToggle = AimSec:Toggle({ Name = "Aimbot", Flag = "Aimbot", Callback = function(v) _G.ToggleAimbot(v); _G.SaveSettings(); _G.Notify("Aimbot", v and "Enabled" or "Disabled", v and "Success" or "Info", nil, 2) end })
AimToggle:Keybind({ Name = "Aimbot", Flag = "AimbotKeybind", Default = Enum.KeyCode.Q, Mode = "Toggle", Callback = function(key) _G.Notify("Aimbot Keybind", "Set to " .. tostring(key), "Info", nil, 2) end })
local AimExtra = AimToggle:Extra()
AimExtra:Toggle({ Name = "Sticky", Flag = "AimbotSticky", Default = false, Callback = function(v) _G.AimbotSticky = v end })
AimExtra:Toggle({ Name = "Prediction", Flag = "AimbotPrediction", Default = true, Callback = function(v) _G.AimbotPrediction = v end })
AimExtra:Toggle({ Name = "Auto Prediction", Flag = "AutoPredictionAim", Default = false, Callback = function(v) _G.AutoPredictionAim = v end })
AimExtra:Toggle({ Name = "Visibility Check", Flag = "AimbotVisCheck", Default = false, Callback = function(v) _G.AimbotVisibleCheck = v end })
AimExtra:Slider({ Name = "Smoothness", Min = 1, Max = 20, Default = 1, Flag = "AimbotSmoothness", Callback = function(v) _G.AimbotSmoothness = v end })
AimExtra:Slider({ Name = "FOV (px)", Min = 10, Max = 800, Default = 250, Flag = "AimbotFOV", Callback = function(v) _G.AimbotFOV = v end })
AimExtra:Slider({ Name = "Max distance", Min = 50, Max = 1000, Default = 400, Flag = "AimbotMaxDist", Suffix = "studs", Callback = function(v) _G.AimbotMaxDistance = v end })
AimExtra:Slider({ Name = "Prediction strength (× 0.2 studs)", Min = 1, Max = 40, Default = 8, Flag = "AimbotPredStrength", Callback = function(v) _G.AimbotPredictionStrength = v end })
AimExtra:Toggle({ Name = "Draw FOV", Flag = "AimbotDrawFOV", Callback = function(v) _G.AimbotDrawFOV = v end })

RunService.RenderStepped:Connect(function()
    if _G.AimbotEnabled and _G.AimbotDrawFOV then
        local vp = Camera.ViewportSize
        local r = _G.AimbotFOV
        fovFrame.Position = UDim2.fromOffset(vp.X / 2, vp.Y / 2)
        fovFrame.Size = UDim2.fromOffset(r * 2, r * 2)
        fovFrame.Visible = true
    else fovFrame.Visible = false end
end)

local TrigSec = CombatSub:Section({ Name = "Triggerbot (Sheriff)", Side = "Left" })
local TrigToggle = TrigSec:Toggle({ Name = "Enable Triggerbot", Flag = "TrigOn", Callback = function(v)
    _G.ToggleTriggerbot(v); _G.SaveSettings()
    _G.Notify("Triggerbot", v and "Enabled" or "Disabled", v and "Success" or "Info", nil, 2)
end })
TrigToggle:Keybind({ Name = "Triggerbot Key", Flag = "TrigKey", Default = Enum.KeyCode.Z, Mode = "Toggle", Callback = function(key) _G.Notify("Triggerbot Key", "Set to " .. tostring(key), "Info", nil, 2) end })
local TrigEx = TrigToggle:Extra()
TrigEx:Slider({ Name = "Trigger FOV (px)", Min = 10, Max = 400, Default = 60, Flag = "TrigFOV", Callback = function(v) _G.TriggerbotFOV = v; _G.SaveSettings() end })
TrigEx:Slider({ Name = "Delay (s)", Min = 0.05, Max = 1, Float = 0.01, Default = 0.18, Flag = "TrigDelay", Callback = function(v) _G.TriggerbotDelay = v; _G.SaveSettings() end })
TrigEx:Toggle({ Name = "Visibility Check", Flag = "TrigVisCheck", Default = false, Callback = function(v) _G.TriggerbotVisibleCheck = v; _G.SaveSettings() end })

local GunSec = CombatSub:Section({ Name = "Grab Gun (Sheriff)", Side = "Left" })
GunSec:Button({ Name = "Grab Gun Now", Callback = function() _G.GrabGun() end })
local GrabToggle = GunSec:Toggle({ Name = "Grab Gun Keybind (Hold)", Flag = "GrabKeyToggle", Callback = function(v) _G.GrabKeyEnabled = v; _G.SetupGrabKeybind(); _G.SaveSettings() end })
GrabToggle:Keybind({ Name = "Grab Gun Key", Flag = "GrabKeyBindUI", Default = Enum.KeyCode.G, Mode = "Toggle", Callback = function(key) _G.GrabKey = key; _G.SetupGrabKeybind(); _G.SaveSettings(); _G.Notify("Grab Gun Keybind", "Set to " .. tostring(key), "Info", nil, 2) end })
GunSec:Toggle({ Name = "Auto Grab Gun", Flag = "AutoGrab", Callback = function(v) _G.AutoGrabEnabled = v; _G.SaveSettings(); _G.Notify("Auto Grab Gun", v and "Enabled" or "Disabled", v and "Success" or "Info", nil, 2) end })

local KnifeSec = CombatSub:Section({ Name = "Knife Tools (Murderer)", Side = "Right" })
KnifeSec:Button({ Name = "Kill All (Instant)", Callback = function() _G.KillEveryone() end })
KnifeSec:Button({ Name = "Hold Everyone Hostage", Callback = function() _G.HoldHostage() end })
local KAToggle = KnifeSec:Toggle({ Name = "Knife Aura", Flag = "KnifeAura", Callback = function(v) _G.ToggleKnifeAura(v); _G.SaveSettings() end })
local KAExtra = KAToggle:Extra()
KAExtra:Slider({ Name = "Range", Min = 5, Max = 100, Default = 20, Flag = "KnifeRange", Callback = function(v) _G.KnifeAuraRange = v; _G.SaveSettings() end })
KnifeSec:Toggle({ Name = "Knife Silent Aim", Flag = "KnifeSilentEnabled", Default = false, Callback = function(v) _G.KnifeSilentAimEnabled = v; _G.SaveSettings() end })
local KSTrigger = KnifeSec:Toggle({ Name = "Knife Silent Key", Flag = "KnifeSilentTrigger", Default = false, Callback = function(v) if v and _G.KnifeSilentAimEnabled then task.spawn(function() _G.EquipAndFire({ "Knife" }, _G.ThrowKnife) end) end end })
KSTrigger:Keybind({ Name = "Knife Silent Aim", Flag = "KnifeSilentKey", Default = Enum.KeyCode.R, Mode = "Hold", Callback = function(key) _G.Notify("Knife Silent Keybind", "Set to " .. tostring(key), "Info", nil, 2) end })
KnifeSec:Button({ Name = "Create Fake Knife", Callback = function() _G.CreateFakeKnife() end })

local HBSec = CombatSub:Section({ Name = "Hitbox (Murderer)", Side = "Right" })
HBSec:Slider({ Name = "Knife Hitbox Multiplier", Min = 1, Max = 200, Default = 1, Flag = "KHMult", Callback = function(v)
    _G.KnifeHitboxMult = v
    _G.InstallKnifeHitbox()
    if _G.ShowKnifeHitbox then _G.ToggleKnifeHitboxSphere(true) end
    _G.SaveSettings()
end })
HBSec:Toggle({ Name = "Show Knife Hitbox Sphere", Flag = "KHShow", Callback = function(v) _G.ToggleKnifeHitboxSphere(v); _G.SaveSettings() end })
HBSec:Toggle({ Name = "Auto Stab (aggressive)", Flag = "KHAutoStab", Default = false, Callback = function(v) _G.KnifeAutoStab = v; _G.InstallKnifeHitbox(); _G.SaveSettings() end })
local HBToggle = HBSec:Toggle({ Name = "Hitbox Expander (Targets)", Flag = "HitboxExpander", Callback = function(v) _G.ToggleHitbox(v); _G.SaveSettings() end })
HBToggle:Keybind({ Name = "Hitbox", Flag = "HitboxKey", Default = Enum.KeyCode.H, Mode = "Toggle", Callback = function(key) _G.Notify("Hitbox Keybind", "Set to " .. tostring(key), "Info", nil, 2) end })
local HBExtra = HBToggle:Extra()
HBExtra:Slider({ Name = "Target Size", Min = 2, Max = 30, Default = 10, Flag = "HitboxSize", Callback = function(v) _G.HitboxExpanderSize = v; _G.SaveSettings() end })
HBExtra:Slider({ Name = "Target Transparency", Min = 0, Max = 1, Float = 0.05, Default = 0.7, Flag = "HitboxTrans", Callback = function(v) _G.HitboxExpanderTransparency = v; _G.SaveSettings() end })

local StabSec = CombatSub:Section({ Name = "Stab Target (Murderer)", Side = "Right" })
local stabDrop = StabSec:Dropdown({ Name = "Pick target", Options = _G.GetPlayerNames(), Default = "", Flag = "StabTarget", Callback = function(v) _G.SelectedStabTarget = v; _G.SaveSettings() end })
StabSec:Button({ Name = "Refresh players", Callback = function() pcall(function() stabDrop:SetOptions(_G.GetPlayerNames()) end); _G.Notify("Players", "List refreshed", "Info", nil, 2) end })
StabSec:Button({ Name = "Stab Selected", Callback = function() _G.StabTarget(_G.SelectedStabTarget) end })

local FlingSec = CombatSub:Section({ Name = "Fling (Murderer)", Side = "Right" })
FlingSec:Button({ Name = "Fling Murderer", Callback = function()
    local m = _G.FindPlayerByRole("Murderer")
    if m then task.spawn(function() _G.FlingPlayer(m) end)
    else _G.Notify("Fling", "No murderer found", "Error", nil, 2) end
end })
FlingSec:Button({ Name = "Fling Sheriff", Callback = function()
    local s = _G.FindPlayerByRole("Sheriff")
    if s then task.spawn(function() _G.FlingPlayer(s) end)
    else _G.Notify("Fling", "No sheriff found", "Error", nil, 2) end
end })
FlingSec:Button({ Name = "Fling All", Callback = function() _G.FlingAll() end })
local spamDrop = FlingSec:Dropdown({ Name = "Spam target", Options = _G.GetPlayerNames(), Default = "", Flag = "SpamTarget", Callback = function(v) _G.SpamFlingTarget = v; _G.SaveSettings() end })
FlingSec:Toggle({ Name = "Spam Fling Selected", Flag = "SpamFling", Callback = function(v)
    if v and (not _G.SpamFlingTarget or _G.SpamFlingTarget == "") then
        _G.Notify("Spam Fling", "Pick a target first", "Warning", nil, 2); return
    end
    _G.ToggleSpamFling(v, _G.SpamFlingTarget); _G.SaveSettings()
end })

local TrapSec = CombatSub:Section({ Name = "Trap (Murderer)", Side = "Right" })
TrapSec:Dropdown({ Name = "Trap Target", Options = _G.GetPlayerNames(), Default = "", Flag = "TrapTarget", Callback = function(v) _G.TrapTarget = v end })
TrapSec:Button({ Name = "Trap Selected", Callback = function()
    local c = LP.Character
    local trap = c and c:FindFirstChild("Trap")
    if trap and _G.TrapTarget then
        local p = Players:FindFirstChild(_G.TrapTarget)
        if p and p.Character then
            local act = trap:FindFirstChild("Activate")
            if act then act:FireServer(p.Character.HumanoidRootPart.CFrame) end
        end
    end
end })
TrapSec:Button({ Name = "Godmode", Callback = function() _G.ToggleGodmode(not _G.GodmodeEnabled) end })

local EmoteS = AnimSub:Section({ Name = "Emotes", Side = "Left" })
for _, e in ipairs({ "sit", "zen", "dab", "floss", "zombie", "shuffle", "robot", "old", "kazotsky", "smooth", "levitate", "ghost", "werewolf", "puppet", "bunnyhop", "infinitdab" }) do
    EmoteS:Button({ Name = e:sub(1,1):upper() .. e:sub(2), Callback = function() _G.PlayEmote(e) end })
end
EmoteS:Button({ Name = "Lay On Back", Callback = function() _G.LayOnBack() end })

local normalAnimS = AnimSub:Section({ Name = "Normal Animations", Side = "Right" })
local normalAnims = {
    { name = "Astronaut", i1 = "891621366", i2 = "891633237", w = "891667138", r = "891636393", j = "891627522", c = "891609353", f = "891617961" },
    { name = "Bubbly", i1 = "910004836", i2 = "910009958", w = "910034870", r = "910025107", j = "910016857", c = "", f = "910001910", si = "910030921", s = "910028158" },
    { name = "Cartoony", i1 = "742637544", i2 = "742638445", w = "742640026", r = "742638842", j = "742637942", c = "742636889", f = "742637151" },
    { name = "Elder", i1 = "845397899", i2 = "845400520", w = "845403856", r = "845386501", j = "845398858", c = "845392038", f = "845396048" },
    { name = "Knight", i1 = "657595757", i2 = "657568135", w = "657552124", r = "657564596", j = "658409194", c = "658360781", f = "657600338" },
    { name = "Levitation", i1 = "616006778", i2 = "616008087", w = "616013216", r = "616010382", j = "616008936", c = "616003713", f = "616005863" },
    { name = "Mage", i1 = "707742142", i2 = "707855907", w = "707897309", r = "707861613", j = "707853694", c = "707826056", f = "707829716" },
    { name = "Ninja", i1 = "656117400", i2 = "656118341", w = "656121766", r = "656118852", j = "656117878", c = "656114359", f = "656115606" },
    { name = "Pirate", i1 = "750781874", i2 = "750782770", w = "750785693", r = "750783738", j = "750782230", c = "750779899", f = "750780242" },
    { name = "Robot", i1 = "616088211", i2 = "616089559", w = "616095330", r = "616091570", j = "616090535", c = "616086039", f = "616087089" },
    { name = "Stylish", i1 = "616136790", i2 = "616138447", w = "616146177", r = "616140816", j = "616139451", c = "616133594", f = "616134815" },
    { name = "SuperHero", i1 = "616111295", i2 = "616113536", w = "616122287", r = "616117076", j = "616115533", c = "616104706", f = "616108001" },
    { name = "Toy", i1 = "782841498", i2 = "782845736", w = "782843345", r = "782842708", j = "782847020", c = "782843869", f = "782846423" },
    { name = "Vampire", i1 = "1083445855", i2 = "1083450166", w = "1083473930", r = "1083462077", j = "1083455352", c = "1083439238", f = "1083443587" },
    { name = "Werewolf", i1 = "1083195517", i2 = "1083214717", w = "1083178339", r = "1083216690", j = "1083218792", c = "1083182000", f = "1083189019" },
    { name = "Zombie", i1 = "616158929", i2 = "616160636", w = "616168032", r = "616163682", j = "616161997", c = "616156119", f = "616157476" },
}
for _, a in ipairs(normalAnims) do
    normalAnimS:Button({ Name = a.name, Callback = function()
        _G.ApplyAnimation(
            a.i1 and ("http://www.roblox.com/asset/?id=" .. a.i1) or "", a.i2 and ("http://www.roblox.com/asset/?id=" .. a.i2) or "",
            a.w and ("http://www.roblox.com/asset/?id=" .. a.w) or "", a.r and ("http://www.roblox.com/asset/?id=" .. a.r) or "",
            a.j and ("http://www.roblox.com/asset/?id=" .. a.j) or "", a.c and ("http://www.roblox.com/asset/?id=" .. a.c) or "",
            a.f and ("http://www.roblox.com/asset/?id=" .. a.f) or "", a.si and ("http://www.roblox.com/asset/?id=" .. a.si) or "",
            a.s and ("http://www.roblox.com/asset/?id=" .. a.s) or ""
        )
    end })
end

local specialAnimS = AnimSub:Section({ Name = "Special Animations", Side = "Right" })
local specialAnims = {
    { name = "Patrol", i1 = "1149612882", i2 = "1150842221", w = "1151231493", r = "1150967949", j = "1148811837", c = "1148811837", f = "1148863382" },
    { name = "Confident", i1 = "1069977950", i2 = "1069987858", w = "1070017263", r = "1070001516", j = "1069984524", c = "1069946257", f = "1069973677" },
    { name = "Popstar", i1 = "1212900985", i2 = "1150842221", w = "1212980338", r = "1212980348", j = "1212954642", c = "1213044953", f = "1212900995" },
    { name = "Cowboy", i1 = "1014390418", i2 = "1014398616", w = "1014421541", r = "1014401683", j = "1014394726", c = "1014380606", f = "1014384571" },
    { name = "Ghost", i1 = "616006778", i2 = "616008087", w = "616013216", r = "616013216", j = "616008936", c = "", f = "616005863", si = "616012453", s = "616011509" },
    { name = "Sneaky", i1 = "1132473842", i2 = "1132477671", w = "1132510133", r = "1132494274", j = "1132489853", c = "1132461372", f = "1132469004" },
    { name = "Princess", i1 = "941003647", i2 = "941013098", w = "941028902", r = "941015281", j = "941008832", c = "940996062", f = "941000007" },
}
for _, a in ipairs(specialAnims) do
    specialAnimS:Button({ Name = a.name, Callback = function()
        _G.ApplyAnimation(
            a.i1 and ("http://www.roblox.com/asset/?id=" .. a.i1) or "", a.i2 and ("http://www.roblox.com/asset/?id=" .. a.i2) or "",
            a.w and ("http://www.roblox.com/asset/?id=" .. a.w) or "", a.r and ("http://www.roblox.com/asset/?id=" .. a.r) or "",
            a.j and ("http://www.roblox.com/asset/?id=" .. a.j) or "", a.c and ("http://www.roblox.com/asset/?id=" .. a.c) or "",
            a.f and ("http://www.roblox.com/asset/?id=" .. a.f) or "", a.si and ("http://www.roblox.com/asset/?id=" .. a.si) or "",
            a.s and ("http://www.roblox.com/asset/?id=" .. a.s) or ""
        )
    end })
end

local otherAnimS = AnimSub:Section({ Name = "Other", Side = "Right" })
otherAnimS:Button({ Name = "None (Clear)", Callback = function() _G.ApplyAnimation("", "", "", "", "", "", "", "", "") end })
otherAnimS:Button({ Name = "Anthro (Default)", Callback = function()
    _G.ApplyAnimation(
        "http://www.roblox.com/asset/?id=2510196951", "http://www.roblox.com/asset/?id=2510197257",
        "http://www.roblox.com/asset/?id=2510202577", "http://www.roblox.com/asset/?id=2510198475",
        "http://www.roblox.com/asset/?id=2510197830", "http://www.roblox.com/asset/?id=2510192778",
        "http://www.roblox.com/asset/?id=2510195892", "", ""
    )
end })
otherAnimS:Toggle({ Name = "Permanent Animation", Flag = "PermanentAnim", Default = false, Callback = function(v)
    _G.PermanentAnimation = v
    _G.SaveSettings()
    if v then
        _G.Notify("Animation", "Permanent mode ON", "Success", nil, 3)
        if _G.SelectedAnim then
            local a = _G.SelectedAnim
            _G._doApplyAnimation(a.idle1, a.idle2, a.walk, a.run, a.jump, a.climb, a.fall, a.swimIdle, a.swim)
        end
    end
end })

local MapTP = TeleportSub:Section({ Name = "Map Locations", Side = "Left" })
MapTP:Button({ Name = "Teleport to Map Spawn", Callback = function()
    local c = LP.Character
    local r = c and c:FindFirstChild("HumanoidRootPart")
    if not r then return end
    for _, o in ipairs(workspace:GetDescendants()) do
        if (o.Name == "Spawn" or o.Name == "PlayerSpawn") and o:IsA("BasePart") then
            r.CFrame = o.CFrame * CFrame.new(0, 2.5, 0)
            return _G.Notify("Teleport", "Teleported to spawn", "Success", nil, 2)
        end
    end
    _G.Notify("Teleport", "Spawn not found", "Error", nil, 2)
end })
MapTP:Button({ Name = "Teleport to Lobby", Callback = function()
    local c = LP.Character
    local r = c and c:FindFirstChild("HumanoidRootPart")
    if not r then return end
    local lobby = workspace:FindFirstChild("Lobby")
    local spawns = lobby and lobby:FindFirstChild("Spawns")
    if not spawns then return _G.Notify("Teleport", "Lobby not found", "Error", nil, 2) end
    for _, o in ipairs(spawns:GetChildren()) do
        if o:IsA("BasePart") then
            r.CFrame = o.CFrame * CFrame.new(0, 2.5, 0)
            return _G.Notify("Teleport", "Teleported to lobby", "Success", nil, 2)
        end
    end
end })
MapTP:Button({ Name = "Teleport to Murderer", Callback = function()
    local m = _G.FindPlayerByRole("Murderer")
    if m and m.Character and m.Character:FindFirstChild("HumanoidRootPart") then
        LP.Character.HumanoidRootPart.CFrame = m.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
        _G.Notify("Teleport", "Teleported to murderer: " .. m.Name, "Success", nil, 2)
    else _G.Notify("Teleport", "Murderer not found", "Error", nil, 2) end
end })
MapTP:Button({ Name = "Teleport to Sheriff", Callback = function()
    local s = _G.FindPlayerByRole("Sheriff")
    if s and s.Character and s.Character:FindFirstChild("HumanoidRootPart") then
        LP.Character.HumanoidRootPart.CFrame = s.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
        _G.Notify("Teleport", "Teleported to sheriff: " .. s.Name, "Success", nil, 2)
    else _G.Notify("Teleport", "Sheriff not found", "Error", nil, 2) end
end })

local PlayerTP = TeleportSub:Section({ Name = "Player Teleport", Side = "Right" })
local tpPlayerDropdown
tpPlayerDropdown = PlayerTP:Dropdown({ Name = "Target Player", Options = _G.GetPlayerNames(), Default = "", Flag = "TPPlayerTarget", Callback = function(v) _G.TPPlayerTarget = v end })
PlayerTP:Button({ Name = "Refresh Player List", Callback = function()
    if tpPlayerDropdown and tpPlayerDropdown.SetOptions then
        pcall(function() tpPlayerDropdown:SetOptions(_G.GetPlayerNames()) end)
    end
    _G.Notify("Teleport", "Player list refreshed", "Info", nil, 2)
end })
PlayerTP:Button({ Name = "Teleport to Selected Player", Callback = function()
    local name = _G.TPPlayerTarget
    if not name or name == "" then return _G.Notify("Teleport", "No player selected", "Error", nil, 2) end
    local p = Players:FindFirstChild(name)
    if p and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
        LP.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
        _G.Notify("Teleport", "Teleported to " .. name, "Success", nil, 2)
    else _G.Notify("Teleport", "Player not found", "Error", nil, 2) end
end })

local VoteTP = TeleportSub:Section({ Name = "Vote Pads", Side = "Left" })
for i = 1, 3 do
    VoteTP:Button({ Name = "Vote Pad " .. i, Callback = function()
        local c = LP.Character
        local r = c and c:FindFirstChild("HumanoidRootPart")
        if not r then return end
        local pad = workspace:FindFirstChild("Lobby") and workspace.Lobby:FindFirstChild("VotePads") and workspace.Lobby.VotePads:FindFirstChild("VotePad" .. i)
        local part = pad and (pad:FindFirstChild("Pad") or (pad:IsA("Model") and pad:GetPivot()))
        if part then
            if part.CFrame then r.CFrame = part.CFrame * CFrame.new(0, 3, 0) else r.CFrame = part * CFrame.new(0, 3, 0) end
            _G.Notify("Vote", "Teleported to Vote Pad " .. i, "Success", nil, 1.5)
            task.delay(0.3, function() local h = c:FindFirstChildOfClass("Humanoid"); if h then h.Health = 0 end end)
        else _G.Notify("Vote", "Vote Pad " .. i .. " not found", "Error", nil, 2) end
    end })
end

local UtilLeft = MiscSub:Section({ Name = "Utilities", Side = "Left" })
UtilLeft:Toggle({ Name = "CTRL+Click Teleport", Flag = "CtrlTeleport", Callback = function(v)
    _G.CtrlTeleportEnabled = v
    _G.KillConn("ctrltp")
    if v then
        _G.Conns.ctrltp = UIS.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.UserInputType == Enum.UserInputType.MouseButton1 and UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
                local m = UIS:GetMouseLocation()
                local ray = Camera:ViewportPointToRay(m.X, m.Y)
                local rp = RaycastParams.new()
                rp.FilterType = Enum.RaycastFilterType.Exclude
                rp.FilterDescendantsInstances = { LP.Character }
                local hit = workspace:Raycast(ray.Origin, ray.Direction * 5000, rp)
                if hit then
                    local c = LP.Character
                    local root = c and c:FindFirstChild("HumanoidRootPart")
                    if root then root.CFrame = CFrame.new(hit.Position + Vector3.new(0, 3, 0)) end
                end
            end
        end)
    end
    _G.SaveSettings()
end })
UtilLeft:Button({ Name = "Send Sheriff & Murderer Names", Callback = function() _G.SendRoleNames() end })
UtilLeft:Button({ Name = "Sit Down", Callback = function() local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); if h then h.Sit = true end end })

local SpecS = MiscSub:Section({ Name = "Spectate", Side = "Left" })
SpecS:Toggle({ Name = "Enable Spectate", Flag = "Spectate", Callback = function(v)
    _G._spectateEnabled = v
    if not v then Camera.CameraSubject = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") end
end })
SpecS:Dropdown({ Name = "Spectate Player", Options = _G.GetPlayerNames(), Default = "", Flag = "SpectateTarget", Callback = function(v)
    if not _G._spectateEnabled then return end
    if not v or v == "" then Camera.CameraSubject = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid"); return end
    local p = Players:FindFirstChild(v)
    if p and p.Character then Camera.CameraSubject = p.Character:FindFirstChildOfClass("Humanoid") end
end })

local CfgS = MiscSub:Section({ Name = "Config", Side = "Right" })
CfgS:Button({ Name = "Save Settings", Callback = function() _G.SaveSettings(); _G.Notify("Config", "Saved", "Success", nil, 2) end })
CfgS:Button({ Name = "Load Settings", Callback = function()
    if _G.LoadSettings() then _G.Notify("Config", "Loaded", "Success", nil, 2) else _G.Notify("Config", "No save file", "Error", nil, 2) end
end })
CfgS:Button({ Name = "⚠ Reset All Settings", Callback = function() _G.ResetAllSettings(); _G.Notify("Config", "All settings reset to defaults", "Success", nil, 3) end })

local MobVisS = MobileSub:Section({ Name = "Button Visibility", Side = "Left" })
MobVisS:Toggle({ Name = "Aimbot Button", Flag = "AimbotMobileToggle", Callback = function(v) _G.AimbotMobile = v; if v then _G.CreateAimbotBtn() else local g = LP.PlayerGui:FindFirstChild("AimbotMobileStandalone"); if g then g:Destroy() end end; _G.SaveSettings() end })
MobVisS:Toggle({ Name = "Silent Aim Button", Flag = "SilentMobile", Callback = function(v) _G.SilentAimMobile = v; if v then _G.CreateSilentBtn() else local g = LP.PlayerGui:FindFirstChild("SilentAimStandalone"); if g then g:Destroy() end end; _G.SaveSettings() end })
MobVisS:Toggle({ Name = "Knife Aim Button", Flag = "KnifeMobile", Callback = function(v) _G.KnifeMobileEnabled = v; if v then _G.CreateKnifeBtn() else local g = LP.PlayerGui:FindFirstChild("KnifeMobileStandalone"); if g then g:Destroy() end end; _G.SaveSettings() end })
MobVisS:Toggle({ Name = "Grab Gun Button", Flag = "GrabGunMobile", Callback = function(v) _G.GrabGunMobile = v; if v then _G.CreateGrabBtn() else local g = LP.PlayerGui:FindFirstChild("GrabGunMobileStandalone"); if g then g:Destroy() end end; _G.SaveSettings() end })
MobVisS:Toggle({ Name = "Bomb Jump Button", Flag = "BombJumpMobile", Callback = function(v) _G.BombJump.MobileButton = v; if v then _G.CreateBombBtn() else local g = LP.PlayerGui:FindFirstChild("BombJumpStandalone"); if g then g:Destroy() end end; _G.SaveSettings() end })
MobVisS:Toggle({ Name = "Fling Murderer Button", Flag = "FlingMurdererMobile", Callback = function(v) _G.FlingMurdererMobile = v; if v then _G.CreateFlingMBtn() else local g = LP.PlayerGui:FindFirstChild("FlingMurdererStandalone"); if g then g:Destroy() end end; _G.SaveSettings() end })
MobVisS:Toggle({ Name = "Fling Sheriff Button", Flag = "FlingSheriffMobile", Callback = function(v) _G.FlingSheriffMobile = v; if v then _G.CreateFlingSBtn() else local g = LP.PlayerGui:FindFirstChild("FlingSheriffStandalone"); if g then g:Destroy() end end; _G.SaveSettings() end })
MobVisS:Toggle({ Name = "Noclip Button", Flag = "NoclipMobile", Callback = function(v) _G.NoclipMobile = v; if v then _G.CreateNoclipBtn() else local g = LP.PlayerGui:FindFirstChild("NoclipStandalone"); if g then g:Destroy() end end; _G.SaveSettings() end })
MobVisS:Toggle({ Name = "Fly Button", Flag = "FlyMobile", Callback = function(v) _G.FlyMobile = v; if v then _G.CreateFlyBtn() else local g = LP.PlayerGui:FindFirstChild("FlyStandalone"); if g then g:Destroy() end end; _G.SaveSettings() end })
MobVisS:Toggle({ Name = "Speed Glitch Button", Flag = "SpeedGlitchMobile", Callback = function(v) _G.SpeedGlitchMobile = v; if v then _G.CreateSpeedGlitchBtn() else local g = LP.PlayerGui:FindFirstChild("SpeedGlitchStandalone"); if g then g:Destroy() end end; _G.SaveSettings() end })
MobVisS:Toggle({ Name = "Wall Hop Button", Flag = "WallHopMobile", Callback = function(v) _G.WallHopMobileEnabled = v; if v then _G.CreateWallHopBtn() else local g = LP.PlayerGui:FindFirstChild("WallHopStandalone"); if g then g:Destroy() end end; _G.SaveSettings() end })

local MobSizes = MobileSub:Section({ Name = "Button Sizes", Side = "Right" })
MobSizes:Slider({ Name = "Silent Aim Size", Min = 40, Max = 200, Default = 85, Flag = "SilentAimSize", Callback = function(v) _G.SilentAimSize = v; _rescaleOnyxBtn("SilentAim", v); _G.SaveSettings() end })
MobSizes:Slider({ Name = "Knife Size", Min = 40, Max = 200, Default = 85, Flag = "KnifeSize", Callback = function(v) _G.KnifeSize = v; _rescaleOnyxBtn("KnifeAim", v); _G.SaveSettings() end })
MobSizes:Slider({ Name = "Grab Gun Size", Min = 40, Max = 200, Default = 85, Flag = "GrabGunSize", Callback = function(v) _G.GrabGunSize = v; _rescaleOnyxBtn("GrabGun", v); _G.SaveSettings() end })
MobSizes:Slider({ Name = "Bomb Jump Size", Min = 30, Max = 150, Default = 55, Flag = "BombJumpSize", Callback = function(v) _G.BombJumpSize = v; _rescaleOnyxBtn("BombJump", v); _G.SaveSettings() end })
MobSizes:Slider({ Name = "Fling M Size", Min = 30, Max = 150, Default = 70, Flag = "FlingMurdererSize", Callback = function(v) _G.FlingMurdererSize = v; _rescaleOnyxBtn("FlingMurderer", v); _G.SaveSettings() end })
MobSizes:Slider({ Name = "Fling S Size", Min = 30, Max = 150, Default = 70, Flag = "FlingSheriffSize", Callback = function(v) _G.FlingSheriffSize = v; _rescaleOnyxBtn("FlingSheriff", v); _G.SaveSettings() end })
MobSizes:Slider({ Name = "Aimbot Size", Min = 40, Max = 200, Default = 85, Flag = "AimbotMobileSize", Callback = function(v) _G.AimbotMobileSize = v; _rescaleOnyxBtn("AimbotMobile", v); _G.SaveSettings() end })
MobSizes:Slider({ Name = "Noclip Size", Min = 40, Max = 200, Default = 85, Flag = "NoclipMobileSize", Callback = function(v) _G.NoclipMobileSize = v; _rescaleOnyxBtn("Noclip", v); _G.SaveSettings() end })
MobSizes:Slider({ Name = "Fly Size", Min = 40, Max = 200, Default = 85, Flag = "FlyMobileSize", Callback = function(v) _G.FlyMobileSize = v; _rescaleOnyxBtn("Fly", v); _G.SaveSettings() end })
MobSizes:Slider({ Name = "Speed Glitch Size", Min = 40, Max = 200, Default = 85, Flag = "SpeedGlitchMobileSize", Callback = function(v) _G.SpeedGlitchMobileSize = v; _rescaleOnyxBtn("SpeedGlitch", v); _G.SaveSettings() end })
MobSizes:Slider({ Name = "Wall Hop Size", Min = 40, Max = 200, Default = 70, Flag = "WallHopMobileSize", Callback = function(v) _G.WallHopMobileSize = v; _rescaleOnyxBtn("WallHop", v); _G.SaveSettings() end })

local MobSetS = MobileSub:Section({ Name = "Settings", Side = "Right" })
MobSetS:Toggle({ Name = "Lock All Buttons", Flag = "LockMobile", Callback = function(v) _G.LockMobileButtons = v; _G.SaveSettings() end })

local MobResetS = MobileSub:Section({ Name = "Reset Buttons", Side = "Left" })
MobResetS:Button({ Name = "Reset ALL Mobile Button Positions", Callback = function()
    for key, pos in pairs(_G.DefaultMobilePositions) do _G.MobileButtonPositions[key] = pos end
    for key, entry in pairs(_G._onyxButtons) do
        if entry.btn and entry.btn.Parent then entry.btn.Position = _G.DefaultMobilePositions[key] end
    end
    _G.SaveSettings()
    _G.Notify("Reset", "All mobile button positions reset", "Success", nil, 3)
end })

MobResetS:Button({ Name = "Reset ALL Mobile Button Sizes", Callback = function()
    _G.SilentAimSize, _G.KnifeSize, _G.GrabGunSize = 85, 85, 85
    _G.BombJumpSize = 55
    _G.FlingMurdererSize, _G.FlingSheriffSize = 70, 70
    _G.AimbotMobileSize, _G.NoclipMobileSize = 85, 85
    _G.FlyMobileSize, _G.SpeedGlitchMobileSize = 85, 85
    _G.WallHopMobileSize = 70
    _rescaleOnyxBtn("SilentAim", 85); _rescaleOnyxBtn("KnifeAim", 85); _rescaleOnyxBtn("GrabGun", 85)
    _rescaleOnyxBtn("BombJump", 55); _rescaleOnyxBtn("FlingMurderer", 70); _rescaleOnyxBtn("FlingSheriff", 70)
    _rescaleOnyxBtn("AimbotMobile", 85); _rescaleOnyxBtn("Noclip", 85); _rescaleOnyxBtn("Fly", 85); _rescaleOnyxBtn("SpeedGlitch", 85)
    _rescaleOnyxBtn("WallHop", 70)
    _G.SaveSettings()
    _G.Notify("Reset", "All mobile button sizes reset", "Success", nil, 3)
end })

local FarmMain = FarmSub:Section({ Name = "Coin Farm" })
FarmMain:Toggle({ Name = "Enable Coin Farm", Flag = "KrisisCoinFarm", Callback = function(v) if v then _G.StartFarm() else _G.StopFarm() end end })
FarmMain:Slider({ Name = "Farm Speed (recommended 19)", Min = 1, Max = 26, Default = 19, Flag = "KrisisSpeed", Callback = function(v) _G.KrisisFarm.Speed = v end })
FarmMain:Dropdown({ Name = "Fly Mode", Options = { "normal", "down" }, Default = "normal", Flag = "KrisisMode", Callback = function(v) _G.KrisisFarm.FlyMode = v end })
FarmMain:Slider({ Name = "Safe Distance From Murderer", Min = 20, Max = 150, Default = 50, Flag = "KrisisSafeDist", Callback = function(v) _G.KrisisFarm.SafeDistance = v end })
FarmMain:Toggle({ Name = "Auto Reset On Bag Full", Flag = "KrisisAutoReset", Default = true, Callback = function(v) _G.KrisisFarm.AutoResetOnFull = v end })
FarmMain:Toggle({ Name = "Kill All When Bag Full", Flag = "KillAllFull", Default = false, Callback = function(v) _G.KillAllWhenBagFull = v; _G.SaveSettings() end })
FarmMain:Toggle({ Name = "Fling Murderer When Done", Flag = "FlingMurdDone", Default = false, Callback = function(v) _G.FlingMurdererDone = v; _G.SaveSettings() end })
FarmMain:Toggle({ Name = "Hop When Server Dies", Flag = "HopOnDead", Default = true, Callback = function(v) _G.HopOnDead = v; _G.SaveSettings() end })
FarmMain:Slider({ Name = "Hop Min Players", Min = 1, Max = 10, Default = 2, Flag = "HopMin", Callback = function(v) _G.HopMinPlayers = v; _G.SaveSettings() end })
FarmMain:Slider({ Name = "Hop Grace (s)", Min = 3, Max = 60, Default = 15, Flag = "HopGrace", Callback = function(v) _G.HopGrace = v; _G.SaveSettings() end })

function _G.ApplyAllSettings()
    pcall(_G.UpdateMovement)
    if _G.FOV then pcall(function() Camera.FieldOfView = _G.FOV end) end
    if _G.TimeOfDay then pcall(function() Lighting.ClockTime = _G.TimeOfDay end) end
    if _G.FogEnabled then pcall(_G.UpdateFog) end
    if _G.CharAuraEnabled then pcall(_G.UpdateCharAura) end
    if _G.RoundTimer then pcall(function() _G.ToggleRoundTimer(true) end) end

    if _G.XrayEnabled then
        local function applyX(o, t)
            for _, ch in ipairs(o:GetChildren()) do
                if ch:IsA("BasePart") and not ch.Parent:FindFirstChild("Humanoid") then ch.LocalTransparencyModifier = t end
                applyX(ch, t)
            end
        end
        pcall(function() applyX(workspace, 0.9) end)
    end

    if _G.KorbloxEnabled then
        _G.KillConn("korblox")
        _G.Conns.korblox = RunService.Heartbeat:Connect(function()
            local c = LP.Character; if not c then return end
            local ll = c:FindFirstChild("RightLowerLeg")
            if ll then ll.MeshId = "http://www.roblox.com/asset/?id=902942093"; ll.Transparency = 1 end
            local ul = c:FindFirstChild("RightUpperLeg")
            if ul then ul.MeshId = "http://www.roblox.com/asset/?id=902942096"; ul.TextureID = "http://www.roblox.com/asset/?id=902843398" end
            local rf = c:FindFirstChild("RightFoot")
            if rf then rf.MeshId = "http://www.roblox.com/asset/?id=902942089"; rf.Transparency = 1 end
        end)
    end
    if _G.HeadlessEnabled then
        _G.KillConn("headless")
        _G.Conns.headless = RunService.Heartbeat:Connect(function()
            local c = LP.Character; if not c then return end
            local h = c:FindFirstChild("Head"); if h then h.Transparency = 1 end
        end)
    end

    if _G.AntiAfkEnabled then pcall(function() _G.ToggleAntiAfk(true) end) end
    if _G.AntiFlingEnabled then pcall(function() _G.ToggleAntiFling(true) end) end
    if _G.AntiTrapEnabled then pcall(function() _G.ToggleAntiTrap(true) end) end
    if _G.GodmodeEnabled then pcall(function() _G.ToggleGodmode(true) end) end
    if _G.AntiFlingKeyEnabled then pcall(_G.SetupAntiFlingKeybind) end
    if _G.NoclipEnabled then pcall(function() _G.ToggleNoclip(true) end) end
    if _G.FlyEnabled then pcall(function() _G.ToggleFly(true) end) end
    if _G.EasyGlitch then pcall(function() _G.ToggleEasyGlitch(true) end) end
    if _G.ExtremeFlingEnabled then pcall(function() _G.ToggleExtremeFling(true) end) end
    if _G.AimbotEnabled then pcall(function() _G.ToggleAimbot(true) end) end
    if _G.KnifeAuraEnabled then pcall(function() _G.ToggleKnifeAura(true) end) end
    if _G.HitboxExpanderEnabled then pcall(function() _G.ToggleHitbox(true) end) end
    if _G.GrabKeyEnabled then pcall(_G.SetupGrabKeybind) end
    if _G.WallHopKeyEnabled then pcall(_G.SetupWallHopKeybind) end
    if _G.TriggerbotEnabled then pcall(function() _G.ToggleTriggerbot(true) end) end
    if _G.KnifeHitboxMult and _G.KnifeHitboxMult > 1.001 then pcall(_G.InstallKnifeHitbox) end
    if _G.ShowKnifeHitbox then pcall(function() _G.ToggleKnifeHitboxSphere(true) end) end
    if _G.CrosshairEnabled then pcall(_G.InstallCrosshair) end
    if _G.PerfTextures then pcall(function() _G.PerfStripTextures(true) end) end
    if _G.PerfParticles then pcall(function() _G.PerfStripParticles(true) end) end
    if _G.PerfAnimations then pcall(function() _G.PerfStripAnimations(true) end) end
    if _G.PerfLighting then pcall(function() _G.PerfStripLighting(true) end) end
    if _G.PerfTerrain then pcall(function() _G.PerfStripTerrain(true) end) end
    if _G.SpamFlingEnabled then pcall(function() _G.ToggleSpamFling(true, _G.SpamFlingTarget) end) end

    if _G.CtrlTeleportEnabled then
        _G.KillConn("ctrltp")
        _G.Conns.ctrltp = UIS.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.UserInputType == Enum.UserInputType.MouseButton1 and UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
                local m = UIS:GetMouseLocation()
                local ray = Camera:ViewportPointToRay(m.X, m.Y)
                local rp = RaycastParams.new()
                rp.FilterType = Enum.RaycastFilterType.Exclude
                rp.FilterDescendantsInstances = { LP.Character }
                local hit = workspace:Raycast(ray.Origin, ray.Direction * 5000, rp)
                if hit then
                    local c = LP.Character
                    local root = c and c:FindFirstChild("HumanoidRootPart")
                    if root then root.CFrame = CFrame.new(hit.Position + Vector3.new(0, 3, 0)) end
                end
            end
        end)
    end

    task.delay(1, function()
        if _G.SilentAimMobile then pcall(_G.CreateSilentBtn) end
        if _G.KnifeMobileEnabled then pcall(_G.CreateKnifeBtn) end
        if _G.GrabGunMobile then pcall(_G.CreateGrabBtn) end
        if _G.BombJump and _G.BombJump.MobileButton then pcall(_G.CreateBombBtn) end
        if _G.FlingMurdererMobile then pcall(_G.CreateFlingMBtn) end
        if _G.FlingSheriffMobile then pcall(_G.CreateFlingSBtn) end
        if _G.AimbotMobile then pcall(_G.CreateAimbotBtn) end
        if _G.NoclipMobile then pcall(_G.CreateNoclipBtn) end
        if _G.FlyMobile then pcall(_G.CreateFlyBtn) end
        if _G.SpeedGlitchMobile then pcall(_G.CreateSpeedGlitchBtn) end
        if _G.WallHopMobileEnabled then pcall(_G.CreateWallHopBtn) end
    end)

    if _G.PermanentAnimation and _G.SelectedAnim then
        task.delay(1.5, function()
            if LP.Character then
                local a = _G.SelectedAnim
                pcall(function() _G._doApplyAnimation(a.idle1, a.idle2, a.walk, a.run, a.jump, a.climb, a.fall, a.swimIdle, a.swim) end)
            end
        end)
    end
end

_G.LoadSettings()
_G.ApplyAllSettings()
_G.StartHopMonitor()

task.spawn(function()
    while true do
        task.wait(2)
        pcall(_G.SaveSettings)
    end
end)

task.delay(1, function()
    Library:Notification({
        Name = "Ruthless Hub",
        Description = "Right Control to toggle.",
        Icon = "check",
        Duration = 10,
    })
end)
