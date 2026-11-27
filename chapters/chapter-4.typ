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

    // Center header row (y == 0), left-align content cells
    align: (x, y) => if y == 0 { center + horizon } else { left + horizon },

    table.header(
      [*Thành phần*],
      [*Môi trường phát triển*],
      [*Môi trường triển khai*], 
    ),

    [Nền tảng / Hệ điều hành],
    [Arch-based, nhân Linux 7.1.3-zen1],
    [Docker container trên Render (base image eclipse-temurin:25-jre)],

    [Tài nguyên tính toán],
    [Intel Core i5-1240P, 16 GB RAM],
    [Render Web Service (512 MB RAM, Shared 0.1 CPU)\
     Render Postgres (1GB Storage)],

    [Khu vực máy chủ (Region)],
    [Localhost],
    [Oregon (US West)],

    [Mạng & Bảo mật],
    [HTTP (`localhost:8080`)],
    [Tên miền con `.onrender.com` tích hợp chứng chỉ TLS/SSL tự động],
  ),
  caption: [So sánh cấu hình môi trường phát triển và môi trường triển khai hệ thống]
)

Các công nghệ áp dụng trong qúa trình phát triển, cũng như triển khai hệ thống lên Render thông qua luồng CI/CD được trình bày trong bảng sau:
#figure(
  {
    // Bảng dùng chữ canh trái, không giãn khoảng trắng giữa các từ
    set par(justify: false)
    table(
    columns: (1.1fr, 1.3fr, 0.9fr, 1.9fr),
    inset: (x: 8pt, y: 7pt),

    // Center header row (y == 0) and Version column (x == 2), left-align other cells
    align: (x, y) => if y == 0 or x == 2 { center + horizon } else { left + horizon },

    table.header(
      [*Phân loại*],
      [*Công nghệ / Công cụ*],
      [*Phiên bản*],
      [*Vai trò trong hệ thống*],
    ),

    [Backend],
    [Java / Spring Boot],
    [`JDK 25` / `v4.1.1`],
    [Xây dựng RESTful API và xử lý nghiệp vụ],

    [Backend build],
    [Apache Maven],
    [`v3.9.16`],
    [Biên dịch và đóng gói ứng dụng (Maven Wrapper)],

    [Frontend],
    [ReactJS / TypeScript],
    [`v19.3.0` / `v5.9.3`],
    [Xây dựng giao diện người dùng (SPA/SSR) với TanStack Start, Vite 8.3 và TailwindCSS 4.3],

    [Cơ sở dữ liệu],
    [PostgreSQL],
    [`v18`],
    [Lưu trữ dữ liệu quan hệ; Flyway quản lý migration],

    [Containerization],
    [Docker & Docker Compose],
    [`v29.6.1` / `v5.3.1`],
    [Đóng gói backend và chạy PostgreSQL cho môi trường phát triển],

    [Web Server],
    [Node.js / Nitro],
    [`v24` / `v22`],
    [SSR và phục vụ frontend trên Render (Nitro node-server); TLS do Render quản lý],

    [Quản lý mã nguồn],
    [Git / GitHub],
    [--],
    [Quản lý phiên bản và tích hợp quy trình CI/CD],
    )
  },
  caption: [Công cụ và công nghệ sử dụng trong hệ thống],
)

== Kiến trúc triển khai hệ thống

#figure(
  image("../images/diagrams/deployment-diagram.png", width: 100%),
  caption: [
      Kiến trúc triển khai hệ thống trên nền tảng Render
  ]
) <deployment-diagram>
Bao gồm các thành phần chính:

+ *Phía người dùng (client)*
  - Candidate / Recruiter Workstation: ứng viên và nhà tuyển dụng truy cập hệ thống qua trình duyệt web.
  - Staff Workstation: nhân viên nội bộ truy cập qua trình duyệt, sử dụng giao diện riêng.

+ *Trên Render (Oregon)*
  - GuardWork Public Web (Node 22, Nitro): giao diện dành cho ứng viên và nhà tuyển dụng, chạy từ artifact .output/server/index.mjs.
  - GuardWork Staff Web (Node 22, Nitro): giao diện dành cho nhân viên, chạy từ .output-staff/server/index.mjs.
  - GuardWork Backend API (Docker, Spring Boot 4.1.1): xử lý toàn bộ nghiệp vụ, đóng gói thành app.jar.
  - PostgreSQL Server (phiên bản 18): lưu trữ dữ liệu chính (backend_db).

+ *Private host (tự quản lý)*
  - GuardWork AI adapter (Python, ThreadingHTTPServer, cổng 8011): cung cấp hai endpoint POST /analyze và POST /chat, gồm các module ai/jd_adapter.py và ai/legal_chat.py.
  - Neo4j: cơ sở dữ liệu đồ thị với index legal_chunk_text, chứa kho dữ liệu Bộ luật Lao động 2019.

+ *Dịch vụ bên ngoài (SaaS)*
  - Cloudinary: lưu trữ và phân phối CV, media.
  - Resend: gửi email giao dịch.
  - LLM provider APIs: Google Gemini, NVIDIA NIM, DeepSeek.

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
