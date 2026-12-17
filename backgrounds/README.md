# Ảnh nền

Ảnh nền chia theo nhóm. Agent chọn **ngẫu nhiên trong nhóm phù hợp** với sản phẩm; nhóm nào chưa có ảnh thì lấy từ `chung/`.

| Thư mục | Dùng cho | Gợi ý ảnh |
|---|---|---|
| `thoi-trang/` | quần áo, giày dép, phụ kiện | phòng ngủ, góc gương, tủ đồ, phòng decor |
| `gia-dung/` | đồ gia dụng, nhà bếp, decor | bếp sáng, bàn ăn, phòng khách, bàn làm việc |
| `my-pham/` | skincare, makeup, chăm sóc cá nhân | bàn trang điểm, phòng tắm sáng, kệ mỹ phẩm |
| `chung/` | dùng được cho mọi nhóm | phòng sáng sủa, mặt bàn trống phía trước |

- Định dạng .jpg / .jpeg / .png / .webp, ảnh dọc 9:16 là tốt nhất, có khoảng trống phía trước (mặt bàn/sàn).
- Đặt tên không dấu: `bg-02-bep-trang.jpg`, `bg-03-ban-trang-diem.jpg`...
- `chung/bg-01-pastel-room.jpg`: phòng decor pastel (pegboard kem, thú bông, tulip hồng, đèn bông hoa) — đã được mô tả sẵn trong prompt quần áo.
- Ảnh nền **khác** ảnh này → agent tự nhìn ảnh và viết lại mục "BỐI CẢNH" trong prompt.
