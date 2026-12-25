
--==================================================
-- GONZALO HUB V2.0
-- Blox Fruits | Delta X VNG
-- Vietnamese | Ice Blue
--==================================================

if getgenv().GonzaloV2 then
    warn("GONZALO HUB is already running")
    return
end
getgenv().GonzaloV2 = true

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer

local GUI = Instance.new("ScreenGui")
GUI.Name = "GONZALO_HUB_V2"
GUI.ResetOnSpawn = false

local ok = pcall(function()
    GUI.Parent = game:GetService("CoreGui")
end)
if not ok or not GUI.Parent then
    GUI.Parent = LP:WaitForChild("PlayerGui")
end

local function new(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local Main = new("Frame", {
    Size = UDim2.fromOffset(330, 420),
    Position = UDim2.new(.5, -165, .5, -210),
    BackgroundColor3 = Color3.fromRGB(10, 20, 38),
    BorderSizePixel = 0
}, GUI)

new("UICorner", {CornerRadius = UDim.new(0, 14)}, Main)
new("UIStroke", {
    Color = Color3.fromRGB(45, 190, 255),
    Thickness = 2
}, Main)

local Header = new("TextLabel", {
    Size = UDim2.new(1, -50, 0, 48),
    Position = UDim2.fromOffset(10, 3),
    BackgroundTransparency = 1,
    Text = "❄ GONZALO HUB V2.0",
    TextColor3 = Color3.fromRGB(80, 210, 255),
    TextSize = 19,
    Font = Enum.Font.GothamBold
}, Main)

local Minimize = new("TextButton", {
    Size = UDim2.fromOffset(35, 35),
    Position = UDim2.new(1, -42, 0, 8),
    Text = "—",
    TextSize = 20,
    TextColor3 = Color3.new(1,1,1),
    BackgroundColor3 = Color3.fromRGB(20, 95, 140)
}, Main)
new("UICorner", {CornerRadius = UDim.new(0, 8)}, Minimize)

local Tabs = new("Frame", {
    Size = UDim2.new(1, -20, 0, 42),
    Position = UDim2.fromOffset(10, 55),
    BackgroundTransparency = 1
}, Main)

local Content = new("ScrollingFrame", {
    Size = UDim2.new(1, -20, 1, -110),
    Position = UDim2.fromOffset(10, 103),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    CanvasSize = UDim2.new(0,0,0,0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y
}, Main)

new("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Content)

local Mini = new("TextButton", {
    Size = UDim2.fromOffset(55, 55),
    Position = UDim2.new(0, 15, .4, 0),
    Text = "GZ",
    TextColor3 = Color3.fromRGB(80, 220, 255),
    TextSize = 19,
    Font = Enum.Font.GothamBold,
    BackgroundColor3 = Color3.fromRGB(10, 25, 45),
    Visible = false
}, GUI)
new("UICorner", {CornerRadius = UDim.new(1,0)}, Mini)
new("UIStroke", {Color = Color3.fromRGB(45,190,255)}, Mini)

local function minimize()
    Main.Visible = false
    Mini.Visible = true
end

Minimize.Activated:Connect(minimize)
Mini.Activated:Connect(function()
    Main.Visible = true
    Mini.Visible = false
end)

-- DRAG MOBILE
local dragging = false
local dragStart, startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local d = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + d.X,
            startPos.Y.Scale, startPos.Y.Offset + d.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

local pages = {
    "🏠 Tổng quan",
    "⚔ Farm",
    "🍎 Trái ác quỷ",
    "🎄 Giáng Sinh",
    "🌐 Server Hop",
    "⚙ Cài đặt"
}

local buttons = {}

local function clearContent()
    for _, obj in ipairs(Content:GetChildren()) do
        if obj:IsA("GuiObject") and
        not obj:IsA("UIListLayout") then
            obj:Destroy()
        end
    end
end

local function addLabel(text)
    new("TextLabel", {
        Size = UDim2.new(1, -5, 0, 35),
        BackgroundColor3 = Color3.fromRGB(18, 42, 65),
        Text = text,
        TextColor3 = Color3.fromRGB(170, 225, 255),
        TextSize = 13,
        Font = Enum.Font.Gotham,
        TextWrapped = true
    }, Content)
end

local function addButton(text, callback)
    local b = new("TextButton", {
        Size = UDim2.new(1, -5, 0, 40),
        BackgroundColor3 = Color3.fromRGB(20, 95, 140),
        Text = text,
        TextColor3 = Color3.new(1,1,1),
        TextSize = 13,
        Font = Enum.Font.GothamBold
    }, Content)
    new("UICorner", {CornerRadius = UDim.new(0,8)}, b)
    b.Activated:Connect(callback or function() end)
    return b
end

local function showPage(page)
    clearContent()

    if page == "🏠 Tổng quan" then
        addLabel("GONZALO HUB V2.0")
        addLabel("Người chơi: " .. LP.Name)
        addLabel("Cấp độ: Đọc dữ liệu trong game")
        addLabel("Trạng thái: Giao diện đã khởi động")

    elseif page == "⚔ Farm" then
        addLabel("CÁC CHỨC NĂNG FARM")
        addLabel("Chưa kích hoạt: cần kiểm thử cơ chế game")
        addButton("Auto Farm - Chưa triển khai")
        addButton("Auto Quest - Chưa triển khai")
        addButton("Auto Boss - Chưa triển khai")

    elseif page == "🍎 Trái ác quỷ" then
        addLabel("TIỆN ÍCH TRÁI ÁC QUỶ")
        addButton("Auto Collect Fruit - Chưa triển khai")
        addButton("Auto Store Fruit - Chưa triển khai")

    elseif page == "🎄 Giáng Sinh" then
        addLabel("CHRISTMAS EVENT")
        addButton("Auto Farm Candy - Chưa triển khai")
        addButton("Auto Collect Gift - Chưa triển khai")
        addButton("Auto Deliver Gift - Chưa triển khai")
        addButton("Candy Counter - Chưa triển khai")

    elseif page == "🌐 Server Hop" then
        addLabel("SERVER UTILITIES")
        addButton("Mở giao diện Server Hop", function()
            warn("Hãy tích hợp module Server Hop đã kiểm thử")
        end)

    elseif page == "⚙ Cài đặt" then
        addButton("Thu nhỏ giao diện", minimize)
        addButton("Đóng GONZALO HUB", function()
            getgenv().GonzaloV2 = false
            GUI:Destroy()
        end)
    end
end

for i, name in ipairs(pages) do
    local b = new("TextButton", {
        Size = UDim2.new(0, 105, 0, 38),
        Position = UDim2.fromOffset((i-1)*110, 0),
        BackgroundColor3 = Color3.fromRGB(20, 95, 140),
        Text = name,
        TextColor3 = Color3.new(1,1,1),
        TextSize = 10,
        Font = Enum.Font.GothamBold
    }, Tabs)

    new("UICorner", {CornerRadius = UDim.new(0,7)}, b)
    b.Activated:Connect(function()
        showPage(name)
    end)
end

showPage("🏠 Tổng quan")
print("GONZALO HUB V2.0 loaded")
