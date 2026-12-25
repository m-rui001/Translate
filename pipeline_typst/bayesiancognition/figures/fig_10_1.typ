// 图 10.1 —— 迭代学习：学习者链与文化传递的马尔可夫链（原图 842×332）
#import "_kit.typ": *
#let W = 842
#let H = 332
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle, ellipse) = (K.rect, K.txt, K.ln, K.arr, K.circle, K.ellipse)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    txt(22, 62, [(一只)], size: 11pt)
    // 两个学习者（头像）与气泡
    let person(x, y) = {
      (K.ellipse)(x, y, 26, 34, fill: white, stroke: st(ink, 1.2pt))
      (K.curve)(((x - 8, y - 14), (x - 22, y - 2), (x - 14, y + 8), (x - 4, y + 4)), stroke: st(ink, 1.0pt))
      circle(x + 4, y - 8, 2.2, fill: ink)
      (K.curve)(((x + 10, y + 10), (x + 14, y + 22), (x + 8, y + 30)), stroke: st(ink, 1.0pt))
    }
    let bubble(x, y, s) = {
      (K.ellipse)(x, y, 74, 26, fill: white, stroke: st(ink, 1.2pt))
      (K.pl)(((x - 40, y + 18), (x - 90, y + 38), (x - 26, y + 24)), stroke: st(ink, 1.2pt))
      txt(x, y, s, size: 11pt)
    }
    bubble(96, 148, [数据]); bubble(254, 46, [假设]); bubble(396, 148, [数据])
      bubble(556, 46, [假设]); bubble(690, 148, [数据])
    person(208, 106); person(510, 106)
    // 思维小圆
    circle(208, 66, 4, stroke: st(ink, 1.0pt)); circle(219, 44, 6, stroke: st(ink, 1.0pt))
    circle(510, 66, 4, stroke: st(ink, 1.0pt)); circle(521, 44, 6, stroke: st(ink, 1.0pt))
    txt(832, 148, [⋯], size: 14pt)
    // (b) 马尔可夫链
    txt(22, 292, [(b)], size: 11pt)
    let c(x, y, s) = txt(x, y, s, size: 11pt)
    c(128, 286, $d_0$); c(252, 286, $h_1$); c(386, 286, $d_1$); c(526, 286, $h_2$); c(666, 286, $d_2$)
    arr((160, 278), (220, 278), col: ink, t: 1.0pt, scale: 0.5); txt(190, 258, $d(h | d)$, size: 9pt)
    arr((274, 278), (354, 278), col: ink, t: 1.0pt, scale: 0.5); txt(316, 258, $d(d | h)$, size: 9pt)
    arr((412, 278), (494, 278), col: ink, t: 1.0pt, scale: 0.5); txt(452, 258, $d(h | d)$, size: 9pt)
    arr((550, 278), (634, 278), col: ink, t: 1.0pt, scale: 0.5); txt(592, 258, $d(d | h)$, size: 9pt)
    arr((690, 278), (768, 278), col: ink, t: 1.0pt, scale: 0.5); txt(730, 258, $d(h | d)$, size: 9pt)
    txt(808, 286, [⋯], size: 14pt)
  })
}
