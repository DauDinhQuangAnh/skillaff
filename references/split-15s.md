# Tách video 15 giây thành 2 clip (chế độ SPLIT)

Dùng khi model Veo trên AI Studio chỉ cho tạo tối đa ~8 giây mỗi lần.

## Nguyên tắc
- Tạo **Clip A** và **Clip B**, mỗi clip tạo ở độ dài tối đa (8s). Script ghép sẽ cắt mỗi clip còn **7.5s** → tổng **15.0s**.
- Cả 2 clip dùng **cùng ảnh sản phẩm + cùng ảnh nền**, và chép **nguyên văn** các mục 2, 3, 4, 6, 7, 8 vào cả hai → giữ đồng nhất nhân vật/sản phẩm/bối cảnh.
- Chỉ đổi mục 1 (thông số) và mục 5 (kịch bản).

## Phân cảnh
| | Clip A (0–7.5s) | Clip B (7.5–15s) |
|---|---|---|
| Cảnh gốc | Scene 1 + 2 + 3 | Scene 4 + 5 |
| Thời gian mới | S1: 0.0–2.5 · S2: 2.5–5.0 · S3: 5.0–7.5 | S4: 0.0–3.5 · S5: 3.5–7.5 |
| Thoại | 3 câu (giữ nguyên) | 2 câu (giữ nguyên) |
| Kết thúc | Câu thoại thứ 3 xong trước 7.3s, khung cuối là cảnh S3 giữ yên | Câu cuối xong trước 7.2s, giữ tư thế 0.3s |

## Mục 1 thay thế cho Clip A
```
1. THÔNG SỐ VIDEO BẮT BUỘC
This is PART A of a 15-second video (seconds 00:00–00:07.5).
Duration: 8 seconds. Aspect ratio 9:16 vertical. 30fps.
Contains exactly three scenes (Scene 1, 2, 3 below) with the timings given.
Complete the third spoken sentence before 7.3 seconds, then hold the last frame naturally.
Do not add any extra scene, introduction or outro. No fade to black.
```

## Mục 1 thay thế cho Clip B
```
1. THÔNG SỐ VIDEO BẮT BUỘC
This is PART B of a 15-second video (continues seamlessly from Part A, same person, same outfit, same room, same lighting).
Duration: 8 seconds. Aspect ratio 9:16 vertical. 30fps.
Contains exactly two scenes (Scene 4 and 5 below) with the timings given.
Start speaking within the first 0.3 seconds. Complete the final sentence before 7.2 seconds.
No introduction, no greeting, no extra scene. No fade to black.
```

## Mục 5 & 9
- Mục 5: chép các scene tương ứng, sửa mốc thời gian theo bảng trên.
- Mục 9: thay "Exactly 15 seconds total duration" → "Exact timing of this part as specified". Bỏ dòng "FINAL OUTPUT DURATION: 15.0 SECONDS ONLY" trong cả 2 clip.
- Mục 8: bỏ "10-second video, 20-second video" (vì clip là 8s).

Lưu: `<P>\prompt-A.txt`, `<P>\prompt-B.txt` (vẫn giữ `prompt.txt` bản đầy đủ). Tải về bằng `queue.ps1 -Action collect -Name clipA.mp4` / `-Name clipB.mp4`, rồi `merge-clips.ps1 ... -OutFile "<P>\video.mp4"`.

## Mẹo đồng nhất
- Nếu AI Studio có tính năng **Extend / kéo dài video** → ưu tiên dùng: tạo Clip A, rồi Extend với prompt Clip B (nhân vật liền mạch hơn). Khi đó video tải về đã liền, chỉ cần kiểm tra độ dài; nếu >15s thì dùng `merge-clips.ps1 -Single <file> -OutFile "<P>\video.mp4"` để cắt đúng 15s.
- Nếu không có Extend: có thể lấy khung hình cuối của Clip A làm ảnh tham chiếu bổ sung cho Clip B (nếu model cho upload thêm ảnh).
