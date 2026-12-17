---
name: affiliate-video-studio
description: Tạo hàng loạt video TikTok Affiliate 15 giây (9:16, UGC, lời thoại tiếng Việt) từ hàng đợi thư mục sản phẩm (mỗi thư mục có link.txt + ảnh). Tự phân loại sản phẩm (thời trang / gia dụng / mỹ phẩm), viết prompt, chọn ảnh nền theo nhóm, điều khiển trình duyệt vào Google AI Studio (Veo) tạo video, tải về, kiểm tra chất lượng, viết caption có #TTSECampus rồi chuyển thư mục sang "đã làm". Dùng khi người dùng nói "chạy skill", "làm video", "chạy hàng đợi", "tạo video affiliate", hoặc đưa link/ảnh sản phẩm.
---

# Affiliate Video Studio

`SKILL_DIR` = thư mục chứa file này. Mọi script nằm trong `SKILL_DIR\scripts`, chạy bằng:
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "<SKILL_DIR>\scripts\<script>.ps1" <tham số>
```
`queue.ps1` luôn trả về JSON — đọc trường `ok` / `error` để quyết định bước tiếp theo.

## Flow tổng quát
```
 01_cho-lam\<san-pham>\  (link.txt + ảnh)
        │  agent rà hàng đợi, làm lần lượt từng thư mục
        ▼
 [tìm hiểu → phân loại → prompt → ảnh nền theo nhóm → AI Studio → tải về → QC → caption]
        │                                     │
        ▼ thành công                          ▼ lỗi riêng của sản phẩm
 02_da-lam\<san-pham>\                   03_loi\<san-pham>\ (+ loi.txt)
 (video.mp4, caption.txt, prompt.txt, brief.md, log.md, frames\, ảnh gốc)

 Hết lượt AI Studio → KHÔNG chuyển thư mục, dừng, chờ người dùng đổi tài khoản rồi làm tiếp.
```

---

## Bước 0 — Kiểm tra cấu hình (mỗi lần chạy)
```powershell
... queue.ps1 -Action status
```
- **`error: NO_CONFIG`** (lần chạy đầu tiên) → hỏi người dùng **một lần** đường dẫn 3 thư mục, gợi ý mặc định:
  - Chưa làm: `%USERPROFILE%\Desktop\VideoAffiliate\01_cho-lam`
  - Đã làm: `%USERPROFILE%\Desktop\VideoAffiliate\02_da-lam`
  - Lỗi: `%USERPROFILE%\Desktop\VideoAffiliate\03_loi`

  Người dùng đồng ý / đưa đường dẫn khác → chạy:
  ```powershell
  ... queue.ps1 -Action init -Todo "<chưa làm>" -Done "<đã làm>" -ErrorDir "<lỗi>"
  ```
  (thêm `-MaxPerRun N` nếu người dùng muốn giới hạn số video mỗi lần chạy; mặc định 0 = không giới hạn).
  Script tạo 3 thư mục, ghi `config.json` vào `SKILL_DIR` và file `_HUONG-DAN.txt` trong thư mục chưa làm. Nói cho người dùng biết cách thả sản phẩm (xem "Quy ước thư mục sản phẩm" bên dưới). Nếu hàng đợi đang trống thì dừng ở đây.
- **`ok: true`** → đi tiếp. Các lần sau **không hỏi lại** đường dẫn. Người dùng muốn đổi → chạy lại `init`.

## Bước 1 — Lấy hàng đợi
```powershell
... queue.ps1 -Action list
```
- Người dùng đưa link/ảnh **trực tiếp trong chat** → tạo thư mục con trong `todo_dir` (tên ngắn không dấu, ví dụ `ao-thun-gau`), ghi `link.txt`, **copy** ảnh vào, rồi `list` lại.
- `count = 0` → báo "Hàng đợi trống" + nhắc cách thả sản phẩm, rồi dừng.
- Làm lần lượt theo thứ tự trong `items`. Nếu `max_per_run > 0` → chỉ làm tối đa từng ấy thư mục.
- Báo một dòng: "Có N sản phẩm, bắt đầu với <tên>".

## Bước 2 — Xử lý từng sản phẩm (gọi thư mục hiện tại là **P**)

### 2.0 Kiểm tra dở dang (`state` trong kết quả list)
- `ready: false` (không có ảnh) → `fail` với lý do "Thiếu ảnh sản phẩm", sang sản phẩm tiếp.
- `state: has_video` → video đã tải ở lần chạy trước: nếu có `video.mp4` thì nhảy tới **2.7**; nếu chỉ có `clipA.mp4`/`clipB.mp4` thì làm tiếp phần SPLIT còn thiếu.
- `state: has_prompt` → dùng lại `prompt.txt` / `brief.md` có sẵn, nhảy tới **2.4** (không viết lại prompt).
- `state: new` → làm từ 2.1.

### 2.1 Tìm hiểu sản phẩm → `P\brief.md`
1. Nếu có link: mở trong trình duyệt, đọc tên, mô tả, phân loại/màu, thông số **có ghi rõ**. Trang bắt đăng nhập/captcha/chặn → bỏ qua, không vượt captcha. Thiếu link (`missing` có `link`) → không phải lỗi, dựa vào ảnh + ghi chú.
2. Mở và nhìn kỹ **từng ảnh** trong `images`.
3. Đọc `notes` (ghi chú của người dùng trong link.txt) — ưu tiên thông tin này.
4. Ghi `brief.md`: tên ngắn tiếng Việt · loại cụ thể · đặc điểm nhìn thấy · thông tin xác thực từ trang · 3 điểm nên khoe · ảnh chính dùng làm tham chiếu (ảnh rõ nhất, chính diện).

### 2.2 Phân loại
Theo `references/classification.md` → `fashion/apparel` · `fashion/footwear` · `fashion/accessory` · `home-beauty` (kèm nhóm nền `gia-dung` hoặc `my-pham`). Ghi chú "Loai: ..." trong link.txt được ưu tiên.

### 2.3 Viết prompt → `P\prompt.txt`
| Phân loại | Prompt |
|---|---|
| `fashion/apparel` | **nguyên văn** `prompts/fashion-apparel.md`, chỉ sửa theo "QUY TẮC ĐIỀU CHỈNH" |
| `fashion/footwear` | `prompts/fashion-footwear.md` |
| `fashion/accessory` | `prompts/fashion-accessory.md` |
| `home-beauty` | **tự sáng tạo** theo `prompts/home-beauty-framework.md` |

Quy tắc chung: đúng **15.0 giây**, 9:16, 5 cảnh, thoại tiếng Việt giọng nữ miền Nam, mỗi câu ≤ ~12 âm tiết; **không bịa** thông số/chất liệu/giá/khuyến mãi/công dụng; mỹ phẩm không hứa điều trị; **không phụ đề, không chữ trên màn hình, không logo TikTok/icon app**.

### 2.4 Chọn ảnh nền
```powershell
... pick-background.ps1 -Category thoi-trang   # hoặc gia-dung / my-pham
```
(fashion/* → `thoi-trang`; home-beauty → `gia-dung` hoặc `my-pham`). Script tự lùi về `chung` nếu nhóm chưa có ảnh. Mở ảnh nền ra xem; nếu không phải `bg-01-pastel-room.jpg` → viết lại mục "BỐI CẢNH" trong prompt cho đúng ảnh thực tế, lưu lại `prompt.txt`.

### 2.5 Tạo video trên Google AI Studio
Làm theo `references/google-ai-studio-browser.md`. Mặc định chế độ **SINGLE** (AI Studio tạo được 15 giây/lần — đã xác nhận). Chỉ khi giao diện không cho 15 giây mới dùng **SPLIT** (`references/split-15s.md`). Upload: ảnh sản phẩm chính = Reference 1, ảnh nền = Reference 2.

### 2.6 Tải về và đưa vào P
1. **Ngay trước khi bấm Download**, lấy mốc thời gian: `Get-Date -Format s`
2. Bấm Download trên AI Studio.
3. Chuyển file vào P:
   ```powershell
   ... queue.ps1 -Action collect -Folder "<P>" -Since "<mốc thời gian>"
   ```
   (SPLIT: lần lượt `-Name clipA.mp4` và `-Name clipB.mp4`, sau đó ghép:
   `merge-clips.ps1 -ClipA "<P>\clipA.mp4" -ClipB "<P>\clipB.mp4" -OutFile "<P>\video.mp4"` — cần ffmpeg, xin phép người dùng trước khi cài.)
   - `error: NO_DOWNLOAD` → bấm Download lại 1 lần rồi `collect` lại; vẫn lỗi → `fail`.

### 2.7 Kiểm tra chất lượng
```powershell
... check-video.ps1 -Video "<P>\video.mp4" -OutDir "<P>\frames"
```
Mở các ảnh trong `frames` và kiểm tra:
- [ ] Sản phẩm giống ảnh tham chiếu (màu, hình in, chữ, form)
- [ ] Tay/ngón tay không biến dạng rõ rệt
- [ ] Có thoại tiếng Việt, câu cuối không bị cắt (nghe/xem preview trên AI Studio)
- [ ] 9:16, ~15 giây (720x1280 / 24fps là bình thường)
- [ ] Không có logo TikTok, icon app, phụ đề hay chữ lạ do AI tự vẽ

Lỗi nặng → xóa video lỗi, tạo lại (tối đa **2 lần**, có thể chỉnh prompt cho đúng chỗ sai). Vẫn lỗi → `fail` với lý do cụ thể.

### 2.8 Viết caption → `P\caption.txt`
Theo `references/caption.md`: **tối đa 5 hashtag, bắt buộc #TTSECampus**, không bịa thông tin.

### 2.9 Ghi log và chuyển thư mục
1. Ghi `P\log.md`: thời gian, phân loại, model, chế độ SINGLE/SPLIT, ảnh nền đã dùng, số lần tạo lại, ghi chú lỗi nhỏ còn lại.
2. Chuyển sang "đã làm":
   ```powershell
   ... queue.ps1 -Action done -Folder "<P>"
   ```
   - `error: NOT_READY` → đọc `problems` (thiếu video/caption, sai hashtag), sửa rồi chạy lại `done`.
3. Báo một dòng: "✅ <tên> xong → <đường dẫn mới>", rồi sang sản phẩm tiếp theo.

---

## Xử lý lỗi
| Tình huống | Làm gì |
|---|---|
| **Hết lượt / quota / rate limit / "limit reached"** trên AI Studio | **KHÔNG** `fail`, **không** chuyển thư mục. Dừng cả hàng đợi và nhắn: *"Tài khoản Google hiện tại đã hết lượt tạo video. Bạn đăng xuất, đăng nhập tài khoản khác trong trình duyệt rồi nhắn 'tiếp tục' nha. Đang dở: <tên sản phẩm>, còn <N> sản phẩm trong hàng đợi."* Khi người dùng nhắn tiếp tục → mở lại aistudio.google.com, xác nhận đã đăng nhập, chạy lại `list` và làm tiếp từ đúng sản phẩm đang dở (prompt đã lưu sẵn trong P). |
| Chưa đăng nhập / bị đăng xuất | Dừng, nhờ người dùng đăng nhập, chờ "tiếp tục". |
| Link chết / bị chặn / captcha | Không phải lỗi — dùng ảnh + ghi chú. |
| Không có ảnh | `fail -Reason "Thiếu ảnh sản phẩm"` |
| Prompt bị chặn (safety/policy) | Sửa từ ngữ, thử lại tối đa 2 lần → `fail` kèm thông báo lỗi của AI Studio. |
| Ảnh sản phẩm bị từ chối | `fail -Reason "AI Studio từ chối ảnh: <thông báo>"` |
| Video lỗi nặng sau 2 lần tạo lại | `fail` kèm mô tả lỗi cụ thể (ví dụ "hình in trên áo bị biến dạng"). |
| Không tải được video | Thử lại 1 lần → `fail`. |

`fail`:
```powershell
... queue.ps1 -Action fail -Folder "<P>" -Reason "<lý do tiếng Việt>"
```
Sau `fail` vẫn **làm tiếp** sản phẩm kế tiếp (trừ khi lỗi do hết lượt hoặc đăng nhập).

**Không bao giờ:** tự nhập mật khẩu, tự chọn/tạo/đổi tài khoản Google, bấm nâng cấp trả phí, xóa thư mục của người dùng (chỉ di chuyển).

## Báo cáo cuối lượt
```
| Sản phẩm | Loại | Kết quả | Đường dẫn |
|---|---|---|---|
| ao-thun-gau | Quần áo | ✅ Xong | ...\02_da-lam\ao-thun-gau |
| may-xay-mini | Gia dụng | ❌ Lỗi: AI Studio chặn prompt | ...\03_loi\may-xay-mini |
```
+ số sản phẩm còn lại trong hàng đợi (nếu có).

## Quy ước thư mục sản phẩm (nói cho người dùng ở lần đầu)
```
01_cho-lam\
└── ao-thun-gau\            ← tên không dấu
    ├── link.txt            ← dòng 1: link; các dòng sau: ghi chú (màu, size, "Loai: thoi trang"...)
    ├── 1.jpg               ← ảnh rõ nhất
    └── 2.jpg ...
```
Thư mục bắt đầu bằng `_` bị bỏ qua.

## Cấu trúc skill
```
affiliate-video-studio/
├── SKILL.md                      ← quy trình (file này)
├── README.md                     ← hướng dẫn cho người dùng
├── config.json                   ← tạo ở lần chạy đầu (đường dẫn 3 thư mục)
├── prompts/                      ← fashion-apparel / fashion-footwear / fashion-accessory / home-beauty-framework
├── references/                   ← classification / google-ai-studio-browser / split-15s / caption
├── backgrounds/                  ← thoi-trang / gia-dung / my-pham / chung
└── scripts/                      ← queue / pick-background / check-video / merge-clips
```
