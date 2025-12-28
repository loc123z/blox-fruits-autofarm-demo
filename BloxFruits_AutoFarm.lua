--[[
    Blox Fruits Auto Farm Script
    Sử dụng với Roblox Executor (Synapse X, Script-Ware, etc.)
    
    LƯU Ý: Sử dụng script này có thể vi phạm Terms of Service của Roblox
    Sử dụng có trách nhiệm và tự chịu rủi ro
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local VirtualUser = game:GetService("VirtualUser")

local Player = Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

-- ========== CẤU HÌNH ==========
local Config = {
    Enabled = true,
    FarmNPCs = true,
    AutoCollect = true,
    AutoLevel = true,
    FarmDistance = 50,
    AttackDelay = 0.5,
    CollectDelay = 0.3,
    TargetLevel = nil, -- nil = farm vô hạn
}

-- ========== BIẾN TOÀN CỤC ==========
local TargetNPC = nil
local Farming = false
local LastAttack = 0

-- ========== HÀM TIỆN ÍCH ==========
function GetClosestNPC()
    local closestNPC = nil
    local closestDistance = math.huge
    
    for _, npc in pairs(Workspace:GetChildren()) do
        if npc:FindFirstChild("HumanoidRootPart") and npc:FindFirstChild("Humanoid") then
            local npcHumanoid = npc.Humanoid
            if npcHumanoid.Health > 0 then
                local distance = (HumanoidRootPart.Position - npc.HumanoidRootPart.Position).Magnitude
                if distance < closestDistance and distance < Config.FarmDistance then
                    -- Kiểm tra xem có phải NPC enemy không
                    if npc:FindFirstChild("Head") and npc.Name ~= Character.Name then
                        closestNPC = npc
                        closestDistance = distance
                    end
                end
            end
        end
    end
    
    return closestNPC
end

function GetClosestDrops()
    local drops = {}
    
    for _, item in pairs(Workspace:GetChildren()) do
        if item:IsA("BasePart") and item.Name == "Fruit" or item.Name == "Money" then
            local distance = (HumanoidRootPart.Position - item.Position).Magnitude
            if distance < 50 then
                table.insert(drops, {item = item, distance = distance})
            end
        end
    end
    
    table.sort(drops, function(a, b) return a.distance < b.distance end)
    return drops
end

function TeleportTo(position)
    if HumanoidRootPart then
        HumanoidRootPart.CFrame = CFrame.new(position)
    end
end

function AttackNPC(npc)
    if not npc or not npc:FindFirstChild("HumanoidRootPart") then return end
    
    local npcPosition = npc.HumanoidRootPart.Position
    TeleportTo(npcPosition)
    
    -- Tấn công NPC
    if Character:FindFirstChildOfClass("Tool") then
        local tool = Character:FindFirstChildOfClass("Tool")
        if tool:FindFirstChild("Remote") then
            tool.Remote:FireServer("Click")
        end
    end
    
    -- Sử dụng kỹ năng nếu có
    local args = {
        [1] = "Z",
        [2] = npc.HumanoidRootPart.CFrame
    }
    
    -- Thử các remote events phổ biến
    pcall(function()
        ReplicatedStorage:FindFirstChild("Remotes"):FindFirstChild("Combat"):FireServer(unpack(args))
    end)
end

function CollectDrops()
    local drops = GetClosestDrops()
    
    for _, drop in pairs(drops) do
        if drop.item and drop.item.Parent then
            TeleportTo(drop.item.Position)
            wait(Config.CollectDelay)
        end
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
                -- Di chuyển ngẫu nhiên để tìm NPC
                local randomPosition = HumanoidRootPart.Position + Vector3.new(
                    math.random(-20, 20),
                    0,
                    math.random(-20, 20)
                )
                TeleportTo(randomPosition)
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

-- ========== UI CONTROLS (Optional) ==========
print("=== Blox Fruits Auto Farm ===")
print("Script đã được kích hoạt!")
print("Sử dụng Config để tùy chỉnh")

-- ========== COMMANDS ==========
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
}

-- Lắng nghe commands trong chat (nếu cần)
Player.Chatted:Connect(function(message)
    local cmd = message:lower():split(" ")[1]
    if Commands[cmd] then
        Commands[cmd]()
    end
end)

print("Gõ 'toggle' trong chat để bật/tắt auto farm")

