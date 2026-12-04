# Skill cli-hub-meta-skill — tìm và cài CLI cho agent

Skill `cli-hub-meta-skill` giúp agent tự tìm và cài CLI agent-native cho phần mềm
(Blender, GIMP, FreeCAD, LibreOffice, Obsidian, QGIS...) thông qua CLI-Hub, thay vì
bấm giao diện đồ họa. Skill này là tài liệu bên thứ ba, giữ nguyên nội dung gốc
(chỉ thêm một dòng ghi nguồn ở cuối file).

- Nguồn: HKUDS/CLI-Anything, skill `cli-hub-meta-skill`, v2.15.0 (kiểm chứng 2026-12-04).
- Repo gốc: https://github.com/HKUDS/CLI-Anything
- Giấy phép: Apache License 2.0.
- File trong Hub: `skills/cli-hub-meta-skill/SKILL.md`.

## Cách hoạt động

Agent dùng trình quản lý CLI-Hub để tìm CLI phù hợp rồi chỉ cài đúng phần cần:

```bash
cli-hub list                  # xem toàn bộ CLI
cli-hub search <từ-khóa>      # tìm theo từ khóa, ví dụ: image, "3d modeling"
cli-hub info <tên>            # xem chi tiết một CLI
cli-hub install <tên>         # cài một CLI
```

Với việc cần nhiều công cụ (làm video, thiết kế ảnh...), skill dùng **matrix**:
một gói khả năng map sang nhiều CLI. Luôn kiểm tra trước khi cài, và chỉ cài đúng
khả năng cần, không cài cả gói:

```bash
cli-hub matrix list
cli-hub can "transcribe audio"
cli-hub matrix preflight video-creation --json
cli-hub matrix install video-creation --capability text.transcribe
```

## Cài đặt skill

### Codex trên Windows

Skill đã có trong Hub, cài cùng bộ Hub bằng bộ cài PowerShell trên
[trang cài đặt](https://tamduong10112005-svg.github.io/universal-skill-hub/).
Cách độc lập (không qua Hub):

```powershell
npx skills add HKUDS/CLI-Anything --skill cli-hub-meta-skill -g -y
```

### DeepSeek Harness / DeepSeek-TUI

Skill đã có trong file ZIP của Hub. Chép thư mục `skills/cli-hub-meta-skill/`
vào `~/.dsh/skills/` (Windows: `C:\Users\<tên-bạn>\.dsh\skills\`), với
DeepSeek-TUI thì chép vào `~/.deepseek/skills/`, rồi tải lại Harness và gõ
`/skills` để kiểm tra. Xem [hướng dẫn DeepSeek](DEEPSEEK_SETUP.md).

### Dola (Dola Work)

Dola có hệ thống skill riêng: mở app Dola, bấm **Skills • Connectors** ở sidebar,
bấm **+ Add** rồi chọn **Upload Skill**, tải lên file ZIP hoặc thư mục chứa
`SKILL.md` (file `skills/cli-hub-meta-skill/SKILL.md` trong Hub, hoặc file ZIP
đóng gói sẵn thư mục đó). Tính năng skill của Dola đang beta.

## Điều kiện để skill chạy được

- Python 3.10 trở lên, rồi cài trình quản lý CLI-Hub:

  ```bash
  pip install cli-anything-hub
  ```

- Node.js (chỉ cần cho lệnh `npx skills add` ở trên).
- Một số CLI cần cài thêm chính phần mềm gốc (GIMP, Blender, LibreOffice...).
- CLI chạy trên máy local của bạn, không chạy trên cloud.

## Cách dùng

Nhờ agent tìm CLI rồi làm việc, ví dụ:

```text
Find appropriate CLI software in CLI-Hub and complete the task: ...
```

## Lưu ý

- CLI-Anything không liệt kê chính thức DeepSeek hay Dola là nền tảng hỗ trợ;
  Codex nằm trong danh sách hỗ trợ của họ, DeepSeek và Dola dùng được nhờ định
  dạng SKILL.md chung. Việc chạy lệnh `cli-hub` trong Dola chưa được kiểm chứng.
- Skill này là tài liệu bên thứ ba (Apache 2.0), không thuộc nội dung gốc của
  Hub; xem [third-party materials and provenance](THIRD_PARTY_MATERIALS.md).
