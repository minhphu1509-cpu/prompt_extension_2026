# Hướng Dẫn Sử Dụng: AI Creative Co-Pilot

Chào mừng bạn đến với **AI Creative Co-Pilot**, công cụ Extension mạnh mẽ được thiết kế để tối ưu hóa quy trình sáng tạo và điều khiển prompt trên nền tảng Google Gemini và Vertex AI (Flow).

---

## 1. Cài đặt Extension vào Google Chrome

Vì đây là Extension đang trong quá trình phát triển (Chưa đưa lên Chrome Store), bạn cần cài đặt thủ công qua chế độ Developer Mode:

1. Mở thư mục gốc của dự án `flow_extension` trong cửa sổ lệnh (Terminal/PowerShell).
2. Chạy lệnh cài đặt và đóng gói mã nguồn:
   ```bash
   npm install
   npm run build
   ```
   *(Lệnh này sẽ tự động sinh ra một thư mục có tên là `dist` chứa toàn bộ code đã biên dịch).*
3. Mở Google Chrome, truy cập vào đường dẫn: `chrome://extensions/`
4. Bật công tắc **"Developer mode"** (Chế độ dành cho nhà phát triển) ở góc phải trên cùng.
5. Bấm vào nút **"Load unpacked"** (Tải tiện ích đã giải nén) ở góc trái trên cùng.
6. Chọn thư mục `dist` nằm trong thư mục dự án của bạn.
7. Bấm biểu tượng "Mảnh ghép" trên thanh công cụ Chrome và **Ghim (Pin)** ứng dụng AI Creative Co-Pilot ra ngoài.

---

## 2. Tính năng Cốt lõi & Cách sử dụng

### 2.1. Tự động nhận diện tài khoản (Premium Unlock)
- Extension tự động sử dụng hàm `chrome.identity` để quét tài khoản Gmail bạn đang đăng nhập trên Chrome.
- Nếu nhận diện thành công, hệ thống sẽ mở khóa các mô hình AI cao cấp. Bạn sẽ thấy tên Email của mình kèm huy hiệu **"Premium Unlocked"** ở góc trên ứng dụng.

### 2.2. Lựa chọn Mô hình Trí tuệ Nhân tạo (AI Models)
Bạn có thể tùy chọn đích đến và mô hình mong muốn:
- **Gemini 1.5 Flash:** Tiêu chuẩn, tốc độ cao.
- **Gemini 1.5 Pro / Ultra:** Chuyên sâu, suy luận logic (Yêu cầu tài khoản).
- **Imagen 3:** Chuyên tạo hình ảnh nghệ thuật trên nền tảng Google Flow.
- **Veo:** Chuyên tạo video từ văn bản trên nền tảng Google Flow.

*Lưu ý: Extension sẽ tự động gắn các thẻ [Tag] bí mật vào câu lệnh (Prompt) của bạn dựa trên mô hình bạn chọn để tối ưu kết quả đầu ra.*

### 2.3. Xây dựng Câu lệnh (Prompt Builder)
Thay vì phải gõ tay các thuật ngữ chuyên ngành phức tạp, bạn có thể thiết kế Prompt bằng cách click chuột:
1. Nhập ý tưởng cơ bản vào ô **Subject / Base Prompt** (Ví dụ: "Một cô gái đang đi dạo").
2. Tải lên **Ảnh gốc (Source Image)** nếu bạn muốn sử dụng tính năng Image-to-Image.
3. Click chọn các thẻ thông số:
   - **Bối cảnh (Context)**
   - **Ánh sáng (Lighting)**
   - **Góc Camera (Camera & Angle)**
   - **Thời tiết (Weather)**
   - **Phong cách Nghệ thuật (Art Style)**

### 2.4. Inject & Generate (Tiêm câu lệnh tự động)
- Sau khi thiết kế xong, hãy bấm nút **"Inject & Generate"**.
- Extension sẽ tự động tổng hợp prompt, tự động **Copy vào Clipboard**, và đồng thời **tự động điền dữ liệu** (cả text lẫn hình ảnh) vào ô chat của Gemini hoặc Google Vertex AI.
- Extension cũng sẽ tự động giả lập phím "Gửi", giúp bạn rảnh tay hoàn toàn.

---

## 3. Khắc phục sự cố (Troubleshooting)

- **Lỗi không tìm thấy ô nhập liệu:** Giao diện của Google thỉnh thoảng sẽ thay đổi (Update UI). Nếu extension báo lỗi không tìm thấy ô nhập, bạn không cần lo lắng vì **Prompt và Ảnh đã được tự động copy vào bộ nhớ tạm (Clipboard)**. Bạn chỉ cần click chuột phải vào ô nhập liệu của Google và chọn `Paste` (hoặc nhấn `Ctrl + V`).
- **Giao diện Extension bị trắng:** Hãy chắc chắn bạn đã chạy lệnh `npm run build` thành công và không báo lỗi màu đỏ. Sau đó vào lại `chrome://extensions/` và bấm nút "Refresh" (hình vòng cung) ở thẻ extension này.
- **Lỗi PowerShell không cho chạy lệnh:** Mở PowerShell và chạy lệnh `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`, sau đó nhấn Y.

---
*Bản quyền phát triển: Hệ thống nội bộ AI Creative Co-Pilot.*
