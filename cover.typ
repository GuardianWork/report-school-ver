// ============================================================
//  Bìa báo cáo (trang đầu)
// ============================================================

// Lưu ý: bìa ngoài in trên GIẤY MÀU XANH NƯỚC BIỂN, không dùng bìa kiếng (theo QĐ 922).
#let cover() = {
  set page(
    numbering: none,
    // Khung viền bao quanh trang bìa (theo mẫu QĐ 922), cách mép giấy ~1,25cm
    background: pad(1.25cm, rect(width: 100%, height: 100%, stroke: 0.75pt)),
  )
  set align(center)
  set par(first-line-indent: 0pt, justify: false)

  v(0.5cm)
  text(size: 14pt, weight: "bold")[BỘ KHOA HỌC VÀ CÔNG NGHỆ]
  v(0.3cm)
  text(size: 14pt, weight: "bold")[HỌC VIỆN CÔNG NGHỆ BƯU CHÍNH VIỄN THÔNG]
  v(0.2cm)
  line(length: 30%, stroke: 0.6pt)

  v(1cm)
  // Logo (đặt file vào images/logo.png nếu có)
  image("images/logo_ptit.png", width: 3cm)
  // rect(width: 3cm, height: 3cm, stroke: 0.5pt)[#align(center + horizon)[LOGO]]

  v(1cm)
  text(size: 30pt, weight: "bold")[ĐỒ ÁN]
  v(0.3cm)
  text(size: 26pt, weight: "bold")[TỐT NGHIỆP ĐẠI HỌC]

  v(1cm)
  text(size: 15pt, weight: "bold")[
    Đề tài: "Xây dựng website thương mại điện tử cho giày
    thể thao tích hợp trí tuệ nhân tạo trong khuyến nghị sản phẩm"
  ]

  v(1.5cm)
  set align(left)
  pad(left: 4cm)[
    #set par(first-line-indent: 0pt)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.5cm,
      row-gutter: 0.6em,
      text(weight: "bold")[Người hướng dẫn], [: ThS. NGUYỄN NGỌC DUY],
      text(weight: "bold")[Sinh viên thực hiện], [: Nguyễn Thị Mỹ Duyên – N21DCCN115],
      [], [Vũ Thị Thanh Thúy – N21DCCN186],
      text(weight: "bold")[Lớp], [: D21CQCNPM02-N],
      text(weight: "bold")[Hệ], [: Đại học chính quy],
    )
  ]

  v(1fr)
  set align(center)
  text(size: 14pt, weight: "bold")[TP. HỒ CHÍ MINH, NĂM 2025]
  v(0.5cm)
}
