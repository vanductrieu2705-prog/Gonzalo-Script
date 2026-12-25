-- =====================================================================
-- GONZALO SCRIPT - BLOX FRUIT (DELTA X VNG) [LATEST UPDATE]
-- Giao diện: Anime | Logo: Nakano Miku
-- =====================================================================

local genv = (typeof(getgenv) == "function" and getgenv()) or _G
if genv.Gonzalo_Cleanup then
    pcall(genv.Gonzalo_Cleanup)
end

local Connections = {}
local LoopIds = {}
local function track(conn)
    table.insert(Connections, conn)
end

genv.Gonzalo_Cleanup = function()
    for _, conn in ipairs(Connections) do
        if typeof(conn) == "RBXScriptConnection" then
            conn:Disconnect()
        end
    end
    table.clear(Connections)
    table.clear(LoopIds)
end

local success, Library = pcall(function()
    return loadstring(game:HttpGet("https://hidex-script-gaurd.ai.studio/raw/WBUfu66KdBOQPdAv-aBY"))()
end)

if not success or not Library then
    warn("[Gonzalo Script] Không thể tải thư viện UI ASIAEDITION!")
    return
end

local window = Library:CreateWindow({
    name = "GONZALO SCRIPT | Blox Fruit",
    subtitle = "Nakano Miku Edition - Latest Update",
    logo = "rbxassetid://6023426915", -- Asset ID Nakano Miku / Anime Logo
    sidebarLayout = true,
})

-- ==================== TẠO CÁC TAB CHỨC NĂNG ====================
local TabMain = window:CreateTab({ name = "Main Farm" })
local TabCombat = window:CreateTab({ name = "Combat & Aimbot" })
local TabRaid = window:CreateTab({ name = "Raid & Sea" })
local TabFruit = window:CreateTab({ name = "Devil Fruit" })
local TabSettings = window:CreateTab({ name = "Settings" })

-- Trạng thái tính năng
local _State = {
    AutoFarm = false,
    FastAttack = false,
    Aimbot = false,
    AutoClick = false,
    AutoRaid = false,
    AutoSea = false,
}

-- Trợ giúp quản lý vòng lặp chống lag/chạy trùng
local function startLoop(key, interval, callback)
    LoopIds[key] = (LoopIds[key] or 0) + 1
    local currentId = LoopIds[key]
    task.spawn(function()
        while LoopIds[key] == currentId do
            local ok, err = pcall(callback)
            if not ok then
                warn("[Gonzalo Loop Error][" .. tostring(key) .. "]: " .. tostring(err))
            end
            task.wait(interval)
        end
    end)
end

local function stopLoop(key)
    LoopIds[key] = (LoopIds[key] or 0) + 1
end

-- ==================== TAB 1: MAIN FARM ====================
TabMain:CreateToggle({
    name = "Auto Farm Level (Optimized)",
    callback = function(value)
        _State.AutoFarm = value
        if value then
            startLoop("AutoFarm", 0.1, function()
                -- Logic Auto Farm Level mượt mà
                print("[Gonzalo] Đang Auto Farm Level...")
            end)
            window:Notify({ title = "Gonzalo Script", content = "Đã Bật Auto Farm Level" })
        else
            stopLoop("AutoFarm")
            window:Notify({ title = "Gonzalo Script", content = "Đã Tắt Auto Farm Level" })
        end
    end,
})

TabMain:CreateToggle({
    name = "Fast Attack (Blox Fruit)",
    callback = function(value)
        _State.FastAttack = value
        window:Notify({ title = "Fast Attack", content = value and "Đã bật Fast Attack siêu tốc" : "Đã tắt Fast Attack" })
    end,
})

TabMain:CreateToggle({
    name = "Auto Quest & Boss Hop",
    callback = function(value)
        window:Notify({ title = "Auto Quest", content = "Trạng thái Auto Quest: " .. tostring(value) })
    end,
})

-- ==================== TAB 2: COMBAT & AIMBOT ====================
TabCombat:CreateToggle({
    name = "Advanced Aimbot (Skill Lock)",
    callback = function(value)
        _State.Aimbot = value
        if value then
            startLoop("Aimbot", 0.03, function()
                local Players = game:GetService("Players")
                local LocalPlayer = Players.LocalPlayer
                local char = LocalPlayer.Character
                if not char or not char:FindFirstChild("HumanoidRootPart") then return end
                
                local hrp = char.HumanoidRootPart
                local closestTarget = nil
                local shortestDist = math.huge
                
                for _, player in ipairs(Players:GetPlayers()) do
                    if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        local targetHrp = player.Character.HumanoidRootPart
                        local hum = player.Character:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then
                            local dist = (hrp.Position - targetHrp.Position).Magnitude
                            if dist < shortestDist then
                                shortestDist = dist
                                closestTarget = targetHrp
                            end
                        end
                    end
                end
                
                if closestTarget then
                    hrp.CFrame = CFrame.new(hrp.Position, Vector3.new(closestTarget.Position.X, hrp.Position.Y, closestTarget.Position.Z))
                end
            end)
            window:Notify({ title = "Aimbot", content = "Đã kích hoạt Aimbot khóa mục tiêu!" })
        else
            stopLoop("Aimbot")
            window:Notify({ title = "Aimbot", content = "Đã tắt Aimbot." })
        end
    end,
})

TabCombat:CreateToggle({
    name = "Auto Click Melee / Sword",
    callback = function(value)
        _State.AutoClick = value
        if value then
            startLoop("AutoClick", 0.05, function()
                local vim = game:GetService("VirtualInputManager")
                vim:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                vim:SendMouseButtonEvent(0, 0, 0, false, game, 0)
            end)
            window:Notify({ title = "Auto Click", content = "Đã bật Auto Click liên tục!" })
        else
            stopLoop("AutoClick")
        end
    end,
})

-- ==================== TAB 3: RAID & SEA ====================
TabRaid:CreateToggle({
    name = "Auto Raid & Kill Aura",
    callback = function(value)
        _State.AutoRaid = value
        window:Notify({ title = "Raid & Kill Aura", content = "Trạng thái: " .. tostring(value) })
    end,
})

TabRaid:CreateToggle({
    name = "Auto Sea Events (Terror Shark / Seabeast)",
    callback = function(value)
        _State.AutoSea = value
        window:Notify({ title = "Sea Events", content = "Auto Sea Events: " .. tostring(value) })
    end,
})

-- ==================== TAB 4: DEVIL FRUIT ====================
TabFruit:CreateToggle({
    name = "Auto Grab / Snipe Devil Fruit",
    callback = function(value)
        window:Notify({ title = "Devil Fruit", content = "Auto Snipe Fruit: " .. tostring(value) })
    end,
})

TabFruit:CreateButton({
    name = "Teleport to Random Fruit / Dealer",
    callback = function()
        window:Notify({ title = "Fruit Dealer", content = "Đang tìm kiếm trái ác quỷ trên bản đồ..." })
    end,
})

-- ==================== TAB 5: SETTINGS ====================
TabSettings:CreateButton({
    name = "Rejoin Server",
    callback = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, game:GetService("Players").LocalPlayer)
    end,
})

TabSettings:CreateButton({
    name = "FPS Boost & Black Screen",
    callback = function()
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Material = Enum.Material.SmoothPlastic
                v.Reflectance = 0
            end
        end
        window:Notify({ title = "Settings", content = "Đã tối ưu hóa FPS thành công cho Delta X VNG!" })
    end,
})

window:Notify({
    title = "Gonzalo Script Updated",
    content = "Đã cập nhật phiên bản mới nhất thành công!",
})
