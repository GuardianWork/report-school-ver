
#let trang_bia_phu(title, authors) = {
    rect(
      width: 100%,
      height: 100%,
      inset: 15pt,
      stroke: 1.7pt,
      [
        #align(center)[
          #text(14pt, strong("BỘ KHOA HỌC VÀ CÔNG NGHỆ"))
          
          #text(15pt, strong("HỌC VIỆN CÔNG NGHỆ BƯU CHÍNH VIỄN THÔNG"))
        ]
        #v(0.6cm)
        #align(center)[
          #image("images/logo_ptit.png", width: 25%)
        ]
        #v(1.2cm)
#align(center)[ #text(26pt, strong("ĐỒ ÁN THỰC TẬP TỐT NGHIỆP")) ]
        #v(1.2cm)
        #align(center)[
          #set par(justify: false)
          #text(15pt, upper(strong(title)))
        ]
        #v(0.8cm)

        

        // ---- Authors (manual list) ----

      #align(center)[
        #grid(
          columns: 2,
          align: (x, _) => if x == 0 { end } else { start },
          column-gutter: 2em,
          row-gutter: 2em,
          [#text(13pt, "Giảng viên hướng dẫn:   ")], 
          [#text(13pt, ("ThS. Lê Hà Thanh"))],
          [#text(13pt, "Sinh viên thực hiện:   ")], [
              #authors.map(author => 
              text(13pt, (author.name + " - " + author.msv))
            ).join([#v(0.1pt)])
          ],
        )
      ]
    
        #v(1fr)
        #align(center)[ #text(12pt, strong("TP. HỒ CHÍ MINH")) ]
      ]
    )
}
