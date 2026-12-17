# Viết caption TikTok (caption.txt)

Mỗi sản phẩm làm xong phải có `caption.txt` trong thư mục sản phẩm. Script `queue.ps1 -Action done` sẽ **từ chối chuyển folder** nếu caption sai luật hashtag.

## Luật hashtag (bắt buộc)
- **Tối đa 5 hashtag** tính cả `#TTSECampus`.
- **Luôn có `#TTSECampus`**, đặt đầu tiên trong dòng hashtag.
- 4 hashtag còn lại (có thể ít hơn): 1 tag loại sản phẩm + 1 tag nhóm + 1–2 tag chung.
- Tiếng Việt **không dấu**, viết liền, không trùng nhau, không dùng tên thương hiệu khác, không dùng tag không liên quan để câu view.

| Nhóm | Tag nhóm gợi ý | Tag loại sản phẩm (ví dụ) |
|---|---|---|
| Quần áo | #thoitrangnu #outfit | #aothun #aoformrong #quanjeans #vaydep |
| Giày dép | #giaydep #outfit | #sneaker #sandal #giaythethao |
| Phụ kiện | #phukien #trangsuc | #vongco #khuyentai #tuixach |
| Gia dụng | #giadungtienich #nhacuagon | #maxay #khangiay #hopdung |
| Mỹ phẩm | #skincare #lamdep | #serum #sonmoi #kemchongnang |
| Tag chung | #reviewsanpham #xuhuong #muasamonline | |

## Cấu trúc caption
```
<Dòng 1 – hook, ≤ 60 ký tự, tối đa 1 emoji>
<Dòng 2–3 – 1–2 điểm nổi bật, CHỈ điều thấy trong video/ảnh hoặc trang sản phẩm ghi rõ>
<Dòng 4 – kêu gọi: bấm giỏ hàng xem chi tiết/size/màu>
<Dòng hashtag>
```
- Tổng ≤ 300 ký tự (kể cả hashtag). Giọng giống lời thoại trong video: thân thiện, "mấy bà", "nha", "nè".
- **Không** ghi giá, % giảm giá, "rẻ nhất", "chính hãng 100%", cam kết công dụng (nhất là mỹ phẩm), không viết hoa toàn bộ.
- Nên lặp lại ý của hook video để người xem thấy liền mạch.

## Ví dụ
**Áo thun form rộng in chữ:**
```
Mua áo form rộng nhớ soi 3 chỗ này nha 👀
Bo cổ dày dặn, tay rộng mà bo vẫn gọn, mặc lên dáng xinh.
Ưng form thì bấm giỏ hàng xem size nha!
#TTSECampus #aoformrong #thoitrangnu #outfit #reviewsanpham
```

**Khăn giấy đa năng:**
```
Nhà gọn gàng hơn hẳn nhờ món này nè ✨
Thiết kế treo tường tiện lấy, giấy dày, nhúng nước vẫn chưa rách.
Bấm giỏ hàng xem chi tiết nha!
#TTSECampus #khangiay #giadungtienich #nhacuagon #reviewsanpham
```
(Chỉ viết "nhúng nước vẫn chưa rách" nếu video có cảnh đó **và** bao bì/trang sản phẩm có nói về độ dai.)

## Tự kiểm tra trước khi lưu
- [ ] Đếm hashtag ≤ 5, có `#TTSECampus`
- [ ] Không có thông tin bịa (giá, chất liệu, công dụng không có nguồn)
- [ ] Lưu file UTF-8 tên đúng `caption.txt`
