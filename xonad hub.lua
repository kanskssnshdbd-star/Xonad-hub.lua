local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local autoShootSheriff = false
local autoShootMurder = false
local autoKnife = false
local autoKillMurder = false
local autoCollectCoins = false
local autoSafeZone = false
local espEnabled = false
local espMurder = false
local espSheriff = false
local walkSpeedEnabled = false
local infiniteJumpEnabled = false
local flyEnabled = false
local hitboxExpanded = false

local walkSpeedValue = 16
local flySpeed = 50

local Window = Rayfield:CreateWindow({
    Name = "xonad Hub| Murder Mystery 2",
    Icon = 0,
    LoadingTitle = "xonad hub Loading...",
    LoadingSubtitle = "the best script",
    ShowText = "Big Hub MM2",
    Theme = "Amethyst",
    ToggleUIKeybind = "K",
    
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "BigHubConfigs",
        FileName = "BigHubMM2Save"
    },
    
    Discord = {
        Enabled = false,
        Invite = "noinvitelink",
        RememberJoins = true
    },
    
    KeySystem = false,
    KeySettings = {
        Title = "Big Hub MM2",
        Subtitle = "Key System",
        Note = "Coloque aqui o método de pegar a key se quiser",
        FileName = "BigHubKey",
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {"Hello"}
    }
})

local MainTab = Window:CreateTab("Main", 4483362458)
local AutoTab = Window:CreateTab("Auto", 4483362458)
local VisualTab = Window:CreateTab("Visual", 4483362458)
local TeleportTab = Window:CreateTab("Teleport", 4483362458)

Rayfield:Notify({
    Title = "Big Hub MM2",
    Content = "Interface carregada com sucesso!",
    Duration = 5,
    Image = 4483362458,
})

local function getPlayerRole(player)
    if player.Character then
        for _, item in pairs(player.Character:GetChildren()) do
            if item:IsA("Tool") then
                if item.Name:lower():find("knife") then
                    return "Murder"
                elseif item.Name:lower():find("gun") or item.Name:lower():find("revolver") then
                    return "Sheriff"
                end
            end
        end
        
        if player.Backpack then
            for _, item in pairs(player.Backpack:GetChildren()) do
                if item:IsA("Tool") then
                    if item.Name:lower():find("knife") then
                        return "Murder"
                    elseif item.Name:lower():find("gun") or item.Name:lower():find("revolver") then
                        return "Sheriff"
                    end
                end
            end
        end
    end
    return "Innocent"
end

local function expandHitbox(character, size)
    if character then
        for _, part in pairs(character:GetChildren()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                part.Size = Vector3.new(size, size, size)
                part.Transparency = 0.7
                part.CanCollide = false
                part.Massless = true
            end
        end
        
        if character:FindFirstChild("Head") then
            character.Head.Size = Vector3.new(size, size, size)
            character.Head.Transparency = 0.7
            character.Head.CanCollide = false
            character.Head.Massless = true
        end
    end
end

local function teleportTo(position)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(position)
    end
end

local function createESP(player, color)
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local highlight = Instance.new("Highlight")
        highlight.FillColor = color
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        highlight.Parent = player.Character
        highlight.Name = "BigHubESP"
    end
end

local function removeESP(player)
    if player.Character and player.Character:FindFirstChild("BigHubESP") then
        player.Character.BigHubESP:Destroy()
    end
end

local MainSection = MainTab:CreateSection("Combat Features")

local HitboxSlider = MainTab:CreateSlider({
    Name = "Hitbox Size",
    Range = {1, 20},
    Increment = 1,
    Suffix = "x",
    CurrentValue = 5,
    Flag = "HitboxSize",
    Callback = function(Value)
        if hitboxExpanded then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    expandHitbox(player.Character, Value)
                end
            end
        end
    end,
})

local HitboxToggle = MainTab:CreateToggle({
    Name = "Expand Hitbox",
    CurrentValue = false,
    Flag = "HitboxToggle",
    Callback = function(Value)
        hitboxExpanded = Value
        if Value then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    expandHitbox(player.Character, Rayfield.Flags.HitboxSize.CurrentValue)
                end
            end
        else
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    for _, part in pairs(player.Character:GetChildren()) do
                        if part:IsA("BasePart") then
                            if part.Name == "Head" then
                                part.Size = Vector3.new(2, 1, 1)
                            elseif part.Name == "Torso" or part.Name == "UpperTorso" then
                                part.Size = Vector3.new(2, 2, 1)
                            elseif part.Name == "HumanoidRootPart" then
                                part.Size = Vector3.new(2, 2, 1)
                            end
                            part.Transparency = 0
                            part.CanCollide = false
                        end
                    end
                end
            end
        end
    end,
})

local AutoShootSheriffToggle = MainTab:CreateToggle({
    Name = "Auto Shoot Sheriff",
    CurrentValue = false,
    Flag = "AutoShootSheriff",
    Callback = function(Value)
        autoShootSheriff = Value
    end,
})

local AutoShootMurderToggle = MainTab:CreateToggle({
    Name = "Auto Shoot Murder",
    CurrentValue = false,
    Flag = "AutoShootMurder",
    Callback = function(Value)
        autoShootMurder = Value
    end,
})

local AutoSection = AutoTab:CreateSection("Automation Features")

local AutoKnifeToggle = AutoTab:CreateToggle({
    Name = "Auto Knife (Murder)",
    CurrentValue = false,
    Flag = "AutoKnife",
    Callback = function(Value)
        autoKnife = Value
    end,
})

local AutoKillMurderToggle = AutoTab:CreateToggle({
    Name = "Auto Kill Murder",
    CurrentValue = false,
    Flag = "AutoKillMurder",
    Callback = function(Value)
        autoKillMurder = Value
    end,
})

local AutoCollectCoinsToggle = AutoTab:CreateToggle({
    Name = "Auto Collect Coins",
    CurrentValue = false,
    Flag = "AutoCollectCoins",
    Callback = function(Value)
        autoCollectCoins = Value
    end,
})

local AutoPickupGunToggle = AutoTab:CreateToggle({
    Name = "Auto Pickup Gun",
    CurrentValue = false,
    Flag = "AutoPickupGun",
    Callback = function(Value)
        _G.autoPickupGun = Value
    end,
})

local AutoRunToggle = AutoTab:CreateToggle({
    Name = "Auto Run From Murder",
    CurrentValue = false,
    Flag = "AutoRun",
    Callback = function(Value)
        _G.autoRunFromMurder = Value
    end,
})

local AutoSheriffToggle = AutoTab:CreateToggle({
    Name = "Auto Shoot When Sheriff",
    CurrentValue = false,
    Flag = "AutoSheriff",
    Callback = function(Value)
        _G.autoSheriffShoot = Value
    end,
})

local AutoSafeZoneToggle = AutoTab:CreateToggle({
    Name = "Auto Safe Zone",
    CurrentValue = false,
    Flag = "AutoSafeZone",
    Callback = function(Value)
        autoSafeZone = Value
        if Value then
            teleportTo(Vector3.new(0, 100, 0))
        end
    end,
})

local VisualSection = VisualTab:CreateSection("Visual Features")

local ESPToggle = VisualTab:CreateToggle({
    Name = "ESP All Players",
    CurrentValue = false,
    Flag = "ESPToggle",
    Callback = function(Value)
        espEnabled = Value
        if Value then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    createESP(player, Color3.fromRGB(255, 0, 0))
                end
            end
        else
            for _, player in pairs(Players:GetPlayers()) do
                removeESP(player)
            end
        end
    end,
})

local ESPMurderToggle = VisualTab:CreateToggle({
    Name = "ESP Murder",
    CurrentValue = false,
    Flag = "ESPMurder",
    Callback = function(Value)
        espMurder = Value
    end,
})

local ESPSheriffToggle = VisualTab:CreateToggle({
    Name = "ESP Sheriff",
    CurrentValue = false,
    Flag = "ESPSheriff",
    Callback = function(Value)
        espSheriff = Value
    end,
})

local RoleStatusParagraph = VisualTab:CreateParagraph({
    Title = "Role & Status",
    Content = "Murder: N/A | Sheriff: N/A"
})

local WalkSpeedSlider = VisualTab:CreateSlider({
    Name = "Walk Speed",
    Range = {16, 200},
    Increment = 1,
    Suffix = " Speed",
    CurrentValue = 16,
    Flag = "WalkSpeed",
    Callback = function(Value)
        walkSpeedValue = Value
        if walkSpeedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = Value
        end
    end,
})

local WalkSpeedToggle = VisualTab:CreateToggle({
    Name = "Walk Speed",
    CurrentValue = false,
    Flag = "WalkSpeedToggle",
    Callback = function(Value)
        walkSpeedEnabled = Value
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            if Value then
                LocalPlayer.Character.Humanoid.WalkSpeed = walkSpeedValue
            else
                LocalPlayer.Character.Humanoid.WalkSpeed = 16
            end
        end
    end,
})

local InfiniteJumpToggle = VisualTab:CreateToggle({
    Name = "Infinite Jump",
    CurrentValue = false,
    Flag = "InfiniteJump",
    Callback = function(Value)
        infiniteJumpEnabled = Value
    end,
})

local FlyToggle = VisualTab:CreateToggle({
    Name = "Fly",
    CurrentValue = false,
    Flag = "Fly",
    Callback = function(Value)
        flyEnabled = Value
    end,
})

local TeleportSection = TeleportTab:CreateSection("Teleport Features")

local TeleportGunButton = TeleportTab:CreateButton({
    Name = "Teleport to Gun",
    Callback = function()
        local gun = nil
        for _, item in pairs(Workspace:GetDescendants()) do
            if item.Name == "GunDrop" or (item:IsA("Tool") and item.Name:find("Gun")) or item.Name == "Gun" then
                gun = item
                break
            end
        end
        
        if gun then
            local position = gun:IsA("Tool") and gun.Handle.Position or gun:IsA("Part") and gun.Position or gun:FindFirstChild("Handle") and gun.Handle.Position
            if position then
                teleportTo(position)
                Rayfield:Notify({
                    Title = "Teleport",
                    Content = "Teleportado para a arma!",
                    Duration = 3,
                })
                return
            end
        end
        
        Rayfield:Notify({
            Title = "Erro",
            Content = "Arma não encontrada no mapa!",
            Duration = 3,
        })
    end,
})

local PlayerDropdown = TeleportTab:CreateDropdown({
    Name = "Select Player",
    Options = {},
    CurrentOption = {"None"},
    MultipleOptions = false,
    Flag = "PlayerDropdown",
    Callback = function(Option)
    end,
})

local TeleportPlayerButton = TeleportTab:CreateButton({
    Name = "Teleport to Player",
    Callback = function()
        local selectedPlayer = Rayfield.Flags.PlayerDropdown.CurrentOption[1]
        if selectedPlayer and selectedPlayer ~= "None" then
            local player = Players:FindFirstChild(selectedPlayer)
            if player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                teleportTo(player.Character.HumanoidRootPart.Position)
                Rayfield:Notify({
                    Title = "Teleport",
                    Content = "Teleportado para " .. selectedPlayer,
                    Duration = 3,
                })
            end
        end
    end,
})

spawn(function()
    while wait(2) do
        local playerNames = {}
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                table.insert(playerNames, player.Name)
            end
        end
        PlayerDropdown:Refresh(playerNames)
    end
end)

spawn(function()
    while wait(0.5) do
        if hitboxExpanded then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    expandHitbox(player.Character, Rayfield.Flags.HitboxSize.CurrentValue)
                end
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if autoShootSheriff or autoShootMurder then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local role = getPlayerRole(player)
                if (autoShootSheriff and role == "Sheriff") or (autoShootMurder and role == "Murder") then
                    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Gun") then
                        local tool = LocalPlayer.Character:FindFirstChild("Gun")
                        if player.Character:FindFirstChild("Head") then
                        end
                    end
                end
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if autoKnife and LocalPlayer.Character then
        if LocalPlayer.Backpack:FindFirstChild("Knife") and not LocalPlayer.Character:FindFirstChild("Knife") then
            LocalPlayer.Character.Humanoid:EquipTool(LocalPlayer.Backpack.Knife)
        end
        
        if LocalPlayer.Character:FindFirstChild("Knife") then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    teleportTo(player.Character.HumanoidRootPart.Position)
                    wait(0.1)
                end
            end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if autoCollectCoins then
        for _, coin in pairs(Workspace:GetDescendants()) do
            if coin.Name == "Coin" or coin:IsA("Part") and coin.Shape == Enum.PartType.Ball then
                if coin:FindFirstChild("Handle") or coin:IsA("Part") then
                    teleportTo(coin.Position)
                    wait(0.1)
                end
            end
        end
    end
end)

game:GetService("UserInputService").JumpRequest:Connect(function()
    if infiniteJumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

local flying = false
local flyConnection

RunService.Heartbeat:Connect(function()
    if flyEnabled and not flying then
        flying = true
        local character = LocalPlayer.Character
        if character and character:FindFirstChild("HumanoidRootPart") then
            local hrp = character.HumanoidRootPart
            local bg = Instance.new("BodyGyro", hrp)
            local bv = Instance.new("BodyVelocity", hrp)
            
            bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
            bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
            
            flyConnection = RunService.Heartbeat:Connect(function()
                if not flyEnabled then
                    bg:Destroy()
                    bv:Destroy()
                    flying = false
                    if flyConnection then flyConnection:Disconnect() end
                    return
                end
                
                local cam = Workspace.CurrentCamera
                bg.CFrame = cam.CFrame
                bv.Velocity = Vector3.new(0, 0, 0)
                
                if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then
                    bv.Velocity = bv.Velocity + cam.CFrame.LookVector * flySpeed
                end
                if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then
                    bv.Velocity = bv.Velocity - cam.CFrame.LookVector * flySpeed
                end
            end)
        end
    elseif not flyEnabled and flying then
        flying = false
        if flyConnection then
            flyConnection:Disconnect()
        end
    end
end)

spawn(function()
    while wait(1) do
        local murderName = "N/A"
        local sheriffName = "N/A"
        
        for _, player in pairs(Players:GetPlayers()) do
            local role = getPlayerRole(player)
            if role == "Murder" then
                murderName = player.Name
                if espMurder and player.Character then
                    removeESP(player)
                    createESP(player, Color3.fromRGB(255, 0, 0))
                end
            elseif role == "Sheriff" then
                sheriffName = player.Name
                if espSheriff and player.Character then
                    removeESP(player)
                    createESP(player, Color3.fromRGB(0, 0, 255))
                end
            else
                if not espEnabled and player.Character then
                    removeESP(player)
                end
            end
        end
        
        RoleStatusParagraph:Set({
            Title = "Role & Status",
            Content = "Murder: " .. murderName .. " | Sheriff: " .. sheriffName
        })
    end
end)

spawn(function()
    while wait(0.5) do
        if _G.autoPickupGun then
            for _, item in pairs(Workspace:GetDescendants()) do
                if (item.Name == "GunDrop" or item.Name:lower():find("gun")) and item:IsA("Tool") or (item:IsA("Part") and item.Name:lower():find("gun")) then
                    local position = item:IsA("Tool") and item.Handle and item.Handle.Position or item.Position
                    if position then
                        teleportTo(position)
                        wait(0.2)
                        break
                    end
                end
            end
        end
    end
end)

spawn(function()
    while wait(0.1) do
        if _G.autoRunFromMurder and LocalPlayer.Character then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and getPlayerRole(player) == "Murder" then
                    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        local murderPos = player.Character.HumanoidRootPart.Position
                        local myPos = LocalPlayer.Character.HumanoidRootPart.Position
                        local distance = (murderPos - myPos).Magnitude
                        
                        if distance < 30 then
                            local runDirection = (myPos - murderPos).Unit * 50
                            teleportTo(myPos + runDirection)
                        end
                    end
                end
            end
        end
    end
end)

spawn(function()
    while wait(0.1) do
        if _G.autoSheriffShoot and LocalPlayer.Character then
            if getPlayerRole(LocalPlayer) == "Sheriff" then
                for _, player in pairs(Players:GetPlayers()) do
                    if player ~= LocalPlayer and getPlayerRole(player) == "Murder" then
                        if player.Character and player.Character:FindFirstChild("Head") then
                            if LocalPlayer.Character:FindFirstChildOfClass("Tool") then
                                local tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")
                                if tool.Name:lower():find("gun") or tool.Name:lower():find("revolver") then
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end)

print("Big Hub MM2 carregado com sucesso!")
