--[[
    Blox Fruits Auto Farm Script - Advanced Version
    Phiên bản nâng cao với nhiều tính năng hơn
    
    Tính năng:
    - Auto farm NPCs theo level
    - Auto collect Beli và Fruits
    - Auto level up
    - Auto equip best weapon
    - Auto use abilities
    - Safe teleport
    - Anti-ban features
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

-- ========== CẤU HÌNH NÂNG CAO ==========
local Config = {
    Enabled = true,
    FarmNPCs = true,
    AutoCollect = true,
    AutoLevel = true,
    FarmDistance = 100,
    AttackDelay = 0.3,
    CollectDelay = 0.2,
    TeleportSpeed = 50, -- Tốc độ teleport (thấp hơn = an toàn hơn)
    UseAbilities = true,
    AutoEquipBest = true,
    SafeMode = true, -- Tránh teleport quá nhanh
    TargetLevel = nil, -- nil = farm tất cả
    MinLevel = 1,
    MaxLevel = 1000,
}

-- ========== BIẾN TOÀN CỤC ==========
local TargetNPC = nil
local Farming = false
local LastAttack = 0
local LastTeleport = 0
local Remotes = {}

-- ========== TÌM REMOTES ==========
function FindRemotes()
    local remotesFolder = ReplicatedStorage:FindFirstChild("Remotes")
    if remotesFolder then
        Remotes.Combat = remotesFolder:FindFirstChild("Combat")
        Remotes.CommF_ = remotesFolder:FindFirstChild("CommF_")
        Remotes.CommE = remotesFolder:FindFirstChild("CommE")
    end
end

FindRemotes()

-- ========== HÀM TIỆN ÍCH ==========
function GetPlayerLevel()
    -- Lấy level của player từ leaderstats
    local leaderstats = Player:FindFirstChild("leaderstats")
    if leaderstats then
        local level = leaderstats:FindFirstChild("Level") or leaderstats:FindFirstChild("Lvl")
        if level then
            return level.Value
        end
    end
    return 1
end

function GetNPCLevel(npc)
    -- Lấy level của NPC từ Name hoặc Humanoid
    if npc:FindFirstChild("Humanoid") then
        local displayName = npc.Humanoid.DisplayName
        local level = displayName:match("%d+")
        if level then
            return tonumber(level)
        end
    end
    return 1
end

function GetClosestNPC()
    local closestNPC = nil
    local closestDistance = math.huge
    local playerLevel = GetPlayerLevel()
    
    for _, npc in pairs(Workspace:GetChildren()) do
        if npc:FindFirstChild("HumanoidRootPart") and npc:FindFirstChild("Humanoid") then
            local npcHumanoid = npc.Humanoid
            if npcHumanoid.Health > 0 then
                local npcLevel = GetNPCLevel(npc)
                
                -- Kiểm tra level phù hợp
                if npcLevel >= Config.MinLevel and npcLevel <= Config.MaxLevel then
                    local distance = (HumanoidRootPart.Position - npc.HumanoidRootPart.Position).Magnitude
                    if distance < closestDistance and distance < Config.FarmDistance then
                        -- Kiểm tra xem có phải NPC enemy không
                        if npc:FindFirstChild("Head") and npc.Name ~= Character.Name and not npc:FindFirstChild("IsPlayer") then
                            closestNPC = npc
                            closestDistance = distance
                        end
                    end
                end
            end
        end
    end
    
    return closestNPC
end

function GetClosestDrops()
    local drops = {}
    
    -- Tìm Beli
    for _, item in pairs(Workspace:GetChildren()) do
        if item:IsA("BasePart") or item:IsA("MeshPart") then
            if item.Name:find("Beli") or item.Name:find("Money") or item.Name:find("Fruit") then
                local distance = (HumanoidRootPart.Position - item.Position).Magnitude
                if distance < 50 then
                    table.insert(drops, {item = item, distance = distance})
                end
            end
        end
    end
    
    table.sort(drops, function(a, b) return a.distance < b.distance end)
    return drops
end

function SafeTeleport(position)
    if Config.SafeMode then
        -- Teleport an toàn với tween
        local distance = (HumanoidRootPart.Position - position).Magnitude
        if distance > 100 then
            -- Chia nhỏ quãng đường
            local steps = math.ceil(distance / Config.TeleportSpeed)
            for i = 1, steps do
                local t = i / steps
                local newPos = HumanoidRootPart.Position:Lerp(position, t)
                HumanoidRootPart.CFrame = CFrame.new(newPos)
                wait(0.05)
            end
        else
            HumanoidRootPart.CFrame = CFrame.new(position)
        end
    else
        HumanoidRootPart.CFrame = CFrame.new(position)
    end
end

function AttackNPC(npc)
    if not npc or not npc:FindFirstChild("HumanoidRootPart") then return end
    
    local npcPosition = npc.HumanoidRootPart.Position
    SafeTeleport(npcPosition + Vector3.new(0, 3, 0)) -- Teleport phía trên NPC
    
    -- Tấn công bằng weapon
    if Character:FindFirstChildOfClass("Tool") then
        local tool = Character:FindFirstChildOfClass("Tool")
        if tool:FindFirstChild("Remote") then
            tool.Remote:FireServer("Click")
        end
    end
    
    -- Sử dụng abilities
    if Config.UseAbilities then
        local abilities = {"Z", "X", "C", "V"}
        for _, ability in pairs(abilities) do
            pcall(function()
                if Remotes.Combat then
                    Remotes.Combat:FireServer(ability, npc.HumanoidRootPart.CFrame)
                end
            end)
        end
    end
end

function CollectDrops()
    local drops = GetClosestDrops()
    
    for _, drop in pairs(drops) do
        if drop.item and drop.item.Parent then
            SafeTeleport(drop.item.Position)
            wait(Config.CollectDelay)
        end
    end
end

function EquipBestWeapon()
    if not Config.AutoEquipBest then return end
    
    local bestTool = nil
    local bestDamage = 0
    
    for _, tool in pairs(Player.Backpack:GetChildren()) do
        if tool:IsA("Tool") then
            local damage = 0
            if tool:FindFirstChild("Damage") then
                damage = tool.Damage.Value
            end
            if damage > bestDamage then
                bestDamage = damage
                bestTool = tool
            end
        end
    end
    
    if bestTool then
        bestTool.Parent = Character
    end
end

-- ========== MAIN FARM LOOP ==========
spawn(function()
    while Config.Enabled do
        wait()
        
        if not Character or not HumanoidRootPart then
            Character = Player.Character or Player.CharacterAdded:Wait()
            HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
            Humanoid = Character:WaitForChild("Humanoid")
        end
        
        if Humanoid.Health <= 0 then
            wait(5)
            Character = Player.CharacterAdded:Wait()
            HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
            Humanoid = Character:WaitForChild("Humanoid")
        end
        
        -- Auto Equip Best Weapon
        EquipBestWeapon()
        
        -- Auto Collect
        if Config.AutoCollect then
            CollectDrops()
        end
        
        -- Farm NPCs
        if Config.FarmNPCs then
            TargetNPC = GetClosestNPC()
            
            if TargetNPC and TargetNPC:FindFirstChild("HumanoidRootPart") then
                local npcHumanoid = TargetNPC:FindFirstChild("Humanoid")
                if npcHumanoid and npcHumanoid.Health > 0 then
                    AttackNPC(TargetNPC)
                    wait(Config.AttackDelay)
                end
            else
                -- Di chuyển để tìm NPC
                local randomPosition = HumanoidRootPart.Position + Vector3.new(
                    math.random(-30, 30),
                    0,
                    math.random(-30, 30)
                )
                SafeTeleport(randomPosition)
                wait(1)
            end
        end
    end
end)

-- ========== ANTI-AFK ==========
spawn(function()
    while Config.Enabled do
        wait(30)
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end
end)

-- ========== AUTO LEVEL UP ==========
spawn(function()
    while Config.AutoLevel and Config.Enabled do
        wait(1)
        
        local currentLevel = GetPlayerLevel()
        if Config.TargetLevel and currentLevel >= Config.TargetLevel then
            Config.Enabled = false
            print("Đã đạt level mục tiêu: " .. Config.TargetLevel)
            break
        end
    end
end)

-- ========== UI & COMMANDS ==========
print("=== Blox Fruits Auto Farm - Advanced ===")
print("Script đã được kích hoạt!")
print("Level hiện tại: " .. GetPlayerLevel())

local Commands = {
    ["stop"] = function()
        Config.Enabled = false
        print("Đã dừng auto farm")
    end,
    ["start"] = function()
        Config.Enabled = true
        print("Đã bắt đầu auto farm")
    end,
    ["toggle"] = function()
        Config.Enabled = not Config.Enabled
        print("Auto farm: " .. (Config.Enabled and "BẬT" or "TẮT"))
    end,
    ["level"] = function()
        print("Level hiện tại: " .. GetPlayerLevel())
    end,
    ["config"] = function()
        print("=== Cấu hình ===")
        print("Farm NPCs: " .. tostring(Config.FarmNPCs))
        print("Auto Collect: " .. tostring(Config.AutoCollect))
        print("Farm Distance: " .. Config.FarmDistance)
    end,
}

Player.Chatted:Connect(function(message)
    local args = message:lower():split(" ")
    local cmd = args[1]
    if Commands[cmd] then
        Commands[cmd]()
    end
end)

print("Commands: toggle, start, stop, level, config")

