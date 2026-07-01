#import "../../template.typ": *

#fig-table(
  [Bảng Role],
  columns: (auto, auto, auto, 1fr),
  align: (left, left, left, left),
  table.header([*Tên cột*], [*Kiểu dữ liệu*], [*Ràng buộc*], [*Mô tả*]),
  [id], [BIGINT], [PK], [Khóa chính],
  [name], [VARCHAR], [UK], [Tên vai trò],
  [description], [VARCHAR], [], [Mô tả vai trò],
  // … bổ sung các cột còn lại
)
