
--[[
    GONZALO HUB V3.0
    Core System Alpha
    Vietnamese UI - Ice Blue
    Client-side tracker and checklist
    Chua tich hop auto gameplay
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Don dep giao dien cu
local old = playerGui:FindFirstChild("GONZALO_V3")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "GONZALO_V3"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local function create(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local theme = {
    Main = Color3.fromRGB(10, 20, 38),
    Panel = Color3.fromRGB(17, 35, 58),
    Blue = Color3.fromRGB(65, 190, 255),
    Light = Color3.fromRGB(185, 235, 255),
    White = Color3.fromRGB(240, 248, 255),
    Green = Color3.fromRGB(80, 220, 160),
    Red = Color3.fromRGB(255, 100, 110)
}

local main = create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(560, 370),
    Position = UDim2.new(0.5, -280, 0.5, -185),
    BackgroundColor3 = theme.Main,
    BorderSizePixel = 0
}, gui)

create("UICorner", {CornerRadius = UDim.new(0, 12)}, main)
create("UIStroke", {
    Color = theme.Blue,
    Thickness = 1.5
}, main)

-- Thanh tieu de
local top = create("Frame", {
    Size = UDim2.new(1, 0, 0, 45),
    BackgroundColor3 = theme.Panel,
    BorderSizePixel = 0
}, main)

create("UICorner", {CornerRadius = UDim.new(0, 12)}, top)

create("TextLabel", {
    Size = UDim2.new(1, -100, 1, 0),
    Position = UDim2.fromOffset(14, 0),
    BackgroundTransparency = 1,
    Text = "❄ GONZALO HUB V3.0",
    TextColor3 = theme.Light,
    TextSize = 19,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, top)

local close = create("TextButton", {
    Size = UDim2.fromOffset(35, 30),
    Position = UDim2.new(1, -42, 0, 7),
    BackgroundColor3 = Color3.fromRGB(150, 45, 60),
    Text = "X",
    TextColor3 = theme.White,
    TextSize = 16,
    Font = Enum.Font.GothamBold
}, top)
create("UICorner", {CornerRadius = UDim.new(0, 7)}, close)

local minimize = create("TextButton", {
    Size = UDim2.fromOffset(35, 30),
    Position = UDim2.new(1, -82, 0, 7),
    BackgroundColor3 = theme.Blue,
    Text = "-",
    TextColor3 = theme.Main,
    TextSize = 20,
    Font = Enum.Font.GothamBold
}, top)
create("UICorner", {CornerRadius = UDim.new(0, 7)}, minimize)

-- Khu vuc tab
local sidebar = create("Frame", {
    Position = UDim2.fromOffset(10, 55),
    Size = UDim2.new(0, 145, 1, -65),
    BackgroundColor3 = theme.Panel,
    BorderSizePixel = 0
}, main)
create("UICorner", {CornerRadius = UDim.new(0, 9)}, sidebar)

local content = create("Frame", {
    Position = UDim2.fromOffset(165, 55),
    Size = UDim2.new(1, -175, 1, -65),
    BackgroundColor3 = theme.Panel,
    BorderSizePixel = 0
}, main)
create("UICorner", {CornerRadius = UDim.new(0, 9)}, content)

local tabNames = {
    "Home", "Farm", "Fruit", "Items", "Fighting",
    "Sea", "Raid", "Race", "Leviathan",
    "Christmas", "Settings"
}

local pages = {}
local moduleStates = {}
local checklistStates = {}

local function clearPage()
    for _, child in ipairs(content:GetChildren()) do
        child:Destroy()
    end
end

local function addLabel(parent, text, y, color)
    return create("TextLabel", {
        Position = UDim2.fromOffset(12, y),
        Size = UDim2.new(1, -24, 0, 28),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or theme.White,
        TextSize = 14,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left
    }, parent)
end

local function addToggle(parent, name, y)
    moduleStates[name] = moduleStates[name] or false

    local button = create("TextButton", {
        Position = UDim2.fromOffset(12, y),
        Size = UDim2.new(1, -24, 0, 34),
        BackgroundColor3 = theme.Main,
        TextColor3 = theme.White,
        TextSize = 13,
        Font = Enum.Font.GothamSemibold
    }, parent)

    local function refresh()
        button.Text = name .. " : " ..
            (moduleStates[name] and "BAT" or "TAT")
        button.BackgroundColor3 =
            moduleStates[name] and Color3.fromRGB(20, 100, 90)
            or theme.Main
    end

    button.MouseButton1Click:Connect(function()
        moduleStates[name] = not moduleStates[name]
        refresh()
    end)

    create("UICorner", {CornerRadius = UDim.new(0, 7)}, button)
    refresh()
end

local function addChecklist(parent, name, y)
    checklistStates[name] = checklistStates[name] or false

    local button = create("TextButton", {
        Position = UDim2.fromOffset(12, y),
        Size = UDim2.new(1, -24, 0, 32),
        BackgroundColor3 = theme.Main,
        TextColor3 = theme.White,
        TextSize = 13,
        Font = Enum.Font.Gotham
    }, parent)

    local function refresh()
        button.Text = (checklistStates[name] and "☑  " or "□  ") .. name
    end

    button.MouseButton1Click:Connect(function()
        checklistStates[name] = not checklistStates[name]
        refresh()
    end)

    create("UICorner", {CornerRadius = UDim.new(0, 7)}, button)
    refresh()
end

local function showPage(tab)
    clearPage()

    addLabel(content, "GONZALO HUB  /  " .. tab, 10, theme.Light)

    if tab == "Home" then
        addLabel(content, "Xin chao, " .. player.Name .. "!", 52)
        addLabel(content, "Phien ban: V3.0 Core Alpha", 82)
        addLabel(content, "Giao dien: Xanh bang", 110)
        addLabel(content, "Trang thai: Core System dang hoat dong", 138, theme.Green)
        addLabel(content, "Cac module gameplay chua duoc tich hop.", 180, theme.Light)

    elseif tab == "Farm" then
        addLabel(content, "THEO DOI TIEN TRINH FARM", 48)
        addChecklist(content, "Kiem tra level", 85)
        addChecklist(content, "Kiem tra quest hien tai", 125)
        addChecklist(content, "Danh dau boss can san", 165)

    elseif tab == "Christmas" then
        addLabel(content, "CHRISTMAS EVENT TRACKER", 48)
        addChecklist(content, "Da kiem tra Candy", 85)
        addChecklist(content, "Da nhat qua Noel", 125)
        addChecklist(content, "Da trao qua Noel", 165)

    elseif tab == "Fruit" then
        addLabel(content, "FRUIT TRACKER", 48)
        addChecklist(content, "Kiem tra trai dang giu", 85)
        addChecklist(content, "Kiem tra kho trai", 125)
        addChecklist(content, "Danh dau trai can tim", 165)

    elseif tab == "Items" then
        addLabel(content, "ITEM TRACKER", 48)
        addChecklist(content, "Kiem tra vat pham", 85)
        addChecklist(content, "Danh dau vat pham can lay", 125)

    elseif tab == "Fighting" then
        addLabel(content, "FIGHTING STYLE TRACKER", 48)
        addChecklist(content, "Kiem tra cac loai vo", 85)
        addChecklist(content, "Danh dau dieu kien mo khoa", 125)

    elseif tab == "Sea" then
        addLabel(content, "SEA EVENT TRACKER", 48)
        addChecklist(content, "Theo doi su kien bien", 85)
        addChecklist(content, "Theo doi tien trinh", 125)

    elseif tab == "Raid" then
        addLabel(content, "RAID TRACKER", 48)
        addChecklist(content, "Chuan bi raid", 85)
        addChecklist(content, "Theo doi tien trinh raid", 125)

    elseif tab == "Race" then
        addLabel(content, "RACE PROGRESSION", 48)
        addChecklist(content, "Theo doi Race V2", 85)
        addChecklist(content, "Theo doi Race V3", 125)
        addChecklist(content, "Theo doi Race V4", 165)

    elseif tab == "Leviathan" then
        addLabel(content, "LEVIATHAN TRACKER", 48)
        addChecklist(content, "Kiem tra dieu kien", 85)
        addChecklist(content, "Theo doi tien trinh san", 125)

    elseif tab == "Settings" then
        addLabel(content, "CORE SYSTEM SETTINGS", 48)
        addLabel(content, "Giao dien: Ice Blue", 85)
        addLabel(content, "Trang thai: Client-side", 115)
        addLabel(content, "Du lieu tracker: Phien hien tai", 145)
    end
end

-- Tao cac nut tab
for i, name in ipairs(tabNames) do
    local button = create("TextButton", {
        Position = UDim2.fromOffset(7, 7 + (i - 1) * 26),
        Size = UDim2.new(1, -14, 0, 23),
        BackgroundColor3 = theme.Main,
        Text = name,
        TextColor3 = theme.White,
        TextSize = 12,
        Font = Enum.Font.GothamSemibold
    }, sidebar)

    create("UICorner", {CornerRadius = UDim.new(0, 5)}, button)

    button.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

-- Keo cua so bang cam ung/chuot
local dragging = false
local dragStart
local startPosition

top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    sidebar.Visible = not minimized
    content.Visible = not minimized
    main.Size = minimized
        and UDim2.fromOffset(560, 45)
        or UDim2.fromOffset(560, 370)
    minimize.Text = minimized and "+" or "-"
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

showPage("Home")
