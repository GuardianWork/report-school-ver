// @source ../main.typ
// ============================================================
//  Bìa báo cáo (trang đầu)
// ============================================================

// Lưu ý: bìa ngoài in trên GIẤY MÀU XANH NƯỚC BIỂN, không dùng bìa kiếng (theo QĐ 922).
#let cover() = {
  set page(
    margin: (top: 2cm, bottom: 2cm, left: 3cm, right: 2cm),
    numbering: none,
    // Tạo khung viền sát viền trang sau khi trừ đi khoảng lề (Trái: 3cm, Khác: 2cm)
    background: place(
      left,
      dx: 3cm,
      dy: 2cm,
      rect(
        width: 100% - 5cm,  // 100% chiều rộng giấy trừ lề trái (3cm) và lề phải (2cm)
        height: 100% - 4cm, // 100% chiều cao giấy trừ lề trên (2cm) và lề dưới (2cm)
        stroke: 0.75pt
      )
    )
  )
  set align(center)
  set par(first-line-indent: 0pt, justify: false)

  v(0.5cm)
  text(size: 14pt, weight: "bold")[BỘ KHOA HỌC VÀ CÔNG NGHỆ]
  v(0.3cm)
  text(size: 16pt, weight: "bold")[HỌC VIỆN CÔNG NGHỆ BƯU CHÍNH VIỄN THÔNG]
  v(0.2cm)
  text(size: 16pt, weight: "bold")[CƠ SỞ TẠI THÀNH PHỐ HỒ CHÍ MINH]
  v(0.2cm)
  line(length: 50%, stroke: (thickness: 1.5pt, dash: "dashed"))

  v(1cm)
  // Logo (đặt file vào images/logo.png nếu có)
  image("images/logo_ptit.png", width: 3cm)
  // rect(width: 3cm, height: 3cm, stroke: 0.5pt)[#align(center + horizon)[LOGO]]

  v(1cm)
  text(size: 36pt, weight: "bold")[BÁO CÁO ĐỊNH KÌ 2]
  v(0.3cm)
  text(size: 36pt, weight: "bold")[ĐỒ ÁN TỐT NGHIỆP]

  v(1cm)
  text(size: 18pt, weight: "bold")[
    Đề tài: "Ứng dụng Trí tuệ Nhân tạo hỗ trợ nhận diện rủi ro pháp lý và tra cứu căn cứ pháp luật lao động trên nền tảng kết nối việc làm."
  ]

  v(1.5cm)
  set align(left)
  pad(left: 0.5cm)[
    #set par(first-line-indent: 0pt)
    #grid(
      columns: 3,
      column-gutter: 0.55cm,
      row-gutter: 0.7em,
      text(weight: "bold")[Người hướng dẫn], [*: ThS. LÊ HÀ THANH*],[],
      
      text(weight: "bold")[Sinh viên 1], [*: HUỲNH MINH THỊNH*],[*MSSV: N22DCCN082*],
      text(weight: "bold")[Lớp ],[*: D22CQCNPM01-N*],[],
      
      text(weight: "bold")[Sinh viên 2], [ *: NGUYỄN PHƯỚC TIẾN*],[*MSSV: N22DCCN085*],
      
      text(weight: "bold")[Lớp], [*: D22CQCNPM01-N*],[],
      
      text(weight: "bold")[Sinh Viên 3], [*: TRƯƠNG THỊ TƯỜNG VY*],[*MSSV: N22DCCN099*],
      text(weight: "bold")[Lớp], [*: D22CQCNPM01-N*],[],
      text(weight: "bold")[Ngành], [*: CÔNG NGHỆ THÔNG TIN*],
    )
  ]

  v(1fr)
  set align(center)
  text(size: 13pt, weight: "bold")[TP. HCM, tháng 10/2026]
  v(0.5cm)
}
