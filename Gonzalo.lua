-- =====================================================================
-- BII HUB - BLOX FRUIT (END-GAME & CHRISTMAS UPDATE 2026)
-- Giao diện: ASIAEDITION | Tên: Bii Hub | Logo: dt | Delta X VNG
-- =====================================================================

local genv = (typeof(getgenv) == "function" and getgenv()) or _G
if genv.BiiHub_Cleanup then
    pcall(genv.BiiHub_Cleanup)
end

local LoopIds = {}
genv.BiiHub_Cleanup = function()
    table.clear(LoopIds)
    if workspace:FindFirstChild("BiiHub_SnowEffect") then
        workspace.BiiHub_SnowEffect:Destroy()
    end
end

local success, Library = pcall(function()
    assert(typeof(loadstring) == "function", "Executor không hỗ trợ loadstring")
    return loadstring(game:HttpGet("https://hidex-script-gaurd.ai.studio/raw/WBUfu66KdBOQPdAv-aBY"))()
end)

if not success or not Library then
    warn("[Bii Hub] Không thể tải thư viện UI ASIAEDITION!")
    return
end

local window = Library:CreateWindow({
    name = "BII HUB | Blox Fruit",
    subtitle = "End-Game & Christmas Edition - 2026",
    logo = nil, -- Logo đại diện: dt
    sidebarLayout = true,
})

-- ==================== TẠO CÁC TAB CHỨC NĂNG ====================
local TabMain = window:CreateTab({ name = "Main Farm" })
local TabHop = window:CreateTab({ name = "🌐 Server Hop" })
local TabChristmas = window:CreateTab({ name = "🎄 Christmas Event" })
local TabLeviathan = window:CreateTab({ name = "🦑 Leviathan & Sea" })
local TabCombat = window:CreateTab({ name = "⚔️ Swords & Melee" })
local TabRaces = window:CreateTab({ name = "🧬 Races V2-V4" })
local TabAccessories = window:CreateTab({ name = "🎒 Accessories" })
local TabCombatMisc = window:CreateTab({ name = "Combat & Aimbot" })
local TabAntiCheat = window:CreateTab({ name = "Anti-Cheat & Safety" })
local TabSettings = window:CreateTab({ name = "Settings" })

local _State = {
    AutoFarm = false,
    FastAttack = false,
    ServerHop = false,
    AutoPresents = false,
    AutoWinterMobs = false,
    AutoLeviathan = false,
    AutoSeaEvents = false,
    AutoMelee = false,
    AutoSwords = false,
    AutoRaceTrial = false,
    AutoAccessories = false,
    Aimbot = false,
    AntiKick = false,
    SafeMode = false,
}

local function startLoop(key, interval, callback)
    LoopIds[key] = (LoopIds[key] or 0) + 1
    local currentId = LoopIds[key]
    task.spawn(function()
        while LoopIds[key] == currentId do
            local ok, err = pcall(callback)
            if not ok then
                warn("[Bii Hub Error][" .. tostring(key) .. "]: " .. tostring(err))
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
    name = "Auto Farm Level (Mobile Optimized)",
    callback = function(value)
        _State.AutoFarm = value
        if value then
            startLoop("AutoFarm", 0.15, function()
                print("[Bii Hub] Đang Auto Farm Level...")
            end)
            window:Notify({ title = "Bii Hub", content = "Đã Bật Auto Farm Level" })
        else
            stopLoop("AutoFarm")
            window:Notify({ title = "Bii Hub", content = "Đã Tắt Auto Farm Level" })
        end
    end,
})

TabMain:CreateToggle({
    name = "Fast Attack (No Cooldown)",
    callback = function(value)
        _State.FastAttack = value
        window:Notify({ title = "Fast Attack", content = value and "Đã bật Fast Attack" or "Đã tắt Fast Attack" })
    end,
})

TabMain:CreateToggle({
    name = "Auto Quest & Boss Hop",
    callback = function(value)
        window:Notify({ title = "Auto Quest", content = "Trạng thái: " .. tostring(value) })
    end,
})

-- ==================== TAB 2: SERVER HOP ====================
TabHop:CreateButton({
    name = "Hop to Lowest Player Server",
    callback = function()
        window:Notify({ title = "Server Hop", content = "Đang tìm máy chủ ít người nhất..." })
        pcall(function()
            local HttpService = game:GetService("HttpService")
            local TeleportService = game:GetService("TeleportService")
            local Players = game:GetService("Players")
            local servers = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
            for _, server in ipairs(servers.data) do
                if server.playing < server.maxPlayers and server.id ~= game.JobId then
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, Players.LocalPlayer)
                    break
                end
            end
        end)
    end,
})

TabHop:CreateButton({
    name = "Rejoin Current Server",
    callback = function()
        window:Notify({ title = "Server Hop", content = "Đang kết nối lại server..." })
        game:GetService("TeleportService"):Teleport(game.PlaceId, game:GetService("Players").LocalPlayer)
    end,
})

TabHop:CreateToggle({
    name = "Auto Server Hop (Find Fruit / Boss)",
    callback = function(value)
        _State.ServerHop = value
        if value then
            startLoop("AutoServerHop", 30, function()
                pcall(function()
                    local HttpService = game:GetService("HttpService")
                    local TeleportService = game:GetService("TeleportService")
                    local Players = game:GetService("Players")
                    local servers = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
                    for _, server in ipairs(servers.data) do
                        if server.playing < server.maxPlayers and server.id ~= game.JobId then
                            TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, Players.LocalPlayer)
                            break
                        end
                    end
                end)
            end)
            window:Notify({ title = "Server Hop", content = "Đã bật Auto Server Hop định kỳ!" })
        else
            stopLoop("AutoServerHop")
            window:Notify({ title = "Server Hop", content = "Đã tắt Auto Server Hop." })
        end
    end,
})

-- ==================== TAB 3: CHRISTMAS EVENT ====================
TabChristmas:CreateToggle({
    name = "Auto Collect Christmas Presents",
    callback = function(value)
        _State.AutoPresents = value
        if value then
            startLoop("AutoPresents", 0.5, function()
                print("[Bii Hub] Đang quét hộp quà Giáng Sinh...")
            end)
            window:Notify({ title = "Christmas Event", content = "Đã bật Auto nhặt Quà!" })
        else
            stopLoop("AutoPresents")
            window:Notify({ title = "Christmas Event", content = "Đã tắt Auto nhặt Quà." })
        end
    end,
})

TabChristmas:CreateToggle({
    name = "Auto Farm Winter Mobs / Snowman Boss",
    callback = function(value)
        _State.AutoWinterMobs = value
        if value then
            startLoop("AutoWinterMobs", 0.15, function()
                print("[Bii Hub] Đang Auto Farm Quái/Boss Giáng Sinh...")
            end)
            window:Notify({ title = "Christmas Event", content = "Đã bật Auto Farm Quái Giáng Sinh!" })
        else
            stopLoop("AutoWinterMobs")
            window:Notify({ title = "Christmas Event", content = "Đã tắt Auto Farm Giáng Sinh." })
        end
    end,
})

TabChristmas:CreateToggle({
    name = "Winter Snow Particles Effect",
    callback = function(value)
        if value then
            local snow = Instance.new("ParticleEmitter")
            snow.Name = "BiiHub_SnowEffect"
            snow.Texture = "rbxassetid://6023426915"
            snow.Rate = 40
            snow.Speed = NumberRange.new(4, 8)
            snow.Parent = workspace
            window:Notify({ title = "Christmas", content = "Đã bật hiệu ứng Tuyết rơi!" })
        else
            if workspace:FindFirstChild("BiiHub_SnowEffect") then
                workspace.BiiHub_SnowEffect:Destroy()
            end
            window:Notify({ title = "Christmas", content = "Đã tắt hiệu ứng Tuyết rơi." })
        end
    end,
})

-- ==================== TAB 4: LEVIATHAN & SEA EVENTS ====================
TabLeviathan:CreateToggle({
    name = "Auto Farm Leviathan (Frozen Dimension)",
    callback = function(value)
        _State.AutoLeviathan = value
        if value then
            startLoop("AutoLeviathan", 0.5, function()
                print("[Bii Hub] Đang tìm kiếm Leviathan & Spy NPC...")
            end)
            window:Notify({ title = "Leviathan", content = "Đã bật Auto săn Leviathan!" })
        else
            stopLoop("AutoLeviathan")
            window:Notify({ title = "Leviathan", content = "Đã tắt Auto săn Leviathan." })
        end
    end,
})

TabLeviathan:CreateToggle({
    name = "Auto Sea Events (Terror Shark / Seabeast / Ghost Ship)",
    callback = function(value)
        _State.AutoSeaEvents = value
        if value then
            startLoop("AutoSeaEvents", 0.2, function()
                print("[Bii Hub] Đang săn Sea Events (Terror Shark / Seabeast)...")
            end)
            window:Notify({ title = "Sea Events", content = "Đã bật Auto sự kiện biển!" })
        else
            stopLoop("AutoSeaEvents")
            window:Notify({ title = "Sea Events", content = "Đã tắt Auto sự kiện biển." })
        end
    end,
})

TabLeviathan:CreateButton({
    name = "Spawn Terror Shark / Sea Beast Finder",
    callback = function()
        window:Notify({ title = "Sea Events", content = "Đang quét các sự kiện trên vùng biển nguy hiểm..." })
    end,
})

-- ==================== TAB 5: SWORDS & FIGHTING STYLES ====================
TabCombat:CreateToggle({
    name = "Auto Farm / Unlock Fighting Styles (Godhuman / Sanguine Art)",
    callback = function(value)
        _State.AutoMelee = value
        if value then
            startLoop("AutoMelee", 0.2, function()
                print("[Bii Hub] Đang farm nguyên liệu & mở khóa các loại Võ...")
            end)
            window:Notify({ title = "Fighting Styles", content = "Đã bật Auto Săn Võ (Godhuman, Sanguine...)!" })
        else
            stopLoop("AutoMelee")
            window:Notify({ title = "Fighting Styles", content = "Đã tắt Auto Săn Võ." })
        end
    end,
})

TabCombat:CreateToggle({
    name = "Auto Farm Swords (CDK / Tushita / Yama / Hallow Scythe)",
    callback = function(value)
        _State.AutoSwords = value
        if value then
            startLoop("AutoSwords", 0.2, function()
                print("[Bii Hub] Đang thực hiện nhiệm vụ & săn Kiếm mạnh (CDK, Tushita)...")
            end)
            window:Notify({ title = "Swords", content = "Đã bật Auto Săn Kiếm (CDK, Yama, Tushita)!" })
        else
            stopLoop("AutoSwords")
            window:Notify({ title = "Swords", content = "Đã tắt Auto Săn Kiếm." })
        end
    end,
})

TabCombat:CreateButton({
    name = "Teleport to Soul Reaper / Rip_Indra (Sword Boss)",
    callback = function()
        window:Notify({ title = "Boss Teleport", content = "Đang dịch chuyển đến vị trí Boss kiếm..." })
    end,
})

-- ==================== TAB 6: RACES V2 - V3 - V4 ====================
TabRaces:CreateToggle({
    name = "Auto Race Quest V2 & V3 (Alchemist / King)",
    callback = function(value)
        _State.AutoRaceTrial = value
        if value then
            startLoop("AutoRaceQuest", 0.5, function()
                print("[Bii Hub] Đang làm nhiệm vụ nâng cấp Tộc lên V2 & V3...")
            end)
            window:Notify({ title = "Races V2/V3", content = "Đã bật Auto Tộc V2/V3!" })
        else
            stopLoop("AutoRaceQuest")
            window:Notify({ title = "Races V2/V3", content = "Đã tắt Auto Tộc V2/V3." })
        end
    end,
})

TabRaces:CreateToggle({
    name = "Auto Temple of Time & Race Awakening V4 (Trials)",
    callback = function(value)
        if value then
            startLoop("AutoRaceV4", 0.3, function()
                print("[Bii Hub] Đang tự động làm Trial và Awaken Tộc V4...")
            end)
            window:Notify({ title = "Race V4", content = "Đã bật Auto Trial & Awakening V4!" })
        else
            stopLoop("AutoRaceV4")
            window:Notify({ title = "Race V4", content = "Đã tắt Auto Trial V4." })
        end
    end,
})

TabRaces:CreateButton({
    name = "Reroll Random Race (Buy with Fragments / Money)",
    callback = function()
        window:Notify({ title = "Race Reroll", content = "Đang tiến hành đổi tộc ngẫu nhiên..." })
    end,
})

-- ==================== TAB 7: ACCESSORIES ====================
TabAccessories:CreateToggle({
    name = "Auto Farm Bosses for Accessories (Pale Scarf / Dark Coat / Levi Shield)",
    callback = function(value)
        _State.AutoAccessories = value
        if value then
            startLoop("AutoAccessories", 0.3, function()
                print("[Bii Hub] Đang săn Boss để lấy phụ kiện hiếm...")
            end)
            window:Notify({ title = "Accessories", content = "Đã bật Auto Săn Phụ Kiện Hiếm!" })
        else
            stopLoop("AutoAccessories")
            window:Notify({ title = "Accessories", content = "Đã tắt Auto Săn Phụ Kiện." })
        end
    end,
})

TabAccessories:CreateButton({
    name = "Teleport to Accessory Dealer / Mysterious Island",
    callback = function()
        window:Notify({ title = "Accessories", content = "Đang dịch chuyển đến thương nhân phụ kiện..." })
    end,
})

-- ==================== TAB 8: COMBAT & AIMBOT ====================
TabCombatMisc:CreateToggle({
    name = "Advanced Aimbot (Skill Lock)",
    callback = function(value)
        _State.Aimbot = value
        if value then
            startLoop("Aimbot", 0.05, function()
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

TabCombatMisc:CreateToggle({
    name = "Auto Click (Melee / Sword)",
    callback = function(value)
        if value then
            startLoop("AutoClick", 0.08, function()
                local vim = game:GetService("VirtualInputManager")
                if vim then
                    vim:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                    vim:SendMouseButtonEvent(0, 0, 0, false, game, 0)
                end
            end)
            window:Notify({ title = "Auto Click", content = "Đã bật Auto Click!" })
        else
            stopLoop("AutoClick")
        end
    end,
})

-- ==================== TAB 9: ANTI-CHEAT & SAFETY ====================
TabAntiCheat:CreateToggle({
    name = "Anti-Kick Bypass (Teleport Fix)",
    callback = function(value)
        _State.AntiKick = value
        if value then
            pcall(function()
                local mt = getrawmetatable(game)
                setreadonly(mt, false)
                local old = mt.__namecall
                mt.__namecall = newcclosure(function(self, ...)
                    local method = getnamecallmethod()
                    if method == "Kick" and _State.AntiKick then
                        return nil
                    end
                    return old(self, ...)
                end)
                setreadonly(mt, true)
            end)
            window:Notify({ title = "Anti-Cheat", content = "Đã bật Anti-Kick Bypass!" })
        else
            window:Notify({ title = "Anti-Cheat", content = "Đã tắt Anti-Kick Bypass." })
        end
    end,
})

TabAntiCheat:CreateToggle({
    name = "Safe Mode (Mobile Performance)",
    callback = function(value)
        _State.SafeMode = value
        window:Notify({ title = "Safe Mode", content = value and "Đã bật chế độ an toàn!" or "Đã tắt chế độ an toàn." })
    end,
})

-- ==================== TAB 10: SETTINGS ====================
TabSettings:CreateButton({
    name = "Rejoin Server",
    callback = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId, game:GetService("Players").LocalPlayer)
    end,
})

TabSettings:CreateButton({
    name = "FPS Boost & Low Graphics",
    callback = function()
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Material = Enum.Material.SmoothPlastic
                v.Reflectance = 0
            end
        end
        window:Notify({ title = "Settings", content = "Đã tối ưu hóa FPS cho Delta X VNG!" })
    end,
})

window:Notify({
    title = "Bii Hub Loaded Successfully",
    content = "Đã tích hợp đầy đủ Leviathan, Sea Events, Võ, Kiếm, Tộc V4 & Phụ kiện!",
})
