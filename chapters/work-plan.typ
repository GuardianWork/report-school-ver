#import "../template.typ": *

// ============================================================
//  KẾ HOẠCH THỰC HIỆN CÔNG VIỆC NHÓM
//  - Theo QĐ 922: đặt SAU Danh mục hình, TRƯỚC Mở đầu.
//  - Vẫn thuộc phần đánh số La Mã (i, ii, iii…).
// ============================================================

#pagebreak(weak: true)

#frontheading[KẾ HOẠCH THỰC HIỆN CÔNG VIỆC NHÓM]

#set par(first-line-indent: 0pt)
#table(
  columns: (auto, 3fr, 1.6fr, 1.4fr, 1.4fr),
  align: (center + horizon, left + horizon, left + horizon, center + horizon, center + horizon),
  table.header(
    [*TT*],
    [*Nội dung*],
    [*Người thực hiện*],
    [*Thời gian thực hiện*],
    [*Mức độ hoàn thành*],
  ),
  [1], [Khảo sát, phân tích yêu cầu hệ thống], [Cả nhóm], [Tuần 1–2], [100%],
  [2], [Thiết kế cơ sở dữ liệu và kiến trúc hệ thống], [Nguyễn Thị Mỹ Duyên], [Tuần 3–4], [100%],
  [3], [Xây dựng API Backend (Spring Boot)], [Nguyễn Thị Mỹ Duyên], [Tuần 5–8], [100%],
  [4], [Xây dựng giao diện (Vue.js + TypeScript)], [Vũ Thị Thanh Thúy], [Tuần 5–8], [100%],
  [5], [Tích hợp tìm kiếm sản phẩm đa phương thức (LLM + MCP, tìm theo ảnh)], [Vũ Thị Thanh Thúy], [Tuần 9–10], [100%],
  [6], [Kiểm thử, hoàn thiện và viết báo cáo], [Cả nhóm], [Tuần 11–12], [100%],
)
