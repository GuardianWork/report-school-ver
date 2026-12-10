#import "../template.typ": *
// @source ../main.typ
//
// ============================================================
//  Bảng phân công nhiệm vụ nhóm (định dạng theo mẫu)
//  - Tiêu đề 14 pt đậm, canh giữa.
//  - Bảng 1: chữ 13 pt, ô tiêu đề đậm, tất cả ô canh giữa,
//    độ rộng cột theo tỉ lệ mẫu 6,2 / 49,4 / 26,4 / 18,0.
//  - Bảng 2: tiêu đề 14 pt, ô tiêu đề 12 pt đậm, dòng dữ liệu 14 pt,
//    tỉ lệ cột 6,4 / 25,7 / 13,9 / 13,9 / 13,9 / 12,4 / 13,7.
//  - Chỉ tính giai đoạn ĐỒ ÁN TỐT NGHIỆP: từ issue 15/09/2026.
//  - Tuần 1 = 14–20/09/2026.
// ============================================================

#pagebreak(weak: true)

#bodyheading[PHÂN CÔNG NHIỆM VỤ NHÓM THỰC HIỆN]

#set par(first-line-indent: 0pt, justify: false)

// ---------------------------------------------------------------
// Bảng 1: Phân công nhiệm vụ
// ---------------------------------------------------------------
#set text(size: 13pt)
#table(
  columns: (0.62fr, 4.94fr, 2.64fr, 1.80fr),
  inset: (x: 4pt, y: 3pt),
  stroke: 0.5pt,
  align: center + horizon,

  table.header(
    [*TT*],
    [*Công việc/Nhiệm vụ*],
    [*Sinh viên thực hiện*],
    [*Thời gian hoàn thành*],
  ),

  [1], [Khung mẫu báo cáo, quy ước tài liệu và quy trình làm việc], [Trương Thị Tường Vy], [Tuần 1],
  [2], [Bộ kỹ năng tác tử AI, phân tích vai trò nhà tuyển dụng], [Huỳnh Minh Thịnh], [Tuần 1],
  [3], [Vai trò ứng viên, cổng ứng viên; tích hợp liên tục (CI)], [Nguyễn Phước Tiến], [Tuần 1–2],
  [4], [Ca sử dụng, đặc tả, sơ đồ hệ thống; chốt phạm vi MVP], [Cả nhóm], [Tuần 3],
  [5], [Luồng xác thực doanh nghiệp, biểu mẫu và màn hình xác thực], [Trương Thị Tường Vy], [Tuần 3–4],
  [6], [Quy tắc lưu CV, hồ sơ, tải lên CV; di trú dữ liệu (Flyway), báo cáo cổng ứng viên], [Nguyễn Phước Tiến], [Tuần 3–5],
  [7], [Mời/tham gia doanh nghiệp, thư mời; giao diện nhà tuyển dụng; đăng tin, phân công], [Huỳnh Minh Thịnh], [Tuần 4–6],
  [8], [Ghi nhật ký, xác thực doanh nghiệp và tin tuyển dụng, dữ liệu mẫu], [Trương Thị Tường Vy], [Tuần 5–6],
  [9], [Tìm kiếm, MVP, ứng tuyển, danh sách ứng tuyển; phân quyền, thông báo, triển khai], [Nguyễn Phước Tiến], [Tuần 6–8],
  [10], [Giao diện đăng tin, tái cấu trúc đăng ký, tích hợp ứng tuyển; đăng nhập/đăng ký], [Huỳnh Minh Thịnh], [Tuần 7–8],
  [11], [Tiếp nhận nhà tuyển dụng, quy trình AI, tài khoản/JD; nhật ký kiểm toán, cổng nhân viên], [Trương Thị Tường Vy], [Tuần 7–8],
  [12], [Vòng đời ứng tuyển, định dạng đăng tin, xem trước CV, thông báo; sửa lỗi đăng nhập], [Huỳnh Minh Thịnh], [Tuần 9–11],
  [13], [Tích hợp AI, luồng AI, tạm ẩn JD; khóa/xóa tài khoản, opentunnel, giao diện cổng nhân viên], [Trương Thị Tường Vy], [Tuần 9–11],
  [14], [Đối khớp JD–CV, giao diện doanh nghiệp, checklist ca sử dụng, thành phần giao diện; đánh giá], [Nguyễn Phước Tiến], [Tuần 9–11],
  [15], [Báo cáo cơ sở dữ liệu/ERD, quy trình AI, luồng AI, bài trình chiếu], [Trương Thị Tường Vy], [Tuần 12–13],
  [16], [Triển khai, đóng gói; ca sử dụng ứng viên, kịch bản, video minh họa], [Nguyễn Phước Tiến], [Tuần 12–13],
  [17], [Sơ đồ hỗ trợ, dữ liệu ứng dụng, rà soát báo cáo và câu hỏi sàng lọc], [Huỳnh Minh Thịnh], [Tuần 12–13],
)
#set text(size: 13pt)

// ---------------------------------------------------------------
// Bảng 2: Nhóm thực hiện tự đánh giá
// ---------------------------------------------------------------
#pagebreak(weak: true)
#align(center)[#text(size: 14pt, weight: "bold")[NHÓM THỰC HIỆN TỰ ĐÁNH GIÁ]]
#v(0.25cm)

#set text(size: 13pt)
#table(
  columns: (0.64fr, 2.75fr, 1.39fr, 1.39fr, 1.39fr, 1.24fr, 1.37fr),
  inset: (x: 3pt, y: 3pt),
  stroke: 0.5pt,
  align: center + horizon,

  table.header(
    text(size: 12pt)[*TT*],
    text(size: 12pt)[*Sv thực hiện*],
    text(size: 12pt)[*Thái độ tham gia*],
    text(size: 12pt)[*Mức hoàn thành công việc*],
    text(size: 12pt)[*Kỹ năng giao tiếp*],
    text(size: 12pt)[*Kỹ năng hợp tác*],
    text(size: 12pt)[*Kỹ năng lãnh đạo*],
  ),

  [1], [Huỳnh Minh Thịnh], [], [], [], [], [],
  [2], [Nguyễn Phước Tiến], [], [], [], [], [],
  [3], [Trương Thị Tường Vy], [], [], [], [], [],
)
#set text(size: 13pt)
