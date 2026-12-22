
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local ESPEnabled = true
local UIVisible = true
local Closed = false

local GUI = Instance.new("ScreenGui")
GUI.Name = "TeamESP_UI"
GUI.ResetOnSpawn = false
GUI.DisplayOrder = 999999
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Global
GUI.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Main window
local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromOffset(280, 190)
Frame.Position = UDim2.new(0.5, -140, 0.5, -95)
Frame.BackgroundColor3 = Color3.fromRGB(17, 20, 29)
Frame.BorderSizePixel = 0
Frame.ZIndex = 10
Frame.Parent = GUI

Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 14)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(55, 115, 220)
Stroke.Thickness = 1.5
Stroke.Transparency = 0.2
Stroke.Parent = Frame

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Color3.fromRGB(25, 31, 45)
Header.BorderSizePixel = 0
Header.ZIndex = 11
Header.Parent = Frame

Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 14)

local HeaderCover = Instance.new("Frame")
HeaderCover.Size = UDim2.new(1, 0, 0, 14)
HeaderCover.Position = UDim2.new(0, 0, 1, -14)
HeaderCover.BackgroundColor3 = Header.BackgroundColor3
HeaderCover.BorderSizePixel = 0
HeaderCover.ZIndex = 11
HeaderCover.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -90, 0, 27)
Title.Position = UDim2.fromOffset(16, 5)
Title.BackgroundTransparency = 1
Title.Text = "TEAM ESP"
Title.TextColor3 = Color3.fromRGB(245, 248, 255)
Title.TextSize = 19
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 12
Title.Parent = Header

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -90, 0, 17)
Subtitle.Position = UDim2.fromOffset(17, 30)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "PLAYER HIGHLIGHT SYSTEM"
Subtitle.TextColor3 = Color3.fromRGB(130, 145, 170)
Subtitle.TextSize = 9
Subtitle.Font = Enum.Font.GothamMedium
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.ZIndex = 12
Subtitle.Parent = Header

-- Close button
local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(30, 30)
Close.Position = UDim2.new(1, -40, 0, 12)
Close.BackgroundColor3 = Color3.fromRGB(190, 55, 65)
Close.Text = "×"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.TextSize = 22
Close.Font = Enum.Font.GothamBold
Close.BorderSizePixel = 0
Close.ZIndex = 13
Close.Parent = Header

Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 8)

-- Status section
local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -32, 0, 20)
Status.Position = UDim2.fromOffset(16, 75)
Status.BackgroundTransparency = 1
Status.Text = "ESP STATUS"
Status.TextColor3 = Color3.fromRGB(145, 155, 175)
Status.TextSize = 11
Status.Font = Enum.Font.GothamBold
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.ZIndex = 12
Status.Parent = Frame

-- Toggle button
local Toggle = Instance.new("TextButton")
Toggle.Size = UDim2.new(1, -32, 0, 48)
Toggle.Position = UDim2.fromOffset(16, 101)
Toggle.BackgroundColor3 = Color3.fromRGB(25, 145, 85)
Toggle.Text = ""
Toggle.BorderSizePixel = 0
Toggle.AutoButtonColor = false
Toggle.ZIndex = 12
Toggle.Parent = Frame

Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0, 10)

local ToggleText = Instance.new("TextLabel")
ToggleText.Size = UDim2.new(1, -60, 1, 0)
ToggleText.Position = UDim2.fromOffset(15, 0)
ToggleText.BackgroundTransparency = 1
ToggleText.Text = "ESP ENABLED"
ToggleText.TextColor3 = Color3.new(1, 1, 1)
ToggleText.TextSize = 14
ToggleText.Font = Enum.Font.GothamBold
ToggleText.TextXAlignment = Enum.TextXAlignment.Left
ToggleText.ZIndex = 13
ToggleText.Parent = Toggle

local Indicator = Instance.new("Frame")
Indicator.Size = UDim2.fromOffset(13, 13)
Indicator.Position = UDim2.new(1, -32, 0.5, -6)
Indicator.BackgroundColor3 = Color3.new(1, 1, 1)
Indicator.BorderSizePixel = 0
Indicator.ZIndex = 13
Indicator.Parent = Toggle

Instance.new("UICorner", Indicator).CornerRadius = UDim.new(1, 0)

local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, -32, 0, 20)
Footer.Position = UDim2.fromOffset(16, 158)
Footer.BackgroundTransparency = 1
Footer.Text = "RIGHT SHIFT  •  HIDE / SHOW"
Footer.TextColor3 = Color3.fromRGB(105, 120, 145)
Footer.TextSize = 10
Footer.Font = Enum.Font.GothamMedium
Footer.ZIndex = 12
Footer.Parent = Frame

-- Dragging
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Frame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Frame.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Team detection
local function getTeam(player)
    if player.Team then
        return player.Team.Name
    end

    return player:GetAttribute("Team")
        or player:GetAttribute("TeamName")
end

-- ESP (UNCHANGED)
local function updatePlayer(player)
    if player == LocalPlayer then return end

    local character = player.Character
    if not character then return end

    local old = character:FindFirstChild("EnemyHighlight")
    if old then old:Destroy() end

    if not ESPEnabled then return end

    local myTeam = getTeam(LocalPlayer)
    local enemyTeam = getTeam(player)

    if not myTeam or not enemyTeam or myTeam == enemyTeam then
        return
    end

    local highlight = Instance.new("Highlight")
    highlight.Name = "EnemyHighlight"
    highlight.Adornee = character
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.FillColor = enemyTeam == "Red"
        and Color3.fromRGB(255, 0, 0)
        or Color3.fromRGB(0, 100, 255)
    highlight.OutlineColor = Color3.new(1, 1, 1)
    highlight.Parent = character
end

-- Toggle animation
local function refreshToggle()
    local color = ESPEnabled
        and Color3.fromRGB(25, 145, 85)
        or Color3.fromRGB(155, 55, 65)

    TweenService:Create(
        Toggle,
        TweenInfo.new(0.2),
        {BackgroundColor3 = color}
    ):Play()

    ToggleText.Text = ESPEnabled and "ESP ENABLED" or "ESP DISABLED"
end

Toggle.MouseButton1Click:Connect(function()
    ESPEnabled = not ESPEnabled
    refreshToggle()

    for _, player in Players:GetPlayers() do
        updatePlayer(player)
    end
end)

-- Right Shift hides/shows
UserInputService.InputBegan:Connect(function(input, processed)
    if processed or Closed then return end

    if input.KeyCode == Enum.KeyCode.RightShift then
        UIVisible = not UIVisible
        Frame.Visible = UIVisible
    end
end)

-- Close
Close.MouseButton1Click:Connect(function()
    Closed = true
    ESPEnabled = false
    GUI:Destroy()

    for _, player in Players:GetPlayers() do
        local character = player.Character
        if character then
            local highlight = character:FindFirstChild("EnemyHighlight")
            if highlight then highlight:Destroy() end
        end
    end
end)

-- New players
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        task.wait(1)
        updatePlayer(player)
    end)
end)

-- Existing players
for _, player in Players:GetPlayers() do
    updatePlayer(player)
end

-- Keep ESP updated
while not Closed do
    task.wait(1)

    for _, player in Players:GetPlayers() do
        updatePlayer(player)
    end
end
