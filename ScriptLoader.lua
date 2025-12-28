--[[
    Script Loader - Tự động load script từ GitHub
    Sử dụng file này để load script Blox Fruits Auto Farm từ GitHub
]]

local function LoadScript(scriptName)
    local githubUrl = "https://raw.githubusercontent.com/loc123z/blox-fruits-autofarm-demo/main/"
    local scriptUrl = githubUrl .. scriptName
    
    print("Đang tải script: " .. scriptName)
    print("URL: " .. scriptUrl)
    
    local success, result = pcall(function()
        return game:HttpGet(scriptUrl)
    end)
    
    if success then
        print("✓ Tải thành công!")
        print("Đang chạy script...")
        loadstring(result)()
    else
        warn("✗ Lỗi khi tải script: " .. tostring(result))
        print("Vui lòng kiểm tra:")
        print("1. Kết nối internet")
        print("2. Link GitHub có đúng không")
        print("3. Executor có hỗ trợ HttpService không")
    end
end

-- ========== MENU ==========
print("=== Blox Fruits Auto Farm - Script Loader ===")
print("")
print("Chọn script để load:")
print("1. BloxFruits_AutoFarm.lua (Cơ bản)")
print("2. BloxFruits_AutoFarm_Advanced.lua (Nâng cao)")
print("")

-- Tự động load script nâng cao (có thể thay đổi)
local choice = 2 -- 1 = Cơ bản, 2 = Nâng cao

if choice == 1 then
    LoadScript("BloxFruits_AutoFarm.lua")
elseif choice == 2 then
    LoadScript("BloxFruits_AutoFarm_Advanced.lua")
else
    print("Lựa chọn không hợp lệ!")
end

-- ========== HOẶC LOAD TRỰC TIẾP ==========
-- Bỏ comment dòng dưới để load trực tiếp script nâng cao:
-- LoadScript("BloxFruits_AutoFarm_Advanced.lua")

