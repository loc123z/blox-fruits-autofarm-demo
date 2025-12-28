# Hướng dẫn Upload lên GitHub

## Bước 1: Tạo Repository trên GitHub

1. Đăng nhập vào [GitHub](https://github.com)
2. Click nút **"+"** ở góc trên bên phải → chọn **"New repository"**
3. Đặt tên repository (ví dụ: `blox-fruits-autofarm`)
4. Chọn **Public** hoặc **Private** (khuyến nghị Private)
5. **KHÔNG** tích vào "Initialize with README" (vì đã có rồi)
6. Click **"Create repository"**

## Bước 2: Kết nối và Push code

Sau khi tạo repository, GitHub sẽ hiển thị hướng dẫn. Chạy các lệnh sau trong terminal:

```bash
# Thêm remote repository (thay YOUR_USERNAME và YOUR_REPO_NAME)
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git

# Đổi tên branch thành main (nếu cần)
git branch -M main

# Push code lên GitHub
git push -u origin main
```

## Hoặc sử dụng SSH (nếu đã setup SSH key):

```bash
git remote add origin git@github.com:YOUR_USERNAME/YOUR_REPO_NAME.git
git branch -M main
git push -u origin main
```

## Lưu ý:

- Nếu chưa đăng nhập GitHub trên terminal, bạn sẽ cần:
  - Sử dụng Personal Access Token thay vì password
  - Hoặc setup SSH key

## Tạo Personal Access Token:

1. GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Generate new token
3. Chọn quyền `repo`
4. Copy token và dùng khi push (thay cho password)

