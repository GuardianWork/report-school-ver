#import "../template.typ": *

#pagebreak(weak: true)  // sang trang mới

#frontheading[DANH MỤC CÁC KÝ HIỆU VÀ CHỮ VIẾT TẮT]

#table(
  columns: (auto, 1.4fr, 2fr),
  align: (left + horizon, left + horizon, left + horizon),
  table.header([*Từ viết tắt*], [*Thuật ngữ đầy đủ*], [*Giải thích*]),
  [AI], [Artificial Intelligence], [Trí tuệ nhân tạo],
  [API], [Application Programming Interface], [Giao diện chương trình ứng dụng],
  [CNN], [Convolutional Neural Network], [Mạng nơ-ron tích chập],
  [ERD], [Entity Relationship Diagram], [Sơ đồ thực thể liên kết],
  [LLM], [Large Language Model], [Mô hình ngôn ngữ lớn],
  [MCP], [Model Context Protocol], [Giao thức chuẩn hóa ngữ cảnh cho LLM],
  [NLP], [Natural Language Processing], [Xử lý ngôn ngữ tự nhiên],
  [SQL], [Structured Query Language], [Ngôn ngữ truy vấn có cấu trúc],
  // … bổ sung các dòng còn lại tương tự
)
