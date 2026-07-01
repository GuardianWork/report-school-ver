#import "../template.typ": *

#pagebreak(weak: true)  // sang trang mới

#frontheading[KÍ HIỆU CÁC CỤM TỪ VIẾT TẮT]

// Theo mẫu QĐ 922: hai cột — trái là "viết tắt: thuật ngữ đầy đủ", phải là nghĩa tiếng Việt.
// Không kẻ khung, không dòng tiêu đề. Xếp theo thứ tự chữ cái A, B, C…
#set par(first-line-indent: 0pt)
#grid(
  columns: (1.15fr, 1fr),
  column-gutter: 0.6cm,
  row-gutter: 1em,
  [AI: Artificial Intelligence], [Trí tuệ nhân tạo],
  [API: Application Programming Interface], [Giao diện chương trình ứng dụng],
  [CNN: Convolutional Neural Network], [Mạng nơ-ron tích chập],
  [ERD: Entity Relationship Diagram], [Sơ đồ thực thể liên kết],
  [LLM: Large Language Model], [Mô hình ngôn ngữ lớn],
  [MCP: Model Context Protocol], [Giao thức chuẩn hóa ngữ cảnh cho LLM],
  [NLP: Natural Language Processing], [Xử lý ngôn ngữ tự nhiên],
  [SQL: Structured Query Language], [Ngôn ngữ truy vấn có cấu trúc],
  // … bổ sung các dòng còn lại tương tự
)
