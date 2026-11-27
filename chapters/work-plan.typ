#import "../template.typ": *
// @source ../main.typ


#pagebreak(weak: true)

#frontheading[KẾ HOẠCH THỰC HIỆN CÔNG VIỆC NHÓM]

#set par(first-line-indent: 0pt)
#{
  // Tắt hẳn chế độ giãn chữ (justify) cho riêng bảng này
  set par(justify: false)

  table(
    columns: (auto, 3fr, 1.5fr, 1.2fr, 1.3fr),
    inset: (x: 8pt, y: 7pt),
    
    // Căn giữa cho Tiêu đề (y == 0) và Cột TT (x == 0), các ô khác căn trái
    align: (x, y) => if y == 0 or x == 0 { center + horizon } else { left + horizon },
    
    table.header([*TT*], [*Nội dung*], [*Người thực hiện*], [*Thời gian thực hiện*], [*Mức độ hoàn thiện*]),
    
    [1], [Khảo sát, phân tích yêu cầu hệ thống], [Cả nhóm], [Tuần 1–2], [100%], 
    [2], [Phác thảo giao diện Website], [Nguyễn Phước Tiến], [Tuần 1–2], [100%], 
    [3], [Khảo sát thực trạng, thiết kế schema, đưa dữ liệu vào Neo4J], [Trương Thị Tường Vy], [Tuần 1–2], [100%], 
    [4], [Thu thập dữ liệu và gán nhãn], [Huỳnh Minh Thịnh], [Tuần 1–2], [100%], 
    [5], [Chỉnh sửa lại schema Neo4J, dựng pipeline cơ bản, chạy kiểm thử], [Trương Thị Tường Vy], [Tuần 3–4], [100%], 
    [6], [Lập trình, thiết kế giao diện sơ bộ cho nhà tuyển dụng và người tìm việc], [Nguyễn Phước Tiến], [Tuần 3–4], [100%],
    [7], [Tập trung phát triển demo web kiểm toán tính minh bạch, bổ sung thử nghiệm Gemini/few-shot và chẩn đoán offset], [Huỳnh Minh Thịnh], [Tuần 3–4], [100%],
    [8], [Triển khai luồng chatbot, thực hiện đánh giá độ chính xác của căn cứ pháp lý], [Trương Thị Tường Vy], [Tuần 5–6], [100%],
    [9], [Áp dụng pipeline AI phân tích JD, chatbot vào hệ thống, thực hiện đánh giá hiệu năng của chatbot], [Nguyễn Phước Tiến], [Tuần 5–6], [100%],
    [10], [Thực hiện đánh giá khả năng phát hiện và đánh dấu vi phạm pháp lý, tích hợp pipeline với Neo4J], [Huỳnh Minh Thịnh], [Tuần 5–6], [100%],
    [11], [Thực hiện đánh giá công cụ gợi ý chính sửa cho nhà tuyển dụng], [Cả nhóm], [Tuần 5–6], [100%]
  )
}