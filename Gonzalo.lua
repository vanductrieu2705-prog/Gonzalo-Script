
-- GONZALO HUB V3.3
-- ANIME ICE BLUE UI
-- Roblox Studio LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "GonzaloAnimeUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local BLUE = Color3.fromRGB(75, 190, 255)
local DARK = Color3.fromRGB(9, 19, 38)
local WHITE = Color3.fromRGB(225, 245, 255)

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness
    s.Parent = obj
end

-- MAIN WINDOW
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(570, 360)
main.Position = UDim2.new(0.5, -285, 0.5, -180)
main.BackgroundColor3 = DARK
main.BackgroundTransparency = 0.08
main.Parent = gui
corner(main, 15)
stroke(main, BLUE, 2)

-- HEADER
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -20, 0, 48)
header.Position = UDim2.fromOffset(10, 5)
header.BackgroundTransparency = 1
header.Text = "❄ GONZALO HUB V3.3"
header.TextColor3 = WHITE
header.TextSize = 23
header.Font = Enum.Font.GothamBold
header.Parent = main

-- SUBTITLE
local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -20, 0, 22)
subtitle.Position = UDim2.fromOffset(10, 43)
subtitle.BackgroundTransparency = 1
subtitle.Text = "LUFFY × GOJO | ANIME ICE BLUE"
subtitle.TextColor3 = BLUE
subtitle.TextSize = 12
subtitle.Font = Enum.Font.GothamBold
subtitle.Parent = main

-- CLOSE BUTTON
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 30)
close.Position = UDim2.new(1, -45, 0, 12)
close.Text = "×"
close.TextSize = 23
close.TextColor3 = WHITE
close.BackgroundColor3 = Color3.fromRGB(35, 75, 110)
close.Parent = main
corner(close, 8)

close.MouseButton1Click:Connect(function()
    main.Visible = false
end)

-- TAB MENU
local sidebar = Instance.new("ScrollingFrame")
sidebar.Size = UDim2.fromOffset(155, 285)
sidebar.Position = UDim2.fromOffset(10, 68)
sidebar.BackgroundColor3 = Color3.fromRGB(15, 34, 58)
sidebar.BorderSizePixel = 0
sidebar.ScrollBarThickness = 3
sidebar.CanvasSize = UDim2.fromOffset(0, 0)
sidebar.Parent = main
corner(sidebar, 10)

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.Parent = sidebar

local tabs = {
    "🏠 Trang chủ",
    "⚔ Farm",
    "🍎 Trái ác quỷ",
    "🎒 Vật phẩm",
    "🥊 Võ thuật",
    "🌊 Sự kiện biển",
    "🌀 Raid",
    "🧬 Tộc",
    "🐋 Leviathan",
    "🎄 Giáng sinh",
    "⚙ Cài đặt"
}

local content = Instance.new("Frame")
content.Size = UDim2.fromOffset(380, 285)
content.Position = UDim2.fromOffset(175, 68)
content.BackgroundColor3 = Color3.fromRGB(13, 29, 50)
content.Parent = main
corner(content, 10)

local pageTitle = Instance.new("TextLabel")
pageTitle.Size = UDim2.new(1, -20, 0, 40)
pageTitle.Position = UDim2.fromOffset(10, 5)
pageTitle.BackgroundTransparency = 1
pageTitle.Text = "GONZALO HUB"
pageTitle.TextColor3 = WHITE
pageTitle.TextSize = 20
pageTitle.Font = Enum.Font.GothamBold
pageTitle.Parent = content

local description = Instance.new("TextLabel")
description.Size = UDim2.new(1, -25, 0, 150)
description.Position = UDim2.fromOffset(12, 55)
description.BackgroundTransparency = 1
description.TextWrapped = true
description.TextYAlignment = Enum.TextYAlignment.Top
description.Text = "Chào mừng đến với GONZALO HUB!\\n\\nAnime Ice Blue Edition\\n\\nChọn một mục ở menu bên trái."
description.TextColor3 = WHITE
description.TextSize = 14
description.Font = Enum.Font.Gotham
description.Parent = content

local function showTab(name)
    pageTitle.Text = name
    description.Text = "GONZALO HUB\\n\\nĐang mở mục: " .. name
end

for _, name in ipairs(tabs) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -10, 0, 34)
    button.Position = UDim2.fromOffset(5, 0)
    button.BackgroundColor3 = Color3.fromRGB(24, 58, 88)
    button.TextColor3 = WHITE
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.Text = name
    button.Parent = sidebar
    corner(button, 7)

    button.MouseButton1Click:Connect(function()
        showTab(name)
    end)
end

task.defer(function()
    sidebar.CanvasSize = UDim2.fromOffset(
        0, layout.AbsoluteContentSize.Y + 10
    )
end)

-- DRAGGABLE LOLI LOGO
local logo = Instance.new("TextButton")
logo.Name = "LoliFloatingLogo"
logo.Size = UDim2.fromOffset(65, 65)
logo.Position = UDim2.new(0, 25, 0.5, -32)
logo.BackgroundColor3 = Color3.fromRGB(30, 115, 175)
logo.Text = "❄"
logo.TextSize = 35
logo.TextColor3 = WHITE
logo.Parent = gui
corner(logo, 100)
stroke(logo, Color3.fromRGB(150, 225, 255), 3)

local dragging = false
local dragStart
local startPos
local moved = false

logo.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        moved = false
        dragStart = input.Position
        startPos = logo.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        if delta.Magnitude > 5 then
            moved = true
        end

        logo.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

logo.Activated:Connect(function()
    if not moved then
        main.Visible = not main.Visible
    end
end)

print("GONZALO HUB V3.3 ANIME UI LOADED")
