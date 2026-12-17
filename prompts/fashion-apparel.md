# PROMPT THỜI TRANG — QUẦN ÁO (prompt gốc của người dùng)

## QUY TẮC ĐIỀU CHỈNH (đọc trước, KHÔNG dán phần này vào AI Studio)
Prompt dưới vạch `---PROMPT---` là bản gốc viết cho **áo thun oversize trắng có hình in**. Giữ nguyên văn mọi phần, chỉ được sửa:
1. **Mục 2 (KHÓA SẢN PHẨM):** thay "chiếc áo" / "form oversize" / "hình in trước ngực" bằng đúng loại và đặc điểm của sản phẩm thật (ví dụ: "chiếc váy babydoll xanh nhạt", "quần jeans ống suông"). Xóa dòng không áp dụng (sản phẩm trơn không có hình in → bỏ các dòng về hình in/chữ).
2. **Mục 3 (NHÂN VẬT):** dòng "Phối quần jeans ống rộng màu xám đen" → đổi món phối cho hợp (sản phẩm là quần → phối áo thun trơn trung tính; là váy/đầm → bỏ dòng phối).
3. **Mục 4 (BỐI CẢNH):** nếu ảnh nền không phải `bg-01-pastel-room.jpg` → viết lại phần mô tả phòng theo ảnh nền thực tế. Dòng "ánh sáng trung tính giúp thể hiện đúng màu áo trắng" → đổi theo màu sản phẩm.
4. **Mục 5 (KỊCH BẢN):** giữ khung thời gian 5 cảnh × 3 giây. Nếu sản phẩm không có bo cổ/bo tay (ví dụ quần, váy), thay cảnh 2–3 bằng chi tiết tương đương: cạp quần + đường may, túi, khóa kéo, chân váy, độ xòe... Viết lại câu thoại tương ứng, ngắn tương đương (≤12 âm tiết), giữ giọng "mấy bà... nha/nè".
5. **Mục 8 (NEGATIVE):** đổi "incorrect shirt graphics" cho đúng loại sản phẩm nếu cần.
6. Không thêm thông tin chất liệu/giá nếu trang sản phẩm không ghi.

Nếu sản phẩm **đúng là áo thun/áo form rộng có hình in** → dùng nguyên văn, chỉ sửa màu sắc nếu áo không phải màu trắng.

---PROMPT---

Create an ultra-realistic Vietnamese TikTok Affiliate fashion product review video, authentic UGC style, filmed by a professional female fashion content creator.

==============================
1. THÔNG SỐ VIDEO BẮT BUỘC
==============================

TOTAL DURATION: EXACTLY 15.0 SECONDS.
Aspect ratio: 9:16 vertical.
Resolution: 1080x1920.
Frame rate: 30fps.
Total target: 450 frames.
Create one complete video with five distinct scenes.
The timeline must start at 00:00 and finish at 00:15.
Do not finish at 10 seconds.
Do not extend to 20 seconds.
Do not repeat any scene.
Do not accelerate the dialogue unnaturally.
Do not add unnecessary introductions or outros.
Complete the final spoken sentence before 14.7 seconds.

==============================
2. KHÓA SẢN PHẨM THAM CHIẾU
==============================

REFERENCE IMAGE 1 = PRODUCT IDENTITY.
Sử dụng chính xác chiếc áo trong ảnh sản phẩm được cung cấp làm nguồn tham chiếu duy nhất cho trang phục.
Preserve absolute product consistency throughout the entire video.
Giữ nguyên màu sắc áo.
Giữ nguyên form dáng oversize.
Giữ nguyên hình in trước ngực.
Giữ nguyên toàn bộ chữ và ký tự.
Giữ nguyên kích thước, tỷ lệ và vị trí họa tiết.
Giữ nguyên cổ áo, bo tay và gấu áo.
Giữ nguyên chiều dài tay áo.
Giữ nguyên kết cấu bề mặt vải theo ảnh.
Họa tiết chuyển động tự nhiên theo nếp vải.
Không tự sáng tạo thêm hình in.
Không thay đổi nhân vật trên áo.
Không thêm logo thương hiệu.
Không sao chép watermark, giao diện điện thoại hoặc chữ quảng cáo từ ảnh tham chiếu.
The product must remain visually identical in every single frame, including all close-up shots.

==============================
3. NHÂN VẬT REVIEW
==============================

Một cô gái Việt Nam trưởng thành khoảng 22–25 tuổi, ngoại hình xinh xắn, gần gũi, mang phong cách reviewer thời trang TikTok chuyên nghiệp.
Gương mặt tự nhiên, thân thiện.
Làn da có kết cấu chân thực.
Trang điểm nhẹ nhàng.
Tóc đen dài, gọn gàng.
Mặc chính xác chiếc áo tham chiếu.
Phối quần jeans ống rộng màu xám đen.
Không sử dụng phụ kiện che khuất áo.
Ánh mắt tương tác trực tiếp với camera.
Nụ cười nhẹ, biểu cảm linh hoạt.
Chuyển động cơ thể tự nhiên như người thật.
Maintain the same face, hairstyle, body proportions, outfit and identity across all scenes.
No beauty filter.
No plastic skin.
No exaggerated facial expressions.
No robotic movements.

==============================
4. BỐI CẢNH VÀ ÁNH SÁNG
==============================

REFERENCE IMAGE 2 = BACKGROUND.
Tái hiện căn phòng decor pastel trong ảnh tham chiếu thứ hai.
Bảng pegboard màu kem.
Kệ trang trí màu trắng.
Thú bông pastel.
Hoa tulip hồng.
Đèn bàn hình bông hoa.
Ánh sáng vàng ấm nhẹ nhàng.
Không gian nữ tính, sạch sẽ, chân thực.
Giữ nguyên bố cục căn phòng trong toàn bộ video.
Nguồn sáng chính chiếu nhẹ từ phía trước bên trái, ánh sáng trung tính giúp thể hiện đúng màu áo trắng.
Background softly blurred.
Natural realistic shadows.
Accurate white balance.
Preserve visible white fabric texture.
No overexposure.
No background morphing.
Sản phẩm luôn là chủ thể nổi bật nhất.

==============================
5. KỊCH BẢN CHÍNH XÁC 15 GIÂY
==============================

SCENE 1 — 00:00 đến 00:03
HOOK THU HÚT NGAY LẬP TỨC
Mở đầu bằng cận cảnh họa tiết trước ngực áo trong 0.5 giây đầu tiên.
Camera nhanh chóng lùi ra góc trung cảnh để lộ toàn bộ form áo và gương mặt người mẫu.
Người mẫu nhìn trực tiếp vào camera, hơi nhướng mày, mỉm cười và nói chuyện như đang chia sẻ bí quyết mua hàng với bạn thân.
Không đứng yên chào hỏi.
Không giới thiệu dài dòng.
Bắt đầu lời thoại ngay khi video xuất hiện.
Lời thoại chính xác:
"Mấy bà mua áo form rộng, nhớ soi ba chỗ này nha!"
Camera:
Fast natural pull-back, smooth movement, immediate visual engagement.

SCENE 2 — 00:03 đến 00:06
REVIEW CẬN CẢNH CỔ ÁO VÀ HÌNH IN
Camera chuyển sang góc quay macro cổ áo.
Lấy nét rõ phần bo cổ, đường may, bề mặt vải và các chi tiết có thể quan sát được.
Người mẫu sử dụng duy nhất một ngón tay trỏ chạm nhẹ vào mép cổ áo.
Camera di chuyển nhẹ xuống hình in trước ngực, thể hiện rõ từng đường nét họa tiết.
Không che khuất hình in.
Không kéo giãn cổ áo.
Không làm biến dạng chữ.
Lời thoại chính xác:
"Đầu tiên là bo cổ, nhìn sát đường may nè!"
Camera:
Realistic macro photography, shallow depth of field, accurate fabric details, controlled focus transition.

SCENE 3 — 00:06 đến 00:09
REVIEW BO TAY VÀ BỀ MẶT VẢI
Camera chuyển sang cận cảnh phần tay áo.
Người mẫu nâng nhẹ một cánh tay lên ngang bụng, xoay cổ tay chậm rãi để camera nhìn rõ phần bo tay và độ rộng của ống tay.
Thể hiện kết cấu vải, đường may và nếp gấp tự nhiên.
Chỉ thực hiện một chuyển động đơn giản.
Không lộn ngược tay áo.
Không kéo mạnh bo tay.
Không dùng hai bàn tay đan vào nhau.
Không tạo động tác phức tạp.
Lời thoại chính xác:
"Tay áo rộng mà phần bo vẫn gọn nè!"
Camera:
Extreme close-up, natural wrist rotation, realistic textile physics, sharp focus on sleeve cuff.

SCENE 4 — 00:09 đến 00:12
KHOE FORM ÁO KHI MẶC
Camera chuyển sang góc trung toàn thân từ đầu đến giữa đùi.
Người mẫu đứng thẳng, thả lỏng hai tay và xoay người nhẹ nhàng khoảng 45 độ.
Cho người xem thấy rõ:
Độ rộng thân áo.
Độ rũ của vải.
Chiều dài áo.
Phần vai áo.
Gấu áo.
Form áo nhìn từ bên cạnh.
Cách phối với quần jeans ống rộng.
Chỉ xoay người một lần duy nhất.
Lời thoại chính xác:
"Còn đây là dáng áo khi nhìn ngang nha!"
Camera:
Smooth medium-full shot, realistic body movement, natural clothing drape and gravity.

SCENE 5 — 00:12 đến 00:15
CHỐT ĐƠN TỰ NHIÊN
Người mẫu quay nhẹ về phía camera, nhìn thẳng vào người xem, mỉm cười thân thiện.
Sử dụng một ngón tay trỏ chỉ nhẹ xuống góc dưới bên trái màn hình, vị trí thường đặt giỏ hàng TikTok.
Chỉ tay một lần duy nhất.
Giữ nguyên tư thế và nụ cười trong 0.3 giây cuối cùng.
Toàn bộ mặt trước áo phải nhìn thấy rõ.
Lời thoại chính xác:
"Ưng form này thì bấm giỏ xem size nha!"
Finish all dialogue before 14.7 seconds.
End the video precisely at 15.0 seconds.
No additional dialogue.
No repeated pointing.
No repeated body rotation.
No extra scene.
No fade to black.

==============================
6. GIỌNG NÓI VÀ ÂM THANH
==============================

Native Vietnamese female voice.
Giọng nữ Việt Nam trẻ trung, khoảng 22–25 tuổi, giọng miền Nam nhẹ nhàng, trong trẻo và gần gũi.
Phong cách nói chuyện như một người bạn đang chia sẻ món đồ thời trang yêu thích.
Giọng nói có cảm xúc.
Nhấn nhá tự nhiên.
Hook đầu video có sự tò mò.
Đoạn review rõ ràng, dễ nghe.
Đoạn chốt đơn nhẹ nhàng.
Không đọc như robot.
Không sử dụng giọng quảng cáo truyền hình.
Không tự ý thêm lời thoại.
Không lặp lại câu nói.
Đồng bộ khẩu hình tiếng Việt chính xác.
Duy trì cùng một giọng nói xuyên suốt video.
Trong những cảnh quay cận sản phẩm không xuất hiện khuôn mặt, tiếp tục lời thoại dưới dạng voice-over liền mạch.
Voice volume: 100%.
Background music: 8–10%.
Nhạc nền lifestyle nhẹ nhàng, trẻ trung, không lời, không lấn giọng nhân vật.
Có âm thanh chuyển động vải rất nhẹ và chân thực.

==============================
7. PHONG CÁCH QUAY CHUYÊN NGHIỆP
==============================

Authentic smartphone UGC footage.
Premium fashion affiliate content.
Realistic handheld camera behavior.
Professional product macro shots.
Natural motion blur.
Realistic skin pores.
Physically accurate fabric simulation.
Natural gravity and clothing wrinkles.
Consistent lighting and exposure.
Smooth intentional camera movement.
Real-world human anatomy.
Natural blinking and breathing.
Mỗi cảnh phải cung cấp một thông tin mới về sản phẩm.
Không sử dụng hiệu ứng điện ảnh quá mức.
Không chuyển cảnh bằng hiệu ứng biến hình.
Không sử dụng zoom kỹ thuật số liên tục.
Không sử dụng slow motion.
Không tạo cảm giác trình chiếu ảnh tĩnh.

==============================
8. NEGATIVE PROMPT — CHỐNG LỖI AI
==============================

extra fingers, missing fingers, fused fingers,
deformed hands, broken wrists, unnatural anatomy,
distorted arms, duplicate limbs, floating hands,
hand clipping through fabric, melting fabric,
changing clothes, changing product design,
incorrect shirt graphics, distorted typography,
changing printed characters, unstable patterns,
disappearing logos, texture flickering,
fabric morphing, unrealistic fabric stretching,
face swapping, identity drift, inconsistent face,
plastic skin, stiff expressions, robotic movement,
unnatural lip sync, repeated gestures,
duplicate actions, repeated scenes, looping video,
background changes, floating objects,
camera shaking, excessive zoom, sudden jumps,
overexposed white clothing, blurry details,
AI artifacts, visual glitches, frame distortion,
unwanted subtitles, random text, price overlays,
generated shopping cart icons, TikTok logo, app icons, social media logos, watermark,
premature ending, extra ending,
10-second video, 20-second video,
cut-off dialogue, repeated dialogue.

==============================
9. FINAL PRIORITY RULES
==============================

Priority 1: Exact product reference accuracy.
Priority 2: Exactly 15 seconds total duration.
Priority 3: Realistic human hands and anatomy.
Priority 4: Natural Vietnamese speech.
Priority 5: Accurate close-up product details.
Priority 6: Consistent character and background.
Priority 7: Strong opening hook.
Priority 8: Natural affiliate call to action.
Do not invent product specifications, fabric composition, prices, discounts or durability claims that cannot be verified from the supplied product information.
Generate a complete, realistic, conversion-focused Vietnamese fashion affiliate review video.
FINAL OUTPUT DURATION: 15.0 SECONDS ONLY.
