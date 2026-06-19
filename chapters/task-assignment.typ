#import "../template.typ": *

#pagebreak(weak: true)  // sang trang mới

#frontheading[PHÂN CÔNG NHIỆM VỤ]

#align(center)[
  #table(
    columns: (1fr, 2fr),
    align: (center + horizon, left + horizon),
    table.header(
      [*Họ và tên*], [*Nhiệm vụ*],
    ),
    [Sinh viên 1 \ Lớp],
    [- Nhiệm vụ 1
     - Nhiệm vụ 2
     - ...],

    [Sinh viên 2 \ Lớp],
    [- Nhiệm vụ 1
     - Nhiệm vụ 2
     - ...],

    [Sinh viên 3 \ Lớp],
    [- Nhiệm vụ 1
     - Nhiệm vụ 2
     - ...],
  )
]
