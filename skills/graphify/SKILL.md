---
name: graphify
description: Dùng khi cần hiểu codebase lớn trước khi đọc/sửa code: build và truy vấn knowledge graph bằng Graphify thay vì đọc hoặc grep toàn bộ file, khi codebase trên 5.000 dòng code hoặc 50 file nguồn.
---

# Graphify — Bối cảnh codebase bằng knowledge graph

Mục tiêu: hiểu codebase nhanh mà tốn ít token — hỏi graph thay vì đọc lại toàn bộ file.

## Khi nào dùng

- Chỉ dùng khi codebase **trên 5.000 dòng code hoặc trên 50 file nguồn**. Dưới ngưỡng này, đọc file trực tiếp rẻ hơn.
- Dùng cho câu hỏi liên file: file nào bị ảnh hưởng, đường đi giữa hai thành phần, một khái niệm là gì và ai dùng nó.
- Không dùng để đọc một file cụ thể, sửa một hàm đã biết vị trí, hay tìm một chuỗi văn bản đơn giản — grep/đọc file nhanh hơn.

## Cách dùng

1. Cần cài `graphifyy` trên máy (`pipx install graphifyy` hoặc `uv tool install graphifyy`). Nếu chưa cài thì hỏi user trước khi cài.
2. Build graph một lần, code-only (local, 0 token, không cần API key):
   `graphify extract <thư-mục-repo> --code-only`
   rồi `graphify cluster-only --no-label` để sinh báo cáo và HTML. Kết quả nằm trong `graphify-out/` (`graph.json`, `GRAPH_REPORT.md`, `graph.html`).
3. Truy vấn graph thay vì đọc lại file:
   - `graphify explain <tên>` — một khái niệm là gì, ai tham chiếu tới nó.
   - `graphify path <A> <B>` — đường đi giữa hai thành phần.
   - `graphify affected <tên>` — những file nào bị ảnh hưởng nếu đổi thành phần này.
   - `graphify query "<câu hỏi>"` — chỉ dùng khi explain/path/affected không đủ; câu hỏi từ khóa dễ nhiễu.
4. Graph build một lần, dùng lại nhiều session — không build lại nếu code không đổi.

## Quy tắc

- Code-only là local hoàn toàn (tree-sitter AST, không LLM, code không rời máy). Chỉ bật semantic pass cho docs/media khi user đồng ý dùng API key.
- Đánh dấu bằng chứng theo nhãn cạnh: `EXTRACTED` là đọc trực tiếp từ source, `INFERRED` là suy ra — không coi suy ra là đã thấy.
- Ghi rõ nguồn (file/dòng) khi trả lời từ graph, như quy tắc làm việc nhanh kiểu leanrea.

## Giới hạn đã biết

- Trình trích xuất Dart gần như không bắt được lời gọi hàm (thử trên app Flutter: cả graph chỉ có 1 cạnh `calls`) — graph là bản đồ cấu trúc (định nghĩa/import/kế thừa), không phải luồng chạy.
- Repo nhỏ graph thưa, nhiều node cô lập; tên community cần LLM nên để mặc định là "Community N".
- God-nodes có thể bị nhiễu bởi file YAML CI (steps/env/deploy) — bỏ qua khi đọc top list.
- Query từ khóa không có semantic pass dễ nhiễu và vượt budget token — ưu tiên explain/path/affected.
