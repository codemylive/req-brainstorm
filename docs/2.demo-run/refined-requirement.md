# Yêu cầu tinh chỉnh — Web đặt lịch phòng khám nha khoa (demo)

> Nguồn: `demo-req.md`. Quy trình: `req-brainstorm` (4 agent core + lens critical). Ngày: 2026-12-13.

## Goal
Bệnh nhân tự đặt lịch khám qua web để phòng khám **không còn trùng giờ** — trùng theo bác sĩ, theo phòng, hoặc cả hai. Giảm tải cuộc gọi cho lễ tân là mong muốn phụ, không phải tiêu chí quyết định.

## Actors
- **Bệnh nhân** — tự đặt lịch trên web, không cần tài khoản; hủy/đổi bằng cách gọi lễ tân.
- **Lễ tân** — nhập lịch điện thoại vào cùng hệ thống, hủy/đổi lịch, đánh dấu no-show, cập nhật giờ làm/ngày nghỉ, xử lý sự cố.
- **2 bác sĩ** — xem lịch của mình; mỗi người một phòng riêng.

## Scope
**Trong phạm vi**
- Xem slot trống và **chốt ngay** (không chờ duyệt), khóa đồng thời theo cặp *bác sĩ + phòng* suốt ca **30 phút**.
- **Một lịch dùng chung**: lịch điện thoại do lễ tân nhập tay vào cùng lịch đó.
- **Email xác nhận** ngay sau khi đặt và **email nhắc hẹn** trước giờ khám.
- Thu tối thiểu: **tên, số điện thoại, email, slot**.
- Không đệm giữa hai ca.

**Ngoài phạm vi (đã chốt loại)**
- Bệnh nhân tự hủy/đổi trên web (gọi lễ tân).
- OTP, đặt cọc, giới hạn số lịch mỗi SĐT, chính sách no-show tự động.
- Thanh toán, hồ sơ bệnh án, nhắc qua SMS/Zalo ZNS (tốn phí — ngân sách 0 đồng).
- Trang marketing, đa ngôn ngữ, nhiều chi nhánh, ứng dụng di động.

## Main flows
1. Bệnh nhân mở web → chọn bác sĩ (giả định) → chọn slot 30 phút trống → nhập tên, SĐT, email → hệ thống khóa slot nguyên tử → nhận email xác nhận.
2. Hệ thống gửi email nhắc trước hẹn (giả định: trước 24 giờ).
3. Lễ tân nhận cuộc gọi → nhập lịch vào lịch chung; hệ thống từ chối nếu trùng bác sĩ hoặc phòng.
4. Hủy/đổi: bệnh nhân gọi lễ tân; lễ tân sửa lịch, slot được giải phóng.
5. Sau giờ hẹn: lễ tân đánh dấu no-show thủ công.

## Edge cases
- Hai bệnh nhân bấm cùng một slot cùng lúc → chỉ một người thắng; người kia thấy slot đã mất, không lỗi.
- Lịch điện thoại và lịch web chồng nhau → lễ tân nhập tay sẽ bị hệ thống chặn.
- Bác sĩ nghỉ đột xuất → lễ tân chặn/đổi các lịch bị ảnh hưởng.
- Bệnh nhân không có email hoặc email lỗi → lễ tân vẫn thấy lịch; xác nhận dự phòng qua điện thoại (giả định).
- Mất mạng/hosting sự cố → điện thoại là kênh dự phòng.

## Non-functional
- **Ngân sách 0 đồng**: chỉ dùng hosting/DB/email ở gói miễn phí; không dịch vụ trả phí định kỳ.
- Tiếng Việt, ưu tiên mobile (bệnh nhân đặt bằng điện thoại).
- Dữ liệu cá nhân tối thiểu, chỉ lễ tân và bác sĩ xem; không hiển thị thông tin bệnh nhân cho người khác.
- Hoạt động trong giờ khám; khóa slot phải nguyên tử để chống đặt trùng đồng thời.

## Acceptance criteria
- Sau **3 tháng** vận hành: **không còn lịch trùng nào do hệ thống gây ra** (theo cả bác sĩ và phòng).
- Slot hiển thị phải phản ánh đúng lịch chung, kể cả lịch điện thoại.
- Email xác nhận gửi được cho mọi lịch đặt thành công (đo được qua log).

## Open questions
| # | Câu hỏi còn mở | Nguồn |
|---|---|---|
| O1 | Ngày ra mắt và thứ tự ưu tiên phát hành (checklist 8) | [main] |
| O2 | Nhắc hẹn trước bao lâu (24 giờ là giả định) | [main] |
| O3 | Mục tiêu định lượng cho việc giảm cuộc gọi (CR7 chỉ trả lời phần "3 tháng") | [main], liên quan [req-lens-critical] CR7 |
| O4 | Thời gian lưu dữ liệu bệnh nhân và quy tắc xóa | [req-risk] G5, [req-mece] G4, [req-lens-critical] CR8 |
| O5 | Bệnh nhân tự chọn bác sĩ hay phòng khám phân công | [req-cognition-hide] F4 |

| Source | Số câu hỏi mở đóng góp | Câu giữ nguyên văn |
|---|---|---|
| [main] | 3 (O1–O3) | — |
| [req-risk] | 1 (O4) | — |
| [req-mece] | 1 (O4) | — |
| [req-lens-critical] | 1 (O4) | — |
| [req-cognition-hide] | 1 (O5) | — |
| [req-5w2h] | 0 | — |

*Trong 12 câu đã hỏi, chỉ câu 3 giữ nguyên văn nửa đầu từ F2 của `req-cognition-hide`; các câu còn lại do người điều phối viết lại khi gộp nguồn. Một lần chạy không đủ để xếp hạng agent hay lens.*

## Options (not adopted)
- **OTP / đặt cọc / giới hạn số lịch mỗi SĐT** để chống bom lịch *(CR6, expands)* — không đưa vào.
- **Chính sách no-show** (nhắc lại, chặn đặt lại) *(F10)* — không đưa vào.
- **SaaS đặt lịch cấu hình sẵn thay vì tự xây** *(F5)* — là phương án triển khai, không phải yêu cầu.
- **Trang marketing + booking đầy đủ** *(F1/F7)* — không phải mục tiêu.
- **Tài khoản/đăng nhập bệnh nhân** *(F14)* — không đưa vào.

## Documented assumptions
1. Bệnh nhân tự chọn bác sĩ; mỗi bác sĩ một phòng cố định; ca 30 phút, không đệm.
2. Nhắc hẹn trước 24 giờ qua email; bệnh nhân bắt buộc nhập email (thêm vào dữ liệu thu).
3. Mỗi SĐT giữ tối đa 1 lịch sắp tới (chưa được xác nhận).
4. Điện thoại là kênh song song vĩnh viễn; lịch điện thoại nhập tay vào lịch chung.
5. No-show do lễ tân đánh dấu thủ công; chưa có chính sách.
6. Ngày ra mắt chưa xác định; ưu tiên bản tối thiểu đủ dùng.
7. Tỷ lệ bệnh nhân chuyển sang đặt online chưa xác định; thiết kế không giả định mọi người sẽ chuyển.
8. Thời gian lưu dữ liệu và quy tắc xóa chưa chốt; mặc định lưu đến khi lịch hẹn hoàn tất + một khoảng ngắn.
9. Đây là requirement demo đánh giá harness; các câu trả lời là của người chạy, không phải stakeholder thật.

## Analysis record
- **Core agents:** `req-mece`, `req-5w2h`, `req-risk`, `req-cognition-hide`.
- **Lens:** `critical` — chạy đủ Paul-Elder, Ladder of Inference, Toulmin, Red Team; không bỏ framework nào.
- **Dedup:** CR1≡B3, CR4≡B2, CR3≡F4/Risk-G2, CR8≡B5; Q3 giữ câu hỏi F2 (cognition).
- **Deviation:** cognition và lens lệch nhẹ schema contract (chi tiết hơn chuẩn); nội dung dùng được, không viết lại báo cáo.
- **Metacognition:** đã gợi ý một lần (trigger: còn phát hiện H×H sau lượt 3); người dùng chưa trả lời → `chưa chạy`, không hỏi lại.
