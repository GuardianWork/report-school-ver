#import "../../template.typ": *

#fig-table(
  [Bảng chi tiết ca sử dụng Đăng ký],
  columns: (auto, 1fr),
  align: (left + horizon, left),
  table.cell(colspan: 2, align: center)[*U1 - Đăng ký*],
  [*Mô tả*], [Đăng ký tài khoản để truy cập vào ứng dụng],
  [*Tác nhân*], [Khách hàng],
  [*Điều kiện trước*], [],
  [*Luồng cơ bản*], [
    1. Truy cập ứng dụng \
    2. Chọn chức năng đăng ký \
    3. Nhập các thông tin: Họ tên, Username, Email, … \
    4. Chọn "Đăng ký" \
    5. Hệ thống tạo mới và hiển thị thông báo đăng ký thành công
  ],
  [*Luồng thay thế*], [5a. Nếu username đã được đăng ký thì báo lỗi],
)
#fig-table(
  [Bảng chi tiết ca sử dụng Đăng ký],
  columns: (auto, auto, auto, 1fr),
  align: (left, left, left, left),
  table.header([*Tên cột*], [*Kiểu dữ liệu*], [*Ràng buộc*], [*Mô tả*]),
  [id], [BIGINT], [PK], [Khóa chính],
  [name], [VARCHAR], [UK], [Tên vai trò],
  [description], [VARCHAR], [], [Mô tả vai trò],
  // … bổ sung các cột còn lại
)
