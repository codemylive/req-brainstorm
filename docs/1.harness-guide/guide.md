# req-brainstorm — các khái niệm harness trong demo

Tài liệu này ánh xạ từng khái niệm của harness **req-brainstorm** sang file cụ
thể và bằng chứng trong lần chạy. Đọc kèm `docs/2.demo-run/run-log.md`.

## 1. Agent chính, skill và subagent

- **Agent chính** là phiên Claude Code đang trò chuyện. Nó giữ hội thoại, quyết
  định hỏi gì, và là nơi duy nhất người dùng trả lời.
- **Skill** là kịch bản nạp thêm vào agent chính:
  `.claude/skills/req-brainstorm/SKILL.md`. Mở file này sẽ thấy các bước, checklist
  dừng và mẫu kết quả — agent chính làm theo các bước đó.
- **Subagent** là bốn file độc lập trong `.claude/agents/`:
  `.claude/agents/req-mece.md`, `.claude/agents/req-5w2h.md`,
  `.claude/agents/req-risk.md`, `.claude/agents/req-cognition-hide.md`. Mỗi file
  là một system prompt riêng, chạy trong context riêng và chỉ trả về báo cáo.
  `req-cognition-hide` còn nạp sẵn sáu skill phương pháp `fw-*` (xem §7).

Bằng chứng: trong `docs/2.demo-run/run-log.md`, bốn báo cáo xuất hiện độc
lập, mỗi báo cáo có một góc nhìn riêng, rồi agent chính mới là bên đặt câu hỏi
cho người dùng.

## 2. Vì sao skill chỉ định đích danh agent

Skill ghi rõ `req-mece`, `req-5w2h`, `req-risk`, `req-cognition-hide` thay vì để
agent chính tự chọn theo `description`. Cách chỉ định giúp lần chạy lặp lại
được: cùng bốn góc nhìn, cùng thứ tự, dễ so sánh giữa các lần. Tự động chọn linh
hoạt hơn nhưng kết quả thay đổi theo cách model hiểu `description`.

Lưu ý trung thực: đây là **hướng dẫn mềm**. Tài liệu Claude Code không cam kết
agent chính luôn gọi đúng tên subagent trong skill body; cơ chế chắc chắn là
`context: fork` + `agent:` ngay trong skill, nhưng nó đổi mô hình thực thi nên
không dùng ở đây.

## 3. Vì sao phải gọi trong cùng một lượt

Các lời gọi Agent nằm trong cùng một message mới chạy song song. Nếu skill gọi
lần lượt, mỗi lần phải chờ lần trước xong. Trong lần chạy 2026-12-13, bốn agent
core hoàn tất trong khoảng 12–64 giây và chạy chồng thời gian nhau; bảng thời
lượng nằm trong run-log. Bản hiện tại gọi bốn agent trong cùng một lượt.

## 4. Vì sao agent chỉ-đọc và không hỏi người dùng

Frontmatter của mỗi agent đặt `tools: Read, Grep, Glob`; không có `Write`, `Edit`
hay `Bash`. Nhờ vậy agent không sửa được file và không tự chạy lệnh. Agent cũng
được dặn không hỏi người dùng; thông tin thiếu phải đưa vào mục
`## SUGGESTED QUESTIONS` (agent cũ) hoặc `## Findings` (agent nhận thức ẩn) để
agent chính quyết định có hỏi hay không.

Bằng chứng: bốn báo cáo trong run-log nằm trọn trong mục `## Đầu ra nguyên văn`
và không agent nào hỏi trực tiếp người dùng; câu hỏi chỉ xuất hiện dưới dạng đề
xuất để agent chính quyết định.

## 5. Vì sao cần khử trùng

Bốn framework nhìn cùng một requirement nên thường trùng; lần chạy này có trùng thật:

- "Ai quản lý trang hằng ngày" được cả bốn agent nêu.
- Chủ đề phạm vi MVP chạm bốn mục từ nhiều agent.
- Ngân sách được nhiều nguồn nêu.

Nếu agent chính hỏi lại từng câu của từng agent, người dùng sẽ bị hỏi cùng một
việc nhiều lần. Bảng gộp trong run-log giữ câu cụ thể nhất cho mỗi khoảng trống.
Đây là lý do bước khử trùng nằm trong skill chứ không phải việc tùy hứng.

Kết quả khử trùng được ghi lại ở mục "Câu hỏi còn mở" của
`docs/2.demo-run/refined-requirement.md`: mỗi câu mang thẻ agent nguồn, câu giữ
nguyên văn ghi rõ thuộc agent nào, và cuối mục có bảng tổng hợp theo agent. Nhờ
vậy đọc lại về sau vẫn đánh giá được lăng kính nào hỏi trúng trọng tâm.

## 6. Checklist dừng và giới hạn của model

Checklist tám mục là thước đo "đã đủ rõ chưa". Trong demo, sau bốn lượt hỏi vẫn
còn mục mở — bản tinh chỉnh ghi đúng như vậy thay vì tự bịa câu trả lời. Trần
bốn lượt hỏi tồn tại vì model không tuân thủ tuyệt đối: nếu không có trần, agent
có thể hỏi mãi; nếu không có checklist, agent có thể dừng quá sớm.

Trong lần chạy 2026-12-13, cả bốn lượt đã dùng hết trần; sau đó mục 5 (thời hạn
lưu dữ liệu) và mục 8 (ưu tiên phát hành) vẫn còn mở và được ghi thành câu hỏi
mở/giả định trong `docs/2.demo-run/refined-requirement.md` — đúng tinh thần
không bịa câu trả lời.

## 7. Lớp nhận thức ẩn

Ba agent core đầu phân tích **điều người dùng đã nói**. `req-cognition-hide` tìm
**điều họ không nói**: tri thức ngầm, giả định chưa kiểm, mục tiêu thật sau một
giải pháp, kỳ vọng ngầm, điều chưa từng nghĩ tới, ràng buộc cấm kỵ. Nó chạy
song song với ba agent core kia trong cùng một lượt, nhận thêm **draft summary**
mà agent chính viết ở bước 3 (tách "User said" / "I infer").

**Agent lo vai trò, skill lo phương pháp.** File agent quy định vai trò, quy
trình, quy tắc đặt câu hỏi và hợp đồng đầu ra. Sáu skill phương pháp nằm ở
`.claude/skills/fw-*/SKILL.md`: `fw-tacit-knowledge`, `fw-assumption-mapping`,
`fw-laddering-jtbd`, `fw-kano`, `fw-premortem-johari`,
`fw-negative-requirements`. Thêm framework mới chỉ cần thêm một skill và một
dòng trong `skills:`.

**Vì sao dùng `skills:` thay vì nhét vào prompt agent.** Frontmatter agent có
danh sách `skills:` dạng YAML; Claude Code nhúng **toàn bộ nội dung** các skill
đó vào context của subagent lúc khởi động. Nhờ vậy mỗi skill giữ được mục đích,
các bước, dấu hiệu nhận biết và mẫu câu hỏi riêng, mà file agent vẫn ngắn. Vì
nội dung được nhúng sẵn, mỗi skill phải ngắn (dưới ~100 dòng). Sáu skill đặt
`user-invocable: false`: chúng không hiện trong menu `/` cho người dùng, nhưng
vẫn preload được (khác `disable-model-invocation: true`, thứ sẽ chặn preload).

**Chống neo.** Sáu framework chạy tuần tự trong cùng một context, nên framework
sau có thể lặp lại phát hiện của framework trước. Agent được dặn phân tích độc
lập và bắt buộc ghi `## Coverage note` một dòng mỗi framework. Coverage note
trong run-log ghi cả sáu framework đều `applied`; việc cùng một finding được gán
cho nhiều framework là quan sát cần theo dõi ở các lần chạy sau. Đó là quan sát,
chưa phải kết luận; nếu lặp lại, hướng nâng cấp là tách thành sáu subagent song
song, dùng lại nguyên sáu skill.

**Gộp hai định dạng.** Finding của agent mới được gán vào một trong tám mục
checklist. Finding ghi `resolvable_without_human: code|docs` thì agent chính tự
tra và trả lời, không hỏi người dùng. Câu trùng với agent cũ giữ một cách diễn
đạt và gắn cả hai thẻ. `Assumptions to confirm` hiện thành một dòng "Mình đang
giả định A, B, C" trong lượt hỏi đầu và không tính vào hạn mức ba câu.

**Ghép vào `req-brainstorm`.** Không tạo skill riêng tên `brainstorming`, vì dễ
gây nhầm ngữ nghĩa với các skill brainstorming khác; toàn bộ luồng đã nằm trong
`req-brainstorm`.

Bằng chứng: bảng `req-cognition-hide (15 findings)` trong
`docs/2.demo-run/run-log.md` — 15 finding, `Coverage note` ghi cả 6 framework đều
`applied`; nhật ký ghi rõ lần chạy này dùng đúng tên agent, không dự phòng.

## 8. Lens tùy chọn và cổng Metacognition

- **Vì sao 9 lens thay vì 1 agent chung.** `skills:` được nạp lúc khởi động và
  không đổi theo input, nên một agent chung muốn phục vụ 9 lens phải nạp cả 33
  skill. Mỗi lens một agent giữ context nhỏ.
- **Hai skill dùng chung.** `req-lens-common` giữ luật chung (packet, anchor, tối
  đa 8 finding, cách đặt câu hỏi); `req-output-contract` giữ định dạng đầu ra. Chín
  agent không chép lặp cùng một đoạn luật.
- **Registry và presets.** `lenses.md` là bảng chọn. `quick` = chỉ core;
  `standard` = core + tối đa 3 lens (mặc định); `deep` = core + tối đa 5 lens.
  Agent chính đề xuất lens ở lượt hỏi đầu, người dùng chốt cùng lượt; phần lens
  không tính vào hạn mức 3 câu.
- **Lens nhận `qa_log`.** Lens chạy ở lượt sau nên nhận requirement gốc, draft đã
  áp chỉnh sửa và nguyên văn hỏi–đáp lượt 1; nhờ vậy lens không hỏi lại điều đã
  được trả lời.
- **Kiểm soát scope.** Mọi finding có `scope_impact`. Item `expands` chỉ vào mục
  `Options (not adopted)`, không tính vào 3 câu, và chỉ thành requirement khi
  người dùng nói rõ "yes".
- **Metacognition là subagent có cổng.** Agent chính không bao giờ tự gọi; chỉ gợi
  ý khi có trigger, mỗi trigger một lần, nêu cả lợi ích lẫn rủi ro. Người dùng từ
  chối thì ghi `metacognition: declined` và không nhắc lại. Đồng ý thì gọi với
  `human_approval: yes`; thiếu cờ, agent trả đúng `REFUSED: human approval missing`.
  Gợi ý và lượt audit nằm ngoài trần 3 câu/4 vòng.
- **Ba mức cưỡng chế.** Mức 1 là quy tắc trong `req-brainstorm`; mức 2 là gate
  `human_approval` trong agent; mức 3 là `PreToolUse` hook
  `.claude/hooks/req-metacognition-gate.sh` (matcher `Agent|Task` trong
  `.claude/settings.json`). Hook đọc JSON từ stdin, kiểm
  `tool_input.subagent_type`: nếu là `req-metacognition` mà thiếu
  `human_approval: yes` thì trả `permissionDecision: deny` kèm lý do; ngược lại
  im lặng. Có hai bản: `.sh` cho macOS/Linux/Git Bash và `.ps1` cho Windows;
  settings gắn cả hai handler, mỗi handler đặt `onFailure: "continue"`. Hook
  **fail-open** — stdin hỏng, thiếu interpreter hay lỗi bất ngờ đều exit 0 để
  không chặn nhầm cả harness. Windows không có Git Bash dùng bản PowerShell, bản
  này tự xử lý JSON nên không cần python; đường dẫn `.sh` đã được kiểm tra trên
  macOS, còn handler PowerShell chưa được kiểm chứng trên Windows. Giới hạn: hook
  chỉ kiểm cờ có mặt, không chứng minh được con người đã đồng ý, vì chính model
  viết prompt và có thể tự thêm cờ; nó ngăn lỗi quên cờ và đẩy thông điệp từ
  chối vào hội thoại.
- **Ẩn skill nội bộ.** `user-invocable: false` ẩn khỏi menu `/`. `skillOverrides:
  name-only` trong `.claude/settings.json` ẩn description khỏi model chính nhưng
  vẫn giữ preload. Đã thử trên Claude Code 2.1.316: `off` và
  `user-invocable-only` chặn preload; `name-only` thì không.
- **Bằng chứng.** Mục `req-lens-critical (8 findings)` trong
  `docs/2.demo-run/run-log.md`: lens chạy đúng tên agent, 8/8 finding đủ trường
  contract. Cùng file ghi metacognition được gợi ý một lần nhưng người dùng chưa
  trả lời nên `chưa chạy`. Một lần chạy không đủ kết luận chất lượng lens; hành
  vi `REFUSED` được kiểm bằng tay theo checklist trong `CLAUDE.md`.

## So sánh với cách không dùng subagent

Một skill tự áp lần lượt MECE, 5W2H rồi rủi ro trong cùng context sẽ rẻ hơn (ba
lần đọc requirement thành một) và không cần ba file agent. Đổi lại: góc nhìn sau
dễ bị neo bởi góc nhìn trước, và context chính phình to. Với requirement ngắn,
cách một skill thường là đủ; với requirement dài hoặc cần ba góc nhìn thật sự
độc lập, subagent song song đáng chi phí hơn.

## Tự chạy

1. Mở phiên Claude Code mới tại thư mục dự án.
2. Gõ `/req-brainstorm docs/2.demo-run/demo-req.md`.
3. Kiểm tra `/agents` thấy `req-mece`, `req-5w2h`, `req-risk`,
   `req-cognition-hide`, 9 agent `req-lens-*` và `req-metacognition`. Nếu có, lần
   chạy sẽ dùng đúng tên agent như bảng thời lượng trong run-log.
4. Kiểm thêm: đề xuất lens xuất hiện ở lượt hỏi đầu và không tính vào 3 câu; lens
   chạy ở lượt sau; câu hỏi cuối có thẻ nguồn + bảng nguồn; gọi
   `req-metacognition` thiếu `human_approval` phải trả đúng `REFUSED`.
5. So sánh kết quả với `docs/2.demo-run/run-log.md` và
   `docs/2.demo-run/refined-requirement.md`.
