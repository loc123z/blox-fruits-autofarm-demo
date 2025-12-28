# 🍎 Blox Fruits Auto Farm Script

Script tự động farm cho game Roblox Blox Fruits.

## ⚠️ CẢNH BÁO

- Script này có thể vi phạm **Terms of Service** của Roblox
- Sử dụng có thể dẫn đến **ban tài khoản**
- Chỉ sử dụng cho mục đích học tập và nghiên cứu
- **Tự chịu trách nhiệm** khi sử dụng

## 📋 Tính năng

### Phiên bản Cơ bản (`BloxFruits_AutoFarm.lua`)
- ✅ Auto farm NPCs
- ✅ Auto collect items (Beli, Fruits)
- ✅ Anti-AFK
- ✅ Commands đơn giản

### Phiên bản Nâng cao (`BloxFruits_AutoFarm_Advanced.lua`)
- ✅ Tất cả tính năng phiên bản cơ bản
- ✅ Auto farm theo level
- ✅ Auto equip weapon tốt nhất
- ✅ Auto sử dụng abilities (Z, X, C, V)
- ✅ Safe teleport (giảm nguy cơ bị ban)
- ✅ Nhiều commands và tùy chỉnh hơn

## 🚀 Cách sử dụng

### Cách 1: Load trực tiếp từ GitHub (Khuyến nghị)

**Script Nâng cao:**
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/loc123z/blox-fruits-autofarm-demo/main/BloxFruits_AutoFarm_Advanced.lua"))()
```

**Script Cơ bản:**
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/loc123z/blox-fruits-autofarm-demo/main/BloxFruits_AutoFarm.lua"))()
```

**Cách dùng:**
1. Mở Roblox và vào game **Blox Fruits**
2. Mở **Roblox Executor** (Synapse X, Script-Ware, Krnl, etc.)
3. **Copy** dòng code trên và **paste** vào executor
4. Nhấn **Execute/Run**

### Cách 2: Copy code trực tiếp

1. **Mở link**: https://github.com/loc123z/blox-fruits-autofarm-demo/blob/main/BloxFruits_AutoFarm_Advanced.lua
2. **Click nút "Raw"** để xem code thuần
3. **Copy toàn bộ code** (Ctrl+A, Ctrl+C)
4. **Paste** vào executor và **Execute**

📖 Xem hướng dẫn chi tiết tại [HOW_TO_USE.md](HOW_TO_USE.md)

## ⌨️ Commands trong game

### Phiên bản Cơ bản:
- `toggle` - Bật/tắt auto farm
- `start` - Bắt đầu auto farm
- `stop` - Dừng auto farm

### Phiên bản Nâng cao:
- `toggle` - Bật/tắt auto farm
- `start` - Bắt đầu auto farm
- `stop` - Dừng auto farm
- `level` - Xem level hiện tại
- `config` - Xem cấu hình hiện tại

## ⚙️ Cấu hình

Bạn có thể chỉnh sửa các thông số trong phần `Config`:

```lua
local Config = {
    Enabled = true,              -- Bật/tắt script
    FarmNPCs = true,             -- Auto farm NPCs
    AutoCollect = true,          -- Auto collect items
    AutoLevel = true,            -- Auto level up
    FarmDistance = 100,          -- Khoảng cách farm (studs)
    AttackDelay = 0.3,           -- Độ trễ giữa các lần tấn công
    CollectDelay = 0.2,          -- Độ trễ khi collect
    TeleportSpeed = 50,          -- Tốc độ teleport
    UseAbilities = true,         -- Sử dụng abilities
    AutoEquipBest = true,        -- Tự động equip weapon tốt nhất
    SafeMode = true,             -- Chế độ an toàn
    MinLevel = 1,                -- Level NPC tối thiểu
    MaxLevel = 1000,             -- Level NPC tối đa
}
```

## 📝 Lưu ý

- Script có thể cần điều chỉnh tùy theo phiên bản game
- Một số tính năng có thể không hoạt động nếu game cập nhật
- Nên sử dụng ở chế độ riêng tư hoặc server riêng
- Luôn backup tài khoản trước khi sử dụng

## 🔧 Yêu cầu

- Roblox Executor (Synapse X, Script-Ware, Krnl, etc.)
- Game Blox Fruits

## 📄 License

Chỉ dùng cho mục đích giáo dục và nghiên cứu.

## 🙏 Disclaimer

Tác giả không chịu trách nhiệm về bất kỳ hậu quả nào khi sử dụng script này.

