#import "../template.typ": *
// @source ../main.typ
#pagebreak(weak: true)  

= Cài đặt và Triển khai hệ thống
== Môi trường phát triển và triển khai
Hệ thống được phát triển trên máy trạm cá nhân và triển khai lên môi trường đám mây theo mô hình PaaS (Platform-as-a-Service) thông qua nền tảng Render nhằm tối ưu hóa việc quản trị hạ tầng, tự động hóa quy trình cập nhật mã nguồn (CI/CD) và đảm bảo tính sẵn sàng cao.

#figure(
  table(
    columns: (1.1fr, 1.4fr, 1.7fr),
    inset: (x: 8pt, y: 7pt),
    align: (left, left, left),
    stroke: none,
    
    table.hline(stroke: 1.2pt + black),
    table.header(
      [*Thành phần*],
      [*Môi trường phát triển*],
      [*Môi trường triển khai*],
    ),
    table.hline(stroke: 0.7pt + black),

    [Nền tảng / Hệ điều hành],
    [Ubuntu 22.04 LTS],
    [Linux Container (Render Managed Runtime)],

    [Tài nguyên tính toán],
    [Intel Core(TM) i5-1240P, 16 GB RAM],
    [Render Web Service (512 MB – 2 GB RAM, Shared/Dedicated CPU)],

    [Khu vực máy chủ (Region)],
    [Localhost],
    [Oregon],

    [Mạng & Bảo mật],
    [HTTP (`localhost:8080`)],
    [Tên miền con `.onrender.com` tích hợp chứng chỉ TLS/SSL tự động do Render cấp],
    table.hline(stroke: 1.2pt + black),
  ),
  caption: [So sánh cấu hình môi trường phát triển và môi trường triển khai hệ thống],
) <tab:moi-truong-trien-khai>


== Kiến trúc triển khai hệ thống 

== Giao diện ứng dụng
=== Giao diện người dùng

#figure(
  image("../images/screens/guests/guest_landing_screen.png", width: 90%),
  caption: [
    Giao diện trang chủ dành cho khách
  ]
)<guest_landing_screen>

#figure(
  image("../images/screens/guests/guest_login_screen.png", width: 100%),
  caption: [
    Giao diện đăng nhập
  ]
)<guest_login_screen>



#figure(
  image("../images/screens/guests/guest_register_screen.png", width: 100%),
  caption: [
    Giao diện đăng ký tài khoản
  ]
)<guest_register_screen>

=== Giao diện ứng viên

#figure(
  image("../images/screens/candidates/can_jobs_screen.png", width: 100%),
  caption: [
    Giao diện tìm kiếm tin tuyển dụng
  ]
)<can_jobs_screen>

#figure(
  image("../images/screens/candidates/can_job_detail_screen.png", width: 100%),
  caption: [
    Giao diện chi tiết tin tuyển dụng
  ]
)<can_job_detail_screen>


#figure(
  image("../images/screens/candidates/can_job_apply_screen.png", width: 100%),
  caption: [
    Giao diện ứng tuyển vào tin tuyển dụng
  ]
)<can_job_apply_screen>




#figure(
  image("../images/screens/candidates/can_companies_screen.png", width: 100%),
  caption: [
    Giao diện tìm kiếm doanh nghiệp tuyển dụng
  ]
)<can_companies_screen>

#figure(
  image("../images/screens/candidates/can_company_detail_screen.png", width: 100%),
  caption: [
    Giao diện chi tiết doanh nghiệp tuyển dụng
  ]
)<can_company_detail_screen>


#figure(
  image("../images/screens/candidates/can_profile_screen.png", width: 100%),
  caption: [
    Giao diện hồ sơ cá nhân của ứng viên
  ]
)<can_profile_screen>

#figure(
  image("../images/screens/candidates/can_cvs_screen.png", width: 100%),
  caption: [
    Giao diện quản lý hồ sơ xin việc
  ]
)<can_cvs_screen>

#figure(
  image("../images/screens/candidates/can_applications_screen.png", width: 100%),
  caption: [
    Giao diện theo dõi công việc đã ứng tuyển
  ]
)<can_applications_screen>


#figure(
  image("../images/screens/candidates/can_copilot_screen.png", width: 100%),
  caption: [
    Giao diện trợ lý pháp lý
  ]
)<can_copilot_screen>


#figure(
  image("../images/screens/candidates/can_notifications_screen.png", width: 100%),
  caption: [
    Giao diện thông báo của ứng viên
  ]
)<can_notifications_screen>

#figure(
  image("../images/screens/candidates/can_account_screen.png", width: 100%),
  caption: [
    Giao diện cài đặt tài khoản
  ]
)<can_account_screen>


=== Giao diện nhà tuyển dụng

#figure(
  image("../images/screens/recruiters/rec_dashboard_screen.png", width: 100%),
  caption: [Tổng quan tuyển dụng]
)<rec_dashboard_screen>

#figure(
  image("../images/screens/recruiters/rec_jobs_screen.png", width: 100%),
  caption: [Danh sách và trạng thái tin tuyển dụng]
)<rec_jobs_screen>

#figure(
  image("../images/screens/recruiters/rec_job_create_screen.png", width: 100%),
  caption: [Bước nhập thông tin khi soạn tin tuyển dụng]
)<rec_job_create_screen>

#figure(
  image("../images/screens/recruiters/rec_applications_screen.png", width: 100%),
  caption: [Danh sách đơn ứng tuyển và bộ lọc trạng thái]
)<rec_applications_screen>

#figure(
  image("../images/screens/recruiters/rec_members_screen.png", width: 100%),
  caption: [Quản lý thành viên và gửi lời mời tham gia công ty]
)<rec_members_screen>

#figure(
  image("../images/screens/recruiters/rec_company_screen.png", width: 100%),
  caption: [Hồ sơ công ty và trạng thái xác minh]
)<rec_company_screen>

#figure(
  image("../images/screens/recruiters/rec_notifications_screen.png", width: 100%),
  caption: [Thông báo trong phân hệ tuyển dụng]
)<rec_notifications_screen>

#figure(
  image("../images/screens/recruiters/rec_account_screen.png", width: 100%),
  caption: [Cài đặt thông tin tài khoản nhà tuyển dụng]
)<rec_account_screen>


=== Giao diện nhân viên pháp lý nền tảng

#figure(
  image("../images/screens/staff/staff_acc_com.jpeg", width: 100%),
  caption: [Danh sách tài khoản công ty tồn tại trong hệ thống]
)

#figure(
  image("../images/screens/staff/staff_account_can.jpeg", width: 100%),
  caption: [Thông tin tài khoản người dùng]
)

#figure(
  image("../images/screens/staff/staff_audit.png", width: 100%),
  caption: [Lịch sử hoạt động của tài khoản]
)

#figure(
  image("../images/screens/staff/staff_com.jpeg", width: 100%),
  caption: [Thông tin tài khoản công ty]
)

#figure(
  image("../images/screens/staff/staff_jd_detail.png", width: 100%),
  caption: [Thông tin chi tiết công việc]
)

#figure(
  image("../images/screens/staff/staff_jd.png", width: 100%),
  caption: [Danh sách công việc gửi kiểm duyệt]
)

#figure(
  image("../images/screens/staff/staff_noti.jpeg", width: 100%),
  caption: [Trang xem thông báo]
)

#figure(
  image("../images/screens/staff/staff_overview.png", width: 100%),
  caption: [Trang tổng quan]
)

#figure(
  image("../images/screens/staff/staff_report.png", width: 100%),
  caption: [Danh sách báo cáo]
)

#figure(
  image("../images/screens/staff/staff_verification.png", width: 100%),
  caption: [Danh sách xác thực công ty]
)

#figure(
  image("../images/screens/staff/staff_verification_detail.png", width: 100%),
  caption: [Chi tiết xác thực công ty]
)
