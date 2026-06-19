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

chapters/             # Các chương & phần của báo cáo
  acknowledgements.typ  # Lời cảm ơn
  task-assignment.typ   # Phân công nhiệm vụ
  abbreviations.typ     # Danh mục viết tắt
  introduction.typ      # Mở đầu
  chapter-1.typ         # Chương 1: Tổng quan
  chapter-2.typ         # Chương 2: Phân tích và thiết kế hệ thống
  chapter-3.typ         # Chương 3: Xây dựng hệ thống
  chapter-4.typ         # Chương 4: Minh hoạ hoạt động của chương trình
  conclusion.typ        # Kết luận
  references.typ        # Tài liệu tham khảo

images/               # Ảnh, chia theo chương
  chapter1/ chapter2/ chapter3/ chapter4/

tables/               # Bảng, chia theo chương
  chapter2/ chapter3/
```

## Quy ước

- **Mục lục, Danh mục hình, Danh mục bảng** được sinh tự động (`#outline`).
- **Hình/bảng** đánh số theo chương (Hình 2.1, Bảng 3.1…) — tự reset mỗi chương.
- Chèn hình thật: `#hinh("../images/chapter1/ten-anh.png", [Chú thích])`
- Chưa có ảnh thì dùng placeholder: `#hinhph([Chú thích])`
- Chèn bảng: tạo file trong `tables/chapterX/` dùng hàm `#bang(...)` rồi `#include` vào chương.
