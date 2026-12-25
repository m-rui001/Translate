// 图 4.1 —— 三个变量的四种有向图模型（原图 688×217）
#import "_kit.typ": *
#let W = 688
#let H = 217
#let K = kit(W, H, wcm: 13.0)
#let (ln, txt, circle, arr) = (K.ln, K.txt, K.circle, K.arr)
#set page(width: 13.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let f = 1.1pt
    let node(x, y, s) = { circle(x, y, 24, fill: white, stroke: st(ink, f)); txt(x, y, s, size: 10pt) }
    let arrow(a, b) = arr(a, b, col: ink, t: 1.0pt, scale: 0.5)
    // (a)
    txt(32, 48, [(一只)], size: 10pt)
    node(88, 76, $x_1$); node(196, 76, $x_2$); node(306, 76, $x_3$)
    arrow((112, 76), (172, 76)); arrow((220, 76), (282, 76))
    // (b)
    txt(32, 150, [(b)], size: 10pt)
    node(88, 166, $x_1$); node(196, 166, $x_2$); node(306, 166, $x_3$)
    arrow((172, 166), (112, 166)); arrow((282, 166), (220, 166))
    // (c)
    txt(360, 48, [(c)], size: 10pt)
    node(414, 76, $x_1$); node(522, 76, $x_2$); node(628, 76, $x_3$)
    arrow((498, 76), (438, 76)); arrow((546, 76), (604, 76))
    // (d)
    txt(360, 150, [(d)], size: 10pt)
    node(414, 166, $x_1$); node(522, 166, $x_2$); node(628, 166, $x_3$)
    arrow((438, 166), (498, 166)); arrow((604, 166), (546, 166))
  })
}
