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
  [ERD: Entity Relationship Diagram], [Sơ đồ thực thể liên kết],
  [LLM: Large Language Model], [Mô hình ngôn ngữ lớn],
  [NLP: Natural Language Processing], [Xử lý ngôn ngữ tự nhiên],
  [SQL: Structured Query Language], [Ngôn ngữ truy vấn có cấu trúc],
)
