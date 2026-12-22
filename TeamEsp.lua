
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local GUI = Instance.new("ScreenGui")
GUI.Name = "TeamESP_UI"
GUI.ResetOnSpawn = false
GUI.DisplayOrder = 999999
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Global
GUI.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromOffset(300, 190)
Frame.Position = UDim2.new(0.5, -150, 0.5, -95)
Frame.BackgroundColor3 = Color3.fromRGB(17, 19, 27)
Frame.BorderSizePixel = 0
Frame.Parent = GUI

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Frame

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(65, 75, 100)
Stroke.Transparency = 0.25
Stroke.Thickness = 1.5
Stroke.Parent = Frame

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = Color3.fromRGB(25, 28, 40)
Header.BorderSizePixel = 0
Header.Parent = Frame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 12)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -65, 0, 28)
Title.Position = UDim2.fromOffset(16, 5)
Title.BackgroundTransparency = 1
Title.Text = "TEAM ESP"
Title.TextColor3 = Color3.fromRGB(245, 247, 255)
Title.TextSize = 21
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -65, 0, 18)
Subtitle.Position = UDim2.fromOffset(17, 32)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "RED vs BLUE"
Subtitle.TextColor3 = Color3.fromRGB(145, 155, 180)
Subtitle.TextSize = 11
Subtitle.Font = Enum.Font.GothamMedium
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Header

-- Close button
local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(32, 32)
Close.Position = UDim2.new(1, -43, 0, 11)
Close.BackgroundColor3 = Color3.fromRGB(180, 48, 60)
Close.Text = "×"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.TextSize = 23
Close.Font = Enum.Font.GothamBold
Close.Parent = Header

Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 8)

-- Status section
local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -30, 0, 25)
Status.Position = UDim2.fromOffset(16, 72)
Status.BackgroundTransparency = 1
Status.Text = "●  ESP ACTIVE"
Status.TextColor3 = Color3.fromRGB(65, 220, 135)
Status.TextSize = 13
Status.Font = Enum.Font.GothamBold
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Frame

-- Toggle
local Toggle = Instance.new("TextButton")
Toggle.Size = UDim2.new(1, -32, 0, 48)
Toggle.Position = UDim2.fromOffset(16, 108)
Toggle.BackgroundColor3 = Color3.fromRGB(35, 155, 100)
Toggle.Text = "ESP  |  ON"
Toggle.TextColor3 = Color3.new(1, 1, 1)
Toggle.TextSize = 16
Toggle.Font = Enum.Font.GothamBold
Toggle.Parent = Frame

Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0, 9)

-- Draggable window
local Dragging = false
local DragStart
local StartPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = true
        DragStart = input.Position
        StartPosition = Frame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if Dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local Delta = input.Position - DragStart
        Frame.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + Delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + Delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = false
    end
end)

-- Toggle appearance
Toggle.MouseButton1Click:Connect(function()
    ESPEnabled = not ESPEnabled

    Toggle.Text = ESPEnabled and "ESP  |  ON" or "ESP  |  OFF"
    Toggle.BackgroundColor3 = ESPEnabled
        and Color3.fromRGB(35, 155, 100)
        or Color3.fromRGB(155, 55, 65)

    Status.Text = ESPEnabled and "●  ESP ACTIVE" or "●  ESP DISABLED"
    Status.TextColor3 = ESPEnabled
        and Color3.fromRGB(65, 220, 135)
        or Color3.fromRGB(240, 90, 100)

    for _, player in Players:GetPlayers() do
        updatePlayer(player)
    end
end)

-- Right Shift hides/shows
UserInputService.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == Enum.KeyCode.RightShift then
        Frame.Visible = not Frame.Visible
    end
end)

-- Close
Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)
