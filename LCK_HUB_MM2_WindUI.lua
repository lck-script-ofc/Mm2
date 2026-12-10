--==============================================================
-- LCK HUB | MURDER MYSTERY 2
-- Interface: WindUI 1.6.56 (menu supplied by the user)
-- Build focado em fazenda de moedas, visuais locais e utilidades.
--==============================================================

local ENV = (getgenv and getgenv()) or _G
if ENV.LCK_MM2_LOADED then
    return
end
ENV.LCK_MM2_LOADED = true

local function releaseGuard()
    ENV.LCK_MM2_LOADED = nil
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local Workspace = workspace
local LocalPlayer = Players.LocalPlayer

local Blue = Color3.fromRGB(0, 140, 255)
local White = Color3.fromRGB(255, 255, 255)
local Dark = Color3.fromRGB(10, 12, 18)

local WindUI, Window
local Connections = {}
local State = {
    FarmEnabled = false,
    FarmSmoothEnabled = false,
    FarmTPEnabled = false,
    FarmMode = "Suave",
    FarmSpeed = 23,
    FarmHeight = -3,
    CoinType = "Coin",
    CoinTypes = { "Coin", "Egg", "BeachBall", "Candy", "SnowToken" },
    CoinAura = false,
    CoinAuraRange = 80,
    AutoReset = false,

    SpeedEnabled = false,
    Speed = 24,
    JumpEnabled = false,
    JumpPower = 70,
    InfiniteJump = false,
    Noclip = false,
    AntiFling = true,

    CoinESP = false,
    PlayerESP = false,
    Crosshair = false,
    FullBright = false,

    RadioId = "",
    RadioVolume = 0.5,
    RadioLoop = false,
}

local function track(connection)
    if connection then
        table.insert(Connections, connection)
    end
    return connection
end

local function notify(title, content, icon)
    pcall(function()
        WindUI:Notify({
            Title = title or "LCK HUB",
            Content = content or "",
            Icon = icon or "info",
            Duration = 2.5,
        })
    end)
end

local function getCharacter()
    local character = LocalPlayer.Character
    if not character then
        character = LocalPlayer.CharacterAdded:Wait()
    end
    return character
end

local function getHumanoid()
    local character = LocalPlayer.Character
    return character and character:FindFirstChildOfClass("Humanoid")
end

local function getRoot()
    local character = LocalPlayer.Character
    return character and character:FindFirstChild("HumanoidRootPart")
end

--==============================================================
-- WINDUI + MENU DO USUÁRIO
--==============================================================
local okUI, uiResult = pcall(function()
    return loadstring(game:HttpGet(
        "https://github.com/Footagesus/WindUI/releases/download/1.6.56/main.lua"
    ))()
end)

if not okUI or not uiResult then
    releaseGuard()
    warn("[LCK HUB] Não foi possível carregar o WindUI: " .. tostring(uiResult))
    return
end

WindUI = uiResult

local okBuild, buildError = pcall(function()
    WindUI:AddTheme({
        Name = "Purple",
        Accent = Color3.fromRGB(160, 32, 240),
        Background = Color3.fromRGB(0, 0, 0),
        Outline = Color3.fromRGB(80, 20, 120),
        Text = Color3.fromRGB(255, 255, 255),
        PlaceholderText = Color3.fromRGB(140, 140, 155),
    })

    Window = WindUI:CreateWindow({
        Title = "LCK HUB | MURDER MYSTERY 2",
        ToggleKey = Enum.KeyCode.RightShift,
        Icon = "eye",
        Size = UDim2.fromOffset(640, 290),
        Transparent = false,
        Theme = "Purple",
        Resizable = true,
        OpenButton = {
            Title = "LCK",
            CornerRadius = UDim.new(1, 0),
            StrokeThickness = 4,
            Enabled = true,
            Draggable = true,
            OnlyMobile = false,
            Color = ColorSequence.new(
                Color3.fromHex("#0A1F44"),
                Color3.fromHex("#1E90FF")
            ),
        },
    })
end)

if not okBuild or not Window then
    releaseGuard()
    warn("[LCK HUB] Erro ao criar o menu: " .. tostring(buildError))
    return
end

local Tabs = {
    Info = Window:Tab({ Title = "Informações", Icon = "info" }),
    Farm = Window:Tab({ Title = "Farm", Icon = "coins" }),
    Visuals = Window:Tab({ Title = "Visuais", Icon = "eye" }),
    Player = Window:Tab({ Title = "Jogador", Icon = "user" }),
    Teleports = Window:Tab({ Title = "Teleporte", Icon = "map-pin" }),
    Radio = Window:Tab({ Title = "Rádio", Icon = "radio" }),
    Emotes = Window:Tab({ Title = "Emotes", Icon = "smile" }),
    Settings = Window:Tab({ Title = "Configurações", Icon = "settings" }),
}

--==============================================================
-- MOEDAS / FARM
--==============================================================
local cachedCoinContainer
local lastCoinScan = 0

local function getCoinContainer()
    local now = os.clock()
    if cachedCoinContainer and cachedCoinContainer.Parent and now - lastCoinScan < 1 then
        return cachedCoinContainer
    end
    lastCoinScan = now
    cachedCoinContainer = nil

    for _, obj in ipairs(Workspace:GetChildren()) do
        if obj:IsA("Model") then
            local container = obj:FindFirstChild("CoinContainer")
            if container and (container:IsA("Folder") or container:IsA("Model")) then
                cachedCoinContainer = container
                break
            end
        end
    end
    if not cachedCoinContainer then
        local fallback = Workspace:FindFirstChild("CoinContainer", true)
        if fallback and (fallback:IsA("Folder") or fallback:IsA("Model")) then
            cachedCoinContainer = fallback
        end
    end
    return cachedCoinContainer
end

local function isCoin(item)
    return item and item:IsA("BasePart") and item:GetAttribute("CoinID") ~= nil
end

local function findNearestCoin(container)
    local root = getRoot()
    if not root or not container then
        return nil, math.huge
    end

    local nearest, nearestDistance = nil, math.huge
    for _, item in ipairs(container:GetChildren()) do
        if isCoin(item) then
            local coinType = tostring(item:GetAttribute("CoinID"))
            if coinType == State.CoinType then
                local distance = (root.Position - item.Position).Magnitude
                if distance < nearestDistance then
                    nearest = item
                    nearestDistance = distance
                end
            end
        end
    end
    return nearest, nearestDistance
end

local currentTween
local function stopFarmTween()
    if currentTween then
        pcall(function() currentTween:Cancel() end)
        currentTween = nil
    end
end

local function farmLoop()
    task.spawn(function()
        while ENV.LCK_MM2_LOADED do
            if State.FarmEnabled then
                local character = LocalPlayer.Character
                local root = character and character:FindFirstChild("HumanoidRootPart")
                local container = getCoinContainer()
                local coin, distance = findNearestCoin(container)

                if root and coin and coin.Parent then
                    local target = CFrame.new(coin.Position + Vector3.new(0, State.FarmHeight, 0))
                    if State.FarmMode == "TP" then
                        root.CFrame = target
                        root.AssemblyLinearVelocity = Vector3.zero
                        root.AssemblyAngularVelocity = Vector3.zero
                        if type(firetouchinterest) == "function" then
                            pcall(firetouchinterest, root, coin, 0)
                            pcall(firetouchinterest, root, coin, 1)
                        end
                        task.wait(1.2)
                    else
                        local moveTime = math.clamp(distance / math.max(State.FarmSpeed, 1), 0.08, 1.4)
                        stopFarmTween()
                        currentTween = TweenService:Create(
                            root,
                            TweenInfo.new(moveTime, Enum.EasingStyle.Linear),
                            { CFrame = target }
                        )
                        currentTween:Play()
                        local started = os.clock()
                        while State.FarmEnabled and State.FarmMode == "Suave"
                            and coin.Parent and os.clock() - started < moveTime do
                            root.AssemblyLinearVelocity = Vector3.zero
                            root.AssemblyAngularVelocity = Vector3.zero
                            task.wait(0.05)
                        end
                        stopFarmTween()
                        task.wait(0.05)
                    end
                else
                    task.wait(0.25)
                end
            else
                stopFarmTween()
                task.wait(0.3)
            end
        end
    end)
end

local function coinAuraLoop()
    task.spawn(function()
        while ENV.LCK_MM2_LOADED do
            if State.CoinAura and type(firetouchinterest) == "function" then
                local root = getRoot()
                local container = getCoinContainer()
                if root and container then
                    local rootPosition = root.Position
                    for _, coin in ipairs(container:GetChildren()) do
                        if isCoin(coin) and (rootPosition - coin.Position).Magnitude <= State.CoinAuraRange then
                            pcall(firetouchinterest, root, coin, 0)
                            pcall(firetouchinterest, root, coin, 1)
                        end
                    end
                end
                task.wait(0.15)
            else
                task.wait(0.5)
            end
        end
    end)
end

local gameplay = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
local coinEvent = gameplay and gameplay:FindFirstChild("Gameplay")
coinEvent = coinEvent and coinEvent:FindFirstChild("CoinCollected")
if coinEvent and coinEvent:IsA("RemoteEvent") then
    track(coinEvent.OnClientEvent:Connect(function(_, current, maximum)
        if State.AutoReset and tonumber(current) and tonumber(maximum)
            and tonumber(current) >= tonumber(maximum) then
            local humanoid = getHumanoid()
            if humanoid then
                humanoid.Health = 0
            end
        end
    end))
end

local farm = Tabs.Farm:Section({ Title = "Coleta de Moedas", Opened = true, Box = true })
local smoothFarmControl, tpFarmControl
smoothFarmControl = farm:Toggle({
    Title = "Auto Farm Suave",
    Desc = "Move o personagem até a moeda mais próxima do tipo selecionado.",
    Value = false,
    Callback = function(enabled)
        State.FarmSmoothEnabled = enabled
        if enabled then
            State.FarmMode = "Suave"
            State.FarmEnabled = true
            if tpFarmControl then pcall(function() tpFarmControl:Set(false) end) end
            notify("LCK HUB", "Auto Farm Suave ativado.", "check")
        elseif State.FarmMode == "Suave" then
            State.FarmEnabled = false
            stopFarmTween()
        end
    end,
})
tpFarmControl = farm:Toggle({
    Title = "Auto Farm TP",
    Desc = "Usa teleporte local para alcançar moedas do tipo selecionado.",
    Value = false,
    Callback = function(enabled)
        State.FarmTPEnabled = enabled
        if enabled then
            State.FarmMode = "TP"
            State.FarmEnabled = true
            if smoothFarmControl then pcall(function() smoothFarmControl:Set(false) end) end
            notify("LCK HUB", "Auto Farm TP ativado.", "check")
        elseif State.FarmMode == "TP" then
            State.FarmEnabled = false
            stopFarmTween()
        end
    end,
})
local coinAuraControl
coinAuraControl = farm:Toggle({
    Title = "Coin Aura",
    Desc = "Tenta coletar moedas que estejam dentro do alcance configurado.",
    Value = false,
    Callback = function(enabled)
        State.CoinAura = enabled
    end,
})
farm:Dropdown({
    Title = "Tipo de moeda",
    Values = State.CoinTypes,
    Value = State.CoinType,
    Callback = function(value)
        State.CoinType = tostring(value)
    end,
})
farm:Slider({
    Title = "Velocidade do Farm Suave",
    Value = { Min = 10, Max = 30, Default = State.FarmSpeed },
    Step = 1,
    Callback = function(value)
        State.FarmSpeed = tonumber(value) or 23
    end,
})
farm:Slider({
    Title = "Altura do Farm",
    Value = { Min = -5, Max = 0, Default = State.FarmHeight },
    Step = 1,
    Callback = function(value)
        State.FarmHeight = tonumber(value) or -3
    end,
})
farm:Slider({
    Title = "Alcance da Coin Aura",
    Value = { Min = 10, Max = 150, Default = State.CoinAuraRange },
    Step = 5,
    Callback = function(value)
        State.CoinAuraRange = tonumber(value) or 80
    end,
})
farm:Toggle({
    Title = "Auto Reset ao encher a bolsa",
    Value = false,
    Callback = function(enabled)
        State.AutoReset = enabled
    end,
})
farm:Button({
    Title = "Parar todos os farms",
    Icon = "square",
    Callback = function()
        State.FarmEnabled = false
        State.FarmSmoothEnabled = false
        State.FarmTPEnabled = false
        if smoothFarmControl then pcall(function() smoothFarmControl:Set(false) end) end
        if tpFarmControl then pcall(function() tpFarmControl:Set(false) end) end
        State.CoinAura = false
        if coinAuraControl then pcall(function() coinAuraControl:Set(false) end) end
        stopFarmTween()
        notify("LCK HUB", "Farms desligados.", "check")
    end,
})

--==============================================================
-- VISUAIS: ESP DE MOEDAS E JOGADORES (SEM DETECÇÃO DE FUNÇÕES)
--==============================================================
local coinEspObjects = {}
local function clearCoinESP()
    for coin, gui in pairs(coinEspObjects) do
        pcall(function() gui:Destroy() end)
        coinEspObjects[coin] = nil
    end
end

local function updateCoinESP()
    if not State.CoinESP then
        clearCoinESP()
        return
    end
    local container = getCoinContainer()
    local found = {}
    if container then
        for _, coin in ipairs(container:GetChildren()) do
            if isCoin(coin) then
                found[coin] = true
                if not coinEspObjects[coin] then
                    local gui = Instance.new("BillboardGui")
                    gui.Name = "LCK_CoinESP"
                    gui.Size = UDim2.fromOffset(105, 28)
                    gui.StudsOffset = Vector3.new(0, 1.5, 0)
                    gui.AlwaysOnTop = false
                    gui.Adornee = coin

                    local label = Instance.new("TextLabel")
                    label.BackgroundColor3 = Dark
                    label.BackgroundTransparency = 0.2
                    label.Size = UDim2.fromScale(1, 1)
                    label.Font = Enum.Font.GothamBold
                    label.TextSize = 12
                    label.TextColor3 = Blue
                    label.Text = tostring(coin:GetAttribute("CoinID"))
                    label.Parent = gui

                    local corner = Instance.new("UICorner")
                    corner.CornerRadius = UDim.new(0, 6)
                    corner.Parent = label
                    gui.Parent = coin
                    coinEspObjects[coin] = gui
                end
            end
        end
    end
    for coin, gui in pairs(coinEspObjects) do
        if not found[coin] or not coin.Parent then
            pcall(function() gui:Destroy() end)
            coinEspObjects[coin] = nil
        end
    end
end

task.spawn(function()
    while ENV.LCK_MM2_LOADED do
        pcall(updateCoinESP)
        task.wait(0.6)
    end
end)

local function clearPlayerESP()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            for _, obj in ipairs(player.Character:GetDescendants()) do
                if obj.Name == "LCK_PlayerESP" or obj.Name == "LCK_PlayerTag" then
                    pcall(function() obj:Destroy() end)
                end
            end
        end
    end
end

local function updatePlayerESP()
    if not State.PlayerESP then
        clearPlayerESP()
        return
    end
    local myRoot = getRoot()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local character = player.Character
            local root = character:FindFirstChild("HumanoidRootPart")
            local head = character:FindFirstChild("Head")
            if root and not character:FindFirstChild("LCK_PlayerESP") then
                local highlight = Instance.new("Highlight")
                highlight.Name = "LCK_PlayerESP"
                highlight.Adornee = character
                highlight.FillColor = Blue
                highlight.OutlineColor = White
                highlight.FillTransparency = 0.82
                highlight.OutlineTransparency = 0.15
                highlight.DepthMode = Enum.HighlightDepthMode.Occluded
                highlight.Parent = character
            end
            if head and myRoot and not head:FindFirstChild("LCK_PlayerTag") then
                local gui = Instance.new("BillboardGui")
                gui.Name = "LCK_PlayerTag"
                gui.Adornee = head
                gui.Size = UDim2.fromOffset(170, 24)
                gui.StudsOffset = Vector3.new(0, 2, 0)
                gui.AlwaysOnTop = false
                local label = Instance.new("TextLabel")
                label.BackgroundTransparency = 1
                label.Size = UDim2.fromScale(1, 1)
                label.Font = Enum.Font.GothamBold
                label.TextSize = 12
                label.TextColor3 = White
                label.TextStrokeTransparency = 0.35
                label.Parent = gui
                gui.Parent = head
            end
            local tag = head and head:FindFirstChild("LCK_PlayerTag")
            local label = tag and tag:FindFirstChildOfClass("TextLabel")
            if label and myRoot and root then
                local distance = math.floor((myRoot.Position - root.Position).Magnitude)
                label.Text = player.Name .. " • " .. tostring(distance) .. " studs"
            end
        end
    end
end

task.spawn(function()
    while ENV.LCK_MM2_LOADED do
        pcall(updatePlayerESP)
        task.wait(0.8)
    end
end)

local visuals = Tabs.Visuals:Section({ Title = "ESP", Opened = true, Box = true })
local coinEspControl, playerEspControl, crosshairControl, fullBrightControl
coinEspControl = visuals:Toggle({
    Title = "ESP Moedas",
    Value = false,
    Callback = function(enabled)
        State.CoinESP = enabled
        if not enabled then clearCoinESP() end
    end,
})
playerEspControl = visuals:Toggle({
    Title = "ESP Jogadores",
    Desc = "Exibe contorno discreto, nome e distância; não identifica papéis.",
    Value = false,
    Callback = function(enabled)
        State.PlayerESP = enabled
        if not enabled then clearPlayerESP() end
    end,
})

local crosshairGui
local function setCrosshair(enabled)
    State.Crosshair = enabled
    local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if not playerGui then return end
    if not enabled then
        if crosshairGui then crosshairGui:Destroy(); crosshairGui = nil end
        return
    end
    if crosshairGui and crosshairGui.Parent then return end

    crosshairGui = Instance.new("ScreenGui")
    crosshairGui.Name = "LCK_Crosshair"
    crosshairGui.IgnoreGuiInset = true
    crosshairGui.ResetOnSpawn = false
    crosshairGui.Parent = playerGui

    local mark = Instance.new("TextLabel")
    mark.BackgroundTransparency = 1
    mark.AnchorPoint = Vector2.new(0.5, 0.5)
    mark.Position = UDim2.fromScale(0.5, 0.5)
    mark.Size = UDim2.fromOffset(28, 28)
    mark.Font = Enum.Font.GothamBold
    mark.Text = "+"
    mark.TextSize = 25
    mark.TextColor3 = Blue
    mark.TextStrokeColor3 = White
    mark.TextStrokeTransparency = 0.25
    mark.Parent = crosshairGui
end

crosshairControl = visuals:Toggle({
    Title = "Mira simples",
    Desc = "Apenas um marcador visual no centro da tela.",
    Value = false,
    Callback = setCrosshair,
})

local originalLighting
local function setFullBright(enabled)
    State.FullBright = enabled
    if enabled then
        if not originalLighting then
            originalLighting = {
                Brightness = Lighting.Brightness,
                ClockTime = Lighting.ClockTime,
                GlobalShadows = Lighting.GlobalShadows,
                Ambient = Lighting.Ambient,
                OutdoorAmbient = Lighting.OutdoorAmbient,
            }
        end
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
        Lighting.Ambient = Color3.fromRGB(180, 180, 180)
        Lighting.OutdoorAmbient = Color3.fromRGB(180, 180, 180)
    elseif originalLighting then
        for property, value in pairs(originalLighting) do
            pcall(function() Lighting[property] = value end)
        end
        originalLighting = nil
    end
end
fullBrightControl = visuals:Toggle({
    Title = "Fullbright",
    Desc = "Ajuste local de iluminação; restaura ao desligar.",
    Value = false,
    Callback = setFullBright,
})

--==============================================================
-- JOGADOR: VELOCIDADE, PULO, NOCLIP E PROTEÇÃO LOCAL
--==============================================================
local playerSection = Tabs.Player:Section({ Title = "Movimentação", Opened = true, Box = true })
playerSection:Toggle({
    Title = "Ativar Speed",
    Value = false,
    Callback = function(enabled)
        State.SpeedEnabled = enabled
        if not enabled then
            local humanoid = getHumanoid()
            if humanoid then humanoid.WalkSpeed = 16 end
        end
    end,
})
playerSection:Slider({
    Title = "Velocidade",
    Value = { Min = 16, Max = 65, Default = State.Speed },
    Step = 1,
    Callback = function(value)
        State.Speed = tonumber(value) or 24
    end,
})
playerSection:Toggle({
    Title = "Ativar Super Pulo",
    Value = false,
    Callback = function(enabled)
        State.JumpEnabled = enabled
        if not enabled then
            local humanoid = getHumanoid()
            if humanoid then
                humanoid.UseJumpPower = true
                humanoid.JumpPower = 50
            end
        end
    end,
})
playerSection:Slider({
    Title = "Força do Pulo",
    Value = { Min = 50, Max = 150, Default = State.JumpPower },
    Step = 5,
    Callback = function(value)
        State.JumpPower = tonumber(value) or 70
    end,
})
playerSection:Toggle({
    Title = "Pulo Infinito",
    Value = false,
    Callback = function(enabled)
        State.InfiniteJump = enabled
    end,
})
playerSection:Toggle({
    Title = "Noclip",
    Desc = "Desativa colisão local do personagem enquanto estiver ligado.",
    Value = false,
    Callback = function(enabled)
        State.Noclip = enabled
    end,
})
playerSection:Toggle({
    Title = "Anti-Fling (proteção própria)",
    Value = true,
    Callback = function(enabled)
        State.AntiFling = enabled
    end,
})

local savedCollision = {}
track(RunService.Stepped:Connect(function()
    local character = LocalPlayer.Character
    if State.Noclip and character then
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                if savedCollision[part] == nil then
                    savedCollision[part] = part.CanCollide
                end
                part.CanCollide = false
            end
        end
    elseif next(savedCollision) then
        for part, original in pairs(savedCollision) do
            if part and part.Parent then
                pcall(function() part.CanCollide = original end)
            end
        end
        table.clear(savedCollision)
    end
end))

track(RunService.Heartbeat:Connect(function()
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid then return end

    if State.SpeedEnabled then
        humanoid.WalkSpeed = State.Speed
    end
    if State.JumpEnabled then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = State.JumpPower
    end
    if State.AntiFling and root then
        if root.AssemblyLinearVelocity.Magnitude > 75 then
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end
    end
end))

track(UserInputService.JumpRequest:Connect(function()
    if State.InfiniteJump then
        local humanoid = getHumanoid()
        if humanoid then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end))

--==============================================================
-- TELEPORTE: APENAS LOCAIS DO MAPA / LOBBY
--==============================================================
local teleportSection = Tabs.Teleports:Section({ Title = "Locais", Opened = true, Box = true })
local function findBasePart(container)
    if not container then return nil end
    local spawn = container:FindFirstChildWhichIsA("SpawnLocation", true)
    if spawn then return spawn end
    if container:IsA("BasePart") then return container end
    return container:FindFirstChildWhichIsA("BasePart", true)
end

teleportSection:Button({
    Title = "TP Lobby",
    Icon = "home",
    Callback = function()
        local lobby = Workspace:FindFirstChild("Lobby", true)
            or Workspace:FindFirstChild("WaitingRoom", true)
            or Workspace:FindFirstChild("NormalLobby", true)
        local destination = findBasePart(lobby)
        local root = getRoot()
        if destination and root then
            root.CFrame = destination.CFrame + Vector3.new(0, 4, 0)
            notify("Teleporte", "Você foi para o lobby.", "check")
        else
            notify("Teleporte", "Não encontrei um ponto válido no lobby.", "x")
        end
    end,
})

teleportSection:Button({
    Title = "Voltar ao Spawn",
    Icon = "map-pin",
    Callback = function()
        local spawn = Workspace:FindFirstChildWhichIsA("SpawnLocation", true)
        local root = getRoot()
        if spawn and root then
            root.CFrame = spawn.CFrame + Vector3.new(0, 4, 0)
            notify("Teleporte", "Você voltou ao spawn.", "check")
        else
            notify("Teleporte", "Spawn não encontrado.", "x")
        end
    end,
})

--==============================================================
-- RÁDIO LOCAL (SÓ TOCA PARA O PRÓPRIO USUÁRIO)
--==============================================================
local radioSection = Tabs.Radio:Section({ Title = "Rádio Local", Opened = true, Box = true })
local radioSound
radioSection:Input({
    Title = "ID do áudio",
    Type = "Input",
    Placeholder = "Digite o ID numérico do áudio",
    Callback = function(value)
        State.RadioId = tostring(value or ""):match("%d+") or ""
    end,
})
radioSection:Slider({
    Title = "Volume",
    Value = { Min = 0, Max = 100, Default = 50 },
    Step = 5,
    Callback = function(value)
        State.RadioVolume = math.clamp((tonumber(value) or 50) / 100, 0, 1)
        if radioSound then radioSound.Volume = State.RadioVolume end
    end,
})
radioSection:Toggle({
    Title = "Repetir áudio",
    Value = false,
    Callback = function(enabled)
        State.RadioLoop = enabled
        if radioSound then radioSound.Looped = enabled end
    end,
})
radioSection:Button({
    Title = "Tocar localmente",
    Icon = "play",
    Callback = function()
        if State.RadioId == "" then
            notify("Rádio", "Informe um ID numérico primeiro.", "alert-circle")
            return
        end
        if radioSound then pcall(function() radioSound:Destroy() end) end
        radioSound = Instance.new("Sound")
        radioSound.Name = "LCK_LocalRadio"
        radioSound.SoundId = "rbxassetid://" .. State.RadioId
        radioSound.Volume = State.RadioVolume
        radioSound.Looped = State.RadioLoop
        radioSound.Parent = SoundService
        radioSound:Play()
        notify("Rádio", "Reprodução local iniciada.", "radio")
    end,
})
radioSection:Button({
    Title = "Parar áudio",
    Icon = "square",
    Callback = function()
        if radioSound then
            pcall(function() radioSound:Stop(); radioSound:Destroy() end)
            radioSound = nil
        end
    end,
})

--==============================================================
-- EMOTES LOCAIS
--==============================================================
local emoteSection = Tabs.Emotes:Section({ Title = "Emotes do Avatar", Opened = true, Box = true })
local selectedEmote = "wave"
emoteSection:Dropdown({
    Title = "Selecionar emote",
    Values = { "wave", "point", "cheer", "laugh", "dance", "dance2", "dance3" },
    Value = selectedEmote,
    Callback = function(value)
        selectedEmote = tostring(value)
    end,
})
emoteSection:Button({
    Title = "Reproduzir emote",
    Icon = "play",
    Callback = function()
        local humanoid = getHumanoid()
        if humanoid then
            local ok = pcall(function() humanoid:PlayEmote(selectedEmote) end)
            if not ok then notify("Emotes", "Esse emote não está disponível para o avatar.", "x") end
        end
    end,
})

--==============================================================
-- INFORMAÇÕES / CONFIGURAÇÕES / LIMPEZA
--==============================================================
local infoSection = Tabs.Info:Section({ Title = "LCK HUB", Opened = true, Box = true })
infoSection:Paragraph({
    Title = "Murder Mystery 2",
    Desc = "LCK HUB • WindUI 1.6.56\nFarm de moedas, ESP visual, movimentação, teleporte para locais, rádio local e emotes.",
    Image = "gamepad-2",
    ImageSize = 32,
})
infoSection:Button({
    Title = "Copiar canal do YouTube",
    Icon = "copy",
    Callback = function()
        local url = "https://youtube.com/@lck_script"
        if type(setclipboard) == "function" then
            local ok = pcall(setclipboard, url)
            notify("LCK HUB", ok and "Link copiado." or "Não foi possível copiar neste executor.", ok and "check" or "x")
        else
            notify("LCK HUB", url, "youtube")
        end
    end,
})

local settingsSection = Tabs.Settings:Section({ Title = "Controles e limpeza", Opened = true, Box = true })
settingsSection:Button({
    Title = "Restaurar movimentação padrão",
    Icon = "refresh-ccw",
    Callback = function()
        State.SpeedEnabled = false
        State.JumpEnabled = false
        State.Noclip = false
        State.InfiniteJump = false
        local humanoid = getHumanoid()
        if humanoid then
            humanoid.WalkSpeed = 16
            humanoid.UseJumpPower = true
            humanoid.JumpPower = 50
        end
        notify("LCK HUB", "Movimentação restaurada.", "check")
    end,
})
settingsSection:Button({
    Title = "Desligar todos os recursos",
    Icon = "power",
    Callback = function()
        State.FarmEnabled = false
        State.FarmSmoothEnabled = false
        State.FarmTPEnabled = false
        State.CoinAura = false
        if smoothFarmControl then pcall(function() smoothFarmControl:Set(false) end) end
        if tpFarmControl then pcall(function() tpFarmControl:Set(false) end) end
        if coinAuraControl then pcall(function() coinAuraControl:Set(false) end) end
        State.SpeedEnabled = false
        State.JumpEnabled = false
        State.InfiniteJump = false
        State.Noclip = false
        State.CoinESP = false
        State.PlayerESP = false
        State.Crosshair = false
        State.FullBright = false
        if coinEspControl then pcall(function() coinEspControl:Set(false) end) end
        if playerEspControl then pcall(function() playerEspControl:Set(false) end) end
        if crosshairControl then pcall(function() crosshairControl:Set(false) end) end
        if fullBrightControl then pcall(function() fullBrightControl:Set(false) end) end
        stopFarmTween()
        if radioSound then pcall(function() radioSound:Stop(); radioSound:Destroy() end); radioSound = nil end
        clearCoinESP()
        clearPlayerESP()
        setCrosshair(false)
        setFullBright(false)
        local humanoid = getHumanoid()
        if humanoid then
            humanoid.WalkSpeed = 16
            humanoid.UseJumpPower = true
            humanoid.JumpPower = 50
        end
        notify("LCK HUB", "Recursos desligados.", "check")
    end,
})

-- Restaurar estados visuais e conexões ao respawn.
track(LocalPlayer.CharacterAdded:Connect(function()
    table.clear(savedCollision)
    task.wait(0.4)
    if State.Crosshair then setCrosshair(true) end
end))

farmLoop()
coinAuraLoop()

notify("LCK HUB", "Menu carregado com sucesso.", "check")
