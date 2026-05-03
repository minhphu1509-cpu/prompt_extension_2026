Chào bạn, với tư cách là một Chuyên gia Kiến trúc Phần mềm và Kỹ sư AI, tôi đã phân tích ý tưởng của bạn về một Chrome Extension hỗ trợ tạo nội dung đa phương tiện trên các nền tảng AI của Google.

Dưới đây là bản **Đặc tả Yêu cầu Sản phẩm (PRD)** chi tiết cho dự án này.

---

# TÀI LIỆU ĐẶC TẢ YÊU CẦU SẢN PHẨM (PRD): AI CREATIVE CO-PILOT EXTENSION

## 1. Tóm tắt Dự án (Executive Summary)
Dự án nhằm xây dựng một Chrome Extension mang tên **"AI Creative Co-Pilot"**. Mục tiêu cốt lõi là tối ưu hóa quy trình tạo ảnh và video bằng cách tích hợp trực tiếp một bộ công cụ hỗ trợ xây dựng prompt (Prompt Builder) ngay trên giao diện của Google Gemini và Google Vertex AI (Flow). 

Sản phẩm giải quyết vấn đề "bí ý tưởng" hoặc thiếu kỹ năng Prompt Engineering của người dùng bằng cách cung cấp các tùy chọn trực quan (lighting, camera, weather, etc.) để tạo ra các câu lệnh có độ chính xác cao, giúp AI tạo ra kết quả chất lượng chuyên nghiệp ngay lập tức.

## 2. Chân dung Người dùng (Target Audience & Use Cases)
*   **Content Creators & Marketers:** Cần tạo nhanh hình ảnh minh họa bài viết hoặc video ngắn cho mạng xã hội trên Gemini.
*   **AI Developers/Designers:** Sử dụng Vertex AI (Flow) để thử nghiệm các model Image/Video thế hệ mới của Google (như Imagen 3, Veo).
*   **Người dùng phổ thông:** Muốn khám phá sức mạnh AI nhưng không biết cách mô tả chi tiết các thuật ngữ chuyên môn về nhiếp ảnh/điện ảnh.

## 3. Tính năng Cốt lõi (Core Features)

### 3.1. Nhóm tính năng AI (Smart Prompt Engineering)
*   **Prompt Augmentation:** Tự động tối ưu hóa câu lệnh thô của người dùng thành câu lệnh chuyên sâu dựa trên các tùy chọn đã chọn.
*   **Style Synchronization:** Đề xuất các phong cách nghệ thuật (Cinematic, Cyberpunk, Studio, Minimalism) dựa trên từ khóa chính.
*   **Multi-modal Injection:** Tự động chèn prompt đã được định cấu hình vào ô nhập liệu (Input box) của Gemini hoặc Vertex AI.

### 3.2. Nhóm tính năng cơ bản (UI/UX Extension)
*   **Quick Preset Panel (Trung tâm của ứng dụng):** Một thanh Sidebar hoặc Popup chứa các danh mục:
    *   *Bối cảnh (Context):* Trong nhà, ngoài trời, vũ trụ, dưới nước...
    *   *Ánh sáng (Lighting):* Golden hour, Neon, Soft light, Cinematic lighting...
    *   *Góc Camera (Camera Angle):* Wide shot, Close-up, Bird's eye view, Bokeh...
    *   *Thời điểm (Time):* Hoàng hôn, bình minh, đêm khuya...
    *   *Thời tiết/Môi trường (Weather/Env):* Mưa, sương mù, bão cát, tuyết rơi...
*   **History & Favorite:** Lưu lại các tổ hợp prompt hiệu quả để tái sử dụng.
*   **Toggle Overlay:** Nút bật/tắt nhanh giao diện hỗ trợ ngay cạnh ô Chat của Google.

## 4. Chi tiết Tích hợp AI (AI Integration Deep Dive)

### 4.1. Các mô hình AI đề xuất
Mặc dù Extension chạy trên nền Gemini, hệ thống sẽ sử dụng các model hỗ trợ phía sau để xử lý prompt:
*   **LLM (Gemini API/GPT-4o mini):** Để "dịch" các lựa chọn UI sang một đoạn văn mô tả mượt mà.
*   **Target Models:** Tương thích với **Imagen 3** (Image) và **Veo** (Video) - các model mới nhất của Google.

### 4.2. Luồng xử lý dữ liệu (Data Flow)
1.  **Input:** Người dùng nhập từ khóa cơ bản (ví dụ: "con mèo") + Chọn các tags trên Extension (ví dụ: "ánh sáng neon", "góc quay từ dưới lên").
2.  **Processing (Local/Cloud):**
    *   Extension tổng hợp các Tag.
    *   Sử dụng một Template Prompt cố định hoặc gửi qua LLM để tạo thành một đoạn Prompt hoàn chỉnh: *"A cat, cinematic lighting, neon colors, low angle shot, 4k resolution, hyper-realistic."*
3.  **Output:** Extension sử dụng Content Script để `value` của prompt này vào `textarea` của Gemini và thực hiện giả lập sự kiện `click` nút Send.

### 4.3. Chiến lược Prompt Engineering
Sử dụng cấu trúc **Component-based Prompting**:
`[Subject] + [Action] + [Environment/Context] + [Lighting] + [Camera/Perspective] + [Art Style] + [Quality Tags]`

## 5. Kiến trúc & Công nghệ Đề xuất (Tech Stack Architecture)

*   **Frontend (Extension):** 
    *   **Framework:** React + Vite (nhanh và nhẹ).
    *   **Styling:** Tailwind CSS (đảm bảo không bị xung đột CSS với trang web của Google thông qua Shadow DOM).
    *   **State Management:** Zustand hoặc Chrome Storage API.
*   **Backend (Optional - for Pro features):** 
    *   **Platform:** Node.js (Firebase Functions).
    *   **Database:** Firestore (lưu trữ tùy chọn người dùng và lịch sử prompt đồng bộ giữa các thiết bị).
*   **Chrome Extension Tech:**
    *   **Manifest V3:** Tuân thủ quy định mới nhất của Google.
    *   **Content Scripts:** Để can thiệp và chèn UI vào Gemini/Vertex AI.
    *   **Side Panel API:** Để tạo trải nghiệm sidebar mượt mà không che mất nội dung chính.

## 6. Lộ trình Phát triển (Phases of Development)

### Giai đoạn 1: MVP (4-6 tuần)
*   Xây dựng Extension UI cơ bản (Sidebar).
*   Tích hợp bộ danh mục tùy chọn (Lighting, Camera, etc.).
*   Tính năng Inject Prompt vào Google Gemini.
*   Hỗ trợ tạo ảnh (Imagen).

### Giai đoạn 2: Nâng cao (2 tháng)
*   Tích hợp hỗ trợ Video (Google Veo).
*   Hệ thống lưu trữ Prompt yêu thích (Favorites).
*   AI Prompt Refiner (Sử dụng AI để viết lại prompt hay hơn).
*   Tương thích hoàn toàn với Google Cloud Vertex AI Flow.

## 7. Phân tích Tài nguyên & Đề xuất cải tiến
Dựa trên yêu cầu của bạn về việc tích hợp vào **Flow** và **Gemini**:

*   **Phân tích điểm chạm (Touchpoints):** Giao diện của Gemini và Vertex AI thường xuyên thay đổi selector (ID/Class).
    *   *Cải tiến:* Không nên code cứng (hard-code) các Class CSS của Google. Thay vào đó, hãy sử dụng kỹ thuật nhận diện ô nhập liệu dựa trên thuộc tính `role="textbox"` hoặc `contenteditable="true"`.
*   **Tối ưu trải nghiệm:**
    *   Nên có tính năng **"Negative Prompt"** (Điều người dùng không muốn thấy trong ảnh) - đây là tính năng cực mạnh mà Gemini đôi khi ẩn đi.
    *   **Preview Mode:** Hiển thị một đoạn văn bản tóm tắt prompt trước khi gửi để người dùng kiểm tra.
*   **Tính khả thi về Video:** Google Veo hiện tại đang trong quá trình cập nhật giới hạn. Extension cần có cơ chế kiểm tra định dạng input của video (thời lượng, tỷ lệ khung hình) trước khi gửi prompt.

---
**Kết luận:** Ý tưởng này cực kỳ tiềm năng vì nó lấp đầy khoảng trống về trải nghiệm người dùng (UX Gap) mà các công cụ của Google đang gặp phải: **Tính phức tạp của Prompting**. Với một giao diện "Click-to-Build", bạn sẽ giúp người dùng đạt được kết quả chuyên nghiệp một cách dễ dàng nhất.