#import "../template.typ": *
// @source ../main.typ
#pagebreak(weak: true)  

#show heading.where(level: 5): set heading(
  outlined: false,
  numbering: (..numbers) => numbering("1.", numbers.pos().last()),
)

// Tham chiếu lấy số tại tiêu đề đích, bỏ dấu chấm dùng để trình bày tiêu đề.
#show ref.where(supplement: [use case]): it => context {
  let target = query(it.target).first()
  link(it.target)[use case #counter(heading).at(target.location()).last()]
}


= PHÂN TÍCH VÀ THIẾT KẾ HỆ THỐNG

== Phân tích yêu cầu của hệ thống
// nptchiko - 16:30
Trên cơ sở các cơ sở lý thuyết và công nghệ đã trình bày ở Chương 2, chương này sẽ tập trung vào phân tích yêu cầu nghiệp vụ và thiết kế hệ thống cho đề tài này. Hệ thống được phân tích theo yêu cầu chức năng và yêu cầu phi chức năng, bao gồm quản lý tài khoản và phân quyền, quản lý hồ sơ, tin tuyển dụng, quy trình ứng tuyển, rà soát pháp lý bằng AI và tra cứu căn cứ pháp luật. Đồng thời, chương xác định các tác nhân gồm khách, ứng viên, trưởng ban tuyển dụng, nhân viên tuyển dụng và nhân viên pháp lý nền tảng; từ đó xây dựng biểu đồ use case, phân rã và đặc tả use case, cùng biểu đồ tuần tự để làm rõ luồng tương tác trong hệ thống. Mục tiêu của chương là chuyển các mục tiêu nghiệp vụ đã xác định ở Chương 1 thành tập hợp yêu cầu cụ thể, xác định phạm vi chức năng và làm rõ cách các nhóm người dùng tương tác với hệ thống.
=== Yêu cầu chức năng
Hệ thống hỗ trợ quy trình tìm việc và tuyển dụng trực tuyến phục vụ cho 2 nhóm người chính: nhóm người tìm việc, nhóm người tuyển dụng. Các chức năng bao gồm:

- Quản lý tài khoản và phân quyền: Cho phép người dùng đăng ký, đăng nhập, xác thực tài khoản và sử dụng các chức năng theo vai trò được cấp.
- Đối với nhóm người tìm việc: Cho phép quản lý hồ sơ cá nhân, tải lên và quản lý hồ sơ xin việc, tìm kiếm và xem tin tuyển dụng, nộp hồ sơ ứng tuyển và theo dõi quá trình ứng tuyển.
- Đối với nhóm người tuyển dụng: Cho phép quản lý thông tin doanh nghiệp, quản lý tin tuyển dụng, xem và xử lý hồ sơ ứng tuyển, theo dõi các số liệu tổng quan về hoạt động tuyển dụng.

Ngoài các nhóm chức năng chính, hệ thống còn hỗ trợ thêm các nhóm chức năng như sau:

- Kiểm duyệt thông tin: Cung cấp trang quản trị để quản lý, giám sát hoạt động hệ thống; hỗ trợ xác minh doanh nghiệp, kiểm soát tin tuyển dụng, xem báo cáo vi phạm và quản lý tài khoản theo phạm vi được phân quyền.
- Hỗ trợ rà soát pháp lý bằng AI: Phân tích nội dung tuyển dụng và ứng tuyển để nhận diện các dấu hiệu có nguy cơ ảnh hưởng đến quyền lợi người lao động; cung cấp nội dung giải thích và căn cứ pháp luật phục vụ tham khảo.
- Tra cứu căn cứ pháp luật: Cho phép phân hệ rà soát, truy xuất dữ liệu pháp luật có liên quan để hỗ trợ tạo kết quả đánh giá.
- Lưu trữ và truy xuất hồ sơ xin việc: Cho phép tải lên, lưu trữ và truy xuất hồ sơ xin việc thông qua dịch vụ lưu trữ, có kiểm soát quyền truy cập.
=== Yêu cầu phi chức năng
Các yêu cầu phi chức năng tập trung vào chất lượng vận hành, bảo vệ dữ liệu và khả năng phát triển của hệ thống:

- Bảo mật và quyền riêng tư: Bảo vệ thông tin tài khoản, hồ sơ xin việc; kiểm tra xác thực, phân quyền tại backend; giới hạn quyền truy cập dữ liệu theo vai trò và phạm vi được phép.
// - Hiệu năng: Các thao tác tìm kiếm, xem tin và quản lý hồ sơ cần có thời gian phản hồi phù hợp. Các tác vụ gọi AI hoặc tải tệp phải hiển thị trạng thái xử lý và có giới hạn thời gian chờ.
- Độ tin cậy và tính toàn vẹn dữ liệu: Bảo đảm dữ liệu tài khoản, tin tuyển dụng và hồ sơ ứng tuyển được lưu trữ nhất quán; xử lý lỗi rõ ràng, tránh mất dữ liệu hoặc ghi nhận trùng thao tác.
- Tính dễ sử dụng: Giao diện tiếng Việt rõ ràng, thống nhất, phù hợp với từng nhóm người dùng; thông báo lỗi và hướng dẫn thao tác dễ hiểu.
- Khả năng bảo trì và mở rộng: Tổ chức mã nguồn theo các phân hệ, tách biệt giao diện, backend, lưu trữ và tích hợp AI; có tài liệu API, cấu hình và hướng dẫn triển khai để hỗ trợ kiểm thử và phát triển tiếp.
// - Khả năng tích hợp: Bảo đảm giao tiếp ổn định giữa frontend, backend, cơ sở dữ liệu, dịch vụ lưu trữ và API AI; có cơ chế xử lý khi dịch vụ bên ngoài không khả dụng.
// - Chất lượng kết quả AI: Kết quả rà soát cần phân biệt nội dung được trích dẫn từ nguồn pháp luật với nhận định do mô hình tạo ra; thể hiện trường hợp thiếu căn cứ hoặc chưa đủ thông tin. Kết quả có tính chất hỗ trợ tham khảo, không được trình bày như kết luận pháp lý chắc chắn.
// - Khả năng kiểm thử và triển khai: Hệ thống cần hỗ trợ kiểm thử chức năng, luồng nghiệp vụ, tích hợp API và phân quyền; có thể triển khai môi trường demo theo tài liệu hướng dẫn
== Phân tích hệ thống 
=== Xác định các tác nhân
Từ những yêu cầu chức năng và phi chức năng, hệ thống phân biệt 5 vai trò cụ thể như sau: khách (Guest), ứng viên (Candidate), trưởng ban tuyển dụng (Owner), nhân viên tuyển dụng (Recruiter) và nhân viên pháp lý nền tảng (Platform Staff). Công ty là tổ chức mà trưởng ban tuyển dụng và nhân viên tuyển dụng đại diện khi thực hiện nghiệp vụ tuyển dụng.

Các tên gọi trưởng ban tuyển dụng và nhân viên tuyển dụng biểu thị vai trò trên nền tảng, không bắt buộc trùng với chức danh thực tế trong công ty.

#set par(first-line-indent: 0pt)
#{
  set par(justify: false)

  table(
    columns: (auto, auto),
    inset: (x: 8pt, y: 7pt),
    align: (x, y) => if y == 0 or x == 0 { center + horizon } else { left + horizon },
    
    table.header([*Tác nhân*], [*Mô tả*]),
    
    [Khách], [Vai trò người sử dụng hệ thống, chưa có tài khoản, có quyền tìm kiếm và xem chi tiết tin tuyển dụng hoặc công ty đang có nhu cầu tuyền dụng.],
    [Ứng viên], [Vai trò người dùng tương tác với hệ thống nhằm tìm kiếm cơ hội nghề nghiệp, đã có tài khoản. Quyền được quản lý hồ sơ cá nhân, hồ sơ xin việc; thực hiện ứng tuyển, theo dõi cập nhật mới về kết quả ứng tuyển và tương tác với tin tuyển dụng; đánh giá công ty tuyển dụng.],
    [Trưởng ban tuyển dụng], [Vai trò thành viên có quyền quản lý công ty, quản lý phân công nhân viên tuyển dụng và truy cập toàn bộ tin tuyển dụng, hồ sơ ứng tuyển thuộc công ty tuyển dụng.],
    [Nhân viên tuyển dụng], [Thành viên thực hiện nghiệp vụ tuyển dụng trên các tin được phân công; chỉ được truy cập tin tuyển dụng và hồ sơ ứng tuyển tương ứng trong thời gian phân công còn hiệu lực.],
    [Nhân viên pháp lý nền tảng], [Thực hiện xét duyệt hồ sơ xác minh công ty, kiểm duyệt tin, xem lịch sử đăng tin, nhận báo cáo vi phạm, thực hiện theo tác khóa, mở khóa tài khoản người dùng nếu cần thiết.]
  )
}

*Một số thuật ngữ trong hệ thống:*
- *Hồ sơ cá nhân:* lưu trữ thông tin cá nhân, thông tin liên lạc của ứng viên, bao gồm họ tên, email, số điện thoại, kỹ năng chuyên môn, kinh nghiệm làm việc và trình độ học vấn; đóng vai trò là danh tính số gắn liền với tài khoản. Mỗi ứng viên sở hữu duy nhất 01 Hồ sơ cá nhân.    
- *Hồ sơ xin việc (CV)* là tệp văn bản điện tử định dạng PDF hoặc Word, chứa tóm tắt về kinh nghiệm làm việc, kỹ năng chuyên môn, thành tựu/chứng chỉ khác do ứng viên tải lên hệ thống, có thể được chọn để đính kèm khi ứng tuyển, đóng vai trò là cơ sở đánh giá năng lực ứng viên. Mỗi ứng viên sở hữu tối đa 05 Hồ sơ xin việc.  
- *Hồ sơ ứng tuyển* là bản ghi của một lần ứng tuyển vào một tin tuyển dụng cụ thể, bao gồm bản chụp hồ sơ xin việc đã chọn, thư giới thiệu nếu có, thông tin và câu trả lời đã nộp, cùng phiên bản tin tuyển dụng tại thời điểm nộp.
- *Hồ sơ xác minh công ty* tập hợp thông tin và tài liệu do người đại diện doanh nghiệp gửi lên để nhân viên nền tảng xem xét trước khi doanh nghiệp được phép thực hiện các hoạt động tuyển dụng. Hồ sơ bao gồm tên công ty, địa chỉ làm việc, mã số thuế, giấy chứng nhận đăng ký doanh nghiệp hoặc giấy phép kinh doanh, chức danh của người nộp, thông tin xác nhận tư cách đại diện pháp luật hoặc được ủy quyền, cùng cam kết về tính chính xác của thông tin và quyền đại diện. Sau khi gửi, hồ sơ được chuyển sang trạng thái chờ duyệt; nhân viên pháp lý nền tảng kiểm tra và phê duyệt hoặc từ chối kèm lý do cụ thể. Nếu bị từ chối, người nộp có thể chỉnh sửa và gửi lại trên cùng hồ sơ; hệ thống lưu giữ lịch sử nộp và kết quả xét duyệt để hỗ trợ tra cứu, đối chiếu.
//===== Ứng viên
//  Là người dùng cá nhân tương tác trực tiếp với hệ thống nhằm mục đích tìm kiếm cơ hội nghề nghiệp.
//  Ứng viên được phân định thành hai trạng thái hoạt động chính, bao gồm Khách (Guest) khi chưa thực hiện đăng nhập, được phép tìm kiếm, và xem chi tiết tin tuyển dụng hoặc doanh nghiệp, và Ứng viên đã đăng nhập (Candidate), được truy cập đầy đủ các chức năng cá nhân hóa như quản lý hồ sơ cá nhân, hồ sơ xin việc; tìm kiếm, ứng tuyển, lưu lại tin tuyển dụng; viết nhận xét, chấm điểm định lượng (đánh sao) về công ty và theo dõi, nhận thông báo khi có cập nhật mới về kết quả ứng tuyển.


=== Biểu đồ use case tổng quan
#figure(
  image("../images/diagrams/usecase/tong-quat.png", width: 100%),

  caption: [
      Use case tổng quát
  ],
)
==== Phân rã use case
===== Quản lý hồ sơ xin việc

#figure(
  image("../images/diagrams/usecase/candidate-quan-ly-ho-so.png"),
  caption: [
      Phân rã use case Quản lý hồ sơ xin việc
  ],
)


===== Thao tác tin tuyển dụng

#figure(

 image("../images/diagrams/usecase/candidate-tuong-tac-tin-td.png"),
  caption: [
      Phân rã use case Thao tác tin tuyển dụng
  ],
)


===== Ứng tuyển

#figure(
 
  image("../images/diagrams/usecase/candidate-ung-tuyen.png"),
  caption: [
      Phân rã use case Ứng tuyển
  ],
)


===== Đánh giá công ty tuyển dụng

#figure(
 image("../images/diagrams/usecase/candidate-danh-gia.png"),
  caption: [
      Phân rã use case Đánh giá công ty tuyển dụng
  ],
)

===== Xét duyệt hồ sơ xác minh công ty
#figure(
image("../images/diagrams/usecase/admin-usecase-phe-duyet-cty.png"),
  caption: [
      Phân rã use case Xét duyệt hồ sơ xác minh công ty
  ],
)

===== Quản lý tài khoản
#figure(
image("../images/diagrams/usecase/admin-usecase-tai-khoan.png"),
  caption: [
      Phân rã use case Quản lý tài khoản
  ],
)

===== Quản lý tin tuyển dụng

#figure(
image("../images/diagrams/usecase/recruiter-quan-ly-tin-tuyen-dung.png"),
  caption: [
      Phân rã use case Quản lý tin tuyển dụng
  ],
)

===== Quản lý hồ sơ ứng tuyển
#figure(
image("../images/diagrams/usecase/recruiter-quan-ly-ho-so-ung-tuyen.png",),
  caption: [
      Phân rã use case Quản lý hồ sơ ứng tuyển
  ],
)

===== Quản lý công ty và đội ngũ tuyển dụng
#figure(
image("../images/diagrams/usecase/recruiter-moi-thanh-vien.png", width: 80%),
  caption: [
      Phân rã use case Quản lý công ty và đội ngũ tuyển dụng
  ],
)


==== Đặc tả use case

===== Tìm kiếm tin tuyển dụng

- *Tác nhân:* Khách hoặc Ứng viên

- *Mô tả:* Cho phép tác nhân tìm kiếm các tin tuyển dụng trên hệ thống theo từ khóa, ngành nghề, địa điểm, mức lương và các tiêu chí lọc khác.

- *Pre-condition:* Tác nhân truy cập vào hệ thống.

- *Post-condition:* Hệ thống hiển thị danh sách các tin tuyển dụng phù hợp với điều kiện tìm kiếm.

- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân nhập từ khóa tìm kiếm và/hoặc lựa chọn các bộ lọc (địa điểm, ngành nghề, mức lương, hình thức làm việc).
    2. Tác nhân nhấn nút "Tìm kiếm".
    3. Hệ thống tiếp nhận và kiểm tra tính hợp lệ của tiêu chí tìm kiếm.
    4. Hệ thống truy vấn cơ sở dữ liệu để lấy các tin tuyển dụng đang hoạt động thỏa mãn điều kiện.
    5. Hệ thống hiển thị danh sách kết quả phù hợp kèm theo thông tin tóm tắt và phân trang.
  - *Luồng thay thế:*
    - *3a.* Không tìm thấy kết quả phù hợp. Hệ thống hiển thị thông báo "Không tìm thấy tin tuyển dụng nào phù hợp với tìm kiếm của bạn" và đưa ra gợi ý điều chỉnh tiêu chí lọc.

===== Xem chi tiết tin tuyển dụng

- *Tác nhân:* Khách hoặc ứng viên

- *Mô tả:* Cho phép tác nhân xem đầy đủ nội dung chi tiết của một bài đăng tuyển dụng bao gồm mô tả công việc, yêu cầu, quyền lợi, mức lương, địa điểm và thông tin nhà tuyển dụng.

- *Pre-condition:* Tác nhân đang ở trang danh sách tin tuyển dụng hoặc truy cập qua đường dẫn trực tiếp.

- *Post-condition:* Thông tin chi tiết của tin tuyển dụng được hiển thị đầy đủ trên giao diện.

- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân nhấn chọn một tin tuyển dụng từ danh sách hiển thị.
    2. Hệ thống kiểm tra tính khả dụng và trạng thái của tin tuyển dụng.
    3. Hệ thống truy xuất dữ liệu và hiển thị toàn bộ nội dung bài tuyển dụng: Tiêu đề, Mức lương, Địa điểm, Mô tả công việc, Yêu cầu ứng viên, Quyền lợi, Hạn nộp hồ sơ và Thông tin công ty tuyển dụng.
    4. Hệ thống tự động ghi nhận và tăng số lượt xem của tin tuyển dụng.
  - *Luồng thay thế:*
    - *2a.* Tin tuyển dụng đã bị ẩn, xóa hoặc hết hạn. Hệ thống hiển thị thông báo "Tin tuyển dụng này không còn tồn tại hoặc đã hết hạn nộp hồ sơ" kèm gợi ý các công việc tương tự.

===== Tìm kiếm thông tin công ty tuyển dụng

- *Tác nhân:* Khách hoặc ứng viên

- *Mô tả:* Cho phép tác nhân tìm kiếm các công ty tuyển dụng trên hệ thống theo tên, ngành nghề hoạt động hoặc địa điểm.

- *Pre-condition:* Tác nhân truy cập vào trang Danh sách công ty  trên hệ thống.

- *Post-condition:* Hệ thống hiển thị danh sách các công ty phù hợp với từ khóa hoặc điều kiện lọc.

- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân nhập tên công ty vào ô tìm kiếm và/hoặc chọn các bộ lọc (lĩnh vực hoạt động, quy mô, địa điểm).
    2. Tác nhân nhấn nút "Tìm kiếm".
    3. Hệ thống kiểm tra điều kiện tìm kiếm và truy vấn danh sách doanh nghiệp từ cơ sở dữ liệu.
    4. Hệ thống hiển thị danh sách các công ty đáp ứng điều kiện, bao gồm: Logo, Tên công ty, Lĩnh vực, Địa điểm và số lượng tin tuyển dụng đang mở.
  - *Luồng thay thế:*
    - *3a.* Không có công ty nào khớp với điều kiện tìm kiếm. Hệ thống hiển thị thông báo "Không tìm thấy công ty phù hợp" và gợi ý thử lại với từ khóa khác.

===== Xem chi tiết thông tin công ty tuyển dụng

- *Tác nhân:* Khách hoặc ứng viên

- *Mô tả:* Cho phép tác nhân xem trang thông tin chi tiết của doanh nghiệp bao gồm giới thiệu, quy mô, địa điểm, văn hóa doanh nghiệp, các tin tuyển dụng đang mở và đánh giá từ cộng đồng.

- *Pre-condition:* Tác nhân chọn một công ty từ danh sách tìm kiếm hoặc nhấp vào tên công ty từ bài đăng tuyển dụng.

- *Post-condition:* Màn hình chi tiết thông tin công ty được hiển thị đầy đủ.

- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân nhấn vào tên hoặc logo của công ty muốn xem.
    2. Hệ thống kiểm tra sự tồn tại của hồ sơ doanh nghiệp.
    3. Hệ thống truy xuất dữ liệu và hiển thị đầy đủ trang cá nhân của công ty, bao gồm:
      - Thông tin chung: Tên, Logo, Ảnh bìa, Lĩnh vực, Quy mô, Địa chỉ, Website.
      - Mô tả chi tiết giới thiệu doanh nghiệp và môi trường làm việc.
      - Danh sách các tin tuyển dụng đang hoạt động của công ty.
      - Danh sách bài nhận xét/đánh giá từ người dùng.
  - *Luồng thay thế:*
    - 2a. Thông tin công ty không tồn tại hoặc đã bị khóa. Hệ thống hiển thị thông báo "Thông tin công ty hiện không khả dụng".

===== *Cập nhật hồ sơ cá nhân*

- *Tác nhân:* Ứng viên
- *Mô tả:* Cho phép ứng viên cập nhật thông tin trong hồ sơ cá nhân bao gồm họ tên, số điện thoại, kỹ năng chuyên môn, kinh nghiệm làm việc và trình độ học vấn.
- *Pre-condition:* Ứng viên đã đăng nhập và đang ở trang Hồ sơ cá nhân.
- *Post-condition:* Thông tin hồ sơ cá nhân được cập nhật và lưu vào hệ thống.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Ứng viên chọn "Chỉnh sửa hồ sơ".
    2. Hệ thống hiển thị form với thông tin hiện tại.
    3. Ứng viên chỉnh sửa các trường thông tin cần thiết.
    4. Ứng viên nhấn "Lưu".
    5. Hệ thống kiểm tra tính hợp lệ của dữ liệu mới:
      - *Họ tên*: kiểu chuỗi, không được để trống, tối đa 150 ký tự (cho phép khoảng trắng giữa các từ).
      - *Số điện thoại*: kiểu chuỗi, tùy chọn; phải là số di động Việt Nam hợp lệ (0xxxxxxxxx hoặc +84xxxxxxxxx).
      - *Ảnh đại diện*: đường dẫn HTTPS hợp lệ, tối đa 512 ký tự.
      - *Kỹ năng chuyên môn*: kiểu danh sách ký tự, tối đa 20 mục, mỗi mục dài 1-30 ký tự.
      - *Kinh nghiệm làm việc*: kiểu đối tượng, bắt buộc có tên công ty, vị trí và ngày bắt đầu; ngày kết thúc và mô tả có thể để trống.
      - *Trình độ học vấn*: kiểu đối tượng, bắt buộc có tên trường, bằng cấp và năm bắt đầu; năm kết thúc và mô tả có thể để trống.
      - *Trạng thái công khai*: cho phép nhà tuyển dụng xem hồ sơ (bật/tắt).

    6. Hệ thống cập nhật dữ liệu được yêu cầu vào hồ sơ.
    7. Hệ thống thông báo cập nhật thành công.
  - *Luồng thay thế:*
     - 5a. Dữ liệu nhập không hợp lệ  -> hệ thống báo lỗi, yêu cầu sửa lại.

===== Tải lên hồ sơ xin việc mới
- *Tác nhân:* Ứng viên
- *Mô tả:* Cho phép ứng viên tải lên một tệp hồ sơ xin việc mới, được hệ thống lưu trên dịch vụ lưu trữ đám mây (Cloudinary) và dùng để ứng tuyển khi tìm việc.
- *Pre-condition:* Ứng viên đã đăng nhập và đang ở trang Quản lý hồ sơ xin việc.
- *Post-condition:* Tệp hồ sơ xin việc hợp lệ được lưu trữ trên Cloudinary trong phạm vi truy cập của ứng viên; thông tin của tệp được ghi nhận vào hồ sơ tương ứng và hiển thị trong danh sách hồ sơ.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Ứng viên chọn "Tải lên hồ sơ mới".
    2. Hệ thống hiển thị cảnh báo yêu cầu ứng viên không đưa các thông tin nhạy cảm, bao gồm: số căn cước công dân, thông tin tài khoản ngân hàng hoặc mật khẩu vào tệp hồ sơ; đồng thời hiển thị ô xác nhận bắt buộc.
    3. Ứng viên xác nhận, chọn tệp từ thiết bị và chọn "Tải lên".
    4. Hệ thống kiểm tra tệp về phần mở rộng, kiểu MIME tương ứng với định dạng PDF, DOC hoặc DOCX. Dung lượng tệp không vượt quá 10 MB.
    5. Hệ thống yêu cầu máy chủ ứng dụng cung cấp đường dẫn có chữ ký xác thực và tiến hành tải tệp lên Cloudinary.
    6. Hệ thống xác nhận thành công từ Cloudinary và lưu thông tin của tệp như tên, kích thước, kiểu tệp, ngày đăng, id độc nhất (publicId) vào cơ sở dữ liệu.
    7. Hệ thống thông báo quá trình đã thành công và cập nhật danh sách hồ sơ của ứng viên.
  - *Luồng thay thế:*
    - *2a.* Ứng viên chưa xác nhận nội dung cảnh báo. Hệ thống không khởi tạo quá trình tải lên và yêu cầu ứng viên thực hiện xác nhận.
    - *4a.* Tệp sai định dạng hoặc vượt dung lượng cho phép. Hệ thống báo lỗi, yêu cầu chọn tệp khác.
    - *6a.* Quá trình tải lên thất bại. Hệ thống không ghi nhận thông tin tệp và thông báo nguyên nhân lỗi.

===== Xóa hồ sơ xin việc

- *Tác nhân:* Ứng viên

- *Mô tả:* Cho phép ứng viên xóa một tệp hồ sơ xin việc đã tải lên khỏi danh sách hồ sơ xin việc và hệ thống lưu trữ Cloudinary.

- *Pre-condition:* Ứng viên đã đăng nhập và đang ở trang Quản lý hồ sơ xin việc, danh sách hồ sơ có ít nhất một tệp.

- *Post-condition:* Tệp hồ sơ được xóa khỏi cơ sở dữ liệu và hệ thống lưu trữ Cloudinary, không còn hiển thị trong danh sách hồ sơ của ứng viên.

- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Ứng viên chọn "Xóa" tại tệp hồ sơ xin việc muốn xóa trong danh sách.
    2. Hệ thống hiển thị hộp thoại xác nhận việc xóa hồ sơ kèm cảnh báo hành động này không thể hoàn tác.
    3. Ứng viên chọn "Xác nhận xóa".
    4. Hệ thống gửi yêu cầu xóa tệp tương ứng với publicId trên Cloudinary.
    5. Hệ thống nhận phản hồi thành công từ Cloudinary và cập nhật cơ sở dữ liệu để xóa bản ghi thông tin hồ sơ.
    6. Hệ thống thông báo xóa hồ sơ thành công và cập nhật lại danh sách hồ sơ hiển thị.
  - *Luồng thay thế:*
    - 3a. Ứng viên chọn "Hủy bỏ". Hệ thống đóng hộp thoại xác nhận và giữ nguyên trạng thái danh sách hồ sơ.
    - 4a. Lỗi kết nối hoặc xóa tệp trên Cloudinary thất bại. Hệ thống báo lỗi "Không thể xóa tệp, vui lòng thử lại sau" và giữ nguyên bản ghi trong cơ sở dữ liệu.
===== Đặt hồ sơ xin việc làm mặc định

- *Tác nhân:* Ứng viên

- *Mô tả:* Cho phép ứng viên thiết lập một tệp hồ sơ xin việc làm hồ sơ mặc định để tự động đính kèm khi thực hiện ứng tuyển công việc.

- *Pre-condition:* Ứng viên đã đăng nhập và đang ở trang Quản lý hồ sơ xin việc, danh sách hồ sơ có ít nhất một tệp hồ sơ xin việc.

- *Post-condition:* Hồ sơ được chọn được đánh dấu là hồ sơ mặc định trong cơ sở dữ liệu, trạng thái mặc định của hồ sơ cũ (nếu có) bị xóa bỏ.

- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Ứng viên chọn "Đặt làm hồ sơ mặc định" tại một tệp hồ sơ xin việc trong danh sách.
    2. Hệ thống kiểm tra xem hồ sơ này đã ở trạng thái mặc định hay chưa.
    3. Hệ thống cập nhật trạng thái hồ sơ được chọn thành mặc định (`isDefault = true`) và đặt lại trạng thái mặc định của các hồ sơ khác thành `false`.
    4. Hệ thống cập nhật giao diện, hiển thị nhãn "Mặc định" bên cạnh tệp hồ sơ vừa chọn.
    5. Hệ thống thông báo "Đã thiết lập hồ sơ mặc định thành công".
  - *Luồng thay thế:*
    - 2a. Hồ sơ được chọn vốn đã là hồ sơ mặc định. Hệ thống hiển thị thông báo hồ sơ này hiện tại đã là mặc định và dừng quá trình. 
===== Điền thông tin ứng tuyển

- *Tác nhân:* Ứng viên
- *Mô tả:* Cho phép ứng viên điền các thông tin cần thiết, tự động trích xuất thông tin từ hồ sơ cá nhân và đính kèm hồ sơ xin việc để nộp đơn ứng tuyển cho một tin tuyển dụng cụ thể.
- *Pre-condition:* Ứng viên đã đăng nhập, đang xem thông tin chi tiết của tin tuyển dụng và tin tuyển dụng đang còn hạn nộp.
- *Post-condition:* Đơn ứng tuyển kèm bản sao tệp hồ sơ đã nộp được ghi nhận vào cơ sở dữ liệu với trạng thái "Đã ứng tuyển", thông tin hiển thị danh sách đã ứng tuyển được cập nhật.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Ứng viên nhấn nút "Ứng tuyển" tại tin tuyển dụng.
    2. Hệ thống hiển thị mẫu form ứng tuyển bao gồm các trường: Họ tên, Email, Số điện thoại, Thư giới thiệu và khu vực đính kèm hồ sơ.
    3. Ứng viên chọn "Tự động điền từ Hồ sơ cá nhân" (hoặc hệ thống tự động kích hoạt tính năng này theo mặc định).
    4. Hệ thống truy vấn thông tin trong Hồ sơ cá nhân của ứng viên để điền tự động vào các trường tương ứng trên form, đồng thời tự động đính kèm tệp hồ sơ mặc định (nếu có).
    5. Ứng viên kiểm tra, điều chỉnh thông tin nếu cần thiết, viết thư giới thiệu và lựa chọn tệp hồ sơ xin việc mong muốn.
    6. Ứng viên nhấn "Gửi đơn ứng tuyển".
    7. Hệ thống kiểm tra tính hợp lệ của dữ liệu nhập:
      - *Họ tên*: kiểu chuỗi, bắt buộc, tối đa 150 ký tự.
      - *Email*: kiểu chuỗi, định dạng email chuẩn.
      - *Số điện thoại*: kiểu chuỗi, chấp nhận 0xxxxxxxxx hoặc +84xxxxxxxxx, tối đa 10 ký tự.
      - *Thư giới thiệu*: kiểu chuỗi, tùy chọn, tối đa 1000 ký tự.
      - *Hồ sơ đính kèm*: phải có ít nhất 1 tệp hồ sơ xin việc hợp lệ được chọn.
    8. Hệ thống tạo bản ghi đơn ứng tuyển mới với trạng thái "Đã ứng tuyển", sao chép tệp hồ sơ đính kèm thành bản lưu riêng gắn với đơn ứng tuyển (không phụ thuộc vào tệp trong danh sách hồ sơ của ứng viên) và thông báo ứng tuyển thành công.
  - *Luồng thay thế:*
    - *3a.* Ứng viên muốn nhập mới hoàn toàn. Ứng viên chọn "Nhập thủ công", hệ thống xóa thông tin đã điền sẵn để ứng viên tự điền lại từ đầu.
    - *4a.* Hồ sơ cá nhân chưa có thông tin hoặc thông tin chưa đầy đủ. Hệ thống chỉ điền các trường hiện có, đưa ra gợi ý "Cập nhật hồ sơ cá nhân" hoặc yêu cầu ứng viên nhập bổ sung trực tiếp các trường còn thiếu.
    - *7a.* Thông tin điền chưa hợp lệ hoặc thiếu hồ sơ đính kèm. Hệ thống báo lỗi chi tiết tại các trường vi phạm và yêu cầu ứng viên hoàn thiện.
    - *8a.* Ứng viên đã ứng tuyển vào tin tuyển dụng này trước đó. Hệ thống đưa ra thông báo "Bạn đã nộp hồ sơ cho vị trí này" và ngăn việc gửi lại đơn.
    - *8b.* Sao chép tệp hồ sơ đính kèm thất bại. Hệ thống không tạo đơn ứng tuyển, thông báo lỗi và yêu cầu ứng viên gửi lại.

===== Xem danh sách tin tuyển dụng đã ứng tuyển

- *Tác nhân:* Ứng viên

- *Mô tả:* Cho phép ứng viên theo dõi và kiểm tra danh sách toàn bộ các tin tuyển dụng mà họ đã nộp hồ sơ ứng tuyển kèm trạng thái xử lý hiện tại.

- *Pre-condition:* Ứng viên đã đăng nhập vào hệ thống.

- *Post-condition:* Danh sách các tin tuyển dụng đã nộp hồ sơ được truy xuất và hiển thị trực quan cho ứng viên.

- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Ứng viên chọn mục "Công việc đã ứng tuyển" từ menu điều hướng cá nhân.
    2. Hệ thống lấy danh sách đơn ứng tuyển của ứng viên từ cơ sở dữ liệu.
    3. Hệ thống hiển thị danh sách gồm: Tên vị trí tuyển dụng, Tên công ty, Ngày ứng tuyển, Hồ sơ đã đính kèm và Trạng thái ứng tuyển (Đã ứng tuyển, Đang xem xét, Tiềm năng, Đã tuyển, Đã từ chối, Đã rút). 
    4. Ứng viên có thể chọn lọc đơn ứng tuyển theo trạng thái hoặc tìm kiếm theo tên công việc/công ty.
    5. Hệ thống hiển thị kết quả lọc/tìm kiếm tương ứng.
    6. Ứng viên chọn một hồ sơ để xem trạng thái hiện tại và lịch sử thay đổi; việc xem hồ sơ không tự động chuyển sang trạng thái đang xem xét. 
  - *Luồng thay thế:* 
    - 2a. Ứng viên chưa từng nộp đơn ứng tuyển nào. Hệ thống hiển thị thông điệp "Bạn chưa ứng tuyển công việc nào" kèm gợi ý tìm việc làm.     
===== Nhận thông báo về trạng thái ứng tuyển 
- *Tác nhân:* Ứng viên 
- *Mô tả:* Cho phép ứng viên nhận các thông báo cập nhật tự động khi nhân viên tuyển dụng thay đổi trạng thái hồ sơ ứng tuyển của họ. 
- *Pre-condition:* Ứng viên đã nộp hồ sơ ứng tuyển và nhân viên tuyển dụng đã cập nhật trạng thái của hồ sơ ứng tuyển đó. 
- *Post-condition:* Thông báo mới được lưu vào hệ thống và hiển thị trong danh sách thông báo của ứng viên. 
- *Luồng sự kiện:* 
  - *Luồng chính:* 
    1. Nhân viên tuyển dụng thực hiện cập nhật trạng thái đơn ứng tuyển của ứng viên. 
    2. Hệ thống tự động tạo bản ghi thông báo mới cho tài khoản ứng viên kèm nội dung chi tiết về thay đổi trạng thái.
    3. Hệ thống cập nhật biểu tượng thông báo (tăng số lượng thông báo chưa đọc) trên giao diện của ứng viên. 
    4. Ứng viên chọn xem danh sách thông báo và nhấn vào thông báo cập nhật trạng thái. 
    5. Hệ thống chuyển hướng ứng viên đến trang chi tiết đơn ứng tuyển tương ứng và đánh dấu thông báo là "Đã đọc". 
  *Luồng thay thế:* 
    - 4a. Ứng viên đang ngoại tuyến. Hệ thống ghi nhận thông báo vào cơ sở dữ liệu và gửi thông báo qua email đăng ký của ứng viên. 
===== Lưu lại tin tuyển dụng 
  - *Tác nhân:* Ứng viên 
    - *Mô tả:* Cho phép ứng viên lưu các tin tuyển dụng quan tâm vào danh sách lưu trữ cá nhân để xem lại hoặc ứng tuyển sau.
    - *Pre-condition:* Ứng viên đã đăng nhập và đang xem danh sách hoặc chi tiết tin tuyển dụng. 
    - *Post-condition:* Tin tuyển dụng được ghi nhận vào danh sách công việc đã lưu của ứng viên. 
    - *Luồng sự kiện:* 
      - *Luồng chính:* 
        1. Ứng viên chọn biểu tượng "Lưu tin" tại tin tuyển dụng tương ứng. 
        2. Hệ thống kiểm tra xem tin tuyển dụng này đã nằm trong danh sách lưu trữ của ứng viên chưa. 
        3. Hệ thống thêm bản ghi lưu tin tuyển dụng vào cơ sở dữ liệu cho ứng viên. 
        4. Hệ thống thay đổi trạng thái biểu tượng "Lưu tin" thành đã lưu và thông báo "Đã lưu tin tuyển dụng thành công". 
    - *Luồng thay thế:* 
      - *2a.* Tin tuyển dụng đã được lưu từ trước. Hệ thống giữ nguyên trạng thái hoặc kích hoạt use case *Bỏ lưu tin tuyển dụng* nếu ứng viên nhấp lại vào biểu tượng.

===== Xem danh sách tin tuyển dụng đã lưu

- *Tác nhân:* Ứng viên

- *Mô tả:* Cho phép ứng viên xem toàn bộ danh sách các tin tuyển dụng mà họ đã lưu trước đó.

- *Pre-condition:* Ứng viên đã đăng nhập hệ thống.

- *Post-condition:* Danh sách tin tuyển dụng đã lưu hiển thị đầy đủ trên màn hình quản lý.

- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Ứng viên chọn mục "Tin tuyển dụng đã lưu" trên hệ thống.
    2. Hệ thống truy vấn danh sách các tin tuyển dụng đã được ứng viên đánh dấu lưu từ cơ sở dữ liệu.
    3. Hệ thống hiển thị danh sách các tin tuyển dụng bao gồm: Tên công việc, Công ty, Mức lương, Địa điểm làm việc và Hạn nộp.
    4. Ứng viên có thể nhấn vào từng tin tuyển dụng để xem chi tiết hoặc nộp đơn ứng tuyển.
  - *Luồng thay thế:*
    - 2a. Danh sách lưu trống. Hệ thống hiển thị thông báo "Bạn chưa lưu tin tuyển dụng nào".

===== Bỏ lưu tin tuyển dụng

- *Tác nhân:* Ứng viên

- *Mô tả:* Cho phép ứng viên loại bỏ một tin tuyển dụng ra khỏi danh sách đã lưu khi không còn quan tâm.

- *Pre-condition:* Ứng viên đã đăng nhập, tin tuyển dụng đang nằm trong danh sách tin đã lưu.

- *Post-condition:* Tin tuyển dụng bị xóa khỏi danh sách tin tuyển dụng đã lưu của ứng viên.

- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tại màn hình chi tiết hoặc danh sách tin tuyển dụng đã lưu, ứng viên chọn "Bỏ lưu".
    2. Hệ thống xóa bản ghi lưu tin tuyển dụng tương ứng khỏi cơ sở dữ liệu.
    3. Hệ thống cập nhật lại giao diện và thông báo "Đã gỡ tin tuyển dụng khỏi danh sách đã lưu".
  - *Luồng thay thế:*
    - *2a.* Lỗi kết nối máy chủ. Hệ thống thông báo "Không thể gỡ lưu tin tuyển dụng, vui lòng thử lại sau".

===== Báo cáo tin tuyển dụng

- *Tác nhân:* Ứng viên

- *Mô tả:* Cho phép ứng viên gửi báo cáo vi phạm nếu phát hiện tin tuyển dụng có nội dung lừa đảo, giả mạo hoặc vi phạm chính sách hệ thống.

- *Pre-condition:* Ứng viên đã đăng nhập và đang ở trang chi tiết tin tuyển dụng.

- *Post-condition:* Báo cáo vi phạm được lưu trữ trong hệ thống để quản trị viên tiến hành kiểm tra và xử lý.

- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Ứng viên chọn "Báo cáo tin tuyển dụng".
    2. Hệ thống hiển thị form báo cáo vi phạm gồm danh sách các lý do (như: Lừa đảo/Thu phí, Thông tin sai sự thật, Ngôn ngữ không phù hợp, Khác) và ô mô tả chi tiết.
    3. Ứng viên chọn lý do vi phạm và điền thêm thông tin mô tả cụ thể.
    4. Ứng viên chọn "Gửi báo cáo".
    5. Hệ thống kiểm tra tính hợp lệ của dữ liệu báo cáo:
      - *Lý do báo cáo*: bắt buộc chọn ít nhất 1 mục.
      - *Chi tiết báo cáo*: kiểu chuỗi, không vượt quá 500 ký tự.
    6. Hệ thống lưu báo cáo vào cơ sở dữ liệu và gửi thông báo tiếp nhận tới ứng viên.
  - *Luồng thay thế:*
    - 5a. Ứng viên chưa chọn lý do vi phạm. Hệ thống yêu cầu ứng viên chọn lý do trước khi gửi.

===== Viết nhận xét cá nhân

- *Tác nhân:* Ứng viên

- *Mô tả:* Cho phép ứng viên viết các đánh giá, nhận xét trải nghiệm chi tiết về môi trường làm việc, văn hóa, chế độ đãi ngộ của công ty.

- *Pre-condition:* Ứng viên đã đăng nhập và đang ở trang Đánh giá công ty.

- *Post-condition:* Bài nhận xét được lưu trữ và hiển thị trên trang thông tin đánh giá công ty.

- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Ứng viên chọn "Viết nhận xét" trên trang Đánh giá công ty.
    2. Hệ thống hiển thị form nhập thông tin gồm: Tiêu đề nhận xét, Nội dung chia sẻ trải nghiệm, Ưu điểm và Nhược điểm.
    3. Ứng viên hoàn thành các trường nội dung nhận xét.
    4. Ứng viên chọn "Gửi nhận xét".
    5. Hệ thống kiểm tra tính hợp lệ của dữ liệu nhập:
      - *Tiêu đề nhận xét*: kiểu chuỗi, bắt buộc, tối đa 100 ký tự.
      - *Nội dung chi tiết*: kiểu chuỗi, từ 50 đến 2000 ký tự.
      - *Ưu điểm / Nhược điểm*: kiểu chuỗi, tối đa 500 ký tự.
    6. Hệ thống lưu bài nhận xét vào cơ sở dữ liệu và hiển thị thông báo "Gửi nhận xét đánh giá công ty thành công".
  - *Luồng thay thế:*
    - 5a. Nội dung nhận xét quá ngắn (dưới 50 ký tự) hoặc thiếu tiêu đề. Hệ thống hiển thị cảnh báo yêu cầu chỉnh sửa lại.

===== Đánh giá bằng sao

- *Tác nhân:* Ứng viên

- *Mô tả:* Cho phép ứng viên chấm điểm xếp hạng công ty theo số lượng sao (thang điểm 1-5 sao) cho từng tiêu chí cụ thể.

- *Pre-condition:* Ứng viên đã đăng nhập và đang ở trang Đánh giá công ty.

- *Post-condition:* Điểm đánh giá bằng sao được lưu lại và tính hợp nhất vào điểm trung bình tổng thể của công ty.

- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tại trang Đánh giá công ty, ứng viên lựa chọn số sao (từ 1 đến 5 sao) cho từng tiêu chí (ví dụ: Môi trường, Lương thưởng, Cơ hội thăng tiến, Ban quản lý).
    2. Hệ thống ghi nhận số sao được chọn và cập nhật hiển thị trực quan.
    3. Ứng viên chọn "Lưu đánh giá".
    4. Hệ thống kiểm tra đảm bảo ứng viên đã chấm điểm cho các tiêu chí bắt buộc.
    5. Hệ thống lưu kết quả chấm điểm vào cơ sở dữ liệu và tính toán lại điểm rating tổng thể của công ty.
    6. Hệ thống hiển thị thông báo "Cảm ơn bạn đã chấm điểm đánh giá công ty".
  - *Luồng thay thế:*
    - 4a. Ứng viên chưa chọn số sao cho tiêu chí bắt buộc. Hệ thống thông báo yêu cầu ứng viên hoàn tất đánh giá bằng sao.    

===== Xem nguồn tin luật lao động

- *Tác nhân:* Ứng viên

- *Mô tả:* Cho phép ứng viên mở xem chi tiết nguồn trích dẫn văn bản pháp luật được tích hợp kèm theo câu trả lời của AI trong trò chuyện.

- *Pre-condition:* Ứng viên đang ở giao diện Hỏi đáp luật Lao Động với AI và câu phản hồi của AI có kèm đường dẫn trích dẫn luật.

- *Post-condition:* Thông tin trích dẫn chi tiết về điều luật/văn bản pháp luật tương ứng được hiển thị cho ứng viên.

- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Trong đoạn phản hồi từ AI tại use case *Hỏi đáp luật Lao Động với AI*, ứng viên chọn vào đường dẫn trích dẫn nguồn luật (ví dụ: "Điều 21 - Báo trước khi đơn phương chấm dứt HĐLĐ").
    2. Hệ thống hiển thị khung/modal chứa nội dung chi tiết điều luật trích dẫn từ cơ sở dữ liệu văn bản pháp luật.
    3. Ứng viên đọc nội dung tham chiếu và nhấn "Đóng" khi hoàn thành.
  - *Luồng thay thế:*
    - 2a. Liên kết nguồn luật bị lỗi hoặc nội dung không tồn tại. Hệ thống thông báo "Không thể tải nội dung trích dẫn nguồn luật vào lúc này".
    
//===== Tìm kiếm tin tuyển dụng
//- *Tác nhân:* Ứng viên hoặc khách
//- *Mô tả:* Cho phép người dùng tìm kiếm các tin tuyển dụng theo từ khóa, vị trí, ngành nghề.
//- *Pre-condition:* Người dùng đang ở trang tìm kiếm việc làm.
//- *Post-condition:* Hệ thống hiển thị danh sách việc làm phù hợp với từ khóa tìm kiếm.
//- *Luồng sự kiện:*
//  - *Luồng chính:*
//    1. Người dùng nhập từ khóa (vị trí, ngành nghề, tên công việc) vào ô tìm kiếm.
//    2. Người dùng nhấn "Tìm kiếm".
//    3. Hệ thống truy vấn và trả về danh sách việc làm phù hợp.
//    4. Hệ thống hiển thị kết quả dạng danh sách.
//
//  - *Luồng thay thế:*
//    - *3a.* Không có kết quả phù hợp -> hệ thống hiển thị thông báo "Không tìm thấy việc làm" kèm gợi ý liên quan.
//
//===== UC-04: Xem chi tiết công việc
//- *Tác nhân:* Ứng viên (đã đăng nhập hoặc khách)
//- *Mô tả:* Cho phép người dùng xem đầy đủ thông tin của một tin tuyển dụng: mô tả công việc, yêu cầu, quyền lợi, mức lương.
//- *Pre-condition:* Người dùng đang xem danh sách việc làm hoặc có liên kết trực tiếp đến tin tuyển dụng.
//- *Post-condition:* Thông tin chi tiết công việc được hiển thị đầy đủ cho người dùng.
//- *Luồng sự kiện:*
//  - *Luồng chính:*
//    1. Người dùng chọn một tin tuyển dụng từ danh sách.
//    2. Hệ thống truy vấn thông tin chi tiết công việc.
//    3. Hệ thống hiển thị mô tả công việc, yêu cầu, quyền lợi, mức lương, và các nút hành động (Ứng tuyển, Lưu).
//  - *Luồng thay thế:*
//    - *2a.* Tin tuyển dụng đã hết hạn/bị gỡ -> hệ thống thông báo tin không còn hiệu lực.
//
//===== UC-05: Ứng tuyển công việc
//- *Tác nhân:* Ứng viên (đã đăng nhập)
//- *Mô tả:* Cho phép ứng viên gửi hồ sơ ứng tuyển cho một công việc, bằng cách ứng tuyển nhanh hoặc chọn CV cụ thể để đính kèm.
//- *Pre-condition:* Ứng viên đã đăng nhập, đang xem chi tiết một công việc còn hiệu lực.
//- *Post-condition:* Hồ sơ ứng tuyển được ghi nhận trong hệ thống với trạng thái "Đã ứng tuyển"; nhà tuyển dụng nhận được hồ sơ.
//- *Luồng sự kiện:*
//  - *Luồng chính:*
//    1. Ứng viên nhấn "Ứng tuyển ngay" tại trang chi tiết công việc.
//    2. Hệ thống bắt buộc thực hiện `<<include>>` *UC-06: Chọn / Đính kèm CV* để xác định CV sử dụng.
//    3. Ứng viên xác nhận thông tin ứng tuyển (thư giới thiệu — tùy chọn).
//    4. Ứng viên nhấn "Gửi hồ sơ".
//    5. Hệ thống ghi nhận hồ sơ ứng tuyển với trạng thái "Đã ứng tuyển".
//    6. Hệ thống gửi thông báo xác nhận cho ứng viên và thông báo cho nhà tuyển dụng.
//  - *Luồng thay thế:*
//    - *2a.* Ứng viên chưa có CV nào -> hệ thống chuyển hướng đến *UC-02: Tải lên CV mới* trước khi tiếp tục.
//    - *5a.* Ứng viên đã ứng tuyển công việc này trước đó -> hệ thống thông báo trùng lặp và ngăn gửi lại.
//
//===== UC-06: Chọn / Đính kèm CV
//- *Tác nhân:* Ứng viên
//- *Mô tả:* Cho phép ứng viên chọn một CV có sẵn (mặc định hoặc CV khác) trong danh sách để đính kèm vào hồ sơ ứng tuyển.
//- *Pre-condition:* Ứng viên đang trong quy trình ứng tuyển và có ít nhất một CV.
//- *Post-condition:* Một CV cụ thể được xác định để đính kèm cho hồ sơ ứng tuyển.
//- *Luồng sự kiện:*
//  - *Luồng chính:*approved the product journey, separate pending registration and derived CHECKED direction, then confirmed the concrete implementation contract with “chốt”. This recor
//    1. Hệ thống hiển thị danh sách CV của ứng viên, mặc định chọn sẵn CV mặc định (nếu có).
//    2. Ứng viên xác nhận CV mặc định hoặc chọn một CV khác trong danh sách.
//    3. Hệ thống ghi nhận CV được chọn cho hồ sơ ứng tuyển hiện tại.
//  - *Luồng thay thế:*
//    - *1a.* Ứng viên chưa có CV nào -> hệ thống yêu cầu tải CV mới lên (chuyển sang *UC-03*) trước khi tiếp tục.
//
//===== UC-07: Xem danh sách việc đã ứng tuyển
//- *Tác nhân:* Ứng viên (đã đăng nhập)
//- *Mô tả:* Cho phép ứng viên xem toàn bộ danh sách các công việc đã ứng tuyển, kèm theo dõi trạng thái xử lý hồ sơ.
//- *Pre-condition:* Ứng viên đã đăng nhập và đã ứng tuyển ít nhất một công việc.
//- *Post-condition:* Danh sách việc làm đã ứng tuyển cùng trạng thái hồ sơ được hiển thị.
//- *Luồng sự kiện:*
//  - *Luồng chính:*
//    1. Ứng viên truy cập mục "Việc làm đã ứng tuyển".
//    2. Hệ thống truy vấn danh sách hồ sơ ứng tuyển của ứng viên.
//    3. Hệ thống bắt buộc thực hiện `<<include>>` *UC-08: Theo dõi trạng thái hồ sơ* để hiển thị trạng thái cho từng hồ sơ.
//    4. Hệ thống hiển thị danh sách kèm trạng thái tương ứng.
//  - *Luồng thay thế:*
//    - *2a.* Ứng viên chưa ứng tuyển công việc nào -> hệ thống hiển thị danh sách trống kèm gợi ý tìm việc.
//
//===== UC-08: Theo dõi trạng thái hồ sơ
//- *Tác nhân:* Ứng viên
//- *Mô tả:* Cho phép ứng viên xem trạng thái xử lý hiện tại của từng hồ sơ ứng tuyển: Đã ứng tuyển, Đang xem xét, Phỏng vấn, Đã tuyển, Từ chối.
//- *Pre-condition:* Ứng viên đang xem danh sách việc làm đã ứng tuyển.
//- *Post-condition:* Trạng thái hồ sơ hiện tại của từng công việc được hiển thị chính xác.
//- *Luồng sự kiện:*
//  - *Luồng chính:*
//    1. Hệ thống truy vấn trạng thái mới nhất của từng hồ sơ ứng tuyển từ cơ sở dữ liệu.
//    2. Hệ thống hiển thị nhãn trạng thái tương ứng (Đã ứng tuyển / Đang xem xét / Phỏng vấn / Đã tuyển / Từ chối) bên cạnh mỗi công việc.
//    3. Ứng viên có thể chọn một hồ sơ để xem chi tiết lịch sử thay đổi trạng thái.
//  - *Luồng thay thế:*
//    - *1a.* Trạng thái vừa được nhà tuyển dụng cập nhật -> hệ thống đồng thời kích hoạt thông báo hệ thống để báo cho ứng viên.
//


===== *Nhận báo cáo vi phạm*
- *Tác nhân*: Nhân viên pháp lý nền tảng.
- *Mô tả*: Cho phép Nhân viên pháp lý nền tảng xem danh sách báo cáo vi phạm do người dùng gửi.
- *Pre-condition*: Nhân viên pháp lý nền tảng đã đăng nhập.
- *Post-condition*: Danh sách báo cáo phù hợp được hiển thị; trạng thái xử lý báo cáo không thay đổi.
  - *Luồng sự kiện*:
    - *Luồng chính*:
      1.  Nhân viên pháp lý nền tảng truy cập chức năng xem danh sách báo cáo.
      2. Hệ thống hiển thị danh sách với thông tin tóm tắt về đối tượng như công ty, bài đăng tuyển dụng, ứng viên bị báo cáo, nội dung phản ánh, thời điểm gửi và trạng thái.
      3.  Nhân viên pháp lý nền tảng có thể lọc theo trạng thái báo cáo hoặc loại đối tượng bị báo cáo.
      4. Hệ thống hiển thị kết quả phù hợp.
    - *Luồng thay thế*:
      - 2a. Chưa có báo cáo. Hệ thống hiển thị danh sách trống.
      - 4a. Không có báo cáo phù hợp với bộ lọc. Hệ thống thông báo không tìm thấy kết quả.
      - 2b. Không thể tải dữ liệu. Hệ thống thông báo lỗi và cho phép thử lại.
===== *Ẩn tin tuyển dụng*
- *Tác nhân*: Nhân viên pháp lý nền tảng.
- *Mô tả:* Cho phép nhân viên pháp lý nền tảng ẩn tin tuyển dụng vi phạm khỏi các khu vực hiển thị công khai.
- *Pre-condition*: Nhân viên pháp lý nền tảng đã đăng nhập và có quyền quản lý tin tuyển dụng. Tin đang ở trạng thái đã đăng (PUBLISHED).
- *Post-condition*: Tin chuyển sang trạng thái bị đình chỉ (SUSPENDED) kèm lý do, không còn hiển thị công khai hoặc xuất hiện trong kết quả tìm kiếm. Nội dung tin và lịch sử đăng tin được giữ lại; hệ thống ghi nhận người thực hiện, thời gian và lý do ẩn tin. Nhân viên tuyển dụng không thể thao tác trên tin tuyển dụng đó.

- *Luồng sự kiện*:
  - *Luồng chính*:
    1. Nhân viên pháp lý nền tảng chọn tin tuyển dụng cần ẩn.
    2. Nhân viên pháp lý nền tảng chọn chức năng Ẩn tin tuyển dụng.
    3. Hệ thống yêu cầu nhập lý do ẩn tin.
    4. Nhân viên pháp lý nền tảng nhập lý do và gửi yêu cầu ẩn tin.
    5. Hệ thống kiểm tra quyền thao tác, lý do và trạng thái hiện tại của tin.
    6. Hệ thống chuyển tin sang SUSPENDED, loại bỏ tin khỏi các khu vực hiển thị công khai, kết quả tìm kiếm và bộ nhớ đệm liên quan.
    7. Hệ thống ghi nhận người thực hiện, thời gian, lý do và lưu nhật ký thao tác.
    8. Hệ thống thông báo ẩn tin thành công.
  - *Luồng thay thế*:
    - 4a.  Nhân viên pháp lý nền tảng không nhập lý do. Hệ thống yêu cầu bổ sung lý do.
    - 5a.  Nhân viên pháp lý nền tảng không có quyền quản lý tin. Hệ thống từ chối thao tác.
    - 5b. Tin không còn ở trạng thái PUBLISHED. Hệ thống từ chối thao tác và thông báo trạng thái không hợp lệ.
    - 6a. Ứng viên truy cập đường dẫn của tin đã ẩn. Hệ thống thông báo tin đã bị đình chỉ hoặc không khả dụng.

===== *Xem lịch sử đăng tin*
- *Tác nhân*: Nhân viên pháp lý nền tảng hoặc nhân viên tuyển dụng.
- *Mô tả*: Cho phép tác nhân tra cứu lịch sử đăng, thay đổi trạng thái và các sự kiện quản trị được phép xem của một tin tuyển dụng.
- *Pre-condition*: Tác nhân đã đăng nhập và có quyền xem lịch sử tin tuyển dụng. Nhân  tuyển dụng chỉ được xem lịch sử tin do mình phụ trách.
- *Post-condition*: Lịch sử được hiển thị trong phạm vi quyền truy cập; không có bản ghi lịch sử hoặc nội dung tin nào bị thay đổi.
- *Luồng sự kiện*:
  - *Luồng chính*:
    1. Tác nhân chọn chức năng Xem lịch sử đăng tin tại chi tiết tin tuyển dụng.
    2. Hệ thống kiểm tra quyền truy cập lịch sử của tác nhân đối với tin.
    3. Hệ thống truy xuất các sự kiện lịch sử trong phạm vi tác nhân được phép xem.
    4. Hệ thống hiển thị thời điểm, người thực hiện, hành động, trạng thái và lý do nếu có.
    5. Tác nhân xem lịch sử và quay lại chi tiết tin.
  - *Luồng thay thế*:
    - 2a. Tin không tồn tại hoặc tác nhân không có quyền xem lịch sử. Hệ thống từ chối truy cập và không tiết lộ dữ liệu của tin.
    - 3a. Không có lịch sử trong phạm vi được phép xem. Hệ thống hiển thị thông báo chưa có dữ liệu.
    - 3b. Không thể truy xuất lịch sử. Hệ thống thông báo lỗi, không hiển thị thành lịch sử trống.


===== *Xem chi tiết hồ sơ xác minh công ty*

- *Tác nhân*: Nhân viên pháp lý nền tảng.
- *Mô tả*: Cho phép  Nhân viên pháp lý nền tảng xem thông tin công ty, tài liệu pháp lý và lịch sử nộp hồ sơ để phục vụ việc xét duyệt.
- *Pre-condition*:  Nhân viên pháp lý nền tảng đã đăng nhập; hồ sơ công ty tồn tại.
- *Post-condition*: Thông tin hồ sơ được hiển thị; trạng thái xác minh không thay đổi.
- *Luồng sự kiện*:
  - *Luồng chính*:
    1. Nhân viên pháp lý nền tảng truy cập danh sách hồ sơ xác minh công ty.
    2. Hệ thống mặc định hiển thị hồ sơ xác nhận công ty, có phân trang và sắp xếp theo thời điểm tạo tăng dần.
    3. Nhân viên pháp lý nền tảng chọn hồ sơ cần xem.
    4. Hệ thống hiển thị tên công ty, mã số thuế, thông tin liên hệ được lưu, số lần nộp nếu có, trạng thái xác minh, kết quả và lý do xét duyệt nếu có.
  - *Luồng thay thế*:
    - 2a. Quản trị viên lọc theo Đã xác minh (VERIFIED), Đã từ chối (REJECTED) hoặc Tất cả (ALL). Hệ thống hiển thị danh sách tương ứng.
    - 2b. Không có hồ sơ phù hợp. Hệ thống hiển thị danh sách trống.

===== *Phê duyệt hồ sơ xác minh công ty*

- *Tác nhân*: Nhân viên pháp lý nền tảng.
- *Mô tả*: Cho phép Quản trị viên chấp thuận hồ sơ và xác nhận công ty đã được xác minh.
- *Pre-condition*: Hồ sơ đang ở trạng thái chờ phê duyệt (PENDING).
- *Post-condition*: Hồ sơ chuyển sang trạng thái VERIFIED; thông báo sẽ được gửi tới người dùng tạo yêu cầu phê duyệt.
- *Luồng sự kiện*:
  - *Luồng chính*:
    1. Tại hồ sơ xác minh,  Nhân viên pháp lý nền tảng kiểm tra thông tin và tài liệu đã nộp.
    2. Nhân viên pháp lý nền tảng chọn Phê duyệt.
    3. Hệ thống kiểm tra quyền, sự tồn tại, trạng thái PENDING và phiên bản hồ sơ xác minh công ty.
    4. Hệ thống chuyển trạng thái sang VERIFIED.
    5. Hệ thống ghi nhật ký kiểm toán trong cùng giao dịch với quyết định.
    6. Hệ thống trả kết quả; giao diện tải lại danh sách hồ sơ xác minh công ty.
  - *Luồng thay thế*:
    - 3a. Hồ sơ không tồn tại. Hệ thống thông báo không tìm thấy.
    - 3b. Hồ sơ không còn PENDING. Hệ thống từ chối với lỗi trạng thái không hợp lệ.
    - 3c. Phiên bản không khớp hoặc phát sinh cập nhật đồng thời. Hệ thống trả lỗi xung đột và không ghi đè quyết định.

===== *Từ chối hồ sơ xác minh công ty*

- *Tác nhân*:  Nhân viên pháp lý nền tảng.
- *Mô tả*: Cho phép  Nhân viên pháp lý nền tảng từ chối hồ sơ không phù hợp và lưu lý do phản hồi.
- *Pre-condition*: Thỏa mãn điều kiện chung; hồ sơ đang ở trạng thái PENDING.
- *Post-condition*: Hồ sơ chuyển sang trạng REJECTED kèm lý do từ chối; thông báo sẽ được gửi tới người dùng tạo yêu cầu phê duyệt.
- *Luồng sự kiện*:
  - *Luồng chính*:
    1. Tại hồ sơ xác minh, tác nhân chọn Từ chối.
    2. Tác nhân nhập lý do từ chối.
    3. Hệ thống kiểm tra lý do sau khi loại bỏ khoảng trắng đầu và cuối phải dài từ 10 đến 1000 ký tự.
    4. Hệ thống kiểm tra quyền, sự tồn tại, trạng thái và phiên bản hồ sơ.
    5. Hệ thống chuyển trạng thái sang REJECTED, lưu lý do, thời điểm và tăng phiên bản.
    6. Hệ thống ghi nhật ký kiểm toán; cập nhật kết quả lần nộp.
    7. Hệ thống trả kết quả; giao diện tải lại danh sách hồ sơ.
  - *Luồng thay thế*:
    - 3a. Lý do không hợp lệ. Hệ thống từ chối và yêu cầu nhập lại.
    - 4a. Hồ sơ không tồn tại. Hệ thống thông báo không tìm thấy.
    - 4b. Hồ sơ không còn PENDING. Hệ thống từ chối thao tác.
    - 4c. Phiên bản không khớp hoặc có cập nhật đồng thời. Hệ thống trả lỗi xung đột, không ghi đè dữ liệu.

===== *Xem thông tin tài khoản*

- *Tác nhân*: Nhân viên pháp lý nền tảng.
- *Mô tả*: Cho phép  Nhân viên pháp lý nền tảng kiểm tra thông tin định danh và trạng thái của tài khoản hoặc công ty phục vụ công tác quản trị.
- *Pre-condition*: Tài khoản tồn tại trong hệ thống.
- *Post-condition*: Thông tin được hiển thị; trạng thái và quyền truy cập của đối tượng không thay đổi.
- *Luồng sự kiện*:
  - *Luồng chính*:
    1. Nhân viên pháp lý nền tảng tìm và chọn đối tượng cần xem.
    2. Hệ thống xác định đối tượng là tài khoản người dùng hoặc công ty.
    3. Hệ thống hiển thị thông tin định danh, trạng thái hiện tại và thông tin khóa nếu có.
    4. Quản trị viên có thể chọn Khóa tài khoản hoặc Mở khóa tài khoản khi đáp ứng điều kiện.
  - *Luồng thay thế*:
    - 2a. Đối tượng không tồn tại hoặc không được phép truy cập. Hệ thống từ chối hiển thị.
    - 3a. Không thể tải dữ liệu. Hệ thống thông báo lỗi và cho phép thử lại.
- *Ràng buộc*: Không hiển thị mật khẩu, mã băm mật khẩu, token hoặc trao đổi riêng tư không thuộc phạm vi quản trị.   

===== *Khóa tài khoản*
- *Tác nhân*:  Nhân viên pháp lý nền tảng.
- *Mô tả*: Cho phép  Nhân viên pháp lý nền tảng đình chỉ quyền truy cập của tài khoản người dùng hoặc công ty có vi phạm.
- *Pre-condition*: Tài khoản đó tồn tại trong hệ thống và đang trong trạng thái hoạt động (ACTIVE).
- *Post-condition*: Đối tượng bị khóa; các phiên truy cập liên quan bị thu hồi theo chính sách xử phạt; hành động được ghi vào nhật ký kiểm toán.
- *Luồng sự kiện*:
  - *Luồng chính*:
    1. Tại thông tin tài khoản, Nhân viên pháp lý nền tảng chọn Khóa tài khoản.
    2. Nhân viên pháp lý nền tảng nhập lý do và chọn khóa tài khoản.
    3. Hệ thống kiểm tra quyền, đối tượng, trạng thái và thời hạn khóa.
    4. Hệ thống cập nhật trạng thái bị khóa, lưu lý do và thời hạn.
    5. Hệ thống thu hồi các phiên truy cập liên quan.
    6. Hệ thống ghi nhật ký kiểm toán và thông báo kết quả.
  - *Luồng thay thế*:
    - 3a. Nhân viên pháp lý nền tảng chọn khóa chính tài khoản của mình. Hệ thống từ chối thao tác.
    - 3b. Thiếu lý do hoặc thời hạn không hợp lệ. Hệ thống yêu cầu nhập lại.
    - 3c. Đối tượng đã bị khóa. Hệ thống thông báo trạng thái hiện tại.
    - 4a. Đối tượng là công ty. Hệ thống đồng thời tạm ngưng các tin đang công khai, thu hồi phiên của các nhân viên tuyển dụng liên quan và ẩn công ty khỏi tìm kiếm công khai.
    - 5a. Không thể hoàn tất việc thu hồi phiên theo yêu cầu. Hệ thống không xác nhận khóa thành công.
    
===== *Mở khóa tài khoản*

- *Tác nhân*:  Nhân viên pháp lý nền tảng.
- *Mô tả*: Cho phép  Nhân viên pháp lý nền tảng khôi phục quyền truy cập cho tài khoản hoặc công ty đang bị khóa.
- *Pre-condition*: Trạng thái tài khoản đó đang là bị khóa (BANNED).
- *Post-condition*: Lệnh khóa được kết thúc, trạng thái hoạt động được khôi phục, đồng thời khôi phục quyền hạn của tài khoản, người dùng tài khoản phải đăng nhập lại.
- *Luồng sự kiện*:
  - *Luồng chính*:
    1. Tại thông tin tài khoản đang bị khóa, Nhân viên pháp lý nền tảng chọn Mở khóa.
    2. Nhân viên pháp lý nền tảng nhập lý do mở khóa và gửi yêu cầu.
    3. Hệ thống kiểm tra quyền và trạng thái khóa hiện tại.
    4. Hệ thống kết thúc lệnh khóa và khôi phục trạng thái hoạt động.
    5. Hệ thống bảo đảm các phiên được cấp trước hoặc trong thời gian khóa không được sử dụng lại.
    6. Hệ thống ghi nhật ký kiểm toán và thông báo kết quả.
  - *Luồng thay thế*:
    - 2a. Không nhập lý do. Hệ thống yêu cầu bổ sung.
    - 3a. Đối tượng không tồn tại hoặc không còn bị khóa. Hệ thống từ chối thao tác và thông báo trạng thái hiện tại.
    - 5a. Không thể bảo đảm vô hiệu hóa phiên cũ. Hệ thống không xác nhận mở khóa thành công.


===== Chấp nhận lời mời tham gia công ty <uc-chap-nhan-loi-moi-tham-gia-cong-ty>

- *Tác nhân:* Người dùng được mời vào công ty.
- *Mô tả:* Cho phép người nhận lời mời trở thành thành viên công ty với vai trò được chỉ định.
- *Pre-condition:* Có lời mời đang chờ, chưa hết hạn; người dùng đăng nhập bằng đúng email được mời và chưa có thành viên công ty đang hoạt động.
- *Post-condition:* Quan hệ thành viên được tạo hoặc kích hoạt; lời mời chuyển sang `ACCEPTED` và không thể dùng lại.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Người dùng mở lời mời và đăng nhập hoặc đăng ký bằng email được mời.
    2. Hệ thống hiển thị công ty, vai trò đề xuất và thời hạn lời mời.
    3. Người dùng chọn "Chấp nhận" và xác nhận tham gia.
    4. Hệ thống kiểm tra lại hiệu lực lời mời, kích hoạt thành viên và thông báo cho bên mời.
  - *Luồng thay thế:*
    - *3a.* Người dùng từ chối; lời mời chuyển sang `DECLINED`, không tạo thành viên.
    - *4a.* Lời mời quá hạn bảy ngày, bị thu hồi, đã dùng hoặc email không khớp; hệ thống từ chối chấp nhận.
    - *4b.* Người dùng đang thuộc một công ty khác; hệ thống yêu cầu kết thúc quan hệ đang hoạt động trước, không tiết lộ thông tin riêng tư cho công ty mời.

===== Truy cập không gian làm việc công ty <uc-truy-cap-khong-gian-lam-viec-cong-ty>

- *Tác nhân:* Nhân viên tuyển dụng hoặc trưởng ban tuyển dụng.
- *Mô tả:* Cho phép chuyển giữa không gian cá nhân của ứng viên và không gian làm việc công ty.
- *Pre-condition:* Người dùng đã đăng nhập và có thành viên công ty đang hoạt động.
- *Post-condition:* Không gian công ty hiển thị các chức năng phù hợp với vai trò hiện tại.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Người dùng chọn chuyển sang không gian công ty.
    2. Hệ thống kiểm tra thành viên, vai trò và tình trạng công ty.
    3. Hệ thống hiển thị công việc tuyển dụng trong phạm vi được phép.
    4. Người dùng chọn chức năng cần thao tác hoặc chuyển lại không gian cá nhân.
  - *Luồng thay thế:*
    - *2a.* Thành viên đã rời công ty hoặc bị xóa; hệ thống ẩn không gian công ty và thu hồi quyền dữ liệu tuyển dụng ngay lập tức.
    - *2b.* Công ty bị đình chỉ; hệ thống chặn nghiệp vụ tuyển dụng và truy cập mới vào dữ liệu ứng viên.
    - *4a.* Người dùng chuyển sang vai trò ứng viên; dữ liệu hồ sơ cá nhân không tự động được chia sẻ với công ty, và không được ứng tuyển vào chính công ty mình.

===== Xem danh sách tin tuyển dụng phụ trách <uc-xem-danh-sach-tin-tuyen-dung-phu-trach>

- *Tác nhân:* Nhân viên tuyển dụng hoặc trưởng ban tuyển dụng.
- *Mô tả:* Cho phép xem các tin tuyển dụng thuộc phạm vi quản lý hiện tại.
- *Pre-condition:* Tác nhân đang ở không gian công ty và có quyền xem tin.
- *Post-condition:* Danh sách và chi tiết tin được hiển thị đúng phạm vi, kèm trạng thái tin và trạng thái duyệt phiên bản nội dung.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân mở danh sách tin tuyển dụng.
    2. Hệ thống lấy các tin mà nhân viên tuyển dụng đang được phân công; trưởng ban tuyển dụng xem được toàn bộ tin của công ty.
    3. Hệ thống hiển thị trạng thái, hạn ứng tuyển và người phụ trách từng tin.
    4. Tác nhân chọn một tin để xem nội dung, phiên bản và các thao tác được phép.
  - *Luồng thay thế:*
    - *2a.* Chưa có tin trong phạm vi; hệ thống hiển thị danh sách trống.
    - *4a.* Phân công đã bị thu hồi; hệ thống từ chối mở dữ liệu riêng tư, kể cả khi dùng liên kết cũ.

===== Tạo và chỉnh sửa bản nháp tin tuyển dụng <uc-tao-va-chinh-sua-ban-nhap-tin-tuyen-dung>

- *Tác nhân:* Nhân viên tuyển dụng hoặc trưởng ban tuyển dụng.
- *Mô tả:* Cho phép soạn nội dung tin tuyển dụng theo từng phiên bản.
- *Pre-condition:* Có quyền tạo tin hoặc chỉnh sửa tin trong phạm vi công ty.
- *Post-condition:* Bản nháp được lưu; nội dung đang công khai chưa thay đổi và chưa có yêu cầu duyệt mới.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân chọn tạo tin mới hoặc chỉnh sửa nội dung một tin được phép quản lý.
    2. Hệ thống mở bản nháp; khi sửa nội dung đã duyệt, hệ thống tạo phiên bản mới.
    3. Tác nhân nhập tiêu đề, mô tả, trách nhiệm, tiêu chí bắt buộc/ưu tiên, kinh nghiệm, loại việc, hình thức làm việc, địa điểm, quyền lợi, hạn ứng tuyển, số lượng tuyển và hướng dẫn ứng tuyển.
    4. Tác nhân khai báo khoảng thu nhập, tiền tệ, kỳ trả lương hoặc chọn không công bố; có thể thêm tối đa mười câu hỏi sàng lọc phù hợp công việc.
    5. Tác nhân lưu bản nháp; nhân viên tuyển dụng tạo tin được tự động phân công phụ trách tin đó.
  - *Luồng thay thế:*
    - *5a.* Nội dung chưa đầy đủ; hệ thống vẫn cho lưu bản nháp, nhưng chưa cho gửi duyệt.
    - *5b.* Bản nháp đã được người khác sửa; hệ thống từ chối ghi đè và yêu cầu tải lại dữ liệu.
    - *2a.* Phiên bản đã gửi duyệt hoặc đã duyệt; hệ thống giữ nguyên phiên bản đó, chỉ cho chỉnh sửa bản nháp hợp lệ.

===== Gửi tin tuyển dụng để kiểm duyệt <uc-gui-tin-tuyen-dung-de-kiem-duyet>

- *Tác nhân:* Nhân viên tuyển dụng được phân công hoặc trưởng ban tuyển dụng.
- *Mô tả:* Gửi một phiên bản nội dung hoàn chỉnh cho Quản trị viên hệ thống xét duyệt.
- *Pre-condition:* Có bản nháp; công ty đã xác thực, không bị đình chỉ và tin có ít nhất một nhân viên tuyển dụng được phân công.
- *Post-condition:* Phiên bản chuyển sang `PENDING_REVIEW` và bất biến; tin mới chỉ công khai sau khi được duyệt.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân chọn "Gửi duyệt" tại bản nháp.
    2. Hệ thống kiểm tra nội dung bắt buộc, hạn trong tương lai, thu nhập hợp lệ và câu hỏi sàng lọc được phép.
    3. Hệ thống hiển thị bản xem trước như ứng viên sẽ thấy.
    4. Tác nhân xác nhận gửi; hệ thống khóa phiên bản và tạo yêu cầu kiểm duyệt.
    5. Khi Quản trị viên hệ thống duyệt phiên bản đầu tiên, tin được công khai; tác nhân nhận thông báo quyết định.
  - *Luồng thay thế:*
    - *2a.* Thiếu thông tin, khoảng thu nhập có mức tối thiểu lớn hơn tối đa hoặc điều kiện công ty/phân công không hợp lệ; hệ thống chỉ rõ nội dung cần sửa và không gửi duyệt.
    - *5a.* Đây là chỉnh sửa tin đang công khai; phiên bản đã duyệt trước đó tiếp tục hiển thị trong thời gian chờ quyết định mới.

===== Chỉnh sửa và gửi lại nội dung bị từ chối <uc-chinh-sua-va-gui-lai-noi-dung-bi-tu-choi>

- *Tác nhân:* Nhân viên tuyển dụng được phân công hoặc trưởng ban tuyển dụng.
- *Mô tả:* Cho phép khắc phục nội dung không đạt kiểm duyệt và tạo lần xét duyệt mới.
- *Pre-condition:* Có phiên bản `REJECTED` và tác nhân có quyền chỉnh sửa tin.
- *Post-condition:* Một lần duyệt mới được tạo; phiên bản bị từ chối và quyết định cũ được giữ nguyên.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân mở quyết định từ chối và đọc lý do.
    2. Hệ thống tạo bản nháp mới dựa trên nội dung đã bị từ chối.
    3. Tác nhân chỉnh sửa các nội dung cần khắc phục và lưu bản nháp.
    4. Tác nhân thực hiện @uc-gui-tin-tuyen-dung-de-kiem-duyet[use case] để xem trước, xác nhận và gửi lại.
    5. Hệ thống lưu lần xét duyệt mới, không ghi đè lịch sử kiểm duyệt.
  - *Luồng thay thế:*
    - *4a.* Nội dung chưa đáp ứng điều kiện gửi duyệt; hệ thống giữ bản nháp và hiển thị lỗi cần sửa.
    - *2a.* Tin đã có phiên bản công khai; nội dung đang công khai vẫn là phiên bản đã duyệt, không phải phiên bản bị từ chối.

===== Rút yêu cầu kiểm duyệt tin tuyển dụng <uc-rut-yeu-cau-kiem-duyet-tin-tuyen-dung>

- *Tác nhân:* Nhân viên tuyển dụng được phân công hoặc trưởng ban tuyển dụng.
- *Mô tả:* Cho phép rút phiên bản đang chờ duyệt để chuẩn bị nội dung thay thế.
- *Pre-condition:* Phiên bản đang `PENDING_REVIEW` và chưa có quyết định kiểm duyệt.
- *Post-condition:* Phiên bản chuyển sang `WITHDRAWN`; một bản nháp dẫn xuất có thể được chỉnh sửa.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân mở phiên bản chờ duyệt và chọn rút yêu cầu.
    2. Hệ thống kiểm tra quyền và trạng thái hiện tại.
    3. Hệ thống rút yêu cầu, giữ lịch sử phiên bản và cho tạo bản nháp dẫn xuất.
    4. Tác nhân chỉnh sửa và gửi lại theo @uc-tao-va-chinh-sua-ban-nhap-tin-tuyen-dung[use case] và @uc-gui-tin-tuyen-dung-de-kiem-duyet[use case] khi cần.
  - *Luồng thay thế:*
    - *2a.* Quyết định duyệt hoặc từ chối đã được ghi nhận; hệ thống từ chối rút và hiển thị trạng thái mới nhất.
    - *3a.* Tin đang công khai; việc rút phiên bản chờ duyệt không làm ẩn phiên bản đang công khai.

===== Tạm dừng và tiếp tục tiếp nhận hồ sơ <uc-tam-dung-va-tiep-tuc-tiep-nhan-ho-so>

- *Tác nhân:* Nhân viên tuyển dụng được phân công hoặc trưởng ban tuyển dụng.
- *Mô tả:* Tạm ngừng hoặc tiếp tục nhận hồ sơ cho tin đang công khai, bảo toàn lịch sử tuyển dụng.
- *Pre-condition:* Tin tồn tại trong phạm vi được phép và trạng thái phù hợp với thao tác.
- *Post-condition:* Trạng thái tin được cập nhật; khả năng nhận hồ sơ thay đổi theo vòng đời, hồ sơ cũ giữ nguyên trạng thái.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân mở tin `PUBLISHED` và chọn tạm dừng.
    2. Hệ thống chuyển tin sang `PAUSED`, ngừng nhận hồ sơ mới và ẩn khỏi tìm kiếm thông thường; liên kết chi tiết báo tạm ngừng ứng tuyển.
    3. Khi muốn tiếp tục, tác nhân chọn mở tiếp nhận hồ sơ.
    4. Hệ thống kiểm tra nội dung không đổi và hạn còn hiệu lực, rồi chuyển tin lại sang `PUBLISHED`.
  - *Luồng thay thế:*
    - *4a.* Tin bị nền tảng gỡ hoặc hạn đã qua; không được tiếp tục theo luồng tạm dừng thông thường. Tin hết hạn chuyển sang `EXPIRED` và chặn hồ sơ nộp muộn.

===== Phân công nhân viên tuyển dụng phụ trách tin <uc-phan-cong-nhan-vien-tuyen-dung-phu-trach-tin>

- *Tác nhân:* Trưởng ban tuyển dụng.
- *Mô tả:* Thêm hoặc thu hồi quyền phụ trách một tin tuyển dụng của nhân viên tuyển dụng.
- *Pre-condition:* Tác nhân có quyền quản lý phân công; tin và nhân viên tuyển dụng thuộc công ty.
- *Post-condition:* Phân công được cập nhật ngay; lịch sử tác giả và dữ liệu tin, hồ sơ được giữ nguyên.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Trưởng ban tuyển dụng mở danh sách người phụ trách một tin.
    2. Hệ thống hiển thị các nhân viên tuyển dụng có thành viên đang hoạt động trong công ty.
    3. Tác nhân chọn thêm hoặc bỏ phân công và xác nhận.
    4. Hệ thống cập nhật quyền, gửi thông báo thay đổi phân công và giữ lịch sử thao tác.
  - *Luồng thay thế:*
    - *3a.* Bỏ nhân viên tuyển dụng cuối cùng; hệ thống vẫn giữ tin và hồ sơ dưới quyền trưởng ban tuyển dụng, đồng thời đánh dấu cần phân công lại.
    - *4a.* nhân viên tuyển dụng bị bỏ phân công đang mở hồ sơ xin việc hoặc xử lý hồ sơ; lần đọc/ghi tiếp theo bị từ chối ngay.
    - *1a.* nhân viên tuyển dụng tự yêu cầu quản lý phân công; hệ thống từ chối vì không có quyền.

===== Xem và lọc hồ sơ ứng tuyển <uc-xem-va-loc-ho-so-ung-tuyen>

- *Tác nhân:* Nhân viên tuyển dụng được phân công hoặc trưởng ban tuyển dụng.
- *Mô tả:* Xem hồ sơ đã nộp và thông tin quy trình để đánh giá ứng viên.
- *Pre-condition:* Tác nhân có quyền trên tin và dữ liệu hồ sơ còn được phép truy cập.
- *Post-condition:* Danh sách hoặc chi tiết hồ sơ được hiển thị; việc xem không tự động thay đổi trạng thái tuyển dụng.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân mở danh sách hồ sơ của tin được phép quản lý.
    2. Tác nhân lọc theo trạng thái quy trình hoặc thông tin đã nộp có liên quan đến công việc.
    3. Hệ thống hiển thị các hồ sơ thỏa điều kiện trong phạm vi được phép.
    4. Tác nhân chọn hồ sơ; hệ thống hiển thị bản chụp lúc nộp, trạng thái, lịch sử và các thao tác hợp lệ.
  - *Luồng thay thế:*
    - *3a.* Không có hồ sơ phù hợp; hệ thống hiển thị danh sách trống.
    - *2a.* Tiêu chí lọc dựa trên đặc điểm nhạy cảm, được bảo vệ hoặc đại diện rõ ràng cho chúng; hệ thống không cho áp dụng.
    - *4a.* Ứng viên đã sửa hồ sơ cá nhân hoặc hồ sơ xin việc hoặc tin đã sửa nội dung; bản chụp lúc ứng tuyển vẫn giữ nguyên hồ sơ xin việc, câu trả lời và phiên bản tin đã nộp theo.

===== Cập nhật trạng thái hồ sơ <uc-cap-nhat-trang-thai-ho-so>

- *Tác nhân:* Nhân viên tuyển dụng được phân công hoặc trưởng ban tuyển dụng.
- *Mô tả:* Cập nhật tiến trình xét tuyển và ghi nhận kết quả tuyển dụng của ứng viên.
- *Pre-condition:* Tác nhân có quyền xử lý hồ sơ; hồ sơ chưa kết thúc và tin tuyển dụng không bị đình chỉ.
- *Post-condition:* Trạng thái hồ sơ được cập nhật, lịch sử được bổ sung và ứng viên nhận được thông báo.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân mở hồ sơ ứng tuyển.
    2. Hệ thống hiển thị các trạng thái có thể chuyển đến.
    3. Tác nhân chọn trạng thái mới và xác nhận. Với trạng thái “Đã tuyển”, tác nhân xác nhận ứng viên đã đồng ý gia nhập công ty.
    4. Hệ thống lưu trạng thái mới, ghi nhận lịch sử và thông báo cho ứng viên.
  - *Luồng thay thế:*
    - *3a.* Tác nhân hủy xác nhận; hồ sơ giữ nguyên trạng thái.
    - *3b.* Chọn “Đã từ chối”; thực hiện theo @uc-tu-choi-ho-so-ung-tuyen[use case].
    - *3c.* Hồ sơ đã “Đã tuyển”, “Đã từ chối” hoặc “Đã rút”; hệ thống không cho phép thay đổi trạng thái.
    - *4a.* Hồ sơ vừa được cập nhật bởi người khác; hệ thống yêu cầu tải lại trước khi tiếp tục.
    - *4b.* Cập nhật thất bại; hệ thống giữ nguyên dữ liệu và thông báo thử lại.

Hệ thống chỉ theo dõi tiến trình và kết quả; việc hẹn phỏng vấn và thỏa thuận gia nhập diễn ra bên ngoài nền tảng. Phạm vi này không bao gồm lịch hẹn, thời gian/địa điểm phỏng vấn, tin nhắn phỏng vấn tùy chỉnh, quản lý thư mời nhận việc, hợp đồng lao động hoặc thao tác chấp nhận tuyển dụng trong ứng dụng của ứng viên.

===== Từ chối hồ sơ ứng tuyển <uc-tu-choi-ho-so-ung-tuyen>

- *Tác nhân:* Nhân viên tuyển dụng được phân công hoặc trưởng ban tuyển dụng.
- *Mô tả:* Kết thúc xử lý một hồ sơ bằng quyết định từ chối có căn cứ công việc.
- *Pre-condition:* Hồ sơ chưa kết thúc và tác nhân có quyền quyết định.
- *Post-condition:* Hồ sơ chuyển sang `REJECTED`, lưu lịch sử và tạo thông báo trung lập cho ứng viên.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân mở hồ sơ và chọn từ chối.
    2. Hệ thống yêu cầu chọn nhóm lý do nội bộ liên quan đến công việc.
    3. Tác nhân có thể bổ sung phản hồi mang tính xây dựng dành riêng cho ứng viên, tách biệt với lý do nội bộ.
    4. Tác nhân xác nhận; hệ thống ghi quyết định, lịch sử và gửi thông báo cho ứng viên.
  - *Luồng thay thế:*
    - *2a.* Thiếu lý do bắt buộc hoặc lý do dựa trên đặc điểm nhạy cảm/được bảo vệ; hệ thống từ chối lưu quyết định.
    - *3a.* Không nhập phản hồi cho ứng viên; hệ thống vẫn gửi thông báo trung lập, không đưa lý do/ghi chú nội bộ vào thông báo.
    - *4a.* Hồ sơ đã bị rút hoặc có trạng thái mới; hệ thống yêu cầu tải lại trước khi quyết định.

===== Đóng tin tuyển dụng <uc-dong-tin-tuyen-dung>

- *Tác nhân:* Nhân viên tuyển dụng được phân công hoặc trưởng ban tuyển dụng.
- *Mô tả:* Dừng nhận hồ sơ mới nhưng tiếp tục xử lý các hồ sơ đã nộp.
- *Pre-condition:* Tin ở trạng thái cho phép đóng và tác nhân có quyền quản lý.
- *Post-condition:* Tin chuyển sang `CLOSED`; trạng thái hồ sơ cũ không thay đổi.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân mở tin và chọn đóng tuyển dụng.
    2. Hệ thống hiển thị thông tin tin và các hồ sơ còn đang xử lý, giải thích việc đóng chỉ ngừng nhận hồ sơ mới.
    3. Tác nhân xác nhận đóng tin.
    4. Hệ thống chuyển tin sang `CLOSED`, chặn nộp mới và giữ nguyên hồ sơ và lịch sử xử lý.
    5. Tác nhân tiếp tục xử lý hồ sơ cũ theo quyền hiện hành.
  - *Luồng thay thế:*
    - *3a.* Tác nhân hủy xác nhận; tin giữ nguyên trạng thái.
    - *5a.* Muốn từ chối hồ sơ còn lại; tác nhân thực hiện riêng @uc-tu-choi-ho-so-ung-tuyen[use case], không gộp quyết định vào thao tác đóng tin.
    - *4a.* Tin đã đóng hoặc hết hạn; hệ thống không cho tiếp tục nhận hồ sơ bằng thao tác tiếp tục của tin tạm dừng.

===== Xem hồ sơ xin việc đã nộp <uc-xem-ho-so-xin-viec-da-nop>

- *Tác nhân:* Nhân viên tuyển dụng được phân công hoặc trưởng ban tuyển dụng.
- *Mô tả:* Truy cập từng hồ sơ xin việc trong bản chụp hồ sơ để đánh giá ứng tuyển.
- *Pre-condition:* Có quyền hiện tại trên hồ sơ; hồ sơ xin việc còn được truy cập theo chính sách dữ liệu đã phê duyệt.
- *Post-condition:* Một tệp hồ sơ xin việc được hiển thị; sự kiện truy cập dữ liệu nhạy cảm được ghi kiểm toán.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân mở hồ sơ và chọn xem hồ sơ xin việc đã nộp.
    2. Hệ thống kiểm tra lại quyền rồi hiển thị hồ sơ xin việc của bản chụp lúc ứng tuyển, ghi sự kiện xem.
  - *Luồng thay thế:*
    - *2a.* Đã mất phân công/thành viên hoặc dữ liệu không còn khả dụng theo chính sách; hệ thống từ chối truy cập, kể cả bằng liên kết cũ.

===== Xem thông báo tuyển dụng <uc-xem-thong-bao-tuyen-dung>

- *Tác nhân:* Nhân viên tuyển dụng hoặc trưởng ban tuyển dụng.
- *Mô tả:* Tiếp nhận các thông báo nghiệp vụ tuyển dụng và mở đối tượng liên quan theo quyền hiện tại.
- *Pre-condition:* Tác nhân đã đăng nhập; có thông báo dành cho tài khoản.
- *Post-condition:* Thông báo được hiển thị; chỉ tài nguyên còn được phép truy cập mới được mở.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân mở danh sách thông báo trong ứng dụng.
    2. Hệ thống hiển thị sự kiện phân công, kết quả duyệt tin, hồ sơ mới, ứng viên rút hồ sơ, quyết định trạng thái, sự kiện gỡ tin hoặc đình chỉ và thay đổi quyền có liên quan.
    3. Tác nhân chọn một thông báo.
    4. Hệ thống kiểm tra quyền hiện tại trước khi mở tin hoặc hồ sơ liên quan.
  - *Luồng thay thế:*
    - *4a.* Thông báo cũ dẫn đến đối tượng đã mất quyền; hệ thống chặn truy cập riêng tư, không tiết lộ nội dung đối tượng.
    

===== Hỏi đáp luật Lao động với AI
- *Tác nhân:* Ứng viên, nhân viên tuyển dụng.

- *Mô tả:* Cho phép người dùng đặt câu hỏi về pháp luật lao động và nhận câu trả lời từ module AI của hệ thống. Module AI chỉ trả lời dựa trên kho văn bản luật từ trang Pháp luật Chính phủ.

- *Pre-condition:* Tác nhân đã đăng nhập và đang ở trang "Hỏi đáp luật Lao động".

- *Post-condition:* Câu trả lời kèm trích dẫn được hiển thị trong khung hội thoại.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Người dùng nhập câu hỏi và nhấn "Gửi". (Hệ thống đã hiển thị sẵn khuyến cáo: nội dung chỉ mang tính tham khảo, không nhập thông tin nhạy cảm.)
    2. Hệ thống kiểm tra câu hỏi hợp lệ (không rỗng, tối đa 1000 ký tự) và chuyển cho module AI.
    3. Module AI xác định câu hỏi thuộc phạm vi luật lao động.
    4. Module AI truy xuất các điều khoản còn hiệu lực liên quan từ kho văn bản luật.
    5. Module AI soạn câu trả lời chỉ dựa trên các điều khoản đã truy xuất, kèm trích dẫn (văn bản, điều, khoản).
    6. Hệ thống hiển thị câu trả lời, trích dẫn và khuyến cáo; người dùng có thể hỏi tiếp.
  - *Luồng thay thế:*
    - 2a. Câu hỏi rỗng hoặc quá dài -> báo lỗi, yêu cầu nhập lại.
    - 3a. Câu hỏi ngoài phạm vi luật lao động -> AI từ chối và gợi ý câu hỏi phù hợp.
    - 4a. Không tìm thấy điều khoản phù hợp -> AI không tự suy đoán, hệ thống thông báo chưa có căn cứ và gợi ý diễn đạt lại.
    - 5a. Module AI lỗi hoặc quá thời gian -> thông báo lỗi, giữ nguyên câu hỏi để gửi lại.

===== Chấp nhận tin tuyển dụng

- *Tác nhân*:  Nhân viên pháp lý nền tảng
- *Mô tả*: Cho phép  Nhân viên pháp lý nền tảng xét duyệt và chấp nhận tin tuyển dụng do nhân viên tuyển dụng gửi lên.
- *Pre-condition*:  Nhân viên pháp lý nền tảng đã đăng nhập và đang xem chi tiết phiên bản tin tuyển dụng có trạng thái chờ duyệt.
- *Post-condition*: Phiên bản tin tuyển dụng được chấp thuận và trở thành nội dung công khai. Đối với tin mới, tin tuyển dụng được đăng ngay. Nhân viên tuyển dụng nhận được thông báo kết quả xét duyệt.
- *Luồng sự kiện*:
  - *Luồng chính*:
    1. Nhân viên pháp lý nền tảng kiểm tra nội dung tin tuyển dụng đang chờ duyệt.
    2. Nhân viên pháp lý nền tảng chọn "Chấp nhận".
    3. Hệ thống kiểm tra quyền xét duyệt của Nhân viên pháp lý nền tảng và trạng thái hiện tại của phiên bản tin tuyển dụng.
    4. Hệ thống chuyển trạng thái phiên bản tin tuyển dụng từ PENDING sang APPROVED.
    5. Hệ thống sử dụng phiên bản được chấp thuận làm nội dung công khai. Đối với tin mới, hệ thống chuyển trạng thái tin tuyển dụng sang PUBLISHED.
    6. Hệ thống tạo thông báo kết quả xét duyệt cho nhân viên tuyển dụng.
    7. Hệ thống thông báo chấp nhận tin tuyển dụng thành công.
  - *Luồng thay thế*:
    - 3a. Nhân viên pháp lý nền tảng không có quyền xét duyệt, hệ thống đưa ra thông báo từ chối thao tác.
    - 3b. Phiên bản tin tuyển dụng đã được xét duyệt hoặc đã bị rút lại. Hệ thống báo lỗi và yêu cầu tải lại thông tin.
    - 6a. Gửi thông báo thất bại. Hệ thống giữ nguyên kết quả chấp thuận.

===== Từ chối tin tuyển dụng

- *Tác nhân*:  Nhân viên pháp lý nền tảng
- *Mô tả*: Cho phép  Nhân viên pháp lý nền tảng hệ thống từ chối tin tuyển dụng và cung cấp lý do để nhân viên tuyển dụng chỉnh sửa, gửi lại.
- *Pre-condition*:  Nhân viên pháp lý nền tảng đã đăng nhập và đang xem chi tiết phiên bản tin tuyển dụng có trạng thái PENDING.
- *Post-condition*: Phiên bản tin tuyển dụng bị từ chối. Hệ thống lưu nội dung đã xét, lý do, người duyệt và thời gian duyệt. Nhân viên tuyển dụng nhận được thông báo kết quả.
- *Luồng sự kiện*:
  - *Luồng chính*:
    1. Nhân viên pháp lý nền tảng kiểm tra nội dung tin tuyển dụng đang chờ duyệt.
    2. Quản trị viên chọn "Từ chối".
    3. Hệ thống hiển thị form nhập lý do từ chối.
    4. Quản trị viên nhập lý do và nhấn "Xác nhận".
    5. Hệ thống kiểm tra tính hợp lệ của dữ liệu và thao tác:
       - Lý do từ chối: phải được cung cấp.
       - Quản trị viên: có quyền xét duyệt.
       - Phiên bản tin tuyển dụng: đang ở trạng thái PENDING_REVIEW.
    6. Hệ thống chuyển trạng thái phiên bản tin tuyển dụng sang REJECTED, lưu lý do, người duyệt và thời gian duyệt, đồng thời giữ nguyên nội dung đã xét.
    7. Hệ thống tạo thông báo kết quả kèm lý do từ chối cho nhân viên tuyển dụng.
    8. Hệ thống thông báo từ chối tin tuyển dụng thành công.
  - *Luồng thay thế*:
    - 5a. Chưa nhập lý do từ chối -> hệ thống báo lỗi, yêu cầu bổ sung.
    - 5b. Quản trị viên không có quyền xét duyệt -> hệ thống từ chối thao tác.
    - 5c. Phiên bản tin tuyển dụng đã được xét duyệt hoặc đã bị rút lại -> hệ thống báo lỗi và yêu cầu tải lại thông tin.
    - 6a. Phiên bản bị từ chối là bản chỉnh sửa của tin đã công khai -> hệ thống tiếp tục hiển thị phiên bản đã được chấp thuận trước đó.
    - 7a. Gửi thông báo thất bại -> hệ thống giữ nguyên kết quả từ chối.
===== Xem nguồn tin luật lao động

- *Tác nhân:* Người dùng
- *Mô tả:* Tiếp nhận các thông báo nghiệp vụ tuyển dụng và mở đối tượng liên quan theo quyền hiện tại.dùng
- *Pre-condition:* Tác nhân đã đăng nhập; có thông báo dành cho tài khoản.
- *Post-condition:* Thông báo được hiển thị; chỉ tài nguyên còn được phép truy cập mới được mở.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân mở danh sách thông báo trong ứng dụng.
    2. Hệ thống hiển thị sự kiện phân công, kết quả duyệt tin, hồ sơ mới, ứng viên rút hồ sơ, quyết định trạng thái, sự kiện gỡ tin hoặc đình chỉ và thay đổi quyền có liên quan.
    3. Tác nhân chọn một thông báo.
    4. Hệ thống kiểm tra quyền hiện tại trước khi mở tin hoặc hồ sơ liên quan.
  - *Luồng thay thế:*
    - 4a. Thông báo cũ dẫn đến đối tượng đã mất quyền; hệ thống chặn truy cập riêng tư, không tiết lộ nội dung đối tượng.động
===== Xem điểm cần lưu ý trong tin tuyển dụng dựa theo luật lao động với AI
- *Tác nhân:* Người dùng
- *Mô tả:* Tiếp nhận các thông báo nghiệp vụ tuyển dụng và mở đối tượng liên quan theo quyền hiện tại.
- *Pre-condition:* Tác nhân đã đăng nhập; có thông báo dành cho tài khoản.
- *Post-condition:* Thông báo được hiển thị; chỉ tài nguyên còn được phép truy cập mới được mở.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Tác nhân mở danh sách thông báo trong ứng dụng.
    2. Hệ thống hiển thị sự kiện phân công, kết quả duyệt tin, hồ sơ mới, ứng viên rút hồ sơ, quyết định trạng thái, sự kiện gỡ tin hoặc đình chỉ và thay đổi quyền có liên quan.
    3. Tác nhân chọn một thông báo.
    4. Hệ thống kiểm tra quyền hiện tại trước khi mở tin hoặc hồ sơ liên quan.
  - *Luồng thay thế:*
    - 4a. Thông báo cũ dẫn đến đối tượng đã mất quyền; hệ thống chặn truy cập riêng tư, không tiết lộ nội dung đối tượng.
    
===== Rút hồ sơ ứng tuyển

- *Tác nhân:* Ứng viên
- *Mô tả:* Cho phép ứng viên rút một hồ sơ ứng tuyển đang ở trạng thái còn hoạt động (Đã nộp, Đang xem xét hoặc Được chọn sơ bộ) khỏi quy trình xét tuyển. Thao tác đánh dấu hồ sơ ứng tuyển là kết thúc và không thể hoàn tác; các hồ sơ đã xử lý trước đó không bị ảnh hưởng.
- *Pre-condition:* Ứng viên đã đăng nhập, đang xem chi tiết hoặc danh sách các tin tuyển dụng đã ứng tuyển, và hồ sơ ứng tuyển còn ở trạng thái hoạt động. Tin tuyển dụng tương ứng không bị tạm dừng hoặc ẩn bởi hệ thống.
- *Post-condition:* Hồ sơ ứng tuyển chuyển sang trạng thái "Đã rút" (trạng thái kết thúc). Lịch sử trạng thái có thêm một mục từ trạng thái cũ sang "Đã rút". Nhà tuyển dụng nhận được thông báo về việc rút hồ sơ. Ứng viên vẫn xem được trạng thái và lịch sử xử lý; thông tin liên hệ, thư giới thiệu và CV của hồ sơ rút không còn khả dụng cho nhà tuyển dụng.
- *Luồng sự kiện:*
  - *Luồng chính:*
    1. Ứng viên chọn "Rút hồ sơ" tại đơn ứng tuyển tương ứng trong danh sách đã ứng tuyển hoặc tại trang chi tiết đơn.
    2. Hệ thống hiển thị hộp thoại xác nhận việc rút hồ sơ, nêu rõ thao tác không thể hoàn tác và rằng đơn đã rút vẫn được lưu cho mục đích theo dõi lịch sử.
    3. Ứng viên chọn "Xác nhận rút".
    4. Hệ thống kiểm tra ứng viên là chủ đơn ứng tuyển, đơn còn trạng thái hoạt động, tin tuyển dụng tương ứng chưa bị tạm dừng hoặc ẩn, và phiên bản hiện tại của đơn ứng tuyển còn khớp với dữ liệu hệ thống.
    5. Hệ thống chuyển trạng thái đơn ứng tuyển sang "Đã rút", ghi nhận thời điểm và tác nhân vào lịch sử trạng thái.
    6. Hệ thống gửi thông báo rút hồ sơ đến chủ công ty và các nhà tuyển dụng đang được phân công xử lý tin tuyển dụng, mỗi người nhận một thông báo.
    7. Hệ thống cập nhật hiển thị trạng thái "Đã rút" và thông báo rút hồ sơ thành công.
  - *Luồng thay thế:*
    - *2a.* Ứng viên chọn "Hủy bỏ". Hệ thống đóng hộp thoại xác nhận và giữ nguyên trạng thái đơn ứng tuyển.
    - *4a.* Đơn ứng tuyển không còn trạng thái hoạt động. Nếu đơn đã ở trạng thái "Đã rút", hệ thống trả lại thông tin hiện tại và không tạo thêm lịch sử hay thông báo; nếu đơn đã ở trạng thái kết thúc khác (ví dụ: "Từ chối"), hệ thống báo không thể rút và giữ nguyên trạng thái.
    - *4b.* Phiên bản đơn ứng tuyển không còn khớp với hệ thống (đã thay đổi từ nơi khác). Hệ thống báo xung đột phiên bản, yêu cầu tải lại thông tin và thử lại.
    - *4c.* Tin tuyển dụng tương ứng đang bị tạm dừng hoặc bị ẩn. Hệ thống không tiết lộ sự tồn tại của đơn ứng tuyển và báo không tìm thấy đơn.
    - *4d.* Hệ thống gặp lỗi khi ghi nhận trạng thái, lịch sử hoặc thông báo trong cùng giao dịch. Hệ thống không lưu thay đổi và báo lỗi, yêu cầu ứng viên thử lại sau.

== Thiết kế hệ thống 
=== Thiết kế kiến trúc hệ thống
=== Thiết kế cơ sở dữ liệu
==== Mô hình thực thể liên kết ERD
#figure(
  image("../images/diagrams/erd/erd.png", width: 100%),
   caption: [
  Mô hình ERD
  ],
)
==== Mô hình dữ liệu quan hệ
#figure(
  image("../images/diagrams/erd/user-employer_profile.png", width: 100%),
   caption: [
  Mô hình quan hệ User - Employer Profile
  ],
)
#figure(
  image("../images/diagrams/erd/user-company_membership.png", width: 100%),
  caption: [Mô hình quan hệ User - Company Membership],
)

#figure(
  image("../images/diagrams/erd/user-candidate_profile.png", width: 100%),
  caption: [Mô hình quan hệ User - Candidate Profile],
)

#figure(
  image("../images/diagrams/erd/candidate_profile-candidate_cv.png", width: 100%),
  caption: [Mô hình quan hệ Candidate Profile - Candidate CV],
)

#figure(
  image("../images/diagrams/erd/candidate_profile-application.png", width: 100%),
  caption: [Mô hình quan hệ Candidate Profile - Application],
)

#figure(
  image("../images/diagrams/erd/company-company_membership.png", width: 100%),
  caption: [Mô hình quan hệ Company - Company Membership],
)

#figure(
  image("../images/diagrams/erd/company-job_posting.png", width: 100%),
  caption: [Mô hình quan hệ Company - Job Posting],
)

#figure(
  image("../images/diagrams/erd/company-cv_access_grant.png", width: 100%),
  caption: [Mô hình quan hệ Company - CV Access Grant],
)

#figure(
  image("../images/diagrams/erd/company-company_verification.png", width: 100%),
  caption: [Mô hình quan hệ Company - Company Verification],
)

#figure(
  image("../images/diagrams/erd/company_membership-job_assignment.png", width: 100%),
  caption: [Mô hình quan hệ Company Membership - Job Assignment],
)

#figure(
  image("../images/diagrams/erd/job_posting-job_assignment.png", width: 100%),
  caption: [Mô hình quan hệ Job Posting - Job Assignment],
)

#figure(
  image("../images/diagrams/erd/job_posting-job_revision.png", width: 100%),
  caption: [Mô hình quan hệ Job Posting - Job Revision],
)

#figure(
  image("../images/diagrams/erd/job_posting-application.png", width: 100%),
  caption: [Mô hình quan hệ Job Posting - Application],
)

#figure(
  image("../images/diagrams/erd/application-cv_access_grant.png", width: 100%),
  caption: [Mô hình quan hệ Application - CV Access Grant],
)

#figure(
  image("../images/diagrams/erd/candidate_cv-cv_access_grant.png", width: 100%),
  caption: [Mô hình quan hệ Candidate CV - CV Access Grant],
)

==== Lược đồ cơ sở dữ liệu
#figure(
  image("../images/diagrams/erd/database-schema.png", width: 100%, height: 215mm, fit: "contain"),
  caption: [Lược đồ cơ sở dữ liệu GuardWork],
)


#pagebreak()
==== Từ điển dữ liệu

#include "../tables/chapter3/data-dictionary.typ"
=== Thiết kế cấu trúc phần mềm 

=== Thiết kế hành vi và tương tác
==== Sơ đồ tuần tự
#block(breakable: false)[
  ===== Sơ đồ tuần tự cho use case "Phê duyệt hồ sơ xác minh công ty"
  #figure(
    image("../images/diagrams/sequence/admin-phe-duyet-cty.png", width: 100%),
    caption: [Biểu đồ tuần tự Phê duyệt hồ sơ xác minh công ty],
  )<admin_phe_duyet_cty>
]
#block(breakable: false)[
  ===== Sơ đồ tuần tự cho use case "Từ chối hồ sơ xác minh công ty"
  #figure(
    image("../images/diagrams/sequence/admin-tu-choi-cty.png", width: 100%),
    caption: [Biểu đồ tuần tự Từ chối hồ sơ xác minh công ty],
  )<admin_tu_choi_cty>
]

#block(breakable: false)[
  ===== Sơ đồ tuần tự cho use case "Gửi tin tuyển dụng để kiểm duyệt"
  #figure(
    image("../images/diagrams/sequence/recruiter-job-publishing.png", width: 100%),
    caption: [Biểu đồ tuần tự Gửi tin tuyển dụng để kiểm duyệt],
  )<recruiter_job_publishing>
]

// ===== Biểu đồ tuần tự cho use case "Phê duyệt hoặc từ chối tin tuyển dụng"
// #figure(
//   image("../images/diagrams/sequence/recruiter-job-moderation.png", width: 100%),
//   caption: [Biểu đồ tuần tự phê duyệt hoặc từ chối tin tuyển dụng],
// )<recruiter_job_moderation>

#block(breakable: false)[
  ===== Sơ đồ tuần tự cho use case "Cập nhật hồ sơ cá nhân"
  #figure(
    image("../images/diagrams/sequence/candidate_profile_update.png", width: 100%),
    caption: [Biểu đồ tuần tự Cập nhật hồ sơ cá nhân],
  )<can_profile_update>
]

#block(breakable: false)[
  ===== Sơ đồ tuần tự cho use case "Tải lên hồ sơ xin việc"
  #figure(
    image("../images/diagrams/sequence/candidate_cv_upload.png", width: 100%),
    caption: [Biểu đồ tuần tự Tải lên hồ sơ xin việc],
  )<can_cv_upload>
]

#block(breakable: false)[
  ===== Sơ đồ tuần tự cho use case "Điền thông tin ứng tuyển"
  #figure(
    image("../images/diagrams/sequence/candidate_application_submit.png", width: 100%),
    caption: [Biểu đồ tuần tự Nộp hồ sơ ứng tuyển],
  )<can_application_submit>
]

#block(breakable: false)[
  ===== Sơ đồ tuần tự Rà soát pháp lý mô tả công việc bằng AI
  #figure(
    image("../images/diagrams/sequence/recruiter-jd-legal-scan.png", width: 100%),
    caption: [Biểu đồ tuần tự Rà soát pháp lý mô tả công việc bằng AI],
  )<recruiter_jd_legal_scan>
]

==== Sơ đồ hoạt động
#block(breakable: false)[
  ===== Quy trình tuyển dụng

  Sơ đồ minh họa quy trình đối với một tin tuyển dụng mới và một hồ sơ ứng tuyển, từ lúc nhân viên tuyển dụng gửi bản nháp để kiểm duyệt đến khi ghi nhận kết quả xét tuyển. @recruiter_job_publishing mô tả chi tiết thao tác gửi tin để kiểm duyệt, còn @can_application_submit mô tả thao tác nộp hồ sơ.

  #figure(
    image("../images/diagrams/activity/recruitment-workflow.png", width: 100%, height: 19.5cm, fit: "contain"),
    caption: [Biểu đồ hoạt động Quy trình tuyển dụng],
  )<recruitment_workflow>
]

==== Sơ đồ trạng thái máy
#block(breakable: false)[
  ===== Vòng đời hồ sơ ứng tuyển

  Hồ sơ bắt đầu ở trạng thái Đã nộp. Nhân viên tuyển dụng có quyền xử lý có thể chuyển hồ sơ từ Đang xem xét, Tiềm năng hoặc Phỏng vấn sang Đã tuyển sau khi xác nhận ứng viên đã đồng ý gia nhập công ty.

  Sau thời hạn không đổi trạng thái, mặc định là 30 ngày, hệ thống chuyển hồ sơ đang xử lý sang Ngừng hoạt động. Nhân viên tuyển dụng có thể mở lại hồ sơ để đưa về Đang xem xét. Với mọi trạng thái thuộc khung Hồ sơ chưa kết thúc, nhân viên tuyển dụng có thể từ chối nếu có lý do hợp lệ và ứng viên có thể rút hồ sơ nếu đáp ứng điều kiện rút.

  #figure(
    image("../images/diagrams/state/application-lifecycle.png", width: 100%, height: 17cm, fit: "contain"),
    caption: [Sơ đồ trạng thái vòng đời hồ sơ ứng tuyển],
  )<application_lifecycle>
]
