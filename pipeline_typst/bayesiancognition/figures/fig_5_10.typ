// 图 5.10 —— 主题/状态转移的三种图示：HMM、话题模型与状态空间（原图 1040×1054）
#import "_kit.typ": *
#let W = 1040
#let H = 1054
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let n(x, y, s) = { circle(x, y, 24, fill: white, stroke: st(ink, 1.1pt)); txt(x, y, s, size: 10pt) }
    let arrow(a, b) = arr(a, b, col: ink, t: 1.0pt, scale: 0.45)
    // (a) HMM
    txt(42, 48, [(一只)], size: 10pt)
    n(120, 100, $z_1$); n(280, 100, $z_2$); n(460, 100, $z_3$); n(650, 100, $z_4$)
    arrow((144, 100), (256, 100)); arrow((304, 100), (436, 100)); arrow((484, 100), (626, 100))
    n(120, 230, $x_1$); n(280, 230, $x_2$); n(460, 230, $x_3$); n(650, 230, $x_4$)
    for x in (120, 280, 460, 650) { arrow((x, 124), (x, 206)) }
    // (b) topic model plate
    txt(42, 330, [(b)], size: 10pt)
    rect(64, 358, 620, 640, fill: white, stroke: st(ink, 1.0pt))
    n(110, 412, $alpha$); n(250, 412, $theta$); n(470, 400, $z$); n(560, 470, $w$); n(410, 560, $beta$); n(560, 590, $phi$)
    arrow((134, 412), (226, 412)); arrow((274, 412), (450, 402)); arrow((478, 424), (552, 458))
    arrow((566, 494), (562, 566)); arrow((434, 560), (542, 578))
    txt(340, 626, [Documents], size: 9pt)
    // (c) two chains / state space
    txt(42, 700, [(c)], size: 10pt)
    n(120, 760, $s_1$); n(300, 760, $s_2$); n(490, 760, $s_3$); n(680, 760, $s_4$)
    arrow((144, 760), (276, 760)); arrow((324, 760), (466, 760)); arrow((514, 760), (656, 760))
    n(120, 900, $o_1$); n(300, 900, $o_2$); n(490, 900, $o_3$); n(680, 900, $o_4$)
    for x in (120, 300, 490, 680) { arrow((x, 784), (x, 876)) }
    // 右下角例子文字块
    rect(720, 360, 992, 632, fill: rgb("#f4f4f4"), stroke: st(ink, 0.8pt))
    txt(856, 392, [Topic $k$], size: 9.5pt)
    for i in range(6) { txt(856, 430 + i * 28, ["词 " + str(i + 1)], size: 8pt) }
  })
}
