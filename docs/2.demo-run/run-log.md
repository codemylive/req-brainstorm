# Nhật ký chạy thử — req-brainstorm (demo, phiên có skill + agent thật)

- Ngày: 2026-12-13
- Input: `demo-req.md`
- Số lần chạy: 1 (không chạy lại)
- Đầu ra cuối: `refined-requirement.md`
- Ngôn ngữ trao đổi: tiếng Việt (theo yêu cầu người dùng)

## Cách chạy

Skill `req-brainstorm` được nạp sẵn trong phiên. Bốn agent core được gọi bằng
**đúng tên agent thật** — `req-mece`, `req-5w2h`, `req-risk`, `req-cognition-hide`
— trong **một message duy nhất** (4 lời gọi song song), không dùng
`general-purpose` dự phòng. Cả bốn đều chạy thành công, không có lỗi
"Agent type not found". Đây là điểm khác biệt so với lần chạy trước (nhật ký cũ
không kèm trong bản public, khi đó phải dự phòng bằng `general-purpose`):
**lần này chứng minh được preload thật của 4 agent core.**

Lens `critical` cũng được gọi bằng agent thật `req-lens-critical`, một lời gọi
riêng sau lượt hỏi 1, đúng quy trình (lens chạy sau khi đã có câu trả lời lượt 1).

Thời lượng theo metadata harness (chạy chồng thời gian):

| Agent | Thời lượng | Tool use | Ghi chú |
|---|---|---|---|
| req-mece | 17,4 giây | 0 | Đúng 3 tiêu đề contract |
| req-5w2h | 12,3 giây | 0 | Đúng 3 tiêu đề contract |
| req-risk | 12,2 giây | 0 | Đúng 3 tiêu đề contract |
| req-cognition-hide | 64,3 giây | 4 (Glob) | Đúng 4 tiêu đề contract; schema chi tiết hơn mẫu |
| req-lens-critical | 39,7 giây | 2 | Đúng trường contract lens; có `scope_impact` |

Không báo cáo nào lệch khung nghiêm trọng. Hai báo cáo (cognition, lens) trả
schema chi tiết hơn mức tối thiểu nhưng dùng được; đã ghi nhận, không viết lại.

Ràng buộc phiên: người dùng cấm đọc thư mục `docs/` trong suốt quá trình
brainstorm. Nhật ký này vì vậy được dựng từ báo cáo nguyên văn do các agent trả
về, không đọc thêm tài liệu nào khác.

## Đầu ra nguyên văn

### req-mece

## GAPS
- [G1] Nhóm Actors thiếu vai trò quản lý/vận hành trang (ai duyệt lịch, ai xử lý khi có sự cố, ai trả lời bệnh nhân). Yêu cầu nêu "chưa biết ai sẽ quản lý trang" nhưng không có actor nào thay thế, nên luồng vận hành không đóng được. | severity: blocking | impact_if_wrong: H | uncertainty: H
- [G2] Nhóm Business flows chỉ có happy path; thiếu nhánh chống trùng giờ (khóa khung giờ, xác nhận, hết chỗ) và nhánh hủy/đổi lịch. Đây là điểm đau được nêu nhưng chưa có bước nào xử lý nó. | severity: blocking | impact_if_wrong: H | uncertainty: H
- [G3] Nhóm Scope để mở: chưa nói kênh điện thoại cũ có tồn tại song song không. Nếu có, hai nguồn cùng ghi vào một lịch thì trùng giờ tái phát ngoài phạm vi trang web. | severity: blocking | impact_if_wrong: H | uncertainty: M
- [G4] Nhóm Data trống hoàn toàn: chưa xác định thu thập gì (tên, số điện thoại, lý do khám), lưu ở đâu, ai được xem, giữ bao lâu. Chồng lấn với nhóm Constraints pháp lý vì dữ liệu sức khỏe kéo theo nghĩa vụ bảo mật. | severity: blocking | impact_if_wrong: H | uncertainty: H
- [G5] Nhóm Constraints thiếu ngân sách và thời hạn ("chưa có ngân sách cụ thể"). Đồng thời "không ngân sách" đang vừa là ràng buộc vừa là lý do thu hẹp scope; hai vai trò này chưa được tách nên quyết định ở nhóm này âm thầm đổi nhóm Scope. | severity: high | impact_if_wrong: H | uncertainty: H
- [G6] Nhóm Goals chưa có thước đo: "thỉnh thoảng bị trùng giờ" không lượng hóa được nên không xác định được khi nào trang web thành công; mục tiêu này cũng phụ thuộc trực tiếp vào cơ chế ở G2 nên hai nhóm chưa tách bạch. | severity: medium | impact_if_wrong: M | uncertainty: M

## SUGGESTED QUESTIONS
1. Ai sẽ quản lý và vận hành trang (duyệt lịch, xử lý trùng giờ, trả lời bệnh nhân), và người đó có quyền gì? — why: quyết định có cần màn hình quản trị và phân quyền hay chỉ cần một form công khai.
2. Khi bệnh nhân tự đặt, lịch được xác nhận tự động hay phải qua bác sĩ/lễ tân duyệt? — why: quyết định mô hình khóa khung giờ và các trạng thái của một lịch hẹn.
3. Trang web thay thế kênh điện thoại hay chạy song song với nó? — why: quyết định phạm vi đồng bộ lịch và đâu là nguồn dữ liệu chuẩn khi hai kênh lệch nhau.
4. Cần thuộc tính dữ liệu nào của bệnh nhân, ai được xem và giữ trong bao lâu? — why: quyết định mô hình dữ liệu và mức yêu cầu bảo mật/pháp lý đi kèm.
5. Ngân sách dự kiến (kể cả phương án 0 đồng) và thời hạn mong muốn ra mắt là gì? — why: quyết định tự xây hay dùng dịch vụ đặt lịch có sẵn, và độ sâu của phạm vi.
6. Có cần hủy và đổi lịch trực tuyến không, hay chỉ đặt lịch mới? — why: quyết định phạm vi luồng nghiệp vụ và ràng buộc giải phóng/khóa khung giờ.
7. "Giảm trùng giờ" sẽ đo bằng chỉ số nào (số vụ trùng mỗi tháng, tỷ lệ lấp đầy ghế)? — why: quyết định tiêu chí nghiệm thu và cách đánh giá trang web có đạt mục tiêu không.
8. Bệnh nhân mới và bệnh nhân cũ có luồng đặt lịch khác nhau không? — why: quyết định có cần tài khoản/hồ sơ bệnh nhân hay cho phép đặt ẩn danh.

## NOTES
- Các nhánh bị loại có chủ đích vì yêu cầu demo không đề cập và không có bằng chứng: thanh toán, bảo hiểm, nhắc lịch qua SMS/email, hồ sơ bệnh án, nhiều chi nhánh, tích hợp phần mềm phòng khám hiện hữu, ứng dụng di động, đa ngôn ngữ. Đưa chúng vào sẽ là bịa spec.
- Giả định dùng để đọc yêu cầu: "trùng giờ" nghĩa là hai bệnh nhân được xếp cùng một khung giờ của cùng một bác sĩ.
- Phân tích chỉ dựa trên đoạn yêu cầu verbatim được cung cấp; không đọc thêm file nguồn hay thư mục tài liệu.

### req-5w2h

## GAPS
1. Phạm vi chức năng chưa rõ: trang chỉ để bệnh nhân đặt lịch, hay phải gồm cả xác nhận, hủy/đổi lịch, nhắc lịch, hồ sơ bệnh nhân | severity: blocking | impact_if_wrong: H | uncertainty: H
2. Cơ chế chống trùng giờ chưa rõ: hệ thống khóa chỗ ngay khi bệnh nhân chọn, hay phòng khám duyệt lại bằng tay, hay chỉ hiển thị giờ trống | severity: blocking | impact_if_wrong: H | uncertainty: H
3. Người quản lý trang chưa được nêu: ai duyệt lịch, cập nhật giờ làm của 2 bác sĩ, nhận thông báo khi có lịch mới | severity: blocking | impact_if_wrong: H | uncertainty: H
4. Ngân sách chỉ nói "chưa có ngân sách cụ thể", thiếu trần hoặc khoảng (miễn phí/tự dựng/trả phí hàng tháng) | severity: high | impact_if_wrong: H | uncertainty: H
5. Khối lượng và mốc thời gian chưa có số: mỗi ngày bao nhiêu lịch, bao nhiêu khung giờ cho mỗi bác sĩ, cần xong trước ngày nào | severity: high | impact_if_wrong: M | uncertainty: H
6. Quan hệ với kênh điện thoại hiện tại chưa rõ: trang thay thế hay chạy song song, và ai đó vẫn nhận lịch qua điện thoại thì nhập vào đâu | severity: medium | impact_if_wrong: M | uncertainty: M

## SUGGESTED QUESTIONS
1. Ai sẽ là người duyệt lịch và cập nhật giờ làm của từng bác sĩ, và người đó có cần một trang quản trị riêng không? — why: quyết định có cần vai trò quản trị, đăng nhập, và kênh thông báo cho phòng khám hay chỉ một công cụ rất nhẹ.
2. Khi bệnh nhân chọn một giờ, hệ thống phải khóa giờ đó ngay lập tức hay phòng khám xác nhận lại sau? — why: quyết định mô hình dữ liệu chỗ đặt, trạng thái lịch (chờ/đã xác nhận) và luồng thông báo.
3. Trang chỉ cần đặt lịch và xem giờ trống, hay còn phải xác nhận, hủy/đổi lịch và nhắc lịch trước khi khám? — why: quyết định số màn hình, có cần gửi SMS/email hay không và độ phức tạp của luồng đặt.
4. Ngân sách có trần khoảng bao nhiêu (chỉ dùng công cụ miễn phí, một khoản một lần, hay trả phí hàng tháng)? — why: quyết định chọn nền tảng đặt lịch có sẵn, tự dựng, và có thuê dịch vụ gửi tin nhắn hay không.
5. Mỗi ngày phòng khám nhận khoảng bao nhiêu lịch, mỗi bác sĩ có bao nhiêu khung giờ, và trang cần chạy được trước mốc nào? — why: định cỡ lưu lượng và độ chi tiết của lịch, đồng thời xác định mức tối thiểu đủ dùng cho bản demo.

## NOTES
- What: im lặng về danh sách chức năng chi tiết, dữ liệu bệnh nhân được lưu, thanh toán/đặt cọc, và những gì nằm ngoài phạm vi.
- Why: chỉ nêu triệu chứng "trùng giờ"; không nêu chi phí vận hành, số lịch bị mất, hay doanh thu kỳ vọng.
- Who: chỉ nêu 2 bác sĩ và bệnh nhân; không nêu lễ tân, người quản trị nội dung, người trả tiền, người phê duyệt.
- Where: không nêu nền tảng, tên miền, ngôn ngữ, thiết bị chính (điện thoại/máy tính), hay kênh song song với điện thoại.
- When: không nêu ngày ra mắt, giờ làm việc, thời gian đặt trước tối thiểu, thời gian hủy muộn nhất.
- How: không nêu luồng xác nhận, cách đồng bộ với lịch nhận qua điện thoại, cách xử lý hủy/đổi và tần suất sử dụng.
- How much: không nêu số bệnh nhân/ngày, số khung giờ, ngân sách, công sức bỏ ra.
- Giả định: đây là requirement demo, nội dung verbatim ở trên được coi là toàn bộ thông tin; không đọc thêm thư mục nào và không suy diễn thành đặc tả sản phẩm đầy đủ.

### req-risk

## GAPS
- [G1] Không có ngân sách và không có người quản lý trang: chưa rõ ai chịu trách nhiệm vận hành, cập nhật khung giờ, xử lý sự cố, và chi phí duy trì (tên miền, hosting, chứng chỉ SSL) được quyết thế nào | severity: blocking | impact_if_wrong: H | uncertainty: H
- [G2] "Trùng giờ" chưa được định nghĩa: trùng theo bác sĩ, theo ghế/phòng, hay theo toàn phòng khám; độ dài một slot và thời gian đệm giữa hai ca không được nêu | severity: blocking | impact_if_wrong: H | uncertainty: M
- [G3] Quy tắc đặt lịch chưa có: giờ làm việc, nghỉ trưa, ngày lễ, có cho đặt trước bao xa, có được hủy/đổi lịch không, ai được hủy và có báo cho bệnh nhân không | severity: high | impact_if_wrong: H | uncertainty: M
- [G4] Chưa rõ website có phải đồng bộ với kênh điện thoại không: 2 bác sĩ vẫn nhận cuộc gọi song song, nên lịch điện thoại và lịch online có thể vẫn trùng dù có web | severity: high | impact_if_wrong: H | uncertainty: M
- [G5] Chưa nói dữ liệu bệnh nhân gồm gì và bảo vệ ra sao: họ tên, số điện thoại, lý do khám (dữ liệu sức khỏe) là dữ liệu cá nhân; chưa có yêu cầu về nơi lưu, ai xem được, thời gian giữ, và xác thực khi đặt/hủy | severity: high | impact_if_wrong: H | uncertainty: M
- [G6] "Done" chưa kiểm chứng được: không có tiêu chí nghiệm thu, không nói ai nghiệm thu, và "hết trùng giờ" không đo được nếu không có định nghĩa ở G2 | severity: high | impact_if_wrong: M | uncertainty: M

## SUGGESTED QUESTIONS
1. Ai sẽ là người quản lý trang sau khi bàn giao (bác sĩ, lễ tân, thuê ngoài), và ngân sách vận hành hàng tháng dự kiến là bao nhiêu? — why: quyết định chọn hosting/domain, có màn hình quản trị hay không, và mức độ tự động so với nhập tay.
2. Một slot khám là bao nhiêu phút, và "trùng giờ" là trùng theo bác sĩ hay theo phòng/ghế? — why: quyết định mô hình dữ liệu lịch (theo bác sĩ hay theo tài nguyên) và toàn bộ logic chống trùng.
3. Website có phải là nguồn lịch duy nhất không, hay lịch điện thoại vẫn được ghi song song ở nơi khác? — why: nếu vẫn song song thì phải có cách nhập/đồng bộ lịch điện thoại, nếu không thì lỗi trùng giờ vẫn còn.
4. Bệnh nhân cần cung cấp những thông tin gì khi đặt, và ai được xem những thông tin đó? — why: quyết định form, phân quyền, và yêu cầu bảo mật/tuân thủ dữ liệu cá nhân.
5. Bệnh nhân có được tự hủy/đổi lịch không, và hủy muộn hoặc không đến (no-show) xử lý thế nào? — why: quyết định có luồng hủy/đổi, thông báo, và cách giải phóng slot.
6. Tiêu chí nào để nói trang đã "xong" và ai xác nhận, ví dụ đo được "không còn trùng giờ" trong bao nhiêu tuần vận hành thử? — why: quyết định phạm vi bàn giao, có cần giai đoạn chạy song song với điện thoại không.

## NOTES
- Giả định dùng để phân tích: 2 bác sĩ làm việc theo khung giờ cố định và mỗi lịch khám gắn với một bác sĩ cụ thể; đây là requirement demo nên không suy diễn thành đặc tả sản phẩm đầy đủ (nguồn: `demo-req.md`).
- Ngoài phạm vi hợp lý cho phòng khám nhỏ: thanh toán trực tuyến, ứng dụng di động native, đa ngôn ngữ, tích hợp hồ sơ bệnh án/HIS, SSO, cam kết SLA 99.9%, kiểm thử tải quy mô lớn, audit log chi tiết. Lý do: chi phí và độ phức tạp vượt xa nhu cầu "hết trùng giờ" và không có ngân sách xác định.
- Ngoài phạm vi hệ thống này nhưng vẫn là rủi ro vận hành: quy trình nhắc lịch qua điện thoại/Zalo và chính sách hoàn/hủy bằng lời vẫn do con người làm; nếu không có ai chịu trách nhiệm thì web không giải quyết được no-show.
- Khả năng truy cập (chữ lớn, dùng được trên điện thoại yếu, bệnh nhân lớn tuổi) và phương án dự phòng khi mất mạng/sự cố hosting chưa được nêu; với phòng khám nhỏ có thể chấp nhận dùng điện thoại làm kênh dự phòng, nhưng cần nói rõ ai quyết định điều đó.

### req-cognition-hide (15 findings — bảng rút gọn, không cắt finding)

| id | hidden_type | impact/uncertainty | anchor (trích) | finding (rút gọn) |
|---|---|---|---|---|
| F1 | hidden_goal | H/H | "muốn một trang web để bệnh nhân tự đặt lịch khám" | Website là phương tiện; kết quả kinh doanh thật chưa rõ (giảm điện thoại / hết trùng giờ / lấp ghế / uy tín) |
| F2 | assumption | H/H | "thỉnh thoảng bị trùng giờ" | Chưa biết nguyên nhân trùng giờ; nếu điện thoại song song, site có thể làm trùng nhiều hơn |
| F3 | unverified_assumption | H/H | "bệnh nhân tự đặt lịch khám" | "Tự đặt" = chốt ngay hay gửi yêu cầu chờ duyệt |
| F4 | tacit | H/H | "(2 bác sĩ) ... đặt lịch khám" | Mô hình slot: thời lượng, phòng/ghế là tài nguyên thứ hai, đệm, bệnh nhân chọn bác sĩ hay được phân công |
| F5 | unspoken_expectation | H/H | "chưa biết ai sẽ quản lý trang" | Không có người quản lý → giải pháp gần như không cần admin, nghiêng SaaS |
| F6 | implicit_constraint | H/M | "Chưa có ngân sách cụ thể" | Cần biết trần một lần và trần hàng tháng để chọn mua vs. xây |
| F7 | unverified_assumption | M/H | "muốn một trang web" | Chưa rõ đã có website/Facebook/Zalo chưa; kênh đặt nằm ở đâu |
| F8 | unspoken_expectation | H/M | "Hiện phòng khám nhận lịch qua điện thoại" | Điện thoại gần như chắc chắn tiếp tục; lễ tân phải nhập lịch vào cùng hệ thống |
| F9 | unknown_unknown | H/M | "bệnh nhân tự đặt lịch khám" | Vòng đời lịch: xác nhận, nhắc hẹn, tự hủy/đổi, chặn ngày nghỉ |
| F10 | unverified_assumption | H/H | "thỉnh thoảng bị trùng giờ" | Đặt dễ có thể tăng no-show; chưa có chính sách |
| F11 | constraint | H/M | "bệnh nhân tự đặt lịch khám" | Dữ liệu cá nhân/sức khỏe; thu tối thiểu, không lộ giữa bệnh nhân |
| F12 | constraint | H/L | "thỉnh thoảng bị trùng giờ" | "Must never": không trùng, không mất booking, không hiện slot sai, luôn chạy trong giờ khám |
| F13 | unverified_assumption | H/H | "bệnh nhân tự đặt lịch khám" | Tỷ lệ bệnh nhân chuyển sang online chưa biết; nhiều người vẫn gọi |
| F14 | unverified_assumption | M/M | "bệnh nhân tự đặt lịch khám" | Mới/tái khám, có cần tài khoản, đặt theo dịch vụ hay khám tổng quát |
| F15 | unverified_assumption (meta) | M/L | "# Requirement mẫu (demo)" | File tự nhãn demo; có thể không có stakeholder thật — `resolvable_without_human: docs` |

**Top 5:** F1 (mục tiêu thật) → F2 (nguyên nhân trùng giờ) → F3 (chốt ngay vs. duyệt) → F5 (ai quản lý) → F4 (mô hình slot).

**Assumptions to confirm (10):** mục tiêu chính = hết trùng giờ + giảm tải điện thoại; điện thoại vẫn song song và chung một lịch; "tự đặt" = chốt ngay; mỗi bác sĩ một phòng, slot 30 phút; ngân sách gần 0; chỉ cần trang booking đơn giản; bắt buộc có xác nhận + nhắc + hủy/đổi + chặn ngày nghỉ; chỉ thu tên + SĐT + slot; không cần tài khoản; đây là requirement mẫu.

**Coverage note:** đủ 6 framework (tacit-knowledge, assumption-mapping, laddering-jtbd, kano, premortem-johari, negative-requirements), tất cả `applied`; không đọc `docs/` theo ràng buộc; không có code nên không finding nào là `resolvable_without_human: code`.

### req-lens-critical (8 findings)

| id | hidden_type | impact/uncertainty | anchor (trích) | finding (rút gọn) |
|---|---|---|---|---|
| CR1 | contradiction | H/H | "Hiện phòng khám nhận lịch qua điện thoại" | Điện thoại song song + mục tiêu hết trùng giờ; không có nguồn sự thật duy nhất |
| CR2 | hidden_goal | H/H | "Goal: ... [USER CORRECTION, Q1]" | Câu "đúng" là OR của bốn mục tiêu, không phân biệt được mục tiêu bắt buộc |
| CR3 | gap | H/H | "trùng bác sĩ,hoặc trùng phòng hoặc cả 2" | Chưa có thời lượng ca, đệm, số phòng → "trùng giờ" chưa quyết định được |
| CR4 | contradiction | H/H | "the receptionist ... manages approving/cancelling" | Lễ tân duyệt lịch mâu thuẫn với "chốt ngay hay chờ duyệt" còn mở |
| CR5 | assumption | H/M | "thỉnh thoảng bị trùng giờ" | Nhảy từ "có trùng giờ" sang "web ngăn được" mà không có nguyên nhân |
| CR6 | risk | H/M | "muốn một trang web để bệnh nhân tự đặt lịch khám" | Đặt lịch mở không xác thực → bom lịch/slot ảo; no-show chưa rõ ai chịu |
| CR7 | gap | M/M | "Goal: reduce ... + eliminate ..." | Không baseline/target → không có acceptance test |
| CR8 | gap | M/M | "bệnh nhân tự đặt lịch khám" | Dữ liệu thu thập còn mở; chưa có consent/lưu trữ/phân quyền ngoài lễ tân |

**Extras `failing_standards` (Paul-Elder):** 8 dòng gắn với Purpose, Question, Information, Interpretation, Assumptions, Concepts, Implications, Point of view — đầy đủ.

**Coverage note:** Paul-Elder, Ladder of Inference, Toulmin, Red Team đều `applied`; không bỏ framework nào.

## Bảng gộp và khử trùng

| Khoảng trống / câu hỏi | Agent nguồn | Mục checklist 1–8 | Giữ/Bỏ | Lý do |
|---|---|---|---|---|
| Ai vận hành trang (duyệt/hủy lịch, giờ làm, sự cố) + ngân sách vận hành | mece G1/Q1, 5w2h G3/Q1, risk G1/Q1, cognition F5, lens CR4 | 2, 4 | Giữ (gộp) | Cả năm nguồn; giữ bản của risk + cognition vì nêu hệ quả "không có admin" |
| Chống trùng giờ: chốt ngay vs. chờ duyệt | mece G2/Q2, 5w2h G2/Q2, risk G2/Q2, cognition F3, lens CR4 | 3, 6 | Giữ (gộp) | Trùng nhiều nguồn; giữ bản 5w2h vì nêu rõ trạng thái lịch |
| Kênh điện thoại: thay thế hay song song; lịch ghi vào đâu | mece G3/Q3, 5w2h G6/Q3, risk G4/Q3, cognition F2/F8, lens CR1 | 5, 6 | Giữ (gộp) | Trùng năm nguồn; giữ câu của cognition F2 (nguyên văn nửa đầu) |
| Phạm vi chức năng: chỉ đặt hay thêm xác nhận/nhắc/hủy-đổi | 5w2h G1/Q3, mece G2, cognition F9, lens CR7 | 3, 7 | Giữ | Ba nguồn; một câu hỏi phạm vi gộp đủ lựa chọn |
| Trùng giờ theo bác sĩ/phòng + thời lượng slot | risk G2/Q2, cognition F4, lens CR3 | 5, 6 | Giữ (gộp) | Ba nguồn; giữ bản cognition vì hỏi walkthrough thực tế |
| Mục tiêu bắt buộc (một) | cognition F1, lens CR2 | 1 | Giữ (gộp) | Hai nguồn; lens chỉ ra câu trả lời "đúng" chưa phân biệt |
| Ngân sách (trần một lần + hàng tháng) | 5w2h G4/Q4, risk G1, cognition F6 | 4 | Giữ (gộp) | Ba nguồn; giữ bản cognition vì tách trần một lần/hàng tháng |
| Dữ liệu bệnh nhân: thu gì, ai xem, lưu bao lâu | mece G4/Q4, risk G5/Q4, cognition F11, lens CR8 | 5 | Giữ | Bốn nguồn; câu hỏi bị hoãn tới sau cap → chuyển thành giả định + câu mở O4 |
| Tỷ lệ chuyển sang đặt online | cognition F13 | — | Chuyển thành giả định | Ngoài 3 câu hỏi/lượt; không phải blocking cho bản MVP |
| No-show / bom lịch (OTP, cọc, giới hạn SĐT) | risk G5, cognition F10, lens CR6 | — | Ghi thành Option | `scope_impact: expands`; không đưa vào phạm vi |
| Tiêu chí nghiệm thu + mốc phát hành | mece G6, risk G6, lens CR7 | 7, 8 | Giữ (gộp) | Ba nguồn; hỏi gộp "khi nào + 3 tháng" |
| Kênh nhắc hẹn với ngân sách 0 đồng | main (suy ra từ G4 + Q9) | 4, 3 | Giữ | Mâu thuẫn thực tế: 0 đồng loại SMS/Zalo ZNS |

Kết luận: trùng lặp thật và dày — "ai vận hành" do năm nguồn nêu, "kênh điện thoại" do năm nguồn nêu; khử trùng là bắt buộc, không phải hình thức.

## Hỏi Socratic

Bốn lượt, mỗi lượt 3 câu, đúng trần 4 lượt:

### Lượt 1
1. Hỏi: mục tiêu thành công sau 6 tháng (giảm cuộc gọi / hết trùng giờ / lấp ghế / uy tín). Đáp: "đúng" (không phân biệt).
2. Hỏi: ai duyệt/hủy lịch, cập nhật giờ làm, xử lý sự cố. Đáp: "lễ tân".
3. Hỏi: kể lần trùng giờ gần nhất — cùng bác sĩ hay cùng phòng. Đáp: "trùng bác sĩ, hoặc trùng phòng hoặc cả 2".

### Lượt 2
4. Hỏi: bệnh nhân chọn slot thì chốt ngay hay chờ duyệt. Đáp: "chốt ngay".
5. Hỏi: lịch điện thoại ghi vào đâu. Đáp: "cùng một lịch lễ tân nhập".
6. Hỏi: độ dài ca, đệm, số phòng. Đáp: "30 phút, 2 phòng riêng".

### Lượt 3
7. Hỏi: nếu chỉ giữ một mục tiêu. Đáp: "không còn trùng giờ".
8. Hỏi: ngân sách ban đầu và hàng tháng. Đáp: "0 đồng".
9. Hỏi: phạm vi ngoài đặt lịch — xác nhận, nhắc hẹn, tự hủy/đổi. Đáp: "xác nhận + nhắc hẹn".

### Lượt 4
10. Hỏi: kênh xác nhận/nhắc với ngân sách 0 đồng. Đáp: "email".
11. Hỏi: bệnh nhân tự hủy/đổi hay gọi lễ tân. Đáp: "gọi lễ tân".
12. Hỏi: mốc phát hành và thời gian đo thành công. Đáp: "3 tháng".

Ghi chú: câu trả lời "đúng" ở câu 1 bị lens CR2 chỉ ra là không phân biệt mục tiêu;
đã hỏi lại ở câu 7 và chốt "không còn trùng giờ". Câu 10 là câu do người điều phối
thêm (`[main]`), nằm ngoài danh sách gộp nhưng được ghi vào biên bản.

## Checklist trước/sau

| # | Mục | Sau core reports | Sau 4 lượt hỏi |
|---|---|---|---|
| 1 | Mục tiêu & vì sao | chặn (chưa rõ kết quả) | đã rõ — không còn trùng giờ (chính), giảm tải điện thoại (phụ) |
| 2 | Actor/người dùng | chặn | đã rõ — bệnh nhân, lễ tân, 2 bác sĩ |
| 3 | Phạm vi in/out | chặn | đã rõ — đặt chốt ngay, lịch chung, email xác nhận + nhắc; không tự hủy/đổi |
| 4 | Ràng buộc kỹ thuật–thời gian–ngân sách | chặn | ngân sách 0 đồng (đã rõ); mốc thời gian còn mở (O1) |
| 5 | Dữ liệu & tích hợp | chặn | lịch chung đã rõ; dữ liệu tối thiểu là giả định; thời hạn lưu còn mở (O4) |
| 6 | Edge case & lỗi | chặn | trùng đồng thời đã có hướng (khóa nguyên tử); no-show là giả định |
| 7 | Tiêu chí nghiệm thu | chặn | đã rõ một phần — 3 tháng, không trùng do hệ thống; mục tiêu giảm cuộc gọi định lượng còn mở (O3) |
| 8 | Ưu tiên phát hành | còn mở | còn mở — chuyển thành giả định "MVP trước" |

## Metacognition

Trigger: còn phát hiện impact cao × bất định cao sau lượt 3 (no-show F10, tỷ lệ
chuyển online F13). Đã gợi ý audit độc lập **một lần** theo mẫu; người dùng không
trả lời → ghi `chưa chạy`, không hỏi lại. Không gọi `req-metacognition`.

## Chấm 5 tiêu chí (lens critical)

| # | Tiêu chí | Kết quả | Bằng chứng |
|---|---|---|---|
| a | Đúng contract (đủ trường) | ĐẠT | 8/8 finding có `requirement_anchor`, `impact_if_wrong`, `uncertainty`, `scope_impact` |
| b | ≤ 8 finding | ĐẠT | Đúng 8 |
| c | Anchor nguyên văn từ requirement/draft | ĐẠT | 8/8 trích từ requirement hoặc packet |
| d | `Coverage note` đủ framework | ĐẠT | 4/4 framework applied |
| e | `scope_impact` có mặt | ĐẠT | Có `clarifies`/`expands` |

**Quan sát:** CR2 phát hiện đúng điểm yếu của câu trả lời "đúng" và đã dẫn tới câu
hỏi lại số 7 — lens tạo giá trị thực, không chỉ lặp core. CR6 được gắn
`scope_impact: expands` đúng (đề xuất OTP/giới hạn SĐT), không bị trình bày như
requirement.

## Kết luận trung thực

- Lần chạy này **chứng minh preload thật** của 4 agent core và `req-lens-critical`
  (khác với nhật ký cũ phải dùng `general-purpose` dự phòng).
- Ba báo cáo core đúng contract; cognition trả schema chi tiết hơn mẫu (10 dòng
  assumptions thay vì ngắn gọn hơn); lens trả thêm bảng `failing_standards`.
  Không báo cáo nào bị viết lại.
- Một lần chạy không đủ để xếp hạng agent hay lens.
- Đây là requirement demo; câu trả lời là của người chạy, không phải stakeholder thật.

## Lần chạy sau

Chưa thực hiện. Có thể chạy lại cùng input để so sánh độ ổn định của báo cáo agent,
hoặc chạy `req-metacognition` với `human_approval: yes` nếu người dùng muốn audit.
