# Thao tác Google AI Studio bằng trình duyệt

> Giao diện Google AI Studio thay đổi thường xuyên. Các bước dưới đây mô tả **mục tiêu** của từng thao tác; tên nút có thể khác. Luôn chụp/đọc màn hình để tìm đúng phần tử, đừng click mù theo tọa độ cũ.

## 1. Mở và kiểm tra đăng nhập
1. Mở `https://aistudio.google.com`.
2. Nếu thấy nút "Sign in" / trang đăng nhập Google → **dừng**, nhờ người dùng tự đăng nhập, chờ họ báo xong. Không tự nhập mật khẩu.
3. Nếu hiện hộp thoại điều khoản / chào mừng → đọc, đóng hoặc chấp nhận nếu chỉ là điều khoản dùng thử (nếu liên quan thanh toán → hỏi người dùng).

## 2. Vào chế độ tạo video
- Tìm mục tạo video: thường là **"Generate media"** / **"Video"** / chọn model **Veo** trong ô chọn model ở thanh bên phải của Playground. Có thể vào thẳng `https://aistudio.google.com/generate-video` (nếu link không tồn tại thì quay về trang chủ tìm).
- Chọn model **Veo** phiên bản mới nhất (ưu tiên bản có hỗ trợ **âm thanh/lời thoại** và **ảnh tham chiếu**, ví dụ Veo 3.x). Ghi nhớ tên model để ghi vào `<P>\log.md`.

## 3. Cấu hình (bảng Settings/Run settings)
- **Aspect ratio:** 9:16 (dọc/portrait).
- **Duration:** chọn mức cao nhất. Đọc giá trị tối đa:
  - ≥15s → chế độ SINGLE (đã xác nhận AI Studio làm được 15s/lần — đây là trường hợp bình thường).
  - <15s → chế độ SPLIT (xem `split-15s.md`).
- **Number of videos / output:** 1 (tiết kiệm quota). Có thể 2 nếu người dùng muốn chọn bản đẹp hơn.
- **Audio / Generate audio:** BẬT (cần lời thoại).
- **Resolution:** cao nhất có thể (1080p nếu có).
- **Negative prompt:** nếu có ô riêng → dán nội dung mục 8 vào ô này (vẫn giữ mục 8 trong prompt chính cũng được).

## 4. Upload ảnh
- Tìm nút thêm ảnh: biểu tượng **"+"**, **"Add image"**, **"Reference images"**, **"Ingredients"** hoặc **"Image to video"**.
- Ưu tiên chế độ **Reference images / Ingredients** (cho nhiều ảnh tham chiếu): upload **ảnh sản phẩm trước (Reference 1)**, **ảnh nền sau (Reference 2)**.
- Nếu chỉ có chế độ **1 ảnh (image-to-video / first frame)**: dùng **ảnh sản phẩm**, và mục 4 của prompt mô tả bối cảnh bằng lời thật chi tiết (ảnh nền không upload được).
- Thao tác upload: click nút upload → hộp thoại chọn file của hệ điều hành → nhập **đường dẫn tuyệt đối** của ảnh vào ô "File name" → Enter. Nếu công cụ trình duyệt hỗ trợ set file trực tiếp vào `<input type="file">`, dùng cách đó (ổn định hơn).
- Đợi thumbnail ảnh hiện ra đầy đủ trước khi làm bước tiếp theo.

## 5. Dán prompt và chạy
- Dán toàn bộ nội dung `<P>\prompt.txt` (hoặc `prompt-A.txt`) vào ô prompt. Kiểm tra không bị cắt (nếu có giới hạn ký tự → rút gọn mục 7 và mục 9 trước, **không** cắt mục 2 và mục 5).
- Bấm **Run** / **Generate** (hoặc Ctrl+Enter).
- Chờ: tạo video thường mất 1–6 phút. Kiểm tra mỗi 20–30 giây. Không bấm Run lại khi đang chạy.
- Nếu báo lỗi:
  - *Safety / policy blocked* → xem lại prompt (bỏ từ ngữ nhạy cảm, mô tả cơ thể quá chi tiết, tên thương hiệu), chạy lại.
  - *Quota / rate limit / hết lượt / "limit reached" / "try again later"* → **dừng cả hàng đợi**, không `fail` thư mục. Nhắn người dùng đăng xuất và đăng nhập tài khoản Google khác rồi nhắn "tiếp tục" (xem bảng "Xử lý lỗi" trong SKILL.md). Agent **không** tự đăng nhập, không nhập mật khẩu, không tự nâng cấp trả phí.
  - *Bị đăng xuất giữa chừng* → dừng, nhờ người dùng đăng nhập lại, chờ "tiếp tục".
  - *Ảnh bị từ chối* (ảnh có người thật/trẻ em...) → báo người dùng, thử ảnh sản phẩm khác.

## 6. Tải video về
- Khi video hiện ra: xem preview nhanh, nghe thử thoại.
- Lấy mốc thời gian `Get-Date -Format s` **ngay trước** khi bấm Download.
- Bấm nút **Download** (biểu tượng mũi tên xuống, hoặc menu "⋮" → Download). File vào thư mục Downloads của trình duyệt (mặc định `%USERPROFILE%\Downloads`; nếu trình duyệt lưu chỗ khác, sửa `downloads_dir` trong `config.json`).
- Chạy `queue.ps1 -Action collect -Folder "<P>" -Since "<mốc>"`: script chờ tải xong và chuyển file vào `<P>\video.mp4`.
- Nếu trình duyệt hỏi "Save as" → chọn lưu vào Downloads như bình thường.
- Chế độ SPLIT: lặp lại bước 4–6 cho Clip B (giữ nguyên ảnh đã upload nếu giao diện vẫn còn; nếu bị xóa thì upload lại đúng thứ tự). Ghi lại tên file của Clip A và Clip B.

## 7. Ghi log
Ghi vào `<P>\log.md`: thời gian, model, chế độ (SINGLE/SPLIT), ảnh nền đã dùng, lỗi gặp phải và số lần tạo lại.
