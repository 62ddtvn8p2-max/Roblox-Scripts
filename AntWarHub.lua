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
