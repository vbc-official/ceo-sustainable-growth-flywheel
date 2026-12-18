# Thiết kế Bánh đà tăng trưởng bền vững (Growth Flywheel) dài hạn

> **Nhóm chuyên môn:** Chiến lược CEO, Quản trị & Khởi nghiệp | **Kho độc lập:** `vbc-official/ceo-sustainable-growth-flywheel` | **Giấy phép:** MIT

Tổng hợp chiến lược vận hành thành Bánh đà tăng trưởng khép kín (Growth Flywheel - Jim Collins / Amazon): xác định 4-6 mắt xích tự khuếch đại lẫn nhau, loại bỏ lực cản (Friction) và đo lường gia tốc quay của bánh đà qua từng quý.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Thiết kế Bánh đà tăng trưởng bền vững (Growth Flywheel) dài hạn** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp đang tăng trưởng theo kiểu 'đẩy đá lên dốc' (phải liên tục đốt tiền quảng cáo hoặc ép Sales mới có doanh thu, hễ dừng chi tiền là tụt dốc).
- CEO muốn kết nối các mảnh ghép rời rạc (Sản phẩm, Marketing, Bán hàng, Vận hành, Dữ liệu) thành một động cơ tăng trưởng tự duy trì và tích lũy động lượng.
- Cần thống nhất bức tranh dài hạn 3-5 năm để toàn bộ công ty hiểu mỗi phòng ban đang góp lực đẩy vào bánh đà chung như thế nào.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ceo-sustainable-growth-flywheel` để thực hiện: Thiết kế Bánh đà tăng trưởng bền vững (Growth Flywheel) dài hạn."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Thiết kế Bánh đà tăng trưởng bền vững (Growth Flywheel) dài hạn."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Thiết kế Bánh đà tăng trưởng bền vững (Growth Flywheel) dài hạn."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Khái niệm Bánh đà (The Flywheel Effect) của Jim Collins (Good to Great / Turning the Flywheel).
- Mô hình Bánh đà tăng trưởng của Amazon, HubSpot (Attract - Engage - Delight) và Hiệu ứng mạng lưới dữ liệu.
- Nguyên lý Tăng trưởng kép (Compounding Growth) và Tối ưu hóa lực cản (Friction Reduction).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Dữ liệu tăng trưởng 24 tháng qua** | Các nguồn mang lại khách hàng hiệu quả nhất (Organic, Referral, Ads, Đối tác) và chi phí tương ứng. |
| **Yếu tố khiến khách hàng yêu thích nhất** | Lý do thực sự khiến khách hàng cũ mua lại nhiều lần và giới thiệu bạn bè. |
| **Điểm nghẽn (Bottleneck) lớn nhất** | Khâu nào đang làm chậm tốc độ phục vụ khách hàng hoặc làm rơi rụng khách hàng nhiều nhất. |
| **Lợi thế quy mô tiềm năng** | Khi công ty lớn lên gấp 3 lần, yếu tố nào sẽ tự động rẻ hơn, nhanh hơn hoặc tốt hơn. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Dữ liệu tăng trưởng 24 tháng qua": "<Các nguồn mang lại khách hàng hiệu quả nhất (Org>",
  "Yếu tố khiến khách hàng yêu thích nhất": "<Lý do thực sự khiến khách hàng cũ mua lại nhiều >",
  "Điểm nghẽn (Bottleneck) lớn nhất": "<Khâu nào đang làm chậm tốc độ phục vụ khách hàng>",
  "Lợi thế quy mô tiềm năng": "<Khi công ty lớn lên gấp 3 lần, yếu tố nào sẽ tự >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Giải mã chuỗi nhân quả từ các thành công lớn nhất trong quá khứ
  - Liệt kê 5-7 bước ngoặt tăng trưởng tốt nhất công ty từng đạt được và truy ngược lại xem điều gì đã kích hoạt chúng.
  - Tìm ra chuỗi nhân quả tất yếu (Nếu làm tốt A -> Tự động dẫn tới B -> Thúc đẩy C -> Quay lại làm mạnh hơn A).

### Bước 2: Vẽ Bánh đà tăng trưởng 4-6 mắt xích khép kín
  - Thiết kế vòng tròn gồm 4-6 mắt xích liên hoàn, rõ ràng và mang tính đặc thù của doanh nghiệp (ví dụ: Trải nghiệm khách hàng xuất sắc -> Khách hàng giới thiệu & Mua lại cao -> Tăng quy mô & Doanh thu -> Tái đầu tư giảm chi phí/nâng chất lượng sản phẩm -> Trải nghiệm càng xuất sắc hơn).
  - Kiểm tra tính khép kín: mắt xích cuối cùng phải trực tiếp tạo ra động lực cho mắt xích đầu tiên mà không cần bơm tiền bên ngoài vô hạn.

### Bước 3: Xác định Chỉ số đo tốc độ từng mắt xích và Lực cản (Friction)
  - Gắn 01 chỉ số đo lường cốt lõi cho mỗi mắt xích trên bánh đà (ví dụ: NPS, Tỷ lệ giới thiệu, Biên lợi nhuận tái đầu tư, Tốc độ giao hàng).
  - Tìm ra 2-3 'lực ma sát' lớn nhất đang hãm tốc độ quay của bánh đà (ví dụ: quy trình onboarding rườm rà, tỷ lệ lỗi sản phẩm cao, thanh toán phức tạp) để tập trung gỡ bỏ.

### Bước 4: Liên kết Bánh đà vào OKR/OGSM và Kỷ luật phân bổ vốn
  - Đảm bảo mọi dự án đầu tư, tuyển dụng và OKR hàng quý của công ty đều phải trả lời được: 'Việc này đẩy mắt xích nào của Bánh đà quay nhanh hơn?'.
  - Từ chối các cơ hội kinh doanh ngắn hạn (Shiny Objects) nằm ngoài vòng quay của bánh đà.

### Bước 5: Truyền thông Bánh đà toàn công ty và Đánh giá gia tốc hàng quý
  - Trực quan hóa sơ đồ Bánh đà tại nơi làm việc và trong buổi họp định kỳ để mọi nhân viên từ tuyến đầu đến hậu phương đều thấy vai trò của mình.
  - Đo lường gia tốc quay của bánh đà mỗi quý (tỷ lệ tăng trưởng tự nhiên Organic/Referral trên tổng doanh thu tăng dần theo thời gian).

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Bài kiểm tra Bánh đà thực thụ: Khi bánh đà quay đến vòng thứ 10, chi phí để có thêm 1 đồng doanh thu mới (Marginal CAC) phải có xu hướng GIẢM xuống, chứ không tăng lên.
- Giới hạn số mắt xích: Một Bánh đà hiệu quả nhất có từ 4 đến 6 mắt xích; ít hơn 4 quá sơ sài, nhiều hơn 6 quá phức tạp khó nhớ.
- Công thức Tăng trưởng bền vững = Động lực tạo ra từ Lực đẩy (Force) - Tổn thất do Lực cản (Friction) trong trải nghiệm khách hàng.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Vẽ bánh đà chung chung kiểu sách giáo khoa mà không phản ánh cơ chế kinh tế thực sự của ngành mình.
- [!] Chỉ tập trung chạy theo các chiến dịch ngắn hạn (đốt tiền khuyến mãi/ads) mà bỏ qua việc gỡ bỏ lực cản ở khâu sản phẩm và chăm sóc sau bán.
- [!] Thay đổi định hướng bánh đà liên tục mỗi 6 tháng, không đủ kiên nhẫn tích lũy động lượng (Compound Effect).

### Checklist đầu ra bắt buộc
- [ ] Sơ đồ Bánh đà tăng trưởng (Growth Flywheel) 4-6 mắt xích đặc thù của doanh nghiệp.
- [ ] Bảng chỉ số đo lường từng mắt xích (Flywheel Metrics) và Danh sách Lực cản cần xóa bỏ.
- [ ] Bản đồ liên kết giữa Bánh đà tăng trưởng với OGSM/OKR quý tới.
- [ ] Báo cáo theo dõi tỷ trọng tăng trưởng tự nhiên (Organic & Referral Ratio) qua các quý.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ceo-sustainable-growth-flywheel.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ceo-sustainable-growth-flywheel` (Windows) hoặc `~/.gemini/config/plugins/ceo-sustainable-growth-flywheel` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ceo-sustainable-growth-flywheel/` vào `.agents/skills/ceo-sustainable-growth-flywheel` hoặc `.claude/skills/ceo-sustainable-growth-flywheel`.

### Cấu trúc tệp trong Repository
```text
ceo-sustainable-growth-flywheel/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ceo-sustainable-growth-flywheel/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
