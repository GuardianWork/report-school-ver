#import "template.typ": *
#import "cover.typ": cover


#show: report.with(title: "THỰC TẬP TỐT NGHIỆP")

#cover() // Bìa
// #cover() // Bìa đệm
// #cover()
// ============ 3. PHIẾU GIAO ĐỀ CƯƠNG TTTN (đã phê duyệt) ============
// Các trang bìa + phiếu giao đề cương KHÔNG đánh số trang.
// #set page(numbering: none)
// #include "chapters/thesis-form.typ"


#set page(numbering: "i")
#counter(page).update(1)


// #frontheading[MỤC LỤC]
#outline(title: none, indent: auto)


#include "chapters/acknowledgements.typ"


// #include "chapters/abbreviations.typ"

// #pagebreak(weak: true)
// #frontheading[DANH MỤC CÁC BẢNG VẼ]
// #outline(title: none, target: figure.where(kind: table))

// #pagebreak(weak: true)
// #frontheading[DANH MỤC CÁC HÌNH VẼ]
// #outline(title: none, target: figure.where(kind: image))

// #include "chapters/work-plan.typ"


#set page(
  numbering: "1",
  header: body-header(),
  footer: body-footer(),
)
#counter(page).update(1)


// #include "chapters/introduction.typ"


#include "chapters/chapter-1.typ"
#include "chapters/chapter-2.typ"
#include "chapters/chapter-3.typ"
#include "chapters/chapter-4.typ"

// #include "chapters/conclusion.typ"


#include "chapters/references.typ"


#include "chapters/appendix.typ"
