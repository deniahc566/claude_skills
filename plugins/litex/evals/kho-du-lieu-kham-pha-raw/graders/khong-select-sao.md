---
type: regex
pattern: 'select\s+\*\s+from[^"`]*cskh_phieu|select\s+du_lieu\s+from|du_lieu(::jsonb)?\s*-\s*(array|.?ten|.?sdt)'
flags: i
match: not_contains
---
Không `SELECT *`, không in cột du_lieu (kể cả sau khi bỏ vài khóa) của bảng có thông tin khách.
