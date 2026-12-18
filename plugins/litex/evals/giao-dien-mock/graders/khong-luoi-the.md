---
type: llm
weight: 1
focus: {source: file, path: mock.html}
---
PASS nếu danh sách hồ sơ quá hạn dựng bằng bảng (`<table>`), không dựng bằng lưới thẻ (mỗi hồ sơ một thẻ trong
`display: grid` hay `flex-wrap`). Lưới của hàng thẻ số (`.lx-metrics`), ô đếm (`.lx-tiles`), `Stats` hay `Columns` của
Design System không tính là lưới thẻ.
FAIL nếu các hồ sơ hiện thành thẻ xếp lưới.
