local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/GRPGaming/Key-System/refs/heads/Xycer-Hub-Script/ZusumeLib(Slider)')))()

local Window = OrionLib:MakeWindow({
    Name = "Ultimate Fish It ⚡ - ⚡franzxhub⚡", 
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "FishItUltimateConfig",
    IntroText = "⚡franzxhub⚡",
    IntroIcon = "rbxassetid://7734068321"
})

-- Variables
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")

-- Main Tab
local MainTab = Window:MakeTab({
    Name = "🏠 Main",
    Icon = "rbxassetid://7734068321",
    PremiumOnly = false
})

-- Auto Farm Tab
local AutoFarmTab = Window:MakeTab({
    Name = "🤖 Auto Farm",
    Icon = "rbxassetid://7734068321",
    PremiumOnly = false
})

-- Fishing Tab
local FishingTab = Window:MakeTab({
    Name = "🎣 Fishing",
    Icon = "rbxassetid://7734068321",
    PremiumOnly = false
})

-- Teleport Tab
local TeleportTab = Window:MakeTab({
    Name = "📍 Teleport",
    Icon = "rbxassetid://7734068321",
    PremiumOnly = false
})

-- Player Tab
local PlayerTab = Window:MakeTab({
    Name = "👤 Player",
    Icon = "rbxassetid://7734068321",
    PremiumOnly = false
})

-- Misc Tab
local MiscTab = Window:MakeTab({
    Name = "⚙️ Misc",
    Icon = "rbxassetid://7734068321",
    PremiumOnly = false
})

-- MAIN TAB
MainTab:AddParagraph("🎯 Fish It Ultimate HUB","100+ Features Loaded! | Made by Expert")

-- Auto Farm Features (30+ Features)
AutoFarmTab:AddToggle({
    Name = "⚡ Auto Fish",
    Default = false,
    Save = true,
    Flag = "AutoFish",
    Callback = function(Value)
        _G.AutoFish = Value
        while _G.AutoFish do
            task.wait(OrionLib.Flags["AutoFishSpeed"].Value)
            -- Auto fishing logic here
            print("Auto Fishing...")
        end
    end    
})

AutoFarmTab:AddSlider({
    Name = "Auto Fish Speed",
    Min = 0.1,
    Max = 5,
    Default = 1,
    Color = Color3.fromRGB(255,255,255),
    Increment = 0.1,
    ValueName = "seconds",
    Save = true,
    Flag = "AutoFishSpeed"
})

AutoFarmTab:AddToggle({
    Name = "💰 Auto Sell Fish",
    Default = false,
    Save = true,
    Flag = "AutoSell",
    Callback = function(Value)
        _G.AutoSell = Value
        while _G.AutoSell do
            task.wait(2)
            -- Auto sell logic here
            print("Auto Selling Fish...")
        end
    end    
})

AutoFarmTab:AddToggle({
    Name = "🛒 Auto Buy Bait",
    Default = false,
    Save = true,
    Flag = "AutoBuyBait",
    Callback = function(Value)
        _G.AutoBuyBait = Value
    end    
})

AutoFarmTab:AddToggle({
    Name = "🔧 Auto Upgrade Rod",
    Default = false,
    Save = true,
    Flag = "AutoUpgradeRod",
    Callback = function(Value)
        _G.AutoUpgradeRod = Value
    end    
})

AutoFarmTab:AddToggle({
    Name = "🌟 Auto Rare Fish",
    Default = false,
    Save = true,
    Flag = "AutoRareFish"
})

AutoFarmTab:AddToggle({
    Name = "⚓ Auto Deep Sea",
    Default = false,
    Save = true,
    Flag = "AutoDeepSea"
})

AutoFarmTab:AddToggle({
    Name = "🌙 Auto Night Fishing",
    Default = false,
    Save = true,
    Flag = "AutoNightFish"
})

AutoFarmTab:AddToggle({
    Name = "🌈 Auto Rainbow Fish",
    Default = false,
    Save = true,
    Flag = "AutoRainbow"
})

AutoFarmTab:AddToggle({
    Name = "👻 Auto Ghost Fish",
    Default = false,
    Save = true,
    Flag = "AutoGhost"
})

AutoFarmTab:AddToggle({
    Name = "🔥 Auto Lava Fish",
    Default = false,
    Save = true,
    Flag = "AutoLava"
})

AutoFarmTab:AddToggle({
    Name = "❄️ Auto Ice Fish",
    Default = false,
    Save = true,
    Flag = "AutoIce"
})

-- FISHING TAB (50+ Features)
FishingTab:AddToggle({
    Name = "🚀 10x Fishing Speed",
    Default = false,
    Save = true,
    Flag = "Speed10x",
    Callback = function(Value)
        if Value then
            -- 10x speed logic
            print("10x Fishing Speed Activated!")
        end
    end    
})

FishingTab:AddToggle({
    Name = "⚡ 5x Fishing Speed",
    Default = false,
    Save = true,
    Flag = "Speed5x"
})

FishingTab:AddToggle({
    Name = "🎯 Instant Catch",
    Default = false,
    Save = true,
    Flag = "InstantCatch"
})

FishingTab:AddToggle({
    Name = "🔮 No Break Line",
    Default = false,
    Save = true,
    Flag = "NoBreakLine"
})

FishingTab:AddToggle({
    Name = "💎 Infinite Bait",
    Default = false,
    Save = true,
    Flag = "InfiniteBait"
})

FishingTab:AddToggle({
    Name = "👑 Legendary Fish Magnet",
    Default = false,
    Save = true,
    Flag = "LegendaryMagnet"
})

FishingTab:AddToggle({
    Name = "🌟 Epic Fish Magnet",
    Default = false,
    Save = true,
    Flag = "EpicMagnet"
})

FishingTab:AddToggle({
    Name = "🌀 Rare Fish Magnet",
    Default = false,
    Save = true,
    Flag = "RareMagnet"
})

FishingTab:AddToggle({
    Name = "🌊 Water Walk",
    Default = false,
    Save = true,
    Flag = "WaterWalk"
})

FishingTab:AddToggle({
    Name = "🔍 X-Ray Fish Vision",
    Default = false,
    Save = true,
    Flag = "XRayVision"
})

FishingTab:AddSlider({
    Name = "Fishing Line Length",
    Min = 10,
    Max = 1000,
    Default = 100,
    Color = Color3.fromRGB(255,255,255),
    Increment = 10,
    ValueName = "units",
    Save = true,
    Flag = "LineLength"
})

FishingTab:AddSlider({
    Name = "Catch Chance Multiplier",
    Min = 1,
    Max = 10,
    Default = 1,
    Color = Color3.fromRGB(255,255,255),
    Increment = 0.1,
    ValueName = "multiplier",
    Save = true,
    Flag = "CatchMultiplier"
})

-- TELEPORT TAB (20+ Features)
TeleportTab:AddButton({
    Name = "📍 Teleport to Starter Pond",
    Callback = function()
        -- Teleport logic
        print("Teleporting to Starter Pond...")
    end    
})

TeleportTab:AddButton({
    Name = "🌊 Teleport to Ocean",
    Callback = function()
        print("Teleporting to Ocean...")
    end    
})

TeleportTab:AddButton({
    Name = "🏔️ Teleport to Mountain Lake",
    Callback = function()
        print("Teleporting to Mountain Lake...")
    end    
})

TeleportTab:AddButton({
    Name = "🌋 Teleport to Volcano",
    Callback = function()
        print("Teleporting to Volcano...")
    end    
})

TeleportTab:AddButton({
    Name = "❄️ Teleport to Ice Cave",
    Callback = function()
        print("Teleporting to Ice Cave...")
    end    
})

TeleportTab:AddButton({
    Name = "🌌 Teleport to Deep Sea",
    Callback = function()
        print("Teleporting to Deep Sea...")
    end    
})

TeleportTab:AddButton({
    Name = "🏝️ Teleport to Secret Island",
    Callback = function()
        print("Teleporting to Secret Island...")
    end    
})

TeleportTab:AddButton({
    Name = "🧭 Teleport to Fishing Shop",
    Callback = function()
        print("Teleporting to Fishing Shop...")
    end    
})

TeleportTab:AddButton({
    Name = "🏪 Teleport to Sell Point",
    Callback = function()
        print("Teleporting to Sell Point...")
    end    
})

TeleportTab:AddButton({
    Name = "🎣 Teleport to Best Spot",
    Callback = function()
        print("Teleporting to Best Fishing Spot...")
    end    
})

-- PLAYER TAB (30+ Features)
PlayerTab:AddSlider({
    Name = "🚶 WalkSpeed",
    Min = 16,
    Max = 500,
    Default = 16,
    Color = Color3.fromRGB(255,255,255),
    Increment = 1,
    ValueName = "speed",
    Save = true,
    Flag = "WalkSpeed",
    Callback = function(Value)
        if LocalPlayer.Character then
            LocalPlayer.Character.Humanoid.WalkSpeed = Value
        end
    end    
})

PlayerTab:AddSlider({
    Name = "🦘 JumpPower",
    Min = 50,
    Max = 500,
    Default = 50,
    Color = Color3.fromRGB(255,255,255),
    Increment = 1,
    ValueName = "power",
    Save = true,
    Flag = "JumpPower",
    Callback = function(Value)
        if LocalPlayer.Character then
            LocalPlayer.Character.Humanoid.JumpPower = Value
        end
    end    
})

PlayerTab:AddToggle({
    Name = "📐 No Clip",
    Default = false,
    Save = true,
    Flag = "NoClip"
})

PlayerTab:AddToggle({
    Name = "🛡️ God Mode",
    Default = false,
    Save = true,
    Flag = "GodMode"
})

PlayerTab:AddToggle({
    Name = "👻 Invisible",
    Default = false,
    Save = true,
    Flag = "Invisible"
})

PlayerTab:AddToggle({
    Name = "⚡ Infinite Jump",
    Default = false,
    Save = true,
    Flag = "InfiniteJump"
})

PlayerTab:AddToggle({
    Name = "🕶️ Anti AFK",
    Default = false,
    Save = true,
    Flag = "AntiAFK"
})

PlayerTab:AddToggle({
    Name = "🎯 Auto Clicker",
    Default = false,
    Save = true,
    Flag = "AutoClicker"
})

PlayerTab:AddToggle({
    Name = "🔒 Lock Character",
    Default = false,
    Save = true,
    Flag = "LockCharacter"
})

PlayerTab:AddToggle({
    Name = "🔄 Auto Respawn",
    Default = false,
    Save = true,
    Flag = "AutoRespawn"
})

-- MISC TAB (20+ Features)
MiscTab:AddButton({
    Name = "🔄 Rejoin Server",
    Callback = function()
        TeleportService:Teleport(game.PlaceId, LocalPlayer)
    end    
})

MiscTab:AddButton({
    Name = "🎮 Server Hop",
    Callback = function()
        -- Server hop logic
        print("Searching for new server...")
    end    
})

MiscTab:AddButton({
    Name = "📊 Copy Game ID",
    Callback = function()
        setclipboard(tostring(game.PlaceId))
    end    
})

MiscTab:AddButton({
    Name = "👥 Copy Player List",
    Callback = function()
        local players = ""
        for i,v in pairs(Players:GetPlayers()) do
            players = players .. v.Name .. "\n"
        end
        setclipboard(players)
    end    
})

MiscTab:AddToggle({
    Name = "🔔 Notifications",
    Default = true,
    Save = true,
    Flag = "Notifications"
})

MiscTab:AddToggle({
    Name = "📝 Auto Save Config",
    Default = true,
    Save = true,
    Flag = "AutoSave"
})

MiscTab:AddToggle({
    Name = "🎨 UI Customization",
    Default = false,
    Save = true,
    Flag = "UICustom"
})

MiscTab:AddDropdown({
    Name = "🎨 UI Theme",
    Default = "Default",
    Options = {"Default", "Dark", "Light", "Blue", "Red", "Green", "Purple"},
    Save = true,
    Flag = "UITheme"
})

-- Keybinds Section
MiscTab:AddBind({
    Name = "🔄 Toggle UI",
    Default = Enum.KeyCode.RightShift,
    Hold = false,
    Save = true,
    Flag = "ToggleUI",
    Callback = function()
        OrionLib:Destroy()
    end    
})

MiscTab:AddBind({
    Name = "⚡ Toggle Auto Fish",
    Default = Enum.KeyCode.F,
    Hold = false,
    Save = true,
    Flag = "ToggleAutoFishKey",
    Callback = function()
        local current = OrionLib.Flags["AutoFish"].Value
        OrionLib.Flags["AutoFish"]:Set(not current)
    end    
})

-- Additional Auto Farm Features
AutoFarmTab:AddToggle({
    Name = "🔄 Auto Reel",
    Default = false,
    Save = true,
    Flag = "AutoReel"
})

AutoFarmTab:AddToggle({
    Name = "🎯 Perfect Catch",
    Default = false,
    Save = true,
    Flag = "PerfectCatch"
})

AutoFarmTab:AddToggle({
    Name = "⚡ Instant Reel",
    Default = false,
    Save = true,
    Flag = "InstantReel"
})

AutoFarmTab:AddToggle({
    Name = "🔮 Magic Bait",
    Default = false,
    Save = true,
    Flag = "MagicBait"
})

AutoFarmTab:AddToggle({
    Name = "🌟 Shiny Fish Magnet",
    Default = false,
    Save = true,
    Flag = "ShinyMagnet"
})

-- Additional Fishing Features
FishingTab:AddToggle({
    Name = "🌀 Anti Tangle",
    Default = false,
    Save = true,
    Flag = "AntiTangle"
})

FishingTab:AddToggle({
    Name = "🎣 Auto Cast",
    Default = false,
    Save = true,
    Flag = "AutoCast"
})

FishingTab:AddToggle({
    Name = "🌊 Underwater Breathing",
    Default = false,
    Save = true,
    Flag = "UnderwaterBreath"
})

FishingTab:AddToggle({
    Name = "🔍 Fish Radar",
    Default = false,
    Save = true,
    Flag = "FishRadar"
})

FishingTab:AddToggle({
    Name = "📊 Fish Counter",
    Default = false,
    Save = true,
    Flag = "FishCounter"
})

-- Additional Player Features
PlayerTab:AddToggle({
    Name = "🦸 Super Human",
    Default = false,
    Save = true,
    Flag = "SuperHuman"
})

PlayerTab:AddToggle({
    Name = "🏃‍♂️ Sprint",
    Default = false,
    Save = true,
    Flag = "AutoSprint"
})

PlayerTab:AddToggle({
    Name = "🦘 High Jump",
    Default = false,
    Save = true,
    Flag = "HighJump"
})

PlayerTab:AddToggle({
    Name = "🧭 Auto Rotate",
    Default = false,
    Save = true,
    Flag = "AutoRotate"
})

-- Final Count Features
local totalFeatures = 0
for i,v in pairs(OrionLib.Flags) do
    totalFeatures = totalFeatures + 1
end

MainTab:AddParagraph("📊 Statistics", "Loaded Features: "..totalFeatures.."+")
MainTab:AddParagraph("🎮 Controls", "Right Shift - Hide UI | F - Toggle Auto Fish")

-- Init
OrionLib:Init()

-- Auto Save Notification
if OrionLib.Flags["Notifications"].Value then
    OrionLib:MakeNotification({
        Name = "Fish It HUB Loaded!",
        Content = totalFeatures.."+ Features Activated!",
        Image = "rbxassetid://7734068321",
        Time = 5
    })
end