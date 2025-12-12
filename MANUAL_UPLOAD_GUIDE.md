# Hướng Dẫn Upload Thủ Công lên GitHub (Failsafe)

Nếu bạn gặp lỗi mạng (Connection reset) dai dẳng khi push code, hãy sử dụng cách **Upload Thủ Công** này. Đây là cách 100% thành công.

---

## Bước 1: Chuẩn bị files
Đảm bảo bạn đang ở thư mục project:
`D:\Python\vietnam-bank-churn-analysis`

## Bước 2: Truy cập GitHub
1. Mở trình duyệt và vào Repository bạn đã tạo trên GitHub.
2. Nếu Repo còn trống, bạn sẽ thấy dòng chữ **"uploading an existing file"** ở phần Quick setup. Click vào đó.
   - Hoặc tìm nút **Add file** -> **Upload files** ở góc trên bên phải danh sách file.

## Bước 3: Kéo thả (Drag & Drop)
1. Chọn toàn bộ các file và thư mục trong project của bạn (Trừ thư mục `.git`, `venv`, và `.ipynb_checkpoints` nếu có).
   - **Mẹo:** Bạn có thể kéo thả cả thư mục `notebooks`, `data`, `src`, `models`.
2. Kéo chúng vào khung upload trên trình duyệt.

## Bước 4: Commit
1. Đợi các thanh load chạy xong (GitHub đang upload file).
2. Ở ô "Commit changes" bên dưới:
   - Dòng tiêu đề: Ghi "Initial upload"
3. Bấm nút màu xanh **Commit changes**.

## ⚠️ Cách xóa Repo để Upload lại (Nếu làm sai)
Nếu bạn lỡ upload thiếu hoặc sai và muốn làm lại từ đầu:

1. Vào tab **Settings** của Repository đó (thanh công cụ trên cùng).
2. Cuộn xuống dưới cùng tìm phần màu đỏ **Danger Zone**.
3. Bấm **Delete this repository**.
4. Nhập tên của Repository để xác nhận xóa.
5. Sau đó tạo Repository mới và làm lại Bước 2 & 3.

---
## ✅ Hoàn tất!
Code của bạn đã nằm trên GitHub an toàn. Bạn có thể gửi link này cho nhà tuyển dụng.
