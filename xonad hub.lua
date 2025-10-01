local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- 🌟 Variáveis Globais
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

-- Estados das funções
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

-- Valores configuráveis
local walkSpeedValue = 16
local flySpeed = 50

-- 🌟 Criação da Janela
local Window = Rayfield:CreateWindow({
    Name = "Big Hub | Murder Mystery 2",
    Icon = 0,
    LoadingTitle = "xonad hub Loading...",
    LoadingSubtitle = "best script",
    ShowText = "xonad Hub MM2",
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

-- 🌟 Criando Tabs
local MainTab = Window:CreateTab("Main", 4483362458)
local AutoTab = Window:CreateTab("Auto", 4483362458)
local VisualTab = Window:CreateTab("Visual", 4483362458)
local TeleportTab = Window:CreateTab("Teleport", 4483362458)

-- 🌟 Notificação Inicial
Rayfield:Notify({
    Title = "Big Hub MM2",
    Content = "Interface carregada com sucesso!",
    Duration = 5,
    Image = 4483362458,
})

-- 🌟 FUNÇÕES AUXILIARES

-- Função para obter papel do jogador
local function getPlayerRole(player)
    if player.Character and player.Character:FindFirstChild("Knife") then
        return "Murder"
    elseif player.Character and player.Character:FindFirstChild("Gun") then
        return "Sheriff"
    else
        return "Innocent"
    end
end

-- Função para expandir hitbox
local function expandHitbox(character, size)
    if character and character:FindFirstChild("HumanoidRootPart") then
        local hrp = character.HumanoidRootPart
        hrp.Size = Vector3.new(size, size, size)
        hrp.Transparency = 0.7
        hrp.CanCollide = false
    end
end

-- Função para teleportar
local function teleportTo(position)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(position)
    end
end

-- Função para criar ESP
local function createESP(player, color)
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local highlight = Instance.new("Highlight")
        highlight.FillColor = color
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        highlight.Parent = player.Character
        highlight.Name = "BigHubESP"
    end
end

-- Função para remover ESP
local function removeESP(player)
    if player.Character and player.Character:FindFirstChild("BigHubESP") then
        player.Character.BigHubESP:Destroy()
    end
end

-- 🌟 TAB MAIN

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
                if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    player.Character.HumanoidRootPart.Size = Vector3.new(2, 2, 1)
                    player.Character.HumanoidRootPart.Transparency = 1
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

-- 🌟 TAB AUTO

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

-- 🌟 TAB VISUAL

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

-- 🌟 TAB TELEPORT

local TeleportSection = TeleportTab:CreateSection("Teleport Features")

local TeleportGunButton = TeleportTab:CreateButton({
    Name = "Teleport to Gun",
    Callback = function()
        local gun = Workspace:FindFirstChild("GunDrop")
        if gun and gun:FindFirstChild("Handle") then
            teleportTo(gun.Handle.Position)
            Rayfield:Notify({
                Title = "Teleport",
                Content = "Teleportado para a arma!",
                Duration = 3,
            })
        else
            Rayfield:Notify({
                Title = "Erro",
                Content = "Arma não encontrada no mapa!",
                Duration = 3,
            })
        end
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

-- Atualizar lista de jogadores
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

-- 🌟 LOOPS PRINCIPAIS

-- Loop de Auto Shoot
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

-- Loop de Auto Knife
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

-- Loop de Auto Collect Coins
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

-- Loop de Infinite Jump
game:GetService("UserInputService").JumpRequest:Connect(function()
    if infiniteJumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- Loop de Fly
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

-- Loop de atualização de roles
spawn(function()
    while wait(1) do
        local murderName = "N/A"
        local sheriffName = "N/A"
        
        for _, player in pairs(Players:GetPlayers()) do
            local role = getPlayerRole(player)
            if role == "Murder" then
                murderName = player.Name
                if espMurder then
                    removeESP(player)
                    createESP(player, Color3.fromRGB(255, 0, 0))
                end
            elseif role == "Sheriff" then
                sheriffName = player.Name
                if espSheriff then
                    removeESP(player)
                    createESP(player, Color3.fromRGB(0, 0, 255))
                end
            end
        end
        
        RoleStatusParagraph:Set({
            Title = "Role & Status",
            Content = "Murder: " .. murderName .. " | Sheriff: " .. sheriffName
        })
    end
end)

print("Big Hub MM2 carregado com sucesso!")
