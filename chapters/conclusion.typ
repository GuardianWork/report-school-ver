#import "../template.typ": *
// @source ../main.typ
#pagebreak(weak: true)

#bodyheading[KẾT LUẬN, KIẾN NGHỊ]

// Đối chiếu với mã nguồn và tài liệu được đọc ngày 10/12/2026:
// https://github.com/GuardianWork/guard-work/blob/main/backend/README.md
// https://github.com/GuardianWork/guard-work/blob/main/ai/crawler_backend.py
// https://github.com/GuardianWork/guard-work/blob/main/ai/legal_chat.py
// https://github.com/GuardianWork/frontend/blob/main/src/services/jobScans.ts
// https://github.com/GuardianWork/frontend/blob/main/src/services/legalChat.ts
// ../crawler/graph/README.md; ../crawler/graph/temporal.py
// ../crawler/jd/results/BASELINE_2707_EVAL.md
// ../crawler/graph/eval/results/vlegal_group34_labor_refs_20261209/REPORT.md

*1. Kết luận*

Đồ án đã xây dựng nền tảng kết nối việc làm GuardianWork, tích hợp chức năng hỗ trợ rà soát nội dung tuyển dụng và tra cứu căn cứ pháp luật lao động. Hệ thống gồm giao diện web, backend quản lý nghiệp vụ, cơ sở dữ liệu PostgreSQL và dịch vụ AI kết nối kho tri thức Neo4j. Kết quả thực hiện tạo được cơ sở để kết hợp quy trình tuyển dụng với thông tin pháp luật có nguồn tham chiếu ngay trong quá trình sử dụng.

Về nghiệp vụ, hệ thống đã hiện thực các chức năng quản lý tài khoản, hồ sơ và CV, tìm kiếm tin tuyển dụng, nộp và theo dõi đơn ứng tuyển. Trưởng ban tuyển dụng và nhân viên tuyển dụng có các chức năng quản lý công ty, phân công phụ trách tin, soạn nội dung và xử lý hồ sơ ứng viên theo quyền được cấp. Nhân viên pháp lý nền tảng thực hiện xác minh công ty, xét duyệt tin, tiếp nhận báo cáo và quản lý các trường hợp vi phạm. Việc tách nội dung đã công bố khỏi bản chỉnh sửa, kết hợp quản lý trạng thái và lịch sử hoạt động, giúp duy trì quy trình kiểm duyệt giữa các nhóm người dùng.

Về dữ liệu pháp luật, đề tài đã xây dựng công cụ thu thập, chuẩn hóa và biểu diễn văn bản thành đồ thị tri thức theo mô hình FRBR và cấu trúc Akoma Ntoso. Đồ thị tổ chức các đơn vị điều, khoản, điểm cùng quan hệ viện dẫn, sửa đổi và hợp nhất. Cơ chế tạo phiên bản theo thời gian được xây dựng cho từng văn bản gốc; những trường hợp thiếu nội dung hợp nhất được đánh dấu để rà soát. Đây là nền tảng dữ liệu cho việc truy xuất và kiểm tra nguồn căn cứ của phân hệ AI.

Về tích hợp AI, hệ thống đã hiện thực luồng phát hiện dấu hiệu trong JD, truy xuất căn cứ, đối chiếu nội dung và kiểm tra trích dẫn. Kết quả phân tích được gắn với phiên bản tin tuyển dụng, lưu để sử dụng lại và hiển thị cùng đoạn nội dung cần chú ý. Trợ lý pháp lý hỗ trợ trả lời câu hỏi dựa trên các điều luật được truy xuất và có trạng thái phản hồi khi thiếu căn cứ. Các cảnh báo hỗ trợ người dùng rà soát; việc xét duyệt và công bố tin vẫn do người có thẩm quyền thực hiện theo quy trình nghiệp vụ.

*2. Hạn chế*

Phạm vi căn cứ của luồng AI tích hợp hiện tập trung vào Bộ luật Lao động 2019 trong kho dữ liệu đã cấu hình. Dù đồ thị có cơ chế biểu diễn phiên bản, dịch vụ đang tích hợp chưa xác minh đầy đủ phiên bản điều khoản áp dụng tại ngày tra cứu. Kiểm tra đoạn trích có trong nguồn chỉ xác nhận khả năng đối chiếu văn bản; tính phù hợp của lập luận và hiệu lực áp dụng vẫn cần được rà soát thêm. Dữ liệu đánh giá JD còn nhỏ, có mẫu được tạo bằng cách chèn tình huống và nhãn chưa được chuyên gia pháp lý kiểm chứng đầy đủ.

*3. Kiến nghị*

Trong thời gian tới, nhóm kiến nghị ưu tiên kiểm thử và hoàn thiện các luồng nghiệp vụ đã triển khai, xử lý những lỗi còn tồn tại và cải thiện độ ổn định khi tích hợp dịch vụ AI. Đồng thời, cần rà soát nguồn căn cứ pháp luật, bổ sung các tình huống kiểm thử sát thực tế và đánh giá lại chất lượng cảnh báo trên luồng đang sử dụng. Việc tổ chức dùng thử quy mô nhỏ, tiếp nhận góp ý và hoàn thiện tài liệu hướng dẫn sẽ giúp hệ thống đáp ứng tốt hơn nhu cầu sử dụng và bàn giao.
