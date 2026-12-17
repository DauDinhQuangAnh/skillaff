# Phân loại sản phẩm

Dựa vào (theo thứ tự tin cậy): ảnh sản phẩm → tên/mô tả trên trang → danh mục breadcrumb trên trang → từ khóa trong URL → `notes`.

| Nhóm | Từ khóa / dấu hiệu |
|---|---|
| `fashion/apparel` | áo, áo thun, sơ mi, croptop, hoodie, áo khoác, blazer, quần, jeans, short, váy, chân váy, đầm, jumpsuit, đồ bộ, đồ ngủ, đồ bơi, set đồ |
| `fashion/footwear` | giày, sneaker, sandal, dép, guốc, boots, cao gót, slip-on, mule |
| `fashion/accessory` | vòng cổ, dây chuyền, lắc, vòng tay, nhẫn, khuyên tai, bông tai, kẹp tóc, cột tóc, băng đô, túi, ví, balo, mũ, nón, kính, đồng hồ, thắt lưng, khăn |
| `home-beauty` | đồ gia dụng, nhà bếp, nồi, chảo, máy xay, ấm, bình nước, hộp đựng, kệ, đèn, decor, chăn gối, đồ vệ sinh, đồ điện nhỏ, mỹ phẩm, skincare, serum, kem, son, phấn, mascara, sữa rửa mặt, dầu gội, sữa tắm, nước hoa, dụng cụ làm đẹp |

## Nhóm ảnh nền tương ứng
| Phân loại | `pick-background.ps1 -Category` |
|---|---|
| fashion/apparel, fashion/footwear, fashion/accessory | `thoi-trang` |
| home-beauty – đồ gia dụng, bếp, decor, đồ điện nhỏ, vệ sinh | `gia-dung` |
| home-beauty – skincare, makeup, chăm sóc cá nhân, nước hoa | `my-pham` |

Ghi chú `Loai: ...` trong link.txt (thoi trang / gia dung / my pham) được ưu tiên hơn suy đoán.

Trường hợp đặc biệt:
- Set nhiều món (áo + quần) → `fashion/apparel`, mô tả cả set ở mục 2.
- Tất/vớ → `fashion/apparel` (cảnh quay tập trung ở chân).
- Nước hoa, dụng cụ làm đẹp (máy uốn tóc, gương) → `home-beauty`.
- Không chắc chắn (≥2 nhóm đều hợp lý) → hỏi người dùng một câu ngắn.
