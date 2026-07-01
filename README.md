# report-school-ver

Báo cáo đồ án tốt nghiệp viết bằng [Typst](https://typst.app).

## Biên dịch

```bash
typst compile main.typ      # xuất main.pdf
typst watch main.typ        # xem trực tiếp khi sửa
```

## Cấu trúc dự án

```
main.typ              # File chạy chính — ghép bìa + phần đầu + các chương
cover.typ             # Bìa báo cáo
template.typ          # Cấu hình chung (font, trang, đánh số) + hàm tiện ích

chapters/             # Các chương & phần của báo cáo (thứ tự theo QĐ 922)
  thesis-form.typ       # Phiếu giao đề cương TTTN (đã phê duyệt)
  acknowledgements.typ  # Lời cảm ơn
  abbreviations.typ     # Danh mục các ký hiệu và chữ viết tắt
  work-plan.typ         # Kế hoạch thực hiện công việc nhóm
  introduction.typ      # Mở đầu
  chapter-1.typ         # Chương 1: Tổng quan
  chapter-2.typ         # Chương 2: Phân tích và thiết kế hệ thống
  chapter-3.typ         # Chương 3: Xây dựng hệ thống
  chapter-4.typ         # Chương 4: Minh hoạ hoạt động của chương trình
  conclusion.typ        # Kết luận và kiến nghị
  references.typ        # Danh mục tài liệu tham khảo

images/               # Ảnh, chia theo chương
  chapter1/ chapter2/ chapter3/ chapter4/

tables/               # Bảng, chia theo chương
  chapter2/ chapter3/
```

## Bố cục (theo QĐ 922/QĐ-HV)

Bìa (giấy xanh nước biển) → Bìa đệm → Phiếu giao đề cương → **Mục lục** (bắt đầu
đánh số i, ii, iii…) → Lời cảm ơn → Danh mục viết tắt → Danh mục các bảng → Danh
mục các hình → Kế hoạch công việc nhóm → **Mở đầu** (bắt đầu đánh số 1, 2, 3…) →
Chương 1…N → Kết luận và kiến nghị → Tài liệu tham khảo → Phụ lục (nếu có).

- Đổi tên nhóm hiển thị ở footer: sửa `tennhom` trong `template.typ`.
- Bìa ngoài in trên **giấy màu xanh nước biển**, không dùng bìa kiếng.

## Quy ước

- **Mục lục, Danh mục hình, Danh mục bảng** được sinh tự động (`#outline`).
- **Hình/bảng** đánh số theo chương (Hình 2.1, Bảng 3.1…) — tự reset mỗi chương.
- Chèn hình thật: `#hinh("../images/chapter1/ten-anh.png", [Chú thích])`
- Chưa có ảnh thì dùng placeholder: `#hinhph([Chú thích])`
- Chèn bảng: tạo file trong `tables/chapterX/` dùng hàm `#bang(...)` rồi `#include` vào chương.
