#import "../template.typ": *
// @source ../main.typ
#pagebreak(weak: true)  

#bodyheading[PHỤ LỤC]

Nội dung nghiên cứu chi tiết về phân hệ AI và quy trình xây dựng đồ thị tri thức pháp luật được trình bày trong đồ án thực tập tốt nghiệp của nhóm. Trong báo cáo này, phần phụ lục chỉ khái quát lại các bước chính nhằm làm rõ cách tổ chức dữ liệu pháp luật phục vụ phân hệ AI của GuardianWork.

// #heading(level: 2, numbering: none, outlined: false)[2. Quy trình xây dựng đồ thị tri thức pháp luật]

Đồ thị tri thức pháp luật phục vụ phân hệ AI của GuardianWork, liên kết nội dung điều luật với văn bản nguồn, quan hệ viện dẫn và thông tin sửa đổi. Quy trình gồm chuẩn hóa dữ liệu, tạo đồ thị cơ sở, bổ sung lớp sửa đổi và phiên bản theo thời gian, sau đó nạp vào Neo4j.

// Đánh số riêng cho hình phụ lục, không tiếp tục số hình của chương cuối.
#counter(figure.where(kind: image)).update(0)
#set figure(numbering: (..n) => "PL." + str(n.pos().first()))

#figure(
  image("../images/diagrams/ai/knowledge-graph-pipeline.png", width: 100%),
  caption: [Quy trình chuẩn bị dữ liệu và xây dựng các lớp đồ thị tri thức pháp luật],
) <fig-appendix-kg-pipeline>


*Chuẩn hóa dữ liệu đầu vào*

Dữ liệu đầu vào là JSONL chứa thông tin văn bản, nội dung HTML và các liên kết thu thập từ VBPL. Hệ thống chuẩn hóa tiêu đề, số hiệu, đồng thời dựa trên tham chiếu và đối sánh tiêu đề để ánh xạ văn bản hợp nhất (VBHN) về văn bản gốc cùng mốc thời gian tương ứng. Trường hợp chưa xác định được văn bản gốc sẽ được đưa vào danh sách rà soát. Các bước trong @fig-appendix-kg-pipeline cùng đọc JSONL gốc, kết hợp với dữ liệu phụ trợ cần thiết.

*Xây dựng nút và quan hệ của đồ thị cơ sở*

Hệ thống tổ chức định danh theo mô hình FRBR: Work đại diện cho văn bản pháp luật ở mức trừu tượng; Expression biểu diễn phiên bản ngôn ngữ và hiệu lực; Document biểu diễn bản nội dung thu thập, đồng thời mang nhãn Manifestation. Các nút này liên kết theo chiều Document → Expression bằng quan hệ `EMBODIES` và Expression → Work bằng quan hệ `REALIZES`.

Nội dung HTML được phân tách thành phần, chương, mục, điều, khoản và điểm, liên kết bằng `CONTAINS` như @fig-appendix-kg-structure; cấp cấu trúc vắng mặt được bỏ qua để gắn vào cấp cha phù hợp. Điều luật là đơn vị nội dung chính phục vụ truy xuất; khoản và điểm cũng được lưu thành đoạn nội dung. Định danh được tạo nhất quán theo cấu trúc Akoma Ntoso để hạn chế trùng lặp khi xây dựng lại đồ thị.

#figure(
  image("../images/diagrams/ai/legal-graph-structure.png", width: 100%),
  caption: [Cấu trúc định danh và phân cấp văn bản pháp luật],
) <fig-appendix-kg-structure>


Hệ thống tạo quan hệ `CITES` từ viện dẫn đến đơn vị pháp luật hoặc văn bản tương ứng; đích ngoài chưa xác định được biểu diễn bằng ExternalReference. Các liên kết giữa văn bản gồm `AMENDS` (sửa đổi), `CONSOLIDATES` (hợp nhất) và `REFERENCES` (tham chiếu).

*Bổ sung thông tin sửa đổi và phiên bản theo thời gian*

Từ liên kết sửa đổi và nội dung HTML của văn bản sửa đổi, hệ thống trích xuất các thao tác thay thế, bổ sung, bãi bỏ thành nút Modification, kèm loại thao tác, ngày và thông tin đơn vị chịu tác động. Văn bản sửa đổi liên kết đến nút này qua `HAS_ACTIVE_MOD`; nút Modification liên kết đến điều luật đích qua `MODIFIES`. Khi chưa xác định được điều luật cụ thể, đích được gắn ở mức Document; thông tin khoản, điểm được giữ dưới dạng thuộc tính.

Lớp thời gian kết hợp văn bản gốc, ánh xạ VBHN và các nút Modification để xác định khoảng hiệu lực $["valid_from", "valid_to")$. Expression liên kết với điều luật qua `INCLUDES`; điều không thay đổi được tái sử dụng, còn điều thay đổi được biểu diễn bằng ArticleVersion và nối lịch sử bằng `SUCCEEDED_BY`. Khi thiếu nội dung hợp nhất chính thức, hệ thống đánh dấu `needs_consolidation`, không tự sinh nội dung thay thế. Cơ chế này xử lý từng Work, chưa thể hiện độ phủ toàn bộ tập dữ liệu.

*Nạp dữ liệu và kiểm tra tính nhất quán*

Kết quả được xuất thành ba cặp tệp nút–quan hệ: đồ thị cơ sở, lớp sửa đổi và lớp thời gian. Các cặp được nạp vào Neo4j theo thứ tự này; mỗi lần nạp tạo nút trước, tạo quan hệ sau và dùng `MERGE` theo định danh. Nút mang nhãn chung LegalNode cùng nhãn kiểu cụ thể; cơ sở dữ liệu thiết lập ràng buộc định danh duy nhất, chỉ mục toàn văn, định danh Akoma Ntoso và ngày của phiên bản. Quan hệ có đầu mút chưa tồn tại không được tạo.

Sau khi nạp, bước kiểm tra riêng bằng Cypher rà soát liên kết FRBR, khoảng hiệu lực, tính duy nhất của định danh Akoma Ntoso, đích sửa đổi và tính duy nhất của nguồn sửa đổi.

