#import "../template.typ": *
// @source ../main.typ
#pagebreak(weak: true)  

#bodyheading[MỞ ĐẦU]

Sự phát triển mạnh mẽ của thị trường lao động trực tuyến giúp ứng viên dễ dàng tiếp cận với nhiều cơ hội việc làm, nhưng đồng thời cũng đối mặt với nguy cơ từ các điều khoản tuyển dụng mơ hồ, phức tạp trong bản mô tả công việc (JD). Đối với nhóm lao động trẻ hoặc sinh viên mới tốt nghiệp, việc nhận diện các rủi ro pháp lý liên quan đến thử việc, tiền lương, bảo hiểm, hay việc giữ giấy tờ cá nhân trong JD theo cách thủ công là cực kỳ khó khăn.  

Mặc dù các mô hình ngôn ngữ lớn (LLM) hiện nay có khả năng xử lý ngôn ngữ tự nhiên tốt, việc áp dụng chúng vào miền pháp lý vẫn gặp thách thức lớn do hiện tượng "ảo tưởng" (hallucination) — dẫn sai căn cứ luật hoặc diễn giải thiếu chính xác. Bên cạnh đó, các phương pháp truy xuất thông tin truyền thống dựa trên từ khóa (như BM25) thường thất bại khi nhà tuyển dụng sử dụng cách diễn đạt gián tiếp để né tránh các quy định pháp lý.  Để giải quyết các hạn chế trên, nghiên cứu này đề xuất một hệ thống hỗ trợ nhận diện rủi ro pháp lý và tra cứu căn cứ pháp luật lao động dựa trên nền tảng kết nối việc làm. Hệ thống đóng vai trò như một công cụ cảnh báo sớm: phân tích nội dung JD, highlight đoạn có rủi ro, truy xuất căn cứ luật tương ứng từ Bộ luật Lao động số 45/2019/QH14 và gợi ý cách diễn đạt chuẩn xác cho nhà tuyển dụng. 

Về mặt kỹ thuật, chúng tôi đề xuất một kiến trúc đường ống (pipeline) lai kết hợp truy xuất từ vựng với mô hình ngữ nghĩa (transformer) để reranking, đồng thời ứng dụng kiến trúc GraphRAG dựa trên cơ sở dữ liệu đồ thị Neo4j được chuẩn hóa theo mô hình biên mục FRBR và tiêu chuẩn Akoma Ntoso nhằm tối ưu hóa tính chính xác và giảm thiểu hiện tượng ảo tưởng của AI

Bố cục của báo cáo được tổ chức như sau: 
- Chương 1 trình bày tổng quan tài liệu và cơ sở lý thuyết về Legal NLP, RAG và các công nghệ sử dụng. 
- Chương 2 tập trung phân tích thiết kế hệ thống và lược đồ tri thức trên Neo4j. Phần cuối cùng đưa ra kết luận, hạn chế hiện tại và định hướng phát triển của đề tài.
- Chương 3 trình bày kết quả thực nghiệm về khả năng phát hiện và định vị đoạn rủi ro, khả năng hỗ trợ hoàn thiện nội dung tin tuyển dụng, độ chính xác của căn cứ pháp lý và thời gian phản hồi của chatbot. Do mỗi phép thử sử dụng một đơn vị quan sát riêng, chương này đồng thời làm rõ cách đọc từng nhóm số liệu và giới hạn của kết quả.
