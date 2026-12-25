--[[
    GONZALO HUB V3.1 - CORE BETA
    Ice Blue Anime Edition
    Vietnamese client-side tracker / checklist for Roblox Studio.
    Place this LocalScript in StarterPlayer > StarterPlayerScripts.
    This build does NOT automate gameplay, invoke remotes, or bypass anti-cheat.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("GONZALO_V31")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(5, 15, 34),
    panel = Color3.fromRGB(8, 28, 57),
    panel2 = Color3.fromRGB(10, 43, 78),
    cyan = Color3.fromRGB(35, 190, 255),
    ice = Color3.fromRGB(155, 232, 255),
    white = Color3.fromRGB(235, 248, 255),
    muted = Color3.fromRGB(145, 185, 210),
    green = Color3.fromRGB(65, 230, 145),
    pink = Color3.fromRGB(235, 105, 210),
    gold = Color3.fromRGB(255, 205, 80),
    red = Color3.fromRGB(255, 100, 110),
}

local gui = Instance.new("ScreenGui")
gui.Name = "GONZALO_V31"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local function corner(obj, radius)
    local x = Instance.new("UICorner")
    x.CornerRadius = UDim.new(0, radius or 10)
    x.Parent = obj
    return x
end

local function stroke(obj, color, thickness)
    local x = Instance.new("UIStroke")
    x.Color = color or C.cyan
    x.Thickness = thickness or 1
    x.Transparency = 0.12
    x.Parent = obj
    return x
end

local function label(parent, text, size, color, font)
    local x = Instance.new("TextLabel")
    x.BackgroundTransparency = 1
    x.Text = text
    x.TextColor3 = color or C.white
    x.TextSize = size or 14
    x.Font = font or Enum.Font.Gotham
    x.TextXAlignment = Enum.TextXAlignment.Left
    x.TextWrapped = true
    x.Parent = parent
    return x
end

local function button(parent, text, size, position)
    local x = Instance.new("TextButton")
    x.Size = size
    x.Position = position
    x.BackgroundColor3 = C.panel2
    x.Text = text
    x.TextColor3 = C.white
    x.TextSize = 13
    x.Font = Enum.Font.GothamBold
    x.AutoButtonColor = true
    x.Parent = parent
    corner(x, 8)
    stroke(x, C.cyan, 1)
    return x
end

local main = Instance.new("Frame")
main.Name = "Main"
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.Position = UDim2.fromScale(0.5, 0.5)
main.Size = UDim2.fromOffset(720, 470)
main.BackgroundColor3 = C.bg
main.Parent = gui
corner(main, 16)
stroke(main, C.cyan, 2)

local scale = Instance.new("UIScale")
scale.Parent = main

local function fit()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local v = cam.ViewportSize
    scale.Scale = math.min(
        1,
        (v.X - 24) / 720,
        (v.Y - 70) / 470
    )
end

fit()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal(
        "ViewportSize"
    ):Connect(fit)
end

local header = Instance.new("Frame")
header.Size = UDim2.new(1, -16, 0, 76)
header.Position = UDim2.fromOffset(8, 8)
header.BackgroundColor3 = C.panel
header.Parent = main
corner(header, 12)
stroke(header, Color3.fromRGB(20, 130, 220), 1)

local logo = label(
    header,
    "❄ GONZALO HUB",
    29,
    C.ice,
    Enum.Font.GothamBlack
)
logo.Position = UDim2.fromOffset(16, 7)
logo.Size = UDim2.new(0.62, 0, 0, 38)

local sub = label(
    header,
    "V3.1 CORE BETA  •  ICE BLUE ANIME EDITION",
    11,
    C.cyan,
    Enum.Font.GothamBold
)
sub.Position = UDim2.fromOffset(18, 46)
sub.Size = UDim2.new(0.7, 0, 0, 20)

local close = button(
    header,
    "×",
    UDim2.fromOffset(34, 32),
    UDim2.new(1, -44, 0, 10)
)

local minimize = button(
    header,
    "—",
    UDim2.fromOffset(34, 32),
    UDim2.new(1, -84, 0, 10)
)

local status = label(
    main,
    "●  Sẵn sàng • Tracker chạy trong phiên hiện tại",
    11,
    C.green
)
status.Position = UDim2.fromOffset(18, 90)
status.Size = UDim2.new(1, -36, 0, 20)

local nav = Instance.new("ScrollingFrame")
nav.Name = "Navigation"
nav.Position = UDim2.fromOffset(12, 116)
nav.Size = UDim2.fromOffset(150, 338)
nav.BackgroundColor3 = C.panel
nav.BorderSizePixel = 0
nav.ScrollBarThickness = 3
nav.CanvasSize = UDim2.new(0, 0, 0, 0)
nav.Parent = main
corner(nav, 10)
stroke(nav, Color3.fromRGB(20, 110, 190), 1)

local navLayout = Instance.new("UIListLayout")
navLayout.Padding = UDim.new(0, 6)
navLayout.SortOrder = Enum.SortOrder.LayoutOrder
navLayout.Parent = nav

local navPad = Instance.new("UIPadding")
navPad.PaddingTop = UDim.new(0, 8)
navPad.PaddingLeft = UDim.new(0, 7)
navPad.PaddingRight = UDim.new(0, 7)
navPad.Parent = nav

local content = Instance.new("Frame")
content.Name = "Content"
content.Position = UDim2.fromOffset(174, 116)
content.Size = UDim2.new(1, -186, 1, -128)
content.BackgroundColor3 = C.panel
content.Parent = main
corner(content, 10)
stroke(content, Color3.fromRGB(20, 110, 190), 1)

local pages = {}

local tabNames = {
    "Home",
    "Farm",
    "Fruit",
    "Items",
    "Fighting",
    "Sea",
    "Raid",
    "Race",
    "Leviathan",
    "Christmas",
    "Settings"
}

local activeTab = nil

local function setStatus(message, color)
    status.Text = "●  " .. message
    status.TextColor3 = color or C.green
end

local function clearPage()
    for _, child in ipairs(content:GetChildren()) do
        if not child:IsA("UICorner")
        and not child:IsA("UIStroke") then
            child:Destroy()
        end
    end
end

local function addPageTitle(text)
    local t = label(
        content,
        text,
        20,
        C.ice,
        Enum.Font.GothamBold
    )

    t.Position = UDim2.fromOffset(16, 12)
    t.Size = UDim2.new(1, -32, 0, 32)

    return t
end

local function makeRow(parent, y, titleText, initialValue)
    local row = Instance.new("Frame")
    row.Position = UDim2.fromOffset(14, y)
    row.Size = UDim2.new(1, -28, 0, 42)
    row.BackgroundColor3 = C.panel2
    row.Parent = parent
    corner(row, 8)

    local name = label(
        row,
        titleText,
        13,
        C.white,
        Enum.Font.GothamMedium
    )

    name.Position = UDim2.fromOffset(10, 0)
    name.Size = UDim2.new(1, -180, 1, 0)

    local value = label(
        row,
        tostring(initialValue or 0),
        14,
        C.gold,
        Enum.Font.GothamBold
    )

    value.TextXAlignment = Enum.TextXAlignment.Center
    value.Position = UDim2.new(1, -160, 0, 0)
    value.Size = UDim2.fromOffset(48, 42)

    local minus = button(
        row,
        "−",
        UDim2.fromOffset(30, 28),
        UDim2.new(1, -108, 0.5, -14)
    )

    local plus = button(
        row,
        "+",
        UDim2.fromOffset(30, 28),
        UDim2.new(1, -38, 0.5, -14)
    )

    local count = tonumber(initialValue) or 0

    local function refresh()
        value.Text = tostring(count)
    end

    minus.Activated:Connect(function()
        count = math.max(0, count - 1)
        refresh()
        setStatus(titleText .. ": " .. count, C.ice)
    end)

    plus.Activated:Connect(function()
        count = count + 1
        refresh()
        setStatus(titleText .. ": " .. count, C.ice)
    end)

    return {
        get = function()
            return count
        end,

        reset = function()
            count = 0
            refresh()
        end,
    }
end

local function makeChecklist(parent, y, items)
    local refs = {}

    for i, item in ipairs(items) do
        local rowY = y + (i - 1) * 39

        local row = Instance.new("Frame")
        row.Position = UDim2.fromOffset(14, rowY)
        row.Size = UDim2.new(1, -28, 0, 34)
        row.BackgroundColor3 = C.panel2
        row.Parent = parent
        corner(row, 7)

        local check = button(
            row,
            "○",
            UDim2.fromOffset(28, 26),
            UDim2.fromOffset(5, 4)
        )

        local txt = label(
            row,
            item,
            12,
            C.white
        )

        txt.Position = UDim2.fromOffset(42, 0)
        txt.Size = UDim2.new(1, -50, 1, 0)

        local done = false

        check.Activated:Connect(function()
            done = not done

            check.Text = done and "✓" or "○"
            check.TextColor3 = done and C.green or C.white
            txt.TextColor3 = done and C.muted or C.white

            setStatus(
                (done and "Đã hoàn thành: " or "Đã bỏ chọn: ") .. item,
                done and C.green or C.ice
            )
        end)

        table.insert(refs, function()
            done = false
            check.Text = "○"
            check.TextColor3 = C.white
            txt.TextColor3 = C.white
        end)
    end

    return refs
end

local function showTab(tab)
    activeTab = tab
    clearPage()

    if tab == "Home" then

        addPageTitle("Tổng quan hành trình")

        local info = label(
            content,
            "Chào mừng đến với GONZALO HUB!\n\n" ..
            "Đây là bảng theo dõi cá nhân. Bạn có thể tự cập nhật " ..
            "số liệu và đánh dấu nhiệm vụ đã hoàn thành.\n\n" ..
            "Phiên bản: V3.1 Core Beta\n" ..
            "Giao diện: Ice Blue Anime Edition\n" ..
            "Dữ liệu: chỉ lưu trong phiên đang mở.",
            15,
            C.white
        )

        info.Position = UDim2.fromOffset(18, 58)
        info.Size = UDim2.new(1, -36, 0, 160)

        local p = label(
            content,
            "MẸO: Chọn mục ở thanh bên trái để mở checklist và bộ đếm.",
            12,
            C.cyan
        )

        p.Position = UDim2.fromOffset(18, 245)
        p.Size = UDim2.new(1, -36, 0, 50)

    elseif tab == "Christmas" then

        addPageTitle("Sự kiện Noel • Bộ đếm")

        local candy = makeRow(
            content,
            58,
            "Candy đã thu thập",
            0
        )

        local gifts = makeRow(
            content,
            108,
            "Quà đã nhặt",
            0
        )

        local delivered = makeRow(
            content,
            158,
            "Quà đã trao",
            0
        )

        local reset = button(
            content,
            "ĐẶT LẠI BỘ ĐẾM NOEL",
            UDim2.new(1, -28, 0, 36),
            UDim2.fromOffset(14, 220)
        )

        reset.Activated:Connect(function()
            candy.reset()
            gifts.reset()
            delivered.reset()

            setStatus("Đã đặt lại bộ đếm Noel", C.gold)
        end)

    elseif tab == "Settings" then

        addPageTitle("Cài đặt giao diện")

        local note = label(
            content,
            "• Kéo thanh tiêu đề để di chuyển cửa sổ.\n" ..
            "• Nút — thu nhỏ / mở lại giao diện.\n" ..
            "• Nút × đóng giao diện.\n" ..
            "• Trạng thái và bộ đếm chỉ tồn tại trong phiên hiện tại.\n\n" ..
            "Không có chức năng tự động farm, gọi RemoteEvent " ..
            "hoặc can thiệp gameplay.",
            14,
            C.white
        )

        note.Position = UDim2.fromOffset(18, 58)
        note.Size = UDim2.new(1, -36, 0, 190)

    else

        addPageTitle(tab .. " • Checklist")

        local lists = {
            Farm = {
                "Kiểm tra cấp độ hiện tại",
                "Ghi mục tiêu nhiệm vụ",
                "Ghi chú boss cần theo dõi"
            },

            Fruit = {
                "Ghi trái đang sở hữu",
                "Ghi trái muốn tìm",
                "Kiểm tra kho trái"
            },

            Items = {
                "Kiểm tra vật phẩm cần có",
                "Đánh dấu vật phẩm đã nhận",
                "Ghi chú vật phẩm còn thiếu"
            },

            Fighting = {
                "Kiểm tra võ đang sở hữu",
                "Ghi điều kiện mở khóa",
                "Đánh dấu mục tiêu đã hoàn thành"
            },

            Sea = {
                "Theo dõi sự kiện biển",
                "Chuẩn bị vật phẩm cần thiết",
                "Ghi chú tiến trình"
            },

            Raid = {
                "Kiểm tra chip / điều kiện Raid",
                "Theo dõi đảo đã hoàn thành",
                "Ghi chú kết quả Raid"
            },

            Race = {
                "Theo dõi điều kiện Race V2",
                "Theo dõi điều kiện Race V3",
                "Theo dõi điều kiện Race V4"
            },

            Leviathan = {
                "Chuẩn bị cho chuyến săn",
                "Ghi nhận manh mối / tiến trình",
                "Đánh dấu mục tiêu đã hoàn thành"
            },
        }

        local items = lists[tab] or {
            "Ghi chú mục tiêu",
            "Theo dõi tiến trình",
            "Đánh dấu hoàn thành"
        }

        local refs = makeChecklist(content, 58, items)

        local reset = button(
            content,
            "BỎ CHỌN TẤT CẢ",
            UDim2.new(1, -28, 0, 34),
            UDim2.new(0, 14, 1, -48)
        )

        reset.Activated:Connect(function()
            for _, fn in ipairs(refs) do
                fn()
            end

            setStatus("Đã đặt lại checklist " .. tab, C.gold)
        end)
    end
end

for i, tab in ipairs(tabNames) do

    local b = button(
        nav,
        tab,
        UDim2.new(1, 0, 0, 30),
        UDim2.new()
    )

    b.LayoutOrder = i
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.Text = "  " .. tab

    b.Activated:Connect(function()

        showTab(tab)

        for _, item in ipairs(nav:GetChildren()) do
            if item:IsA("TextButton") then
                item.BackgroundColor3 =
                    item.Text:find(tab, 1, true)
                    and C.cyan
                    or C.panel2
            end
        end

        setStatus("Đang mở mục " .. tab, C.ice)
    end)
end

navLayout:GetPropertyChangedSignal(
    "AbsoluteContentSize"
):Connect(function()

    nav.CanvasSize = UDim2.new(
        0,
        0,
        0,
        navLayout.AbsoluteContentSize.Y + 16
    )
end)

local minimized = false
local oldSize = main.Size

minimize.Activated:Connect(function()

    minimized = not minimized

    for _, child in ipairs(main:GetChildren()) do
        if child ~= header and child ~= scale then
            child.Visible = not minimized
        end
    end

    main.Size = minimized
        and UDim2.fromOffset(300, 92)
        or oldSize

    minimize.Text = minimized and "□" or "—"
end)

close.Activated:Connect(function()
    gui:Destroy()
end)

-- Touch + mouse drag using the header.

local dragging = false
local dragStart = nil
local startPos = nil

header.InputBegan:Connect(function(input)

    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)

    if dragging
    and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then

        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)

    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        dragging = false
    end
end)

showTab("Home")

print("GONZALO HUB V3.1 Core Beta loaded.")
