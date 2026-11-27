// @source ../main.typ
// ============================================================
//  Bìa báo cáo (trang đầu)
// ============================================================

// Lưu ý: bìa ngoài in trên GIẤY MÀU XANH NƯỚC BIỂN, không dùng bìa kiếng (theo QĐ 922).
#let trang_bia_phu() = {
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
  text(size: 26pt, weight: "bold")[THỰC TẬP TỐT NGHIỆP]

  v(1cm)
  text(size: 15pt, weight: "bold")[
    Đề tài: "Ứng dụng Trí tuệ Nhân tạo hỗ trợ nhận diện rủi ro pháp lý và tra cứu căn cứ pháp luật lao động trên nền tảng kết nối việc làm."
  ]

  v(1.5cm)
  set align(left)
  pad(left: 3.5cm)[
    #set par(first-line-indent: 0pt)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.5cm,
      row-gutter: 0.5em,
      text(weight: "bold")[Người hướng dẫn], [: ThS. Lê Hà Thanh],
      text(weight: "bold")[Sinh viên thực hiện], [: Huỳnh Minh Thịnh – N22DCCN082],
      [], [Nguyễn Phước Tiến - N22DCCN085],
      [], [Trương Thị Tường Vy - N22DCCN099],
      text(weight: "bold")[Lớp], [: D22CQCNPM01-N],
      text(weight: "bold")[Hệ], [: Đại học chính quy],
    )
  ]

  v(1fr)
  set align(center)
  text(size: 14pt, weight: "bold")[TP. HỒ CHÍ MINH, NĂM 2026]
  v(0.5cm)
}
