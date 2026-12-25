// 图 4.6 —— 五种因果图结构及推断任务（原图 1046×786）
#import "_kit.typ": *
#let W = 1046
#let H = 786
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle, pl) = (K.rect, K.txt, K.ln, K.arr, K.circle, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let node(x, y, s) = { circle(x, y, 26, fill: white, stroke: st(ink, 1.1pt)); txt(x, y, s, size: 10pt) }
    let arrow(a, b) = arr(a, b, col: ink, t: 1.0pt, scale: 0.45)
    // (a) Common cause
    txt(28, 42, [(一只)], size: 10pt); txt(340, 42, [共同原因], size: 10pt)
    node(140, 120, [C]); node(96, 244, [E1]); node(200, 244, [E2])
    arrow((132, 144), (102, 216)); arrow((150, 144), (190, 216))
    txt(140, 298, [$P(C | E_1, E_2)$], size: 9pt)
    // (b) Common effect
    txt(450, 42, [(b)], size: 10pt); txt(750, 42, [常见效应], size: 10pt)
    node(570, 150, [E]); node(500, 250, [C1]); node(660, 250, [C2])
    arrow((540, 230), (562, 175)); arrow((630, 230), (580, 175))
    txt(580, 298, [$P(C_1 | E)$], size: 9pt)
    // (c) Chain
    txt(28, 350, [(c)], size: 10pt); txt(210, 350, [Chain], size: 10pt)
    node(66, 425, [C]); node(176, 425, [B]); node(286, 425, [E])
    arrow((92, 425), (150, 425)); arrow((202, 425), (260, 425))
    txt(170, 490, [$P(C | E)$], size: 9pt)
    // (d) Explaining away
    txt(450, 350, [(d)], size: 10pt); txt(750, 350, [解释消除], size: 10pt)
    node(540, 425, [C1]); node(680, 425, [C2]); node(610, 540, [E])
    arrow((555, 448), (596, 518)); arrow((665, 448), (624, 518))
    txt(610, 610, [$P(C_1 | E, C_2)$], size: 9pt)
    // (e) Combination
    txt(28, 660, [(e)], size: 10pt); txt(280, 660, [Combination], size: 10pt)
    node(470, 590, [C]); node(400, 700, [E1]); node(550, 700, [E2]); node(610, 610, [B])
    arrow((450, 670), (418, 672)); arrow((495, 610), (590, 610))
    txt(500, 750, [$P(C | E_1, E_2, B)$], size: 9pt)
  })
}
