#import "template.typ": *
#import "cover.typ": cover


#show: report.with(title: "TỐT NGHIỆP ĐẠI HỌC")

#cover() // Bìa
// #cover() // Bìa đệm
// #cover()
// ============ 3. PHIẾU GIAO ĐỀ CƯƠNG TTTN (đã phê duyệt) ============
// Các trang bìa + phiếu giao đề cương KHÔNG đánh số trang.
// #set page(numbering: none)
//#include "chapters/thesis-form.typ"


#set page(numbering: "i")
#counter(page).update(1)


#include "chapters/acknowledgements.typ"

#include "chapters/declaration.typ"


#pagebreak(weak: true)
#bodyheading[MỤC LỤC]
#align(right)[Trang]
#outline(title: none, indent: auto)


#include "chapters/abbreviations.typ"

#pagebreak(weak: true)
#bodyheading[DANH MỤC CÁC BẢNG, SƠ ĐỒ]
#align(right)[Trang]
#outline(title: none, target: figure.where(kind: table))

#pagebreak(weak: true)
#bodyheading[DANH MỤC CÁC HÌNH VẼ]
#align(right)[Trang]
#outline(title: none, target: figure.where(kind: image))


#set page(
  numbering: "1",
  header: body-header(),
  footer: body-footer(),
)
#counter(page).update(1)


#include "chapters/introduction.typ"
#include "chapters/work-plan.typ"


#include "chapters/chapter-1.typ"
#include "chapters/chapter-2.typ"
#include "chapters/chapter-3.typ"
#include "chapters/chapter-4.typ"

#include "chapters/conclusion.typ"


#include "chapters/references.typ"


#include "chapters/appendix.typ"
