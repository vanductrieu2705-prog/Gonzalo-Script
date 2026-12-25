
--[[
    GONZALO SCRIPT
    Blox Fruits - Delta X VNG
    Vietnamese UI - Ice Blue
    Version 1.0
]]

if getgenv().GonzaloRunning then
    warn("GONZALO SCRIPT is already running!")
    return
end

getgenv().GonzaloRunning = true
getgenv().GonzaloAutoHop = false

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

local PlaceId = game.PlaceId
local CurrentJob = game.JobId

-- CREATE GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "GONZALO_SCRIPT"
GUI.ResetOnSpawn = false

pcall(function()
    GUI.Parent = game:GetService("CoreGui")
end)

if not GUI.Parent then
    GUI.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 290, 0, 330)
Main.Position = UDim2.new(0.5, -145, 0.5, -165)
Main.BackgroundColor3 = Color3.fromRGB(12, 22, 38)
Main.BorderSizePixel = 0
Main.Parent = GUI

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(40, 190, 255)
Stroke.Thickness = 2
Stroke.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 45)
Title.Position = UDim2.new(0, 10, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "❄ GONZALO SCRIPT"
Title.TextColor3 = Color3.fromRGB(80, 210, 255)
Title.TextSize = 21
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

local Sub = Instance.new("TextLabel")
Sub.Size = UDim2.new(1, 0, 0, 22)
Sub.Position = UDim2.new(0, 0, 0, 43)
Sub.BackgroundTransparency = 1
Sub.Text = "DELTA X VNG | BLOX FRUITS"
Sub.TextColor3 = Color3.fromRGB(180, 210, 230)
Sub.TextSize = 10
Sub.Font = Enum.Font.Gotham
Sub.Parent = Main

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -20, 0, 30)
Status.Position = UDim2.new(0, 10, 0, 72)
Status.BackgroundColor3 = Color3.fromRGB(20, 42, 62)
Status.Text = "Trạng thái: Sẵn sàng"
Status.TextColor3 = Color3.fromRGB(100, 220, 255)
Status.TextSize = 12
Status.Font = Enum.Font.Gotham
Status.Parent = Main

Instance.new("UICorner", Status).CornerRadius =
    UDim.new(0, 7)

local function CreateButton(name, position, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -30, 0, 39)
    Button.Position = position
    Button.BackgroundColor3 = Color3.fromRGB(20, 95, 140)
    Button.Text = name
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.TextSize = 13
    Button.Font = Enum.Font.GothamBold
    Button.Parent = Main

    Instance.new("UICorner", Button).CornerRadius =
        UDim.new(0, 8)

    Button.Activated:Connect(callback)
    return Button
end

local function GetServers()
    local Servers = {}
    local Cursor = nil

    for page = 1, 3 do
        local URL =
            "https://games.roblox.com/v1/games/"
            .. PlaceId
            .. "/servers/Public?sortOrder=Asc&limit=100"

        if Cursor then
            URL = URL .. "&cursor=" ..
                HttpService:UrlEncode(Cursor)
        end

        local Success, Response = pcall(function()
            return game:HttpGet(URL)
        end)

        if not Success then
            break
        end

        local Data = HttpService:JSONDecode(Response)

        for _, Server in ipairs(Data.data or {}) do
            if Server.id ~= CurrentJob
                and Server.playing < Server.maxPlayers then
                table.insert(Servers, Server)
            end
        end

        Cursor = Data.nextPageCursor

        if not Cursor then
            break
        end
    end

    return Servers
end

local function Hop(mode)
    Status.Text = "Trạng thái: Đang tìm server..."

    task.spawn(function()
        local Success, Servers = pcall(GetServers)

        if not Success or #Servers == 0 then
            Status.Text = "Không tìm thấy server!"
            return
        end

        local Target

        if mode == "low" then
            table.sort(Servers, function(a, b)
                return a.playing < b.playing
            end)
            Target = Servers[1]
        else
            Target = Servers[math.random(1, #Servers)]
        end

        Status.Text = "Đang chuyển server..."

        local TeleportSuccess, Error = pcall(function()
            TeleportService:TeleportToPlaceInstance(
                PlaceId,
                Target.id,
                LocalPlayer
            )
        end)

        if not TeleportSuccess then
            Status.Text = "Chuyển thất bại: thử lại sau"
            warn(Error)
        end
    end)
end

CreateButton(
    "🌐 RANDOM SERVER HOP",
    UDim2.new(0, 15, 0, 115),
    function()
        Hop("random")
    end
)

CreateButton(
    "👥 LOW PLAYER SERVER",
    UDim2.new(0, 15, 0, 163),
    function()
        Hop("low")
    end
)

local AutoButton

AutoButton = CreateButton(
    "▶ BẬT AUTO HOP",
    UDim2.new(0, 15, 0, 211),
    function()
        getgenv().GonzaloAutoHop =
            not getgenv().GonzaloAutoHop

        if getgenv().GonzaloAutoHop then
            AutoButton.Text = "■ DỪNG AUTO HOP"
            Status.Text = "Auto Hop: Đang bật"

            task.spawn(function()
                while getgenv().GonzaloAutoHop do
                    Hop("random")
                    task.wait(35)
                end
            end)
        else
            AutoButton.Text = "▶ BẬT AUTO HOP"
            Status.Text = "Auto Hop: Đã tắt"
        end
    end
)

CreateButton(
    "✖ ĐÓNG GIAO DIỆN",
    UDim2.new(0, 15, 0, 259),
    function()
        getgenv().GonzaloAutoHop = false
        getgenv().GonzaloRunning = false
        GUI:Destroy()
    end
)

-- MOBILE DRAG
local UserInputService =
    game:GetService("UserInputService")

local Dragging = false
local DragStart, StartPosition

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = true
        DragStart = input.Position
        StartPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if Dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local Delta = input.Position - DragStart

        Main.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + Delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + Delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = false
    end
end)

print("GONZALO SCRIPT loaded successfully!")

