// 图 2.3 —— 简单感知机：输入、权重、求和与阈值输出（原图 821×390）
#import "_kit.typ": *
#let W = 821
#let H = 390
#let K = kit(W, H, wcm: 13.0)
#let (P, ln, txt, circle, rect, arr, pl) = (K.P, K.ln, K.txt, K.circle, K.rect, K.arr, K.pl)
#set page(width: 13.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let f = 1.0pt
    // 输入节点
    let nodes = ((160, 75, $x_1$), (160, 155, $x_2$), (160, 235, $x_3$), (160, 320, $x_n$))
    for (x, y, s) in nodes {
      circle(x, y, 29, fill: white, stroke: st(ink, f))
      txt(x, y, s, size: 10pt)
    }
    // 省略号
    for i in range(3) { circle(160, 272 + i * 7, 2.3, fill: ink) }
    // 左侧输入大括号
    draw.line(P(112, 45), P(96, 45), P(96, 345), P(112, 345), stroke: st(ink, 1.0pt))
    draw.line(P(96, 195), P(82, 195), stroke: st(ink, 1.0pt))
    txt(46, 195, [Input], size: 10pt)
    // 权重连线与标注
    ln((189, 82), (352, 146), stroke: st(ink, 0.9pt))
    ln((189, 155), (352, 159), stroke: st(ink, 0.9pt))
    ln((189, 231), (352, 172), stroke: st(ink, 0.9pt))
    ln((189, 310), (352, 202), stroke: st(ink, 0.9pt))
    txt(222, 82, $w_1$, size: 10pt); txt(222, 150, $w_2$, size: 10pt)
    txt(222, 228, $w_3$, size: 10pt); txt(232, 300, $w_n$, size: 10pt)
    // 求和单元
    circle(408, 165, 75, fill: white, stroke: st(ink, f))
    txt(408, 162, $sum$, size: 28pt)
    ln((408, 240), (408, 310), stroke: st(ink, 0.9pt))
    txt(408, 334, $theta$, size: 10pt)
    // 输出连线与阶跃框
    ln((483, 165), (566, 165), stroke: st(ink, 0.9pt))
    rect(566, 108, 671, 213, fill: white, stroke: st(ink, f))
    pl(((574, 186), (612, 186), (612, 132), (652, 132)), stroke: st(ink, 1.8pt))
    ln((671, 165), (738, 165), stroke: st(ink, 0.9pt))
    txt(786, 165, [Output], size: 10pt)
  })
}
