// ============================================================
//  Template / cấu hình chung cho báo cáo đồ án tốt nghiệp
//  - Cấu hình font, trang, heading, đánh số hình & bảng
//  - Các hàm tiện ích: front-heading, fig-image(), fig-table()
// ============================================================

// ---- Hàm khởi tạo cấu hình toàn tài liệu ----
#let report(
  title: "Báo cáo",
  body,
) = {
  // ----- Cấu hình trang (theo QĐ 922: A4, lề top/bottom/right 2cm, left 3cm, header/footer 1cm) -----
  set page(
    paper: "a4",
    margin: (top: 2cm, bottom: 2cm, left: 3cm, right: 2cm),
    numbering: "1",
    number-align: center,
    header-ascent: 1cm,
    footer-descent: 1cm,
  )

  // ----- Cấu hình chữ (Times New Roman, size 13) -----
  set text(
    // "Times New Roman" nếu máy có; nếu không sẽ fallback sang Liberation Serif / Nimbus Roman (giống Times)
    font: ("Times New Roman", "Liberation Serif", "Nimbus Roman"),
    size: 13pt,
    lang: "vi",
  )
  // Justified; line spacing ~1,1–1,2; spacing before/after đoạn ~3pt (tổng ~6pt)
  // Thụt đầu dòng 1 cm cho mọi đoạn văn (kể cả đoạn ngay sau đề mục), theo Mẫu 8/9.
  set par(
    justify: true,
    leading: 0.65em,
    spacing: 6pt,
    first-line-indent: (amount: 1cm, all: true),
  )
  // Danh sách, bảng và chú thích hình/bảng không thụt đầu dòng (theo mẫu)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show table: set par(first-line-indent: 0pt)
  show figure.caption: set par(first-line-indent: 0pt)

  // ----- Heading: đánh số 1 / 1.1 / 1.1.1 / 1.1.1.a (theo ví dụ trong mẫu) -----
  // Ba cấp đầu dùng số; cấp 4 dùng chữ cái a, b, c…; cấp sâu hơn tiếp tục bằng số.
  set heading(numbering: (..n) => {
    let p = n.pos()
    let parts = ()
    for (i, v) in p.enumerate() {
      if i < 3 {
        parts.push(str(v))
      } else if i == 3 {
        parts.push(numbering("a", v))
      } else {
        parts.push(str(v))
      }
    }
    parts.join(".")
  })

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

  // Heading cấp 2, 3, 4: in đậm, canh trái
  show heading.where(level: 2): set text(size: 13pt, weight: "bold")
  show heading.where(level: 3): set text(size: 13pt, weight: "bold")
  show heading.where(level: 4): set text(size: 13pt, weight: "bold", style: "italic")

  // ----- Hình & bảng: đánh số theo chương "Hình 2.1" / "Bảng 3.1" -----
  set figure(numbering: (..n) => numbering("1.1", counter(heading).get().first(), ..n.pos()))
  show figure.caption: set text(style: "italic")
  set figure.caption(separator: [: ])
  // Chú thích của bảng nằm phía trên
  show figure.where(kind: table): set figure.caption(position: top)

  // Supplement tiếng Việt (đặt riêng theo loại để bảng không bị ghi "Hình")
  show figure.where(kind: image): set figure(supplement: [Hình])
  show figure.where(kind: table): set figure(supplement: [Bảng])

  // ----- Mục lục: in đậm & in hoa tiêu đề chương/mục lớn (theo mẫu QĐ 922) -----
  // Cấp 1 (chương, Mở đầu, Kết luận, TLTK): in hoa + in đậm; chương có thêm chữ "CHƯƠNG".
  show outline.entry.where(level: 1): it => {
    // Danh mục hình/bảng: viết HOA nhãn "HÌNH 2.1" / "BẢNG 3.1" theo mẫu QĐ 922
    if it.element.func() == figure {
      return it.indented(upper(it.prefix()), it.inner())
    }
    // Chỉ áp dụng cho mục lục các chương (heading), không áp cho danh mục hình/bảng
    if it.element.func() != heading { return it }
    context {
      // Các phần có số trang La Mã (i, ii, iii…) → in thường;
      // từ MỞ ĐẦU trở đi (số trang Ả Rập) → in đậm. Mốc đánh dấu nằm ở main.typ.
      let body-start-page = locate(<body-start>).page()
      let is-body = it.element.location().page() >= body-start-page
      // Chỉ in hoa phần tiêu đề, giữ nguyên số trang (i, ii, iii… ở phần đầu).
      // inner() gồm: [tiêu đề], dấu chấm dẫn, số trang.
      let parts = it.inner().children
      let entry-body = upper(parts.at(0)) + parts.slice(1).join()
      let entry = if it.element.numbering != none {
        it.indented([CHƯƠNG ] + it.prefix(), entry-body)
      } else {
        it.indented(it.prefix(), entry-body)
      }
      if is-body { text(weight: "bold", entry) } else { entry }
    }
  }
  // Cấp 2 (1.1, 1.2…) trong mục lục: in đậm
  show outline.entry.where(level: 2): it => {
    if it.element.func() != heading { return it }
    set text(weight: "bold")
    it
  }

  body
}

// ============================================================
//  Header & Footer cho phần thân báo cáo
// ============================================================

// Thông tin hiển thị bên trái footer (theo Mẫu 9: "Tên sinh viên, tên lớp")
#let footer-left = "Huỳnh Minh Thịnh, Nguyễn Phước Tiến, Trương Thị Tường Vy – D22CQCNPM01-N"

// Lấy tên phần hiện tại cho header: chương có số → "Chương N: tên";
// phần cấp 1 không đánh số nhưng có trong mục lục (Kết luận, TLTK) → tên phần.
#let _current-heading() = context {
  let cur-page = here().page()
  let headings = query(heading.where(level: 1))
  let cur = none
  for h in headings {
    // Chỉ xét các heading là "mốc phần" (chương đánh số hoặc phần outlined),
    // bỏ qua các frontheading (outlined: false) như Mục lục, Lời cảm ơn…
    if h.outlined and h.location().page() <= cur-page {
      cur = h
    }
  }
  if cur != none {
    if cur.numbering != none {
      let num = counter(heading).at(cur.location()).first()
      [Chương #num: #cur.body]
    } else {
      cur.body
    }
  }
}

// Header phần thân (theo Mẫu 9): trái = "Đồ án tốt nghiệp Đại học", phải = "Chương và tên chương"
#let body-header() = context {
  set text(size: 11pt, style: "italic")
  grid(
    columns: (1fr, 1fr),
    align(left)[Đồ án tốt nghiệp Đại học], align(right)[#_current-heading()],
  )
  v(-0.5em)
  line(length: 100%, stroke: 0.5pt)
}

// Footer phần thân (theo Mẫu 9): trái = "Tên sinh viên, tên lớp", phải = số trang
#let body-footer() = context {
  set text(size: 10pt, style: "italic")
  line(length: 100%, stroke: 0.5pt)
  v(0.2em)
  grid(
    columns: (1fr, auto),
    align(left + horizon)[#footer-left], align(right + horizon)[#counter(page).display("1")],
  )
}

// ---- Heading không đánh số & KHÔNG hiện trong mục lục (Mục lục, Lời cảm ơn, Danh mục…) ----
#let frontheading(title) = [
  #heading(numbering: none, outlined: false)[#title]
]

// ---- Heading không đánh số nhưng CÓ hiện trong mục lục (Mở đầu, Kết luận, Tài liệu tham khảo…) ----
#let bodyheading(title) = [
  #heading(numbering: none, outlined: true)[#title]
]

// Khối ký tên dùng chung cho Lời cảm ơn và Lời cam đoan.
#let group-signature() = align(right, block(width: 68%, breakable: false)[
  #set align(center)
  #set par(first-line-indent: 0pt, justify: false, leading: 0.45em)
  _TPHCM, ngày …… tháng …… năm ……._ \
  *ĐẠI DIỆN NHÓM SINH VIÊN* \
  _(Ký và ghi rõ họ tên)_
])

// ---- Tiện ích chèn hình (từ file ảnh thật) ----
#let fig-image(path, caption, width: 80%) = figure(
  image(path, width: width),
  caption: caption,
)

// ---- Placeholder hình: dùng khi chưa có file ảnh ----
//      Thay bằng fig-image("../images/chapterX/ten.png", [...]) khi có ảnh.
#let fig-placeholder(caption, height: 4cm) = figure(
  rect(
    width: 80%,
    height: height,
    stroke: 0.5pt + gray,
    fill: luma(245),
    inset: 8pt,
  )[#align(center + horizon)[#text(fill: gray)[\[ Ảnh: #caption \]]]],
  caption: caption,
  kind: image,
)

// ---- Tiện ích chèn bảng (caption phía trên) ----
#let fig-table(caption, ..cells) = figure(
  table(..cells),
  caption: caption,
  kind: table,
)
