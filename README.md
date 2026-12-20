# Calisthenics Duo — V1

Ứng dụng web/PWA dành cho hai người tập calisthenics. Giao diện tự thích ứng với điện thoại Android, iPhone và máy tính.

## Chạy thử ngay trên máy tính

1. Giải nén thư mục.
2. Trên Windows, nhấp đúp `run-local.bat` (cần cài Python). Hoặc mở Terminal trong thư mục và chạy `py -m http.server 8000`.
3. Mở `http://localhost:8000` trên trình duyệt.
4. Dùng thử các trang Tổng quan, Buổi tập, Thư viện bài tập, Thành tích và Hồ sơ.

Ở chế độ dùng thử, dữ liệu được lưu trong `localStorage` của trình duyệt hiện tại. Chế độ này không tự đồng bộ sang điện thoại khác.

## Cài như ứng dụng trên điện thoại

PWA cần được chạy từ HTTPS hoặc localhost, không phải mở trực tiếp bằng `file://`.

- Đưa các tệp trong thư mục lên một host HTTPS (ví dụ Firebase Hosting, GitHub Pages hoặc Cloudflare Pages).
- Mở đường dẫn HTTPS trên Android/iOS rồi chọn cài/thêm vào màn hình chính.
- Trên máy tính, mở cùng đường dẫn bằng trình duyệt.

## Bật đồng bộ Firebase

1. Tạo một Firebase project tại https://console.firebase.google.com/.
2. Thêm một **Web App** và sao chép cấu hình Firebase Web App.
3. Bật **Authentication → Email/Password**.
4. Tạo **Firestore Database**.
5. Trong Firestore → Rules, dán nội dung tệp `firestore.rules` và xuất bản. Nếu đã xuất bản rules cho V1 trước đó, hãy cập nhật rules mới để cho phép đọc/ghi `duos/{duoId}/plans/shared`.
6. Mở Calisthenics Duo → Cài đặt & đồng bộ → dán Firebase config dạng JSON → Lưu cấu hình & kết nối.
7. Người thứ nhất tạo tài khoản, đăng nhập và chọn **Tạo duo**.
8. Người thứ hai tạo tài khoản riêng, đăng nhập, nhập mã 8 ký tự do người thứ nhất chia sẻ và chọn **Tham gia**.
9. Cả hai mở ứng dụng từ cùng một đường dẫn HTTPS. Buổi tập được lưu trong không gian duo và bảng thống kê sẽ nhận dữ liệu chung.

### Lưu ý bảo mật và vận hành

- Chỉ chia sẻ mã mời Duo; không chia sẻ mật khẩu.
- Firebase Web App config được thiết kế để xuất hiện ở phía trình duyệt. Không bao giờ đưa service-account private key vào ứng dụng web.
- Bộ quy tắc Firestore trong gói này là bộ quy tắc khởi đầu cho mô hình hai thành viên; cần kiểm thử trên Firebase Emulator/Rules Playground trước khi dùng dữ liệu quan trọng.
- Nếu đã tạo Duo và ghép đôi, không xóa hoặc sửa thủ công các tài liệu Firestore.
- Dữ liệu XP chỉ nhằm tạo động lực ghi nhận hoạt động, không đại diện cho trình độ thể lực.

## Công nghệ

- HTML, CSS, JavaScript (ES modules)
- Firebase Authentication (Email/Password)
- Cloud Firestore
- PWA manifest, biểu tượng PNG/SVG và Service Worker

## Phạm vi V1 hiện có

- Giao diện responsive cho mobile và desktop
- Hồ sơ hai thành viên ở chế độ dùng thử
- Thêm buổi tập: ngày, bài tập, hiệp, lần lặp, thời lượng, RPE, ghi chú
- Lịch tập chung theo tuần: đặt bài tập, số hiệp và số lần/giây mục tiêu cho từng ngày
- Mỗi người ghi kết quả thực tế riêng, có thể thấp hơn hoặc cao hơn mục tiêu mà không sửa lịch chung
- Đặt ngày nghỉ, tạo lịch mẫu 3 buổi và xem tiến độ thực hiện trong ngày
- XP, cấp độ, lịch sử tập luyện
- Biểu đồ hoạt động 7 ngày, bảng so sánh và kỷ lục theo bài tập
- Thư viện bài tập cơ bản
- Đăng ký/đăng nhập Firebase, tạo mã mời và tham gia Duo
- Đồng bộ buổi tập và hồ sơ qua Firestore

## Giới hạn cần biết

- Chế độ local demo chỉ chia sẻ dữ liệu trong một trình duyệt trên một thiết bị.
- Để hai điện thoại và máy tính thấy cùng dữ liệu, phải cấu hình Firebase và triển khai lên HTTPS.
- Đây là bản V1 nền tảng; các tính năng như lịch tập theo tuần, nhắc lịch, chương trình tiến triển kỹ năng nâng cao và xác thực kỷ lục vẫn có thể phát triển tiếp.

## V1.2 – Tự thêm bài tập
- Trong mục **Bài tập**, chọn **Thêm bài tập** để tạo bài tập riêng.
- Có thể chọn nhóm: Đẩy, Kéo, Cơ trung tâm, Chân, Linh hoạt, Kỹ năng hoặc Khác.
- Điền tên, cấp độ, nhóm cơ và mô tả; bài tập mới xuất hiện trong thư viện, danh sách ghi buổi tập và danh sách chọn bài trong lịch tập chung.
- Bài tập tự tạo hiện được lưu trong bộ nhớ trình duyệt của thiết bị đang dùng. Chưa tự đồng bộ danh sách bài tập tự tạo giữa các thiết bị qua Firebase; cần nâng cấp phần đồng bộ thư viện ở phiên bản tiếp theo.
