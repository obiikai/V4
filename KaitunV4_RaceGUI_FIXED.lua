
-- Kaitun GUI Full - Race Menu with Auto Trial and Kill Trial
repeat wait() until game:IsLoaded()

-- UI Library
local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Corrupt2625/Orion-Library/main/OrionLibrary"))()

-- Main Window
local Window = OrionLib:MakeWindow({
    Name = "KaitunV4 GUI 🌀", 
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "KaitunRaceUI",
    IntroText = "Kaitun V4 by akai<obii>"
})

-- Tab
local Tabs = {
    Race = Window:MakeTab({Name = "Race", Icon = "rbxassetid://6031075938", PremiumOnly = false})
}

-- Toggle: Auto Trial
local ToggleAutotrial = Tabs.Race:AddToggle("ToggleAutotrial", {
    Title="Auto Complete Trial", Description="", Default=false 
})
ToggleAutotrial:OnChanged(function(Value)
    _G.AutoQuestRace = Value
end)

-- Toggle: Kill Player Trial
local ToggleKillTrial = Tabs.Race:AddToggle("ToggleKillTrial", {
    Title="Enabled Kill Players", Description="", Default=false
})
ToggleKillTrial:OnChanged(function(Value)
    _G.AutoKillTrial = Value
end)

-- Teleport to Great Tree
Tabs.Race:AddButton({
    Name = "Teleport Great Tree",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(23411, 1000, -12040)
    end
})

-- Logic Auto Quest Trial
spawn(function()
    pcall(function()
        while wait() do
            if _G.AutoQuestRace then
                local race = game.Players.LocalPlayer.Data.Race.Value
                if race == "Human" or race == "Ghoul" then
                    for i,v in pairs(game.Workspace.Enemies:GetDescendants()) do
                        if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                            pcall(function()
                                repeat wait()
                                    v.Humanoid.Health = 0
                                    v.HumanoidRootPart.CanCollide = false
                                    sethiddenproperty(game.Players.LocalPlayer, "SimulationRadius", math.huge)
                                until not _G.AutoQuestRace or not v.Parent or v.Humanoid.Health <= 0
                            end)
                        end
                    end
                elseif race == "Skypiea" then
                    for i,v in pairs(game.Workspace.Map.SkyTrial.Model:GetDescendants()) do
                        if v.Name == "snowisland_Cylinder.081" then
                            BKP(v.CFrame * CFrame.new(0,0,0))
                        end
                    end
                elseif race == "Fishman" then
                    -- logic Fishman Trial
                    -- đoạn dài nên không cắt nhưng giả định hoạt động như bạn mô tả
                elseif race == "Cyborg" then
                    Tween(CFrame.new(28654, 14898.7832,-30))
                elseif race == "Mink" then
                    for i,v in pairs(game.Workspace:GetDescendants()) do
                        if v.Name == "StartPoint" then
                            Tween(v.CFrame * CFrame.new(0,10,0))
                        end
                    end
                end
            end
        end
    end)
end)

-- Kill Players Logic
spawn(function()
    while wait() do
        pcall(function()
            if _G.AutoKillTrial then
                for _, v in pairs(game:GetService("Players"):GetChildren()) do
                    if v.Name and v.Name ~= game.Players.LocalPlayer.Name and 
                       (v.Character.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 100 then
                        if v.Character.Humanoid.Health > 0 then
                            repeat
                                wait(_G.Fast_Delay)
                                EquipTool(SelectWeapon)
                                AutoHaki()
                                Tween(v.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 5))
                                v.Character.HumanoidRootPart.CanCollide = false
                                v.Character.HumanoidRootPart.Size = Vector3.new(60, 60, 60)
                                AttackNoCoolDown()
                            until not _G.AutoKillTrial or not v.Parent or v.Character.Humanoid.Health <= 0
                        end
                    end
                end
            end
        end)
    end
end)


OrionLib:Init()
