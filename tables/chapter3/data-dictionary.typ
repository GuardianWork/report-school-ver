// Derived from schema.dbml; preserve database identifiers and declared constraints.
#let db-name(value) = text(value.replace("_", "_\u{200b}"))
#let dictionary-table(name, ..cells) = {
  set text(size: 9pt)
  set par(justify: false, leading: 0.45em)
  show figure: set block(breakable: true)
  figure(
    table(
      columns: (auto, 1.35fr, 1.8fr, 1.5fr, 1.4fr, 1.7fr),
      align: left, inset: 4pt, stroke: 0.4pt,
      table.header([*STT*], [*Trường dữ liệu*], [*Mô tả*], [*Kiểu dữ liệu*], [*Ràng buộc*], [*Điều kiện hợp lệ*]),
      ..cells,
    ),
    kind: table, caption: db-name(name),
  )
}

#dictionary-table("users",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("first_name")], [Tên của người dùng], [#text("VARCHAR(100)")], [#db-name("NOT NULL")], [Chuỗi tối đa 100 ký tự],
  [3], [#db-name("last_name")], [Họ của người dùng], [#text("VARCHAR(100)")], [#db-name("NOT NULL")], [Chuỗi tối đa 100 ký tự],
  [4], [#db-name("username")], [Tên đăng nhập], [#text("VARCHAR(50)")], [#db-name("NOT NULL; UNIQUE")], [Chuỗi tối đa 50 ký tự; không trùng],
  [5], [#db-name("email")], [Địa chỉ email], [#text("VARCHAR(255)")], [#db-name("NOT NULL; UNIQUE")], [Chuỗi tối đa 255 ký tự; không trùng],
  [6], [#db-name("password")], [Giá trị mật khẩu được lưu cho tài khoản], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [7], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [8], [#db-name("updated_at")], [Thời điểm cập nhật bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [9], [#db-name("role")], [Vai trò của tài khoản người dùng], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [10], [#db-name("status")], [Trạng thái tài khoản], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [11], [#db-name("email_verified")], [Cờ email đã được xác minh], [#text("BOOLEAN")], [#db-name("NOT NULL")], [true hoặc false],
  [12], [#db-name("phone_number")], [Số điện thoại liên hệ], [#text("VARCHAR(20)")], [#db-name("NULL; UNIQUE")], [Chuỗi tối đa 20 ký tự; không trùng],
  [13], [#db-name("session_version")], [Phiên bản phiên đăng nhập], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
  [14], [#db-name("self_service_state")], [Trạng thái tự quản lý tài khoản], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [15], [#db-name("prior_candidate_visibility")], [Trạng thái công khai hồ sơ ứng viên trước đó], [#text("BOOLEAN")], [#db-name("NULL")], [true hoặc false],
)

#dictionary-table("companies",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("name")], [Tên công ty], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [3], [#db-name("tax_code")], [Mã số thuế công ty], [#text("VARCHAR(50)")], [#db-name("NOT NULL; UNIQUE")], [Chuỗi tối đa 50 ký tự; không trùng],
  [4], [#db-name("registration_certificate_url")], [Đường dẫn giấy chứng nhận đăng ký doanh nghiệp], [#text("TEXT")], [#db-name("NOT NULL")], [Văn bản],
  [5], [#db-name("verification_status")], [Trạng thái xác minh công ty], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [6], [#db-name("rejection_reason")], [Lý do từ chối], [#text("TEXT")], [#db-name("NULL")], [Văn bản],
  [7], [#db-name("verified_by")], [Người xác minh công ty], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [8], [#db-name("verified_at")], [Thời điểm xác minh công ty], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [9], [#db-name("is_banned")], [Cờ công ty bị đình chỉ], [#text("BOOLEAN")], [#db-name("NOT NULL")], [true hoặc false],
  [10], [#db-name("version")], [Phiên bản bản ghi phục vụ kiểm soát cập nhật đồng thời], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
  [11], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [12], [#db-name("updated_at")], [Thời điểm cập nhật bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [13], [#db-name("email")], [Địa chỉ email], [#text("VARCHAR(255)")], [#db-name("NULL")], [Chuỗi tối đa 255 ký tự],
  [14], [#db-name("owner_user_id")], [Tài khoản chủ sở hữu công ty], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [15], [#db-name("content")], [Nội dung hồ sơ công ty], [#text("JSONB")], [#db-name("NOT NULL")], [Dữ liệu JSON hợp lệ],
)

#dictionary-table("audit_logs",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("admin_id")], [Tài khoản quản trị viên thực hiện thao tác], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("action")], [Hành động được ghi nhật ký], [#text("VARCHAR(100)")], [#db-name("NOT NULL")], [Chuỗi tối đa 100 ký tự],
  [4], [#db-name("target_type")], [Loại đối tượng được tác động], [#text("VARCHAR(50)")], [#db-name("NOT NULL")], [Chuỗi tối đa 50 ký tự],
  [5], [#db-name("target_id")], [Định danh đối tượng theo loại đối tượng], [#text("VARCHAR(100)")], [#db-name("NOT NULL")], [Chuỗi tối đa 100 ký tự],
  [6], [#db-name("old_payload")], [Dữ liệu trước khi thay đổi], [#text("JSONB")], [#db-name("NULL")], [Dữ liệu JSON hợp lệ],
  [7], [#db-name("new_payload")], [Dữ liệu sau khi thay đổi], [#text("JSONB")], [#db-name("NULL")], [Dữ liệu JSON hợp lệ],
  [8], [#db-name("reason")], [Lý do thực hiện thao tác], [#text("TEXT")], [#db-name("NULL")], [Văn bản],
  [9], [#db-name("ip_address")], [Địa chỉ IP của tác nhân], [#text("VARCHAR(45)")], [#db-name("NOT NULL")], [Chuỗi tối đa 45 ký tự],
  [10], [#db-name("user_agent")], [Thông tin trình duyệt hoặc ứng dụng truy cập], [#text("VARCHAR(255)")], [#db-name("NULL")], [Chuỗi tối đa 255 ký tự],
  [11], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
)

#dictionary-table("refresh_tokens",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("user_id")], [Tài khoản người dùng liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK; ON DELETE CASCADE")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("token_hash")], [Giá trị băm của token], [#text("VARCHAR(64)")], [#db-name("NOT NULL; UNIQUE")], [Chuỗi tối đa 64 ký tự; không trùng],
  [4], [#db-name("family_id")], [Định danh nhóm token cùng phiên], [#text("VARCHAR(36)")], [#db-name("NOT NULL")], [Chuỗi tối đa 36 ký tự],
  [5], [#db-name("is_revoked")], [Cờ token đã bị thu hồi], [#text("BOOLEAN")], [#db-name("NOT NULL")], [true hoặc false],
  [6], [#db-name("expires_at")], [Thời điểm hết hạn], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [7], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [8], [#db-name("revoked_at")], [Thời điểm thu hồi], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [9], [#db-name("user_agent")], [Thông tin trình duyệt hoặc ứng dụng truy cập], [#text("VARCHAR(255)")], [#db-name("NULL")], [Chuỗi tối đa 255 ký tự],
  [10], [#db-name("ip_address")], [Địa chỉ IP của tác nhân], [#text("VARCHAR(45)")], [#db-name("NOT NULL")], [Chuỗi tối đa 45 ký tự],
  [11], [#db-name("portal")], [Cổng truy cập sử dụng token], [#text("VARCHAR(6)")], [#db-name("NOT NULL")], [Chuỗi tối đa 6 ký tự],
)

#dictionary-table("password_reset_tokens",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("user_id")], [Tài khoản người dùng liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK; ON DELETE CASCADE")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("token_hash")], [Giá trị băm của token], [#text("VARCHAR(64)")], [#db-name("NOT NULL; UNIQUE")], [Chuỗi tối đa 64 ký tự; không trùng],
  [4], [#db-name("is_consumed")], [Cờ token đã được sử dụng], [#text("BOOLEAN")], [#db-name("NOT NULL")], [true hoặc false],
  [5], [#db-name("expires_at")], [Thời điểm hết hạn], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [6], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
)

#dictionary-table("company_memberships",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("user_id")], [Tài khoản người dùng liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [4], [#db-name("role")], [Vai trò của thành viên công ty], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [5], [#db-name("status")], [Trạng thái tư cách thành viên], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [6], [#db-name("joined_at")], [Thời điểm bắt đầu tư cách thành viên], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [7], [#db-name("ended_at")], [Thời điểm kết thúc hiệu lực], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [8], [#db-name("ended_by_user_id")], [Tài khoản kết thúc hiệu lực], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [9], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
)
#block[
#set text(size: 9pt)
#set par(justify: false)
#db-name("UNIQUE (id, company_id)") #linebreak()
]

#dictionary-table("company_membership_audit_events",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("actor_user_id")], [Tài khoản thực hiện sự kiện], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("subject_user_id")], [Tài khoản là đối tượng của sự kiện], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [4], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [5], [#db-name("event_type")], [Loại sự kiện], [#text("VARCHAR(100)")], [#db-name("NOT NULL")], [Chuỗi tối đa 100 ký tự],
  [6], [#db-name("membership_id")], [Tư cách thành viên công ty liên quan], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [7], [#db-name("invitation_id")], [Lời mời thành viên liên quan], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [8], [#db-name("review_case_reference")], [Mã tham chiếu hồ sơ xét duyệt], [#text("VARCHAR(255)")], [#db-name("NULL")], [Chuỗi tối đa 255 ký tự],
  [9], [#db-name("reason")], [Lý do thực hiện thao tác], [#text("TEXT")], [#db-name("NULL")], [Văn bản],
  [10], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [11], [#db-name("reviewer_user_id")], [Tài khoản xét duyệt], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [12], [#db-name("evidence_type")], [Loại bằng chứng xét duyệt], [#text("VARCHAR(80)")], [#db-name("NULL")], [Chuỗi tối đa 80 ký tự],
  [13], [#db-name("review_decision")], [Quyết định xét duyệt], [#text("VARCHAR(30)")], [#db-name("NULL")], [Chuỗi tối đa 30 ký tự],
  [14], [#db-name("reviewed_at")], [Thời điểm xét duyệt], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [15], [#db-name("assignment_outcome")], [Kết quả xử lý phân công], [#text("VARCHAR(30)")], [#db-name("NULL")], [Chuỗi tối đa 30 ký tự],
)

#dictionary-table("company_ownership_reviews",
  [1], [#db-name("case_reference")], [Mã tham chiếu hồ sơ xét duyệt quyền sở hữu], [#text("VARCHAR(255)")], [#db-name("PK; NOT NULL")], [Chuỗi tối đa 255 ký tự; không trùng],
  [2], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("applicant_user_id")], [Tài khoản đề nghị xác nhận quyền sở hữu], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [4], [#db-name("reviewer_user_id")], [Tài khoản xét duyệt], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [5], [#db-name("evidence_type")], [Loại bằng chứng xét duyệt], [#text("VARCHAR(80)")], [#db-name("NOT NULL")], [Chuỗi tối đa 80 ký tự],
  [6], [#db-name("decision")], [Quyết định xét duyệt quyền sở hữu], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [7], [#db-name("company_version")], [Phiên bản công ty tại thời điểm xét duyệt], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
  [8], [#db-name("verification_status")], [Trạng thái xác minh công ty tại lúc xét duyệt], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [9], [#db-name("company_banned")], [Trạng thái đình chỉ công ty tại thời điểm xét duyệt], [#text("BOOLEAN")], [#db-name("NOT NULL")], [true hoặc false],
  [10], [#db-name("company_updated_at")], [Mốc cập nhật công ty được ghi nhận khi xét duyệt], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [11], [#db-name("reviewed_at")], [Thời điểm xét duyệt], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [12], [#db-name("evidence_valid_until")], [Thời điểm hết hiệu lực của bằng chứng], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
)

#dictionary-table("company_invitations",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("recipient_email_normalized")], [Email người nhận đã chuẩn hóa], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [4], [#db-name("role")], [Vai trò được đề nghị trong lời mời], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [5], [#db-name("invited_by_user_id")], [Tài khoản gửi lời mời], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [6], [#db-name("status")], [Trạng thái lời mời thành viên], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [7], [#db-name("secret_hash")], [Giá trị băm của mã bí mật], [#text("VARCHAR(64)")], [#db-name("NOT NULL; UNIQUE")], [Chuỗi tối đa 64 ký tự; không trùng],
  [8], [#db-name("issued_at")], [Thời điểm cấp mã hoặc lời mời], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [9], [#db-name("expires_at")], [Thời điểm hết hạn], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [10], [#db-name("accepted_by_user_id")], [Tài khoản chấp nhận lời mời], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [11], [#db-name("decided_at")], [Thời điểm ghi nhận quyết định], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [12], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [13], [#db-name("updated_at")], [Thời điểm cập nhật bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [14], [#db-name("delivery_status")], [Trạng thái gửi lời mời], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [15], [#db-name("last_delivery_attempt_at")], [Thời điểm thử gửi gần nhất], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [16], [#db-name("accepted_membership_id")], [Tư cách thành viên được tạo khi nhận lời mời], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [17], [#db-name("decided_by_user_id")], [Tài khoản quyết định lời mời], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
)

#dictionary-table("notification_outbox",
  [1], [#db-name("event_id")], [Định danh sự kiện thông báo], [#text("UUID")], [#db-name("PK; NOT NULL")], [Định dạng UUID; không trùng],
  [2], [#db-name("recipient_user_id")], [Tài khoản nhận thông báo], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("event_type")], [Loại sự kiện], [#text("VARCHAR(50)")], [#db-name("NOT NULL")], [Chuỗi tối đa 50 ký tự],
  [4], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [5], [#db-name("attempt_count")], [Số lần thử xử lý hoặc gửi], [#text("INTEGER")], [#db-name("NOT NULL")], [Số nguyên 32 bit],
  [6], [#db-name("next_attempt_at")], [Thời điểm thử lại tiếp theo], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [7], [#db-name("delivered_at")], [Thời điểm gửi thành công], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [8], [#db-name("error_category")], [Nhóm lỗi xử lý thông báo], [#text("VARCHAR(50)")], [#db-name("NULL")], [Chuỗi tối đa 50 ký tự],
  [9], [#db-name("audience")], [Nhóm đối tượng nhận thông báo], [#text("VARCHAR(20)")], [#db-name("NOT NULL")], [Chuỗi tối đa 20 ký tự],
  [10], [#db-name("payload")], [Dữ liệu nội dung sự kiện], [#text("JSONB")], [#db-name("NOT NULL")], [Dữ liệu JSON hợp lệ],
)

#dictionary-table("candidate_profiles",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("UUID")], [#db-name("PK; NOT NULL")], [Định dạng UUID; không trùng],
  [2], [#db-name("user_id")], [Tài khoản người dùng liên quan], [#text("BIGINT")], [#db-name("NOT NULL; UNIQUE; FK; ON DELETE CASCADE")], [Số nguyên 64 bit; không trùng; tham chiếu hợp lệ],
  [3], [#db-name("avatar_url")], [Đường dẫn ảnh đại diện], [#text("VARCHAR(512)")], [#db-name("NULL")], [Chuỗi tối đa 512 ký tự],
  [4], [#db-name("phone_number")], [Số điện thoại liên hệ], [#text("VARCHAR(20)")], [#db-name("NULL")], [Chuỗi tối đa 20 ký tự],
  [5], [#db-name("skills")], [Danh sách kỹ năng của ứng viên], [#text("JSONB")], [#db-name("NOT NULL")], [Dữ liệu JSON hợp lệ],
  [6], [#db-name("experience_summary")], [Tóm tắt kinh nghiệm làm việc], [#text("TEXT")], [#db-name("NULL")], [Văn bản],
  [7], [#db-name("education_summary")], [Tóm tắt học vấn], [#text("TEXT")], [#db-name("NULL")], [Văn bản],
  [8], [#db-name("is_public")], [Cờ công khai hồ sơ ứng viên], [#text("BOOLEAN")], [#db-name("NOT NULL")], [true hoặc false],
  [9], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [10], [#db-name("updated_at")], [Thời điểm cập nhật bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [11], [#db-name("experience")], [Thông tin kinh nghiệm làm việc], [#text("JSONB")], [#db-name("NOT NULL")], [Dữ liệu JSON hợp lệ],
  [12], [#db-name("education")], [Thông tin học vấn], [#text("JSONB")], [#db-name("NOT NULL")], [Dữ liệu JSON hợp lệ],
)

#dictionary-table("candidate_cvs",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("UUID")], [#db-name("PK; NOT NULL")], [Định dạng UUID; không trùng],
  [2], [#db-name("candidate_id")], [Hồ sơ ứng viên liên quan], [#text("UUID")], [#db-name("NOT NULL; FK; ON DELETE CASCADE")], [Định dạng UUID; tham chiếu hợp lệ],
  [3], [#db-name("file_name")], [Tên tệp], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [4], [#db-name("file_size")], [Kích thước tệp], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
  [5], [#db-name("content_type")], [Kiểu nội dung của tệp], [#text("VARCHAR(100)")], [#db-name("NOT NULL")], [Chuỗi tối đa 100 ký tự],
  [6], [#db-name("public_id")], [Định danh công khai của tệp CV trên dịch vụ lưu trữ], [#text("VARCHAR(255)")], [#db-name("NOT NULL; UNIQUE")], [Chuỗi tối đa 255 ký tự; không trùng],
  [7], [#db-name("is_default")], [Cờ CV mặc định], [#text("BOOLEAN")], [#db-name("NOT NULL")], [true hoặc false],
  [8], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [9], [#db-name("updated_at")], [Thời điểm cập nhật bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [10], [#db-name("deleted_at")], [Thời điểm đánh dấu xóa CV], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [11], [#db-name("storage_deleted_at")], [Thời điểm xóa tệp khỏi dịch vụ lưu trữ], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
)

#dictionary-table("employer_registrations",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("UUID")], [#db-name("PK; NOT NULL")], [Định dạng UUID; không trùng],
  [2], [#db-name("continuation_hash")], [Giá trị băm mã tiếp tục quy trình đăng ký], [#text("VARCHAR(64)")], [#db-name("NOT NULL")], [Chuỗi tối đa 64 ký tự],
  [3], [#db-name("email")], [Địa chỉ email], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [4], [#db-name("password_hash")], [Giá trị băm mật khẩu đăng ký], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [5], [#db-name("full_name")], [Họ tên đầy đủ], [#text("VARCHAR(200)")], [#db-name("NOT NULL")], [Chuỗi tối đa 200 ký tự],
  [6], [#db-name("gender")], [Thông tin giới tính], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [7], [#db-name("phone")], [Số điện thoại nhà tuyển dụng], [#text("VARCHAR(20)")], [#db-name("NOT NULL")], [Chuỗi tối đa 20 ký tự],
  [8], [#db-name("company_name")], [Tên công ty được ghi nhận], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [9], [#db-name("work_address")], [Địa chỉ làm việc], [#text("VARCHAR(1000)")], [#db-name("NOT NULL")], [Chuỗi tối đa 1000 ký tự],
  [10], [#db-name("email_secret_hash")], [Giá trị băm mã xác minh email], [#text("VARCHAR(64)")], [#db-name("NOT NULL")], [Chuỗi tối đa 64 ký tự],
  [11], [#db-name("email_expires_at")], [Thời điểm mã xác minh email hết hạn], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [12], [#db-name("email_sent_at")], [Thời điểm gửi mã xác minh email], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [13], [#db-name("promoted_user_id")], [Tài khoản được tạo từ hồ sơ đăng ký], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [14], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [15], [#db-name("version")], [Phiên bản bản ghi phục vụ kiểm soát cập nhật đồng thời], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
)

#dictionary-table("employer_profiles",
  [1], [#db-name("user_id")], [Tài khoản người dùng liên quan], [#text("BIGINT")], [#db-name("PK; NOT NULL; FK")], [Số nguyên 64 bit; không trùng; tham chiếu hợp lệ],
  [2], [#db-name("applicant")], [Cờ nhà tuyển dụng là người đăng ký], [#text("BOOLEAN")], [#db-name("NOT NULL")], [true hoặc false],
  [3], [#db-name("full_name")], [Họ tên đầy đủ], [#text("VARCHAR(200)")], [#db-name("NOT NULL")], [Chuỗi tối đa 200 ký tự],
  [4], [#db-name("gender")], [Thông tin giới tính], [#text("VARCHAR(30)")], [#db-name("NULL")], [Chuỗi tối đa 30 ký tự],
  [5], [#db-name("email_verified_at")], [Thời điểm xác minh email], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [6], [#db-name("phone")], [Số điện thoại nhà tuyển dụng], [#text("VARCHAR(20)")], [#db-name("NULL")], [Chuỗi tối đa 20 ký tự],
  [7], [#db-name("phone_verified_at")], [Thời điểm xác minh số điện thoại], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [8], [#db-name("company_name")], [Tên công ty được ghi nhận], [#text("VARCHAR(255)")], [#db-name("NULL")], [Chuỗi tối đa 255 ký tự],
  [9], [#db-name("work_address")], [Địa chỉ làm việc], [#text("VARCHAR(1000)")], [#db-name("NULL")], [Chuỗi tối đa 1000 ký tự],
  [10], [#db-name("email_secret_hash")], [Giá trị băm mã xác minh email], [#text("VARCHAR(64)")], [#db-name("NULL")], [Chuỗi tối đa 64 ký tự],
  [11], [#db-name("email_expires_at")], [Thời điểm mã xác minh email hết hạn], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [12], [#db-name("email_sent_at")], [Thời điểm gửi mã xác minh email], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [13], [#db-name("phone_secret_hash")], [Giá trị băm mã xác minh điện thoại], [#text("VARCHAR(64)")], [#db-name("NULL")], [Chuỗi tối đa 64 ký tự],
  [14], [#db-name("phone_expires_at")], [Thời điểm mã xác minh điện thoại hết hạn], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [15], [#db-name("phone_sent_at")], [Thời điểm gửi mã xác minh điện thoại], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [16], [#db-name("phone_failures")], [Số lần xác minh điện thoại thất bại], [#text("INTEGER")], [#db-name("NOT NULL")], [Số nguyên 32 bit],
  [17], [#db-name("phone_delivered")], [Cờ mã xác minh điện thoại đã được gửi], [#text("BOOLEAN")], [#db-name("NOT NULL")], [true hoặc false],
  [18], [#db-name("version")], [Phiên bản bản ghi phục vụ kiểm soát cập nhật đồng thời], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
  [19], [#db-name("email_challenge_email")], [Địa chỉ email đang được yêu cầu xác minh], [#text("VARCHAR(255)")], [#db-name("NULL")], [Chuỗi tối đa 255 ký tự],
  [20], [#db-name("email_verified_email")], [Địa chỉ email đã được xác minh], [#text("VARCHAR(255)")], [#db-name("NULL")], [Chuỗi tối đa 255 ký tự],
)

#dictionary-table("company_verification_documents",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("UUID")], [#db-name("PK; NOT NULL")], [Định dạng UUID; không trùng],
  [2], [#db-name("uploader_id")], [Tài khoản tải tài liệu lên], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("filename")], [Tên tệp tài liệu hoặc bằng chứng], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [4], [#db-name("media_type")], [Kiểu nội dung tài liệu], [#text("VARCHAR(100)")], [#db-name("NOT NULL")], [Chuỗi tối đa 100 ký tự],
  [5], [#db-name("content_hash")], [Giá trị băm nội dung tệp], [#text("VARCHAR(64)")], [#db-name("NOT NULL")], [Chuỗi tối đa 64 ký tự],
  [6], [#db-name("content")], [Dữ liệu nhị phân của tài liệu xác minh], [#text("BYTEA")], [#db-name("NOT NULL")], [Dữ liệu nhị phân],
  [7], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
)

#dictionary-table("company_verification_attempts",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("UUID")], [#db-name("PK; NOT NULL")], [Định dạng UUID; không trùng],
  [2], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("submitter_id")], [Tài khoản nộp hồ sơ xác minh], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [4], [#db-name("company_name")], [Tên công ty được ghi nhận], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [5], [#db-name("tax_code")], [Mã số thuế công ty], [#text("VARCHAR(50)")], [#db-name("NOT NULL")], [Chuỗi tối đa 50 ký tự],
  [6], [#db-name("work_address")], [Địa chỉ làm việc], [#text("VARCHAR(1000)")], [#db-name("NOT NULL")], [Chuỗi tối đa 1000 ký tự],
  [7], [#db-name("submitter_position")], [Chức vụ của người nộp hồ sơ], [#text("VARCHAR(200)")], [#db-name("NOT NULL")], [Chuỗi tối đa 200 ký tự],
  [8], [#db-name("representation")], [Thông tin tư cách đại diện công ty], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [9], [#db-name("declaration_text")], [Nội dung cam kết của người nộp], [#text("TEXT")], [#db-name("NOT NULL")], [Văn bản],
  [10], [#db-name("declaration_version")], [Phiên bản nội dung cam kết], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [11], [#db-name("document_id")], [Tài liệu chứng minh kèm hồ sơ], [#text("UUID")], [#db-name("NOT NULL; FK")], [Định dạng UUID; tham chiếu hợp lệ],
  [12], [#db-name("submitted_at")], [Thời điểm gửi hồ sơ hoặc phiên bản để xét duyệt], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [13], [#db-name("outcome")], [Kết quả xử lý], [#text("VARCHAR(30)")], [#db-name("NULL")], [Chuỗi tối đa 30 ký tự],
  [14], [#db-name("rejection_reason")], [Lý do từ chối], [#text("TEXT")], [#db-name("NULL")], [Văn bản],
  [15], [#db-name("reviewer_id")], [Tài khoản xét duyệt hồ sơ xác minh], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [16], [#db-name("reviewed_at")], [Thời điểm xét duyệt], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [17], [#db-name("version")], [Phiên bản bản ghi phục vụ kiểm soát cập nhật đồng thời], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
)

#dictionary-table("company_decision_deliveries",
  [1], [#db-name("id")], [Định danh hồ sơ xác minh cần gửi kết quả], [#text("UUID")], [#db-name("PK; NOT NULL; FK")], [Định dạng UUID; không trùng; tham chiếu hợp lệ],
  [2], [#db-name("recipient_email")], [Email nhận kết quả xác minh công ty], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [3], [#db-name("company_name")], [Tên công ty được ghi nhận], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [4], [#db-name("outcome")], [Kết quả xử lý], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [5], [#db-name("rejection_reason")], [Lý do từ chối], [#text("TEXT")], [#db-name("NULL")], [Văn bản],
  [6], [#db-name("attempts")], [Số lần thử gửi kết quả], [#text("INTEGER")], [#db-name("NOT NULL")], [Số nguyên 32 bit],
  [7], [#db-name("next_attempt_at")], [Thời điểm thử lại tiếp theo], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [8], [#db-name("delivered_at")], [Thời điểm gửi thành công], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [9], [#db-name("version")], [Phiên bản bản ghi phục vụ kiểm soát cập nhật đồng thời], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
)

#dictionary-table("job_postings",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL; FK")], [Số nguyên 64 bit; không trùng; tham chiếu hợp lệ],
  [2], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("creator_user_id")], [Tài khoản tạo tin hoặc phiên bản], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [4], [#db-name("status")], [Trạng thái tin tuyển dụng], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [5], [#db-name("owner_responsible")], [Cờ chủ sở hữu chịu trách nhiệm tin tuyển dụng], [#text("BOOLEAN")], [#db-name("NOT NULL")], [true hoặc false],
  [6], [#db-name("published_revision_id")], [Phiên bản tin tuyển dụng đang công khai], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [7], [#db-name("approved_deadline")], [Hạn tuyển dụng đã được phê duyệt], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [8], [#db-name("version")], [Phiên bản bản ghi phục vụ kiểm soát cập nhật đồng thời], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
  [9], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [10], [#db-name("updated_at")], [Thời điểm cập nhật bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [11], [#db-name("closed_at")], [Thời điểm đóng tin tuyển dụng], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [12], [#db-name("expired_at")], [Thời điểm tin tuyển dụng hết hạn], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [13], [#db-name("staff_suspended")], [Cờ tin bị nhân viên quản trị tạm dừng], [#text("BOOLEAN")], [#db-name("NOT NULL")], [true hoặc false],
)
#block[
#set text(size: 9pt)
#set par(justify: false)
#db-name("UNIQUE (id, company_id)") #linebreak()
]

#dictionary-table("job_posting_revisions",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("job_id")], [Tin tuyển dụng liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("revision_number")], [Số thứ tự phiên bản tin tuyển dụng], [#text("INTEGER")], [#db-name("NOT NULL")], [Số nguyên 32 bit],
  [4], [#db-name("source_revision_id")], [Phiên bản nguồn dùng để tạo bản chỉnh sửa], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [5], [#db-name("content")], [Nội dung tin tuyển dụng của phiên bản], [#text("JSONB")], [#db-name("NOT NULL")], [Dữ liệu JSON hợp lệ],
  [6], [#db-name("state")], [Trạng thái phiên bản tin tuyển dụng], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [7], [#db-name("creator_user_id")], [Tài khoản tạo tin hoặc phiên bản], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [8], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [9], [#db-name("submitter_user_id")], [Tài khoản gửi phiên bản để xét duyệt], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [10], [#db-name("submitted_at")], [Thời điểm gửi hồ sơ hoặc phiên bản để xét duyệt], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [11], [#db-name("reviewer_user_id")], [Tài khoản xét duyệt], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [12], [#db-name("decided_at")], [Thời điểm ghi nhận quyết định], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [13], [#db-name("rejection_reason")], [Lý do từ chối], [#text("TEXT")], [#db-name("NULL")], [Văn bản],
  [14], [#db-name("withdrawer_user_id")], [Tài khoản rút phiên bản khỏi xét duyệt], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [15], [#db-name("withdrawn_at")], [Thời điểm rút phiên bản], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [16], [#db-name("version")], [Phiên bản bản ghi phục vụ kiểm soát cập nhật đồng thời], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
)
#block[
#set text(size: 9pt)
#set par(justify: false)
#db-name("UNIQUE (job_id, revision_number)") #linebreak()
#db-name("UNIQUE (id, job_id)") #linebreak()
]

#dictionary-table("job_assignments",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("job_id")], [Tin tuyển dụng liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [4], [#db-name("membership_id")], [Tư cách thành viên công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [5], [#db-name("membership_joined_at")], [Mốc bắt đầu tư cách thành viên khi phân công], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [6], [#db-name("assigned_by_user_id")], [Tài khoản thực hiện phân công], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [7], [#db-name("assigned_at")], [Thời điểm phân công], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [8], [#db-name("ended_at")], [Thời điểm kết thúc hiệu lực], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [9], [#db-name("ended_by_user_id")], [Tài khoản kết thúc hiệu lực], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [10], [#db-name("end_reason")], [Lý do kết thúc hiệu lực], [#text("VARCHAR(50)")], [#db-name("NULL")], [Chuỗi tối đa 50 ký tự],
)
#block[
#set text(size: 9pt)
#set par(justify: false)
]

#dictionary-table("job_audit_events",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("job_id")], [Tin tuyển dụng liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [4], [#db-name("revision_id")], [Phiên bản tin tuyển dụng liên quan], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [5], [#db-name("membership_id")], [Tư cách thành viên công ty liên quan], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [6], [#db-name("actor_user_id")], [Tài khoản thực hiện sự kiện], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [7], [#db-name("event_type")], [Loại sự kiện], [#text("VARCHAR(60)")], [#db-name("NOT NULL")], [Chuỗi tối đa 60 ký tự],
  [8], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [9], [#db-name("facts")], [Dữ kiện nghiệp vụ của sự kiện], [#text("JSONB")], [#db-name("NOT NULL")], [Dữ liệu JSON hợp lệ],
)
#block[
#set text(size: 9pt)
#set par(justify: false)
]

#dictionary-table("user_email_verification",
  [1], [#db-name("user_id")], [Tài khoản người dùng liên quan], [#text("BIGINT")], [#db-name("PK; NOT NULL; FK")], [Số nguyên 64 bit; không trùng; tham chiếu hợp lệ],
  [2], [#db-name("email")], [Địa chỉ email], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [3], [#db-name("secret_hash")], [Giá trị băm của mã bí mật], [#text("VARCHAR(64)")], [#db-name("NULL")], [Chuỗi tối đa 64 ký tự],
  [4], [#db-name("issued_at")], [Thời điểm cấp mã hoặc lời mời], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [5], [#db-name("expires_at")], [Thời điểm hết hạn], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [6], [#db-name("consumed_at")], [Thời điểm mã xác minh được sử dụng], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [7], [#db-name("failed_attempts")], [Số lần xác minh thất bại], [#text("INTEGER")], [#db-name("NOT NULL")], [Số nguyên 32 bit],
)

#dictionary-table("applications",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("UUID")], [#db-name("PK; NOT NULL")], [Định dạng UUID; không trùng],
  [2], [#db-name("candidate_id")], [Hồ sơ ứng viên liên quan], [#text("UUID")], [#db-name("NOT NULL; FK")], [Định dạng UUID; tham chiếu hợp lệ],
  [3], [#db-name("job_id")], [Tin tuyển dụng liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [4], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [5], [#db-name("submitted_revision_id")], [Phiên bản tin tại thời điểm ứng tuyển], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [6], [#db-name("status")], [Trạng thái hồ sơ ứng tuyển], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [7], [#db-name("version")], [Phiên bản bản ghi phục vụ kiểm soát cập nhật đồng thời], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
  [8], [#db-name("applied_at")], [Thời điểm nộp hồ sơ ứng tuyển], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [9], [#db-name("updated_at")], [Thời điểm cập nhật bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [10], [#db-name("status_changed_at")], [Thời điểm thay đổi trạng thái hồ sơ], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
)
#block[
#set text(size: 9pt)
#set par(justify: false)
#db-name("UNIQUE (candidate_id, job_id)") #linebreak()
]

#dictionary-table("application_snapshots",
  [1], [#db-name("application_id")], [Hồ sơ ứng tuyển liên quan], [#text("UUID")], [#db-name("PK; NOT NULL; FK")], [Định dạng UUID; không trùng; tham chiếu hợp lệ],
  [2], [#db-name("full_name")], [Họ tên ứng viên tại thời điểm ứng tuyển], [#text("VARCHAR(150)")], [#db-name("NOT NULL")], [Chuỗi tối đa 150 ký tự],
  [3], [#db-name("email")], [Email ứng viên tại thời điểm ứng tuyển], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [4], [#db-name("phone_number")], [Số điện thoại ứng viên tại thời điểm ứng tuyển], [#text("VARCHAR(10)")], [#db-name("NOT NULL")], [Chuỗi tối đa 10 ký tự],
  [5], [#db-name("cover_letter")], [Thư giới thiệu khi ứng tuyển], [#text("VARCHAR(1000)")], [#db-name("NULL")], [Chuỗi tối đa 1000 ký tự],
  [6], [#db-name("job_title")], [Tiêu đề tin tuyển dụng tại thời điểm chụp dữ liệu], [#text("VARCHAR(200)")], [#db-name("NOT NULL")], [Chuỗi tối đa 200 ký tự],
  [7], [#db-name("company_name")], [Tên công ty được ghi nhận], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [8], [#db-name("source_cv_id")], [Định danh CV nguồn được ghi nhận trong bản chụp], [#text("UUID")], [#db-name("NULL")], [Định dạng UUID],
  [9], [#db-name("cv_storage_key")], [Khóa tệp CV trong kho lưu trữ], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [10], [#db-name("cv_storage_provider")], [Nhà cung cấp lưu trữ CV], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [11], [#db-name("cv_file_name")], [Tên tệp CV trong bản chụp], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [12], [#db-name("cv_content_type")], [Kiểu nội dung tệp CV trong bản chụp], [#text("VARCHAR(100)")], [#db-name("NOT NULL")], [Chuỗi tối đa 100 ký tự],
  [13], [#db-name("cv_file_size")], [Kích thước tệp CV trong bản chụp], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
  [14], [#db-name("snapshot_schema_version")], [Phiên bản cấu trúc dữ liệu bản chụp], [#text("INTEGER")], [#db-name("NOT NULL")], [Số nguyên 32 bit],
  [15], [#db-name("captured_at")], [Thời điểm chụp dữ liệu hồ sơ], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [16], [#db-name("job_location")], [Địa điểm làm việc được ghi nhận trong bản chụp], [#text("VARCHAR(1000)")], [#db-name("NULL")], [Chuỗi tối đa 1000 ký tự],
  [17], [#db-name("work_mode")], [Hình thức làm việc trong bản chụp], [#text("VARCHAR(30)")], [#db-name("NULL")], [Chuỗi tối đa 30 ký tự],
  [18], [#db-name("job_deadline")], [Hạn tuyển dụng trong bản chụp], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [19], [#db-name("cv_storage_mode")], [Chế độ lưu trữ CV của bản chụp], [#text("VARCHAR(20)")], [#db-name("NOT NULL")], [Chuỗi tối đa 20 ký tự],
  [20], [#db-name("cv_purged_at")], [Thời điểm xóa nội dung CV của bản chụp], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
)

#dictionary-table("account_bans",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("user_id")], [Tài khoản người dùng liên quan], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [4], [#db-name("reason")], [Lý do thực hiện thao tác], [#text("VARCHAR(2000)")], [#db-name("NOT NULL")], [Chuỗi tối đa 2000 ký tự],
  [5], [#db-name("started_at")], [Thời điểm bắt đầu đình chỉ], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [6], [#db-name("expires_at")], [Thời điểm hết hạn], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [7], [#db-name("created_by")], [Tài khoản tạo quyết định đình chỉ], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [8], [#db-name("ended_at")], [Thời điểm kết thúc hiệu lực], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [9], [#db-name("ended_by")], [Tài khoản kết thúc quyết định đình chỉ], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [10], [#db-name("end_reason")], [Lý do kết thúc hiệu lực], [#text("VARCHAR(2000)")], [#db-name("NULL")], [Chuỗi tối đa 2000 ký tự],
)

#dictionary-table("account_action_proofs",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("user_id")], [Tài khoản người dùng liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("purpose")], [Mục đích xác minh thao tác tài khoản], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [4], [#db-name("email")], [Địa chỉ email], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [5], [#db-name("secret_hash")], [Giá trị băm của mã bí mật], [#text("VARCHAR(64)")], [#db-name("NULL")], [Chuỗi tối đa 64 ký tự],
  [6], [#db-name("issued_at")], [Thời điểm cấp mã hoặc lời mời], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [7], [#db-name("expires_at")], [Thời điểm hết hạn], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [8], [#db-name("failed_attempts")], [Số lần xác minh thất bại], [#text("INTEGER")], [#db-name("NOT NULL")], [Số nguyên 32 bit],
)
#block[
#set text(size: 9pt)
#set par(justify: false)
#db-name("UNIQUE (user_id, purpose)") #linebreak()
]

#dictionary-table("account_deletion_requests",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("user_id")], [Tài khoản người dùng liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("requested_at")], [Thời điểm gửi yêu cầu xóa tài khoản], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [4], [#db-name("cancelled_at")], [Thời điểm hủy yêu cầu xóa tài khoản], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
)

#dictionary-table("user_reports",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("reporter_id")], [Tài khoản gửi báo cáo vi phạm], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("target_type")], [Loại đối tượng được tác động], [#text("VARCHAR(20)")], [#db-name("NOT NULL")], [Chuỗi tối đa 20 ký tự],
  [4], [#db-name("target_id")], [Định danh đối tượng theo loại đối tượng], [#text("VARCHAR(36)")], [#db-name("NOT NULL")], [Chuỗi tối đa 36 ký tự],
  [5], [#db-name("complaint")], [Nội dung phản ánh vi phạm], [#text("TEXT")], [#db-name("NOT NULL")], [Văn bản],
  [6], [#db-name("status")], [Trạng thái xử lý báo cáo vi phạm], [#text("VARCHAR(20)")], [#db-name("NOT NULL")], [Chuỗi tối đa 20 ký tự],
  [7], [#db-name("processing_outcome")], [Kết quả xử lý báo cáo], [#text("TEXT")], [#db-name("NULL")], [Văn bản],
  [8], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
)

#dictionary-table("user_report_evidence",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("UUID")], [#db-name("PK; NOT NULL")], [Định dạng UUID; không trùng],
  [2], [#db-name("report_id")], [Báo cáo vi phạm liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("filename")], [Tên tệp tài liệu hoặc bằng chứng], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [4], [#db-name("content_type")], [Kiểu nội dung của tệp], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [5], [#db-name("size_bytes")], [Kích thước bằng chứng tính bằng byte], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
  [6], [#db-name("content_hash")], [Giá trị băm nội dung tệp], [#text("VARCHAR(64)")], [#db-name("NOT NULL")], [Chuỗi tối đa 64 ký tự],
  [7], [#db-name("content")], [Dữ liệu nhị phân của bằng chứng vi phạm], [#text("BYTEA")], [#db-name("NULL")], [Dữ liệu nhị phân],
)
#block[
#set text(size: 9pt)
#set par(justify: false)
#db-name("UNIQUE (report_id, content_hash)") #linebreak()
]

#dictionary-table("application_status_history",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("application_id")], [Hồ sơ ứng tuyển liên quan], [#text("UUID")], [#db-name("NOT NULL; FK")], [Định dạng UUID; tham chiếu hợp lệ],
  [3], [#db-name("from_status")], [Trạng thái hồ sơ trước thay đổi], [#text("VARCHAR(30)")], [#db-name("NULL")], [Chuỗi tối đa 30 ký tự],
  [4], [#db-name("to_status")], [Trạng thái hồ sơ sau thay đổi], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [5], [#db-name("actor_user_id")], [Tài khoản thực hiện sự kiện], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [6], [#db-name("occurred_at")], [Thời điểm phát sinh thay đổi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [7], [#db-name("rejection_reason")], [Lý do từ chối], [#text("VARCHAR(40)")], [#db-name("NULL")], [Chuỗi tối đa 40 ký tự],
  [8], [#db-name("internal_explanation")], [Giải thích nội bộ về quyết định], [#text("VARCHAR(1000)")], [#db-name("NULL")], [Chuỗi tối đa 1000 ký tự],
  [9], [#db-name("candidate_feedback")], [Nội dung phản hồi dành cho ứng viên], [#text("VARCHAR(1000)")], [#db-name("NULL")], [Chuỗi tối đa 1000 ký tự],
)

#dictionary-table("notification_inbox",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("source_event_id")], [Sự kiện nguồn tạo thông báo trong hộp thư], [#text("UUID")], [#db-name("NOT NULL; UNIQUE; FK")], [Định dạng UUID; không trùng; tham chiếu hợp lệ],
  [3], [#db-name("recipient_user_id")], [Tài khoản nhận thông báo], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [4], [#db-name("event_type")], [Loại sự kiện], [#text("VARCHAR(50)")], [#db-name("NOT NULL")], [Chuỗi tối đa 50 ký tự],
  [5], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [6], [#db-name("company_name")], [Tên công ty được ghi nhận], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [7], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [8], [#db-name("read_at")], [Thời điểm đọc thông báo], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [9], [#db-name("job_id")], [Tin tuyển dụng liên quan], [#text("BIGINT")], [#db-name("NULL; FK; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [10], [#db-name("revision_id")], [Phiên bản tin tuyển dụng liên quan], [#text("BIGINT")], [#db-name("NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [11], [#db-name("application_id")], [Hồ sơ ứng tuyển liên quan], [#text("UUID")], [#db-name("NULL; FK")], [Định dạng UUID; tham chiếu hợp lệ],
  [12], [#db-name("candidate_feedback")], [Nội dung phản hồi dành cho ứng viên], [#text("VARCHAR(1000)")], [#db-name("NULL")], [Chuỗi tối đa 1000 ký tự],
  [13], [#db-name("category")], [Nhóm thông báo], [#text("VARCHAR(50)")], [#db-name("NOT NULL")], [Chuỗi tối đa 50 ký tự],
  [14], [#db-name("title")], [Tiêu đề thông báo], [#text("VARCHAR(200)")], [#db-name("NULL")], [Chuỗi tối đa 200 ký tự],
  [15], [#db-name("body")], [Nội dung thông báo], [#text("TEXT")], [#db-name("NULL")], [Văn bản],
  [16], [#db-name("action_href")], [Đường dẫn thao tác từ thông báo], [#text("VARCHAR(1024)")], [#db-name("NULL")], [Chuỗi tối đa 1024 ký tự],
  [17], [#db-name("actor_user_id")], [Tài khoản thực hiện sự kiện], [#text("BIGINT")], [#db-name("NULL")], [Số nguyên 64 bit],
  [18], [#db-name("actor_name")], [Tên tác nhân được ghi nhận trong thông báo], [#text("VARCHAR(255)")], [#db-name("NULL")], [Chuỗi tối đa 255 ký tự],
  [19], [#db-name("audience")], [Nhóm đối tượng nhận thông báo], [#text("VARCHAR(20)")], [#db-name("NOT NULL")], [Chuỗi tối đa 20 ký tự],
)
#block[
#set text(size: 9pt)
#set par(justify: false)
]

#dictionary-table("jd_scan_runs",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("input_hash")], [Giá trị băm dữ liệu đầu vào quét JD], [#text("VARCHAR(64)")], [#db-name("NOT NULL")], [Chuỗi tối đa 64 ký tự],
  [4], [#db-name("input_content")], [Nội dung đầu vào quét JD], [#text("JSONB")], [#db-name("NOT NULL")], [Dữ liệu JSON hợp lệ],
  [5], [#db-name("analysis_text")], [Văn bản phục vụ phân tích JD], [#text("TEXT")], [#db-name("NOT NULL")], [Văn bản],
  [6], [#db-name("profile")], [Cấu hình phân tích JD], [#text("VARCHAR(100)")], [#db-name("NOT NULL")], [Chuỗi tối đa 100 ký tự],
  [7], [#db-name("legal_snapshot")], [Định danh phiên bản dữ liệu pháp lý sử dụng], [#text("VARCHAR(100)")], [#db-name("NOT NULL")], [Chuỗi tối đa 100 ký tự],
  [8], [#db-name("mode")], [Chế độ quét JD], [#text("VARCHAR(10)")], [#db-name("NOT NULL")], [Chuỗi tối đa 10 ký tự],
  [9], [#db-name("as_of_date")], [Ngày tham chiếu của phiên quét], [#text("DATE")], [#db-name("NOT NULL")], [Ngày hợp lệ],
  [10], [#db-name("status")], [Trạng thái xử lý lượt quét JD], [#text("VARCHAR(20)")], [#db-name("NOT NULL")], [Chuỗi tối đa 20 ký tự],
  [11], [#db-name("report")], [Báo cáo kết quả phân tích JD], [#text("JSONB")], [#db-name("NULL")], [Dữ liệu JSON hợp lệ],
  [12], [#db-name("attempt_count")], [Số lần thử xử lý hoặc gửi], [#text("INTEGER")], [#db-name("NOT NULL")], [Số nguyên 32 bit],
  [13], [#db-name("available_at")], [Thời điểm tác vụ quét sẵn sàng xử lý], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [14], [#db-name("lease_token")], [Mã xác nhận quyền xử lý tác vụ tạm thời], [#text("UUID")], [#db-name("NULL")], [Định dạng UUID],
  [15], [#db-name("lease_until")], [Thời điểm hết quyền xử lý tác vụ tạm thời], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [16], [#db-name("failure_code")], [Mã lỗi xử lý tác vụ], [#text("VARCHAR(50)")], [#db-name("NULL")], [Chuỗi tối đa 50 ký tự],
  [17], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [18], [#db-name("finished_at")], [Thời điểm hoàn tất xử lý], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
)
#block[
#set text(size: 9pt)
#set par(justify: false)
#db-name("UNIQUE (company_id, input_hash, profile, legal_snapshot, mode, as_of_date)") #linebreak()
#db-name("UNIQUE (id, company_id)") #linebreak()
]

#dictionary-table("jd_revision_scans",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("job_id")], [Tin tuyển dụng liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [4], [#db-name("revision_id")], [Phiên bản tin tuyển dụng liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [5], [#db-name("revision_version")], [Phiên bản bản ghi tin tại lúc yêu cầu quét], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
  [6], [#db-name("scan_run_id")], [Lượt quét JD liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [7], [#db-name("requested_by")], [Tài khoản yêu cầu quét JD], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [8], [#db-name("created_at")], [Thời điểm tạo bản ghi], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
)
#block[
#set text(size: 9pt)
#set par(justify: false)
#db-name("UNIQUE (revision_id, revision_version, scan_run_id)") #linebreak()
]

#dictionary-table("jd_scan_attempts",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("BIGINT")], [#db-name("PK; Tự tăng; NOT NULL")], [Số nguyên 64 bit; không trùng],
  [2], [#db-name("scan_run_id")], [Lượt quét JD liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [3], [#db-name("claim_token")], [Mã xác nhận lần nhận xử lý tác vụ], [#text("UUID")], [#db-name("NOT NULL; UNIQUE")], [Định dạng UUID; không trùng],
  [4], [#db-name("attempt_number")], [Số thứ tự lần thử quét], [#text("INTEGER")], [#db-name("NOT NULL")], [Số nguyên 32 bit],
  [5], [#db-name("started_at")], [Thời điểm bắt đầu lần thử quét], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [6], [#db-name("finished_at")], [Thời điểm hoàn tất xử lý], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [7], [#db-name("outcome")], [Kết quả xử lý], [#text("VARCHAR(30)")], [#db-name("NULL")], [Chuỗi tối đa 30 ký tự],
  [8], [#db-name("duration_ms")], [Thời gian xử lý tính bằng mili giây], [#text("BIGINT")], [#db-name("NULL")], [Số nguyên 64 bit],
)
#block[
#set text(size: 9pt)
#set par(justify: false)
#db-name("UNIQUE (scan_run_id, attempt_number)") #linebreak()
]

#dictionary-table("candidate_cv_access_grants",
  [1], [#db-name("id")], [Định danh bản ghi], [#text("UUID")], [#db-name("PK; NOT NULL")], [Định dạng UUID; không trùng],
  [2], [#db-name("application_id")], [Hồ sơ ứng tuyển liên quan], [#text("UUID")], [#db-name("NOT NULL; FK")], [Định dạng UUID; tham chiếu hợp lệ],
  [3], [#db-name("cv_id")], [CV liên quan đến quyền truy cập], [#text("UUID")], [#db-name("NULL; FK")], [Định dạng UUID; tham chiếu hợp lệ],
  [4], [#db-name("candidate_id")], [Hồ sơ ứng viên liên quan], [#text("UUID")], [#db-name("NOT NULL; FK")], [Định dạng UUID; tham chiếu hợp lệ],
  [5], [#db-name("company_id")], [Công ty liên quan], [#text("BIGINT")], [#db-name("NOT NULL; FK")], [Số nguyên 64 bit; tham chiếu hợp lệ],
  [6], [#db-name("scope")], [Phạm vi quyền truy cập CV], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [7], [#db-name("storage_provider")], [Nhà cung cấp lưu trữ tệp], [#text("VARCHAR(30)")], [#db-name("NOT NULL")], [Chuỗi tối đa 30 ký tự],
  [8], [#db-name("storage_key")], [Khóa tệp trong kho lưu trữ], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [9], [#db-name("resource_type")], [Loại tài nguyên lưu trữ], [#text("VARCHAR(20)")], [#db-name("NOT NULL")], [Chuỗi tối đa 20 ký tự],
  [10], [#db-name("file_name")], [Tên tệp], [#text("VARCHAR(255)")], [#db-name("NOT NULL")], [Chuỗi tối đa 255 ký tự],
  [11], [#db-name("content_type")], [Kiểu nội dung của tệp], [#text("VARCHAR(100)")], [#db-name("NOT NULL")], [Chuỗi tối đa 100 ký tự],
  [12], [#db-name("file_size")], [Kích thước tệp], [#text("BIGINT")], [#db-name("NOT NULL")], [Số nguyên 64 bit],
  [13], [#db-name("granted_at")], [Thời điểm cấp quyền truy cập CV], [#text("TIMESTAMPTZ")], [#db-name("NOT NULL")], [Ngày giờ có múi giờ],
  [14], [#db-name("expires_at")], [Thời điểm hết hạn], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [15], [#db-name("revoked_at")], [Thời điểm thu hồi], [#text("TIMESTAMPTZ")], [#db-name("NULL")], [Ngày giờ có múi giờ],
  [16], [#db-name("revoked_reason")], [Lý do thu hồi quyền truy cập CV], [#text("VARCHAR(30)")], [#db-name("NULL")], [Chuỗi tối đa 30 ký tự],
  [17], [#db-name("epoch")], [Thế hệ quyền truy cập của hồ sơ ứng tuyển], [#text("INTEGER")], [#db-name("NOT NULL")], [Số nguyên 32 bit],
)
#block[
#set text(size: 9pt)
#set par(justify: false)
#db-name("UNIQUE (application_id, epoch)") #linebreak()
]
