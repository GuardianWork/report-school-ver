#import "../template.typ": *
// @source ../main.typ
// ============================================================
//  PHIẾU GIAO ĐỀ CƯƠNG THỰC TẬP TỐT NGHIỆP (ĐÃ ĐƯỢC PHÊ DUYỆT)
//  - Theo QĐ 922: đặt sau Bìa đệm, TRƯỚC Mục lục, KHÔNG đánh số trang.
//  - Đây là biểu mẫu do giảng viên hướng dẫn giao và ký duyệt.
//    Khi nộp quyển, thay trang này bằng bản scan phiếu đã có chữ ký,
//    ví dụ:  #image("../images/phieu-giao-de-cuong.png", width: 100%)
// ============================================================

#pagebreak(weak: true)

#align(center)[
  #text(size: 13pt, weight: "bold")[HỌC VIỆN CÔNG NGHỆ BƯU CHÍNH VIỄN THÔNG]

  #text(size: 13pt, weight: "bold")[KHOA CÔNG NGHỆ THÔNG TIN]

  #line(length: 30%, stroke: 0.6pt)

  #v(0.8cm)
  #text(size: 15pt, weight: "bold")[PHIẾU GIAO ĐỀ CƯƠNG \ THỰC TẬP TỐT NGHIỆP]
]

#v(0.8cm)

#set par(first-line-indent: 0pt)
#grid(
  columns: (auto, 1fr),
  column-gutter: 0.5cm,
  row-gutter: 0.8em,
  text(weight: "bold")[Tên đề tài],
  [: "Ứng dụng Trí tuệ Nhân tạo hỗ trợ nhận diện rủi ro pháp lý và tra cứu căn cứ pháp luật lao động trên nền tảng kết nối việc làm."],

  text(weight: "bold")[Giảng viên hướng dẫn], [: ThS. Lê Hà Thanh],
  text(weight: "bold")[Nhóm sinh viên thực hiện], [: Huỳnh Minh Thịnh – N22DCCN082],
  [], [Nguyễn Phước Tiến - N22DCCN085],
  [], [Trương Thị Tường Vy - N22DCCN099],
  text(weight: "bold")[Lớp], [: D22CQCNPM01-N],
)

#v(1cm)
*Nội dung đề cương:*
#v(3cm)  // chừa chỗ cho nội dung / bản scan

#v(1fr)
#grid(
  columns: (0.8fr, 1fr),
  align(center)[
    *Giảng viên hướng dẫn* \
    _(Ký và ghi rõ họ tên)_
    #v(2.5cm)
  ],
  align(center)[
    *TP. Hồ Chí Minh, ngày ...tháng ... năm 2026* \
    *Sinh viên thực hiện* \
    _(Ký và ghi rõ họ tên)_
    #v(2.5cm)
  ],
)
