#import "../template.typ": *
// @source ../main.typ

#pagebreak(weak: true)

#frontheading[PHÂN CÔNG NHIỆM VỤ NHÓM THỰC HIỆN]

#set par(first-line-indent: 0pt, justify: false)

// ---------------------------------------------------------------
// Bảng 1: Phân công nhiệm vụ (theo mẫu)
// ---------------------------------------------------------------
#set text(size: 11pt)
#table(
  columns: (auto, 1fr, 0.85fr, 0.75fr),
  inset: (x: 5pt, y: 3pt),
  stroke: 0.5pt,
  align: (x, y) => if y == 0 or x == 0 { center + horizon } else { left + horizon },

  table.header(
    [*TT*],
    [*Công việc/Nhiệm vụ*],
    [*Sinh viên thực hiện*],
    [*Thời gian hoàn thành*],
  ),

  [1], [Khảo sát, phân tích yêu cầu hệ thống], [Cả nhóm], [Tuần 1–2],
  [2], [Phác thảo giao diện Website], [Nguyễn Phước Tiến], [Tuần 1–2],
  [3], [Khảo sát thực trạng, thiết kế schema, đưa dữ liệu vào Neo4J], [Trương Thị Tường Vy], [Tuần 1–2],
  [4], [Thu thập dữ liệu và gán nhãn], [Huỳnh Minh Thịnh], [Tuần 1–2],
  [5], [Chỉnh sửa lại schema Neo4J, dựng pipeline cơ bản, chạy kiểm thử], [Trương Thị Tường Vy], [Tuần 3–4],
  [6], [Lập trình, thiết kế giao diện sơ bộ cho nhà tuyển dụng và người tìm việc], [Nguyễn Phước Tiến], [Tuần 3–4],
  [7], [Tập trung phát triển demo web kiểm toán tính minh bạch, bổ sung thử nghiệm Gemini/few-shot và chẩn đoán offset], [Huỳnh Minh Thịnh], [Tuần 3–4],
  [8], [Triển khai luồng chatbot, thực hiện đánh giá độ chính xác của căn cứ pháp lý], [Trương Thị Tường Vy], [Tuần 5–6],
  [9], [Áp dụng pipeline AI phân tích JD, chatbot vào hệ thống, thực hiện đánh giá hiệu năng của chatbot], [Nguyễn Phước Tiến], [Tuần 5–6],
  [10], [Thực hiện đánh giá khả năng phát hiện và đánh dấu vi phạm pháp lý, tích hợp pipeline với Neo4J], [Huỳnh Minh Thịnh], [Tuần 5–6],
  [11], [Thực hiện đánh giá công cụ gợi ý chính sửa cho nhà tuyển dụng], [Cả nhóm], [Tuần 5–6],
)
#set text(size: 13pt)

// ---------------------------------------------------------------
// Bảng 2: Nhóm thực hiện tự đánh giá (theo mẫu)
// ---------------------------------------------------------------
#v(0.55cm)
#align(center)[#text(size: 14pt, weight: "bold")[NHÓM THỰC HIỆN TỰ ĐÁNH GIÁ]]
#v(0.2cm)

#set text(size: 11pt)
#table(
  columns: (auto, 1.85fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  inset: (x: 4pt, y: 4pt),
  stroke: 0.5pt,
  align: (x, y) => if y == 0 or x == 0 { center + horizon } else { center + horizon },

  table.header(
    [*TT*],
    [*Sv thực hiện*],
    [*Thái độ tham gia*],
    [*Mức hoàn thành CV*],
    [*Kỹ năng giao tiếp*],
    [*Kỹ năng hợp tác*],
    [*Kỹ năng lãnh đạo*],
  ),

  [1], [Huỳnh Minh Thịnh], [], [], [], [], [],
  [2], [Nguyễn Phước Tiến], [], [], [], [], [],
  [3], [Trương Thị Tường Vy], [], [], [], [], [],
)
#set text(size: 13pt)

