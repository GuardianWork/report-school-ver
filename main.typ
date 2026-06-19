// ============================================================
//  FILE CHẠY CHÍNH
//  Biên dịch:  typst compile main.typ
//  Xem trực tiếp: typst watch main.typ
// ============================================================

#import "template.typ": *
#import "cover.typ": cover

// ---- Áp dụng cấu hình toàn tài liệu ----
#show: baocao.with(tieude: "Đồ án tốt nghiệp")

// ---- Bìa ----
#cover()

// ============ PHẦN ĐẦU (đánh số La Mã) ============
#set page(numbering: "i")
#counter(page).update(1)

#include "chapters/acknowledgements.typ"
#include "chapters/task-assignment.typ"

// Mục lục
#pagebreak(weak: true)
#frontheading[MỤC LỤC]
#outline(title: none, indent: auto)

// Danh mục hình
#pagebreak(weak: true)
#frontheading[DANH MỤC HÌNH]
#outline(title: none, target: figure.where(kind: image))

// Danh mục bảng
#pagebreak(weak: true)
#frontheading[DANH MỤC BẢNG]
#outline(title: none, target: figure.where(kind: table))

#include "chapters/abbreviations.typ"

// ============ PHẦN THÂN (đánh số Ả Rập) ============
// Có header (tên đồ án | tên chương) và footer (sinh viên | số trang)
#set page(
  numbering: "1",
  header: body-header(),
  footer: body-footer(),
)
#counter(page).update(1)

#include "chapters/introduction.typ"
#include "chapters/chapter-1.typ"
#include "chapters/chapter-2.typ"
#include "chapters/chapter-3.typ"
#include "chapters/chapter-4.typ"
#include "chapters/conclusion.typ"
#include "chapters/references.typ"
