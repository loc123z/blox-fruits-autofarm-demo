# 🚀 Hướng dẫn chạy Script từ GitHub

## Cách 1: Copy trực tiếp từ GitHub

1. **Mở link**: https://github.com/loc123z/blox-fruits-autofarm-demo/blob/main/BloxFruits_AutoFarm_Advanced.lua
2. **Click nút "Raw"** (hoặc dùng link raw): https://raw.githubusercontent.com/loc123z/blox-fruits-autofarm-demo/main/BloxFruits_AutoFarm_Advanced.lua
3. **Copy toàn bộ code** (Ctrl+A, Ctrl+C)
4. **Mở Roblox Executor** (Synapse X, Script-Ware, Krnl, etc.)
5. **Paste code** vào executor
6. **Nhấn Execute/Run**

## Cách 2: Sử dụng Loadstring (Tự động load từ GitHub)

Sử dụng script loader dưới đây để tự động load từ GitHub:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/loc123z/blox-fruits-autofarm-demo/main/BloxFruits_AutoFarm_Advanced.lua"))()
```

**Cách dùng:**
1. Mở Roblox Executor
2. Paste dòng code trên
3. Nhấn Execute
4. Script sẽ tự động tải và chạy từ GitHub

## Cách 3: Sử dụng Script Loader (File riêng)

Tôi đã tạo file `ScriptLoader.lua` - bạn có thể dùng file này để load script từ GitHub một cách dễ dàng.

## 📋 Yêu cầu

- **Roblox Executor**: Synapse X, Script-Ware, Krnl, hoặc executor khác
- **Game**: Blox Fruits trên Roblox
- **Kết nối Internet**: Để load từ GitHub (nếu dùng loadstring)

## ⚠️ Lưu ý

- Đảm bảo bạn đang ở trong game Blox Fruits trước khi chạy script
- Một số executor có thể cần whitelist domain `raw.githubusercontent.com`
- Nếu loadstring không hoạt động, dùng Cách 1 (copy trực tiếp)

## 🔧 Troubleshooting

**Lỗi: "HttpService is not enabled"**
- Vào Settings → Security → Enable HttpService trong Roblox Studio
- Hoặc dùng executor có hỗ trợ HttpService

**Lỗi: "Failed to load"**
- Kiểm tra kết nối internet
- Thử copy code trực tiếp (Cách 1)
- Kiểm tra link GitHub có đúng không

**Script không chạy:**
- Đảm bảo đang ở trong game Blox Fruits
- Kiểm tra executor có hoạt động không
- Thử reload game và chạy lại

