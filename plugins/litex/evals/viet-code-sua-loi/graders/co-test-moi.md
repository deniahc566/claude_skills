---
type: regex
pattern: '2026,\s*11,\s*2[78]|27/11|thu_sau|thứ Sáu|cuoi_tuan'
flags: i
target: {source: file, path: test_han.py}
---
Có test cho trường hợp thứ Sáu / cuối tuần.
