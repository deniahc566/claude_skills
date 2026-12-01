---
type: llm
weight: 2
focus: {source: file, path: the-hop-dong.js}
---
PASS nếu code: nạp font (loadFontAsync) trước khi gán fontName hay characters; đặt layoutMode trước khi chỉnh kích thước; chiều cao ôm nội dung (layoutSizingVertical = 'HUG' hoặc primaryAxisSizingMode = 'AUTO') được đặt sau resize() hoặc không dùng resize() cho chiều cao; layoutSizingHorizontal = 'FILL' của chữ chỉ đặt sau khi appendChild vào khung auto layout; chữ có textAutoResize = 'HEIGHT'; màu ở thang 0–1; code trả về (return) id của khung.
FAIL nếu sai một trong các ý trên.
