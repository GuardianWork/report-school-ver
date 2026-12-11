// Bìa ngoài và bìa đệm của báo cáo đồ án tốt nghiệp.
// Bìa ngoài in trên giấy màu xanh nước biển, không dùng bìa kiếng.
#let cover() = {
  set page(
    margin: (top: 2.9cm, bottom: 2cm, left: 3.5cm, right: 2.5cm),
    numbering: none,
    background: pad(
      left: 2.5cm,
      right: 1.5cm,
      y: 1.25cm,
      rect(width: 100%, height: 100%, stroke: 0.75pt),
    ),
  )
  set align(center)
  set par(first-line-indent: 0pt, justify: false, spacing: 0pt)

  text(size: 14pt, weight: "bold")[BỘ KHOA HỌC VÀ CÔNG NGHỆ]
  v(0.2cm)
  text(size: 16pt, weight: "bold")[HỌC VIỆN CÔNG NGHỆ BƯU CHÍNH VIỄN THÔNG]
  v(0.65cm)
  line(length: 5.8cm, stroke: (thickness: 1pt, dash: "dashed"))

  v(1.05cm)
  // Bù khoảng trống phía trên chữ ĐỒ ÁN trong hộp dòng.
  block(inset: (bottom: 0.3cm), image("images/Logo PTIT.svg", width: 3.3cm))

  v(1.05cm)
  text(size: 36pt, weight: "bold")[ĐỒ ÁN]
  v(0.5cm)
  text(size: 36pt, weight: "bold")[TỐT NGHIỆP ĐẠI HỌC]

  v(1.15cm)
  align(left)[
    #set text(size: 17pt, weight: "bold")
    #set par(leading: 0.55em)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 0.45em,
      emph[Đề tài:],
      [“Ứng dụng Trí tuệ Nhân tạo hỗ trợ nhận diện rủi~ro pháp lý và tra cứu căn cứ pháp luật lao~động trên nền tảng kết nối việc làm.”],
    )
  ]

  v(1fr)
  move(dy: 0.5cm, align(left)[
    #grid(
      columns: (auto, auto, 1fr),
      column-gutter: 0.3em,
      row-gutter: 0.45em,
      strong[Giáo viên hướng dẫn], strong[:], strong[THS. LÊ HÀ THANH],
      strong[Nhóm sinh viên thực hiện], strong[:], strong[C17],
    )
    #v(0.2cm)
    #grid(
      columns: (1fr, 1fr),
      row-gutter: 0.65em,
      [Mã SV: N22DCCN082], [Họ và tên: HUỲNH MINH THỊNH],
      [Mã SV: N22DCCN085], [Họ và tên: NGUYỄN PHƯỚC TIẾN],
      [Mã SV: N22DCCN099], [Họ và tên: TRƯƠNG THỊ TƯỜNG VY],
    )
  ])

  v(1fr)
  text(size: 13pt, weight: "bold")[TP. HỒ CHÍ MINH, NĂM 2026]
}
