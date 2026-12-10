#import "../template.typ": *

#pagebreak(weak: true)  

#bodyheading[DANH MỤC CÁC KÝ HIỆU VÀ CHỮ VIẾT TẮT]

#set par(first-line-indent: 0pt, justify: false)
#set text(size: 12pt)
// Chỉ liệt kê thuật ngữ có trong nội dung báo cáo, bảng dữ liệu hoặc phụ lục.
// Bảng hai cột có đường kẻ; lặp tiêu đề khi sang trang.
#table(
  columns: (1.15fr, 1fr),
  stroke: 0.5pt,
  inset: (x: 6pt, y: 4pt),
   [ACID: Atomicity, Consistency, Isolation, Durability], [Tính nguyên tử, nhất quán, cô lập và bền vững của giao dịch cơ sở dữ liệu],
  [AI: Artificial Intelligence], [Trí tuệ nhân tạo],
  [AKN: Akoma Ntoso], [Tiêu chuẩn biểu diễn cấu trúc và định danh văn bản pháp luật],
  [ALQAC: #link("https://alqac.github.io/")[Automated Legal Question Answering Competition]], [Cuộc thi hỏi đáp pháp luật tự động],
  [API: Application Programming Interface], [Giao diện lập trình ứng dụng],
  [BM25: Best Matching 25], [Hàm xếp hạng mức độ liên quan của văn bản theo từ khóa],
  [CDN: Content Delivery Network], [Mạng phân phối nội dung],
  [CI: Continuous Integration], [Tích hợp liên tục],
  [CI/CD: Continuous Integration / Continuous Delivery hoặc Continuous Deployment], [Tích hợp liên tục và chuyển giao hoặc triển khai liên tục],
  [CPU: Central Processing Unit], [Bộ xử lý trung tâm],
  [CV: Curriculum Vitae], [Hồ sơ xin việc],
  [ERD: Entity Relationship Diagram], [Sơ đồ thực thể và các mối quan hệ],
  [FK: Foreign Key], [Khóa ngoại],
  [FRBR: Functional Requirements for Bibliographic Records], [Mô hình yêu cầu chức năng đối với biểu ghi thư mục, được áp dụng để tổ chức định danh và phiên bản văn bản pháp luật],
  [GB: Gigabyte], [Đơn vị biểu diễn dung lượng lưu trữ hoặc bộ nhớ],
  [GraphRAG: Graph-based Retrieval-Augmented Generation], [Sinh tăng cường bằng truy xuất kết hợp đồ thị tri thức],
  [HTML: HyperText Markup Language], [Ngôn ngữ đánh dấu siêu văn bản],
  [HTTP: Hypertext Transfer Protocol], [Giao thức truyền tải siêu văn bản],
  [IP: Internet Protocol], [Giao thức Internet; địa chỉ IP dùng để định danh thiết bị trong mạng],
  [JD: Job Description], [Bản mô tả công việc],
  [JDK: Java Development Kit], [Bộ công cụ phát triển Java],
  [JSON: JavaScript Object Notation], [Định dạng biểu diễn và trao đổi dữ liệu],
  [JSONB: JSON Binary], [Kiểu lưu trữ JSON ở dạng nhị phân trong PostgreSQL],
  [JSONL: JSON Lines], [Định dạng dữ liệu gồm một giá trị JSON trên mỗi dòng],
  [LLM: Large Language Model], [Mô hình ngôn ngữ lớn],
  [MB: Megabyte], [Đơn vị biểu diễn dung lượng lưu trữ hoặc bộ nhớ],
  [MVP: Minimum Viable Product], [Sản phẩm khả dụng tối thiểu],
  [NIM: #link("https://perspectives.nvidia.com/nim/")[NVIDIA Inference Microservices]], [Các vi dịch vụ phục vụ suy luận mô hình AI của NVIDIA],
  [NLP: Natural Language Processing], [Xử lý ngôn ngữ tự nhiên],
  [PaaS: Platform as a Service], [Nền tảng dưới dạng dịch vụ],
  [PDF: Portable Document Format], [Định dạng tài liệu di động],
  [PK: Primary Key], [Khóa chính],
  [RAG: Retrieval-Augmented Generation], [Sinh tăng cường bằng truy xuất],
  [RAM: Random Access Memory], [Bộ nhớ truy cập ngẫu nhiên],
  [REST: Representational State Transfer], [Phong cách kiến trúc dùng để thiết kế API; RESTful chỉ API tuân theo phong cách này],
  [SaaS: Software as a Service], [Phần mềm dưới dạng dịch vụ],
  [SPA: Single-Page Application], [Ứng dụng web một trang],
  [SQL: Structured Query Language], [Ngôn ngữ truy vấn có cấu trúc],
  [SSL: Secure Sockets Layer], [Giao thức bảo mật lớp kết nối, tiền thân của TLS],
  [SSR: Server-Side Rendering], [Kết xuất giao diện ở phía máy chủ],
  [TLS: Transport Layer Security], [Giao thức bảo mật tầng truyền tải],
  [UUID: Universally Unique Identifier], [Định danh duy nhất toàn cục],
  [VBHN: Văn bản hợp nhất], [Văn bản hợp nhất nội dung văn bản gốc với các nội dung sửa đổi, bổ sung],
  [VBPL: Văn bản pháp luật], [Trong báo cáo dùng để chỉ nguồn dữ liệu văn bản pháp luật được thu thập],
  [WIP: Work in Progress], [Công việc đang thực hiện; giới hạn WIP kiểm soát số nhiệm vụ xử lý đồng thời],
)

