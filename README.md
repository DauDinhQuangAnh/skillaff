# 🎬 Affiliate Video Studio — Skill cho Antigravity

Thả thư mục sản phẩm (link + ảnh) vào hàng đợi → nhắn Antigravity **"chạy skill làm video"** → agent tự làm lần lượt: phân loại, viết prompt, chọn nền, tạo video 15 giây trên **Google AI Studio (Veo)**, kiểm tra, viết caption có **#TTSECampus**, rồi chuyển sang thư mục "đã làm".

## 1. Cài vào Antigravity
Copy cả thư mục `affiliate-video-studio` vào:
- Dùng cho mọi dự án: `%USERPROFILE%\.gemini\antigravity\skills\affiliate-video-studio`
- Hoặc chỉ 1 workspace: `<workspace>\.agent\skills\affiliate-video-studio`

(Nếu bản Antigravity của bạn dùng đường dẫn khác, xem mục Skills trong tài liệu của nó — chỉ cần thư mục có `SKILL.md`.)

## 2. Lần chạy đầu tiên
Nhắn: **"chạy skill làm video"**. Agent sẽ hỏi 3 đường dẫn (gợi ý sẵn):
```
Desktop\VideoAffiliate\01_cho-lam   ← bạn thả sản phẩm vào đây
Desktop\VideoAffiliate\02_da-lam    ← video + caption làm xong
Desktop\VideoAffiliate\03_loi       ← sản phẩm bị lỗi (có loi.txt ghi lý do)
```
Agent lưu vào `config.json`, các lần sau không hỏi lại.

## 3. Thêm sản phẩm
```
01_cho-lam\
└── ao-thun-gau\        ← tên không dấu
    ├── link.txt        ← dòng 1: link sản phẩm
    │                     các dòng sau (tuỳ chọn): ghi chú, ví dụ "Loai: thoi trang", "mau trang, size M-XL"
    ├── 1.jpg           ← ảnh rõ nhất
    └── 2.jpg
```
Thư mục bắt đầu bằng `_` sẽ bị bỏ qua (để nháp).

## 4. Kết quả
```
02_da-lam\ao-thun-gau\
├── video.mp4       ← video 15 giây
├── caption.txt     ← caption, tối đa 5 hashtag, luôn có #TTSECampus
├── prompt.txt      ← prompt đã dùng (tạo lại khi cần)
├── brief.md, log.md, frames\
└── link.txt, ảnh gốc
```
Sản phẩm lỗi nằm ở `03_loi` — đọc `loi.txt`, sửa xong kéo thư mục về `01_cho-lam` để chạy lại.

## 5. Khi hết lượt tạo video
Agent sẽ dừng và nhắn bạn. Bạn **đăng xuất, đăng nhập tài khoản Google khác** trong trình duyệt rồi nhắn **"tiếp tục"** — agent làm tiếp đúng sản phẩm đang dở.

## 6. Ảnh nền
Thả ảnh vào `backgrounds\thoi-trang`, `gia-dung`, `my-pham` hoặc `chung`. Agent chọn ngẫu nhiên trong nhóm hợp với sản phẩm (nhóm trống → lấy từ `chung`).

## 7. Tuỳ chỉnh
- Câu thoại, nhân vật, giọng: sửa trong `prompts\`.
- Luật caption / hashtag: `references\caption.md` và `config.json` (`required_hashtag`, `max_hashtags`).
- Giới hạn số video mỗi lần chạy: `max_per_run` trong `config.json` (0 = không giới hạn).
- (Tuỳ chọn) ffmpeg chỉ cần nếu phải ghép 2 clip: `winget install Gyan.FFmpeg`.
