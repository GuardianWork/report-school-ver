// ============================================================
//  Template / cấu hình chung cho báo cáo đồ án tốt nghiệp
//  - Cấu hình font, trang, heading, đánh số hình & bảng
//  - Các hàm tiện ích: front-heading, hinh(), bang()
// ============================================================

// ---- Hàm khởi tạo cấu hình toàn tài liệu ----
#let baocao(
  tieude: "Báo cáo",
  body,
) = {
  // ----- Cấu hình trang -----
  set page(
    paper: "a4",
    margin: (top: 2.5cm, bottom: 2.8cm, left: 3cm, right: 2cm),
    numbering: "1",
    number-align: center,
    header-ascent: 40%,
    footer-descent: 25%,
  )

  // ----- Cấu hình chữ -----
  set text(
    // "Times New Roman" nếu máy có; nếu không sẽ fallback sang Liberation Serif / Nimbus Roman (giống Times)
    font: ("Times New Roman", "Liberation Serif", "Nimbus Roman"),
    size: 13pt,
    lang: "vi",
  )
  set par(justify: true, leading: 0.9em, first-line-indent: 1.25cm)

  // ----- Heading: đánh số 1.1.1 -----
  set heading(numbering: "1.1.1")

  // Reset bộ đếm hình & bảng ở mỗi chương (heading cấp 1 có đánh số)
  show heading.where(level: 1): it => {
    if it.numbering != none {
      counter(figure.where(kind: image)).update(0)
      counter(figure.where(kind: table)).update(0)
      pagebreak(weak: true)
    }
    set align(center)
    set text(size: 14pt, weight: "bold")
    block(above: 1.2em, below: 1.2em)[
      #if it.numbering != none [
        CHƯƠNG #counter(heading).display(): #upper(it.body)
      ] else [
        #upper(it.body)
      ]
    ]
  }

  // Heading cấp 2 & 3: in đậm, canh trái
  show heading.where(level: 2): set text(size: 13pt, weight: "bold")
  show heading.where(level: 3): set text(size: 13pt, weight: "bold", style: "italic")

  // ----- Hình & bảng: đánh số theo chương "Hình 2.1" -----
  set figure(numbering: (..n) => context {
    let chap = counter(heading).get().first()
    numbering("1.1", chap, ..n.pos())
  })
  show figure.caption: set text(style: "italic")
  set figure.caption(separator: [: ])
  // Chú thích của bảng nằm phía trên
  show figure.where(kind: table): set figure.caption(position: top)

  // Supplement tiếng Việt
  set figure(kind: image, supplement: [Hình])

  body
}

// ============================================================
//  Header & Footer cho phần thân báo cáo
// ============================================================

// Thông tin sinh viên (sửa tại đây nếu cần)
#let svinfo = [Sinh viên 1 - Lớp \ Sinh viên 2 - Lớp \ Sinh viên 3 - Lớp]

// Lấy tên chương hiện tại (heading cấp 1 có đánh số gần nhất tính đến trang này)
#let _chuong-hientai() = context {
  let trang = here().page()
  let dshead = query(heading.where(level: 1))
  let cur = none
  for h in dshead {
    if h.numbering != none and h.location().page() <= trang {
      cur = h
    }
  }
  if cur != none {
    let so = counter(heading).at(cur.location()).first()
    [Chương #so: #cur.body]
  }
}

// Header phần thân: trái = tên đồ án, phải = tên chương; có gạch dưới
#let body-header() = context {
  // Không hiển thị header trên trang bắt đầu chương (giống bản gốc thì bỏ dòng if này)
  set text(size: 11pt, style: "italic")
  grid(
    columns: (1fr, 1fr),
    align(left)[Đồ án tốt nghiệp Đại học],
    align(right)[#_chuong-hientai()],
  )
  v(-0.5em)
  line(length: 100%, stroke: 0.5pt)
}

// Footer phần thân: trái = thông tin sinh viên, phải = số trang; có gạch trên
#let body-footer() = context {
  set text(size: 10pt, style: "italic")
  set par(leading: 0.4em)
  line(length: 100%, stroke: 0.5pt)
  v(0.2em)
  grid(
    columns: (1fr, auto),
    align(left + top)[#svinfo],
    align(right + bottom)[#counter(page).display("1")],
  )
}

// ---- Heading không đánh số dùng cho phần đầu (Lời cảm ơn, Mục lục…) ----
#let frontheading(title) = [
  #heading(numbering: none, outlined: false)[#title]
]

// ---- Tiện ích chèn hình (từ file ảnh thật) ----
#let hinh(path, caption, width: 80%) = figure(
  image(path, width: width),
  caption: caption,
)

// ---- Placeholder hình: dùng khi chưa có file ảnh ----
//      Thay bằng hinh("../images/chapterX/ten.png", [...]) khi có ảnh.
#let hinhph(caption, height: 4cm) = figure(
  rect(
    width: 80%, height: height, stroke: 0.5pt + gray, fill: luma(245),
    inset: 8pt,
  )[#align(center + horizon)[#text(fill: gray)[\[ Ảnh: #caption \]]]],
  caption: caption,
)

// ---- Tiện ích chèn bảng (caption phía trên) ----
#let bang(caption, ..cells) = figure(
  table(..cells),
  caption: caption,
  kind: table,
)
