
# Hướng dẫn chọn Kernel thủ công trong VS Code

Nếu bạn không thấy môi trường "Python (Bank Churn Env)" trong danh sách, hãy làm theo cách sau để trỏ trực tiếp:

1. Copy đường dẫn chính xác này:
   D:\Python\vietnam-bank-churn-analysis\venv\Scripts\python.exe

2. Quay lại tab Notebook đang mở (`01_data_loading.ipynb`)
3. Click vào Kernel Picker (góc trên bên phải)
4. Chọn **Select Another Kernel...**
5. Chọn **Python Environments...**
6. Chọn tùy chọn **Enter interpreter path...** (thường ở đầu hoặc cuối danh sách) -> **Find...**
7. Paste đường dẫn đã copy ở bước 1 vào và Enter.

---
Nếu vẫn không được, hãy thử Restart VS Code, đôi khi extension Jupyter cần load lại để nhận diện environment mới.
