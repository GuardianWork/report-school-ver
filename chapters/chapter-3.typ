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

Toàn bộ đặc tả use case của hệ thống được trình bày tại #link("https://github.com/GuardianWork/report-school-ver/blob/usecase-specification/usecase-specification.md")[mã nguồn] @guardworkUsecaseSpecification.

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
  caption: [Lược đồ cơ sở dữ liệu],
)


#pagebreak()
==== Từ điển dữ liệu

#include "../tables/chapter3/data-dictionary.typ"
=== Thiết kế cấu trúc phần mềm 

==== Sơ đồ lớp

#figure(
  image("../images/diagrams/class-diagram.png", width: 100%),
  caption: [
      Sơ đồ biểu diễn các lớp chức năng chính trong hệ thống     
  ]
)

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
