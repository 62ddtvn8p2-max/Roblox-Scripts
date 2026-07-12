-- 1. Load the UI Library
local Rayfield = loadstring(game:HttpGet('https://githubusercontent.com'))()

-- 2. Create the Main Window Container
local Window = Rayfield:CreateWindow({
    Name = "Ant War Custom Exploit Hub",
    LoadingTitle = "Initializing Survival Hub...",
    LoadingSubtitle = "by Your Name",
    ConfigurationSaving = {
        Enabled = false
    },
    Discord = {
        Enabled = false
    }
})

-- 3. Create Navigation Tabs
local ExploitTab = Window:CreateTab("God Mode Options", 4483362458)
local CombatTab = Window:CreateTab("Combat Buffs", 4483362458)

-- 4. Set Up Configuration Flags
_G.GodModeWorkarounds = {
    HitboxExpander = false,
    NoClipEnabled = false,
    AutoHealZoneTP = false
}

_G.CombatBuffs = {
    KillAura = false
}

-- =======================================================
-- TAB 1: GOD MODE / SURVIVABILITY FEATURES
-- =======================================================

-- Feature A: Hitbox Expander Toggle
ExploitTab:CreateToggle({
    Name = "Hitbox Expander (Safe Range)",
    CurrentValue = false,
    Callback = function(Value)
        _G.GodModeWorkarounds.HitboxExpander = Value
    end
})

-- Background Loop for Hitbox Expander
task.spawn(function()
    while task.wait(1) do
        if _G.GodModeWorkarounds.HitboxExpander then
            local Players = game:GetService("Players")
            local LocalPlayer = Players.LocalPlayer
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Team ~= LocalPlayer.Team then
                    pcall(function()
                        local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                        if root then
                            root.Size = Vector3.new(12, 12, 12) -- Makes enemy ants massive targets
                            root.CanCollide = false
                        end
                    end)
                end
            end
        end
    end
end)

-- Feature B: NoClip Toggle
ExploitTab:CreateToggle({
    Name = "Wall NoClip (Hide In Dirt)",
    CurrentValue = false,
    Callback = function(Value)
        _G.GodModeWorkarounds.NoClipEnabled = Value
    end
})

-- Background Loop for NoClip
game:GetService("RunService").Stepped:Connect(function()
    local LocalPlayer = game:GetService("Players").LocalPlayer
    if _G.GodModeWorkarounds.NoClipEnabled and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- Feature C: Panic Teleport Toggle
ExploitTab:CreateToggle({
    Name = "Low HP Panic Teleport",
    CurrentValue = false,
    Callback = function(Value)
        _G.GodModeWorkarounds.AutoHealZoneTP = Value
    end
})

-- Background Connection for Panic Teleport
local LocalPlayer = game:GetService("Players").LocalPlayer
local function monitorHealth(char)
    local humanoid = char:WaitForChild("Humanoid")
    humanoid.HealthChanged:Connect(function(currentHealth)
        if _G.GodModeWorkarounds.AutoHealZoneTP and currentHealth < 30 then
            local root = char:FindFirstChild("HumanoidRootPart")
            if root then
                -- Teleports your ant 100 studs straight up into the air out of danger
                root.CFrame = root.CFrame + Vector3.new(0, 100, 0)
            end
        end
    end)
end

if LocalPlayer.Character then monitorHealth(LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(monitorHealth)


-- =======================================================
-- TAB 2: COMBAT BUFFS
-- =======================================================

-- Feature D: Basic Kill Aura (Auto Attack closest targets)
CombatTab:CreateToggle({
    Name = "Auto-Attack Kill Aura",
    CurrentValue = false,
    Callback = function(Value)
        _G.CombatBuffs.KillAura = Value
    end
})

-- Background Loop for Kill Aura
task.spawn(function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    while task.wait(0.1) do
        if _G.CombatBuffs.KillAura then
            -- Simulates a rapid screen click to trigger your ant's weapon/bite tool automatically
            VirtualInputManager:SendMouseButtonEvent(500, 500, 0, true, game, 1)
            VirtualInputManager:SendMouseButtonEvent(500, 500, 0, false, game, 1)
        end
    end
end)


-- 5. Finalize and Launch
Rayfield:Notify({
    Title = "Ant War Hub Online",
    Content = "All pseudo-godmode patches initialized.",
    Duration = 4,
    Image = 4483362458,
})
-- Destroy old menu if it exists to prevent duplication crashes
if game.CoreGui:FindFirstChild("AntWarScreenGui") then
    game.CoreGui.AntWarScreenGui:Destroy()
end

-- 1. Create a Pure Roblox CoreGui (Bypasses external web errors)
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local Toggle1 = Instance.new("TextButton")
local Toggle2 = Instance.new("TextButton")
local Toggle3 = Instance.new("TextButton")

ScreenGui.Name = "AntWarScreenGui"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

-- Style Main Window Panel
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
MainFrame.Position = UDim2.new(0.05, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 220, 0, 250)
MainFrame.Active = true
MainFrame.Draggable = true -- Allows you to drag it around your screen

-- Style Menu Title
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "Ant War Stable Hub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.Font = Enum.Font.SourceSansBold

-- Configuration Variables
_G.HitboxActive = false
_G.NoClipActive = false
_G.KillAuraActive = false

-- Helper function to format basic layout buttons easily
local function createMenuButton(btn, text, positionY, callback)
    btn.Parent = MainFrame
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
    btn.Position = UDim2.new(0.05, 0, 0, positionY)
    btn.Size = UDim2.new(0.9, 0, 0, 45)
    btn.Text = text .. " [OFF]"
    btn.TextColor3 = Color3.fromRGB(255, 100, 100)
    btn.TextSize = 14
    btn.Font = Enum.Font.SourceSans

    btn.MouseButton1Click:Connect(callback)
end

-- Button 1 Action: Hitbox Expander
createMenuButton(Toggle1, "Hitbox Expander", 55, function()
    _G.HitboxActive = not _G.HitboxActive
    if _G.HitboxActive then
        Toggle1.Text = "Hitbox Expander [ON]"
        Toggle1.BackgroundColor3 = Color3.fromRGB(40, 100, 40)
        Toggle1.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        Toggle1.Text = "Hitbox Expander [OFF]"
        Toggle1.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
        Toggle1.TextColor3 = Color3.fromRGB(255, 100, 100)
    end
end)

-- Background Processing Loop for Hitbox
task.spawn(function()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    while task.wait(1) do
        if _G.HitboxActive then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Team ~= LocalPlayer.Team then
                    pcall(function()
                        local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                        if root then
                            root.Size = Vector3.new(12, 12, 12)
                            root.CanCollide = false
                        end
                    end)
                end
            end
        end
    end
end)

-- Button 2 Action: Wall NoClip
createMenuButton(Toggle2, "Wall NoClip", 115, function()
    _G.NoClipActive = not _G.NoClipActive
    if _G.NoClipActive then
        Toggle2.Text = "Wall NoClip [ON]"
        Toggle2.BackgroundColor3 = Color3.fromRGB(40, 100, 40)
        Toggle2.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        Toggle2.Text = "Wall NoClip [OFF]"
        Toggle2.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
        Toggle2.TextColor3 = Color3.fromRGB(255, 100, 100)
    end
end)

-- Background Processing Loop for NoClip
game:GetService("RunService").Stepped:Connect(function()
    local LocalPlayer = game:GetService("Players").LocalPlayer
    if _G.NoClipActive and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetChildren()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- Button 3 Action: Auto Attack Clicker
createMenuButton(Toggle3, "Auto Attack", 175, function()
    _G.KillAuraActive = not _G.KillAuraActive
    if _G.KillAuraActive then
        Toggle3.Text = "Auto Attack [ON]"
        Toggle3.BackgroundColor3 = Color3.fromRGB(40, 100, 40)
        Toggle3.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        Toggle3.Text = "Auto Attack [OFF]"
        Toggle3.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
        Toggle3.TextColor3 = Color3.fromRGB(255, 100, 100)
    end
end)

-- Background Processing Loop for Auto Attack
task.spawn(function()
    local VirtualInputManager = game:GetService("VirtualInputManager")
    while task.wait(0.1) do
        if _G.KillAuraActive then
            VirtualInputManager:SendMouseButtonEvent(500, 500, 0, true, game, 1)
            VirtualInputManager:SendMouseButtonEvent(500, 500, 0, false, game, 1)
        end
    end
end)
