// ============================================================
//  FILE CHẠY CHÍNH
//  Biên dịch:  typst compile main.typ
//  Xem trực tiếp: typst watch main.typ
//  Bố cục theo QĐ 922/QĐ-HV (Phụ lục: Hình thức, quy cách trình bày quyển TTTN)
// ============================================================

#import "template.typ": *
#import "cover.typ": cover

// ---- Áp dụng cấu hình toàn tài liệu ----
#show: report.with(title: "THỰC TẬP TỐT NGHIỆP")

// ============ 1. BÌA + 2. BÌA ĐỆM ============
// Bìa ngoài in trên giấy màu xanh nước biển (không dùng bìa kiếng).
// Bìa đệm: nội dung như bìa, in trên giấy trắng, đặt ngay sau bìa.
#cover() // Bìa
#cover() // Bìa đệm

// ============ 3. PHIẾU GIAO ĐỀ CƯƠNG TTTN (đã phê duyệt) ============
// Các trang bìa + phiếu giao đề cương KHÔNG đánh số trang.
#set page(numbering: none)
#include "chapters/thesis-form.typ"

// ============ PHẦN ĐẦU — đánh số La Mã (i, ii, iii…) ============
// Bắt đầu đánh số từ MỤC LỤC đến KẾ HOẠCH THỰC HIỆN CÔNG VIỆC NHÓM.
#set page(numbering: "i")
#counter(page).update(1)

// 4. Mục lục
#frontheading[MỤC LỤC]
#outline(title: none, indent: auto)

// 5. Lời cảm ơn
#include "chapters/acknowledgements.typ"

// 6. Danh mục các bảng, sơ đồ, hình (gộp chung — theo mẫu QĐ 922, xếp sau Mục lục)
//    Bảng liệt kê trước, rồi đến hình/sơ đồ.
#pagebreak(weak: true)
#frontheading[DANH MỤC CÁC BẢNG, SƠ ĐỒ, HÌNH]
#outline(title: none, target: figure.where(kind: table))
#outline(title: none, target: figure.where(kind: image))

// 7. Kí hiệu các cụm từ viết tắt (xếp SAU Danh mục bảng, sơ đồ, hình — theo mẫu QĐ 922)
#include "chapters/abbreviations.typ"

// 9. Kế hoạch thực hiện công việc nhóm
#include "chapters/work-plan.typ"

// ============ PHẦN THÂN — đánh số Ả Rập (1, 2, 3…) ============
// Bắt đầu đánh số từ MỞ ĐẦU đến PHỤ LỤC.
// Có header (Báo cáo TTTN Đại học | tên chương) và footer (Nhóm_Tên nhóm | số trang).
#set page(
  numbering: "1",
  header: body-header(),
  footer: body-footer(),
)
#counter(page).update(1)

// 10. Mở đầu
#include "chapters/introduction.typ"

// 11…N. Các chương
#include "chapters/chapter-1.typ"
#include "chapters/chapter-2.typ"
#include "chapters/chapter-3.typ"
#include "chapters/chapter-4.typ"

// Kết luận và kiến nghị
#include "chapters/conclusion.typ"

// Tài liệu tham khảo
#include "chapters/references.typ"

// Phụ lục (nếu có) — bỏ chú thích dòng dưới khi cần dùng
// #include "chapters/appendix.typ"
