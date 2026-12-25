// =====================================================================
// 图 13.12 —— 堰顶溢流：势流理论速度剖面与自由水舌（含压力 p0）
// 原图：figures/fig13.12.png（631×430）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 631
#let H = 430
#let k = kit(W, H, wcm: 11.0)
#let (P, rect, ln, arr, pl, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let ddot = (8pt, 3pt, 1pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 总水头线
  draw.line(P(0, 18), P(615, 18), stroke: st(red, 1.5pt, dash: ddot))

  // 地基
  for x in range(20, 460, step: 22) {
    draw.line(P(x, 370), P(x + 16, 400), stroke: st(ink, 1.0pt))
    draw.line(P(x + 10, 400), P(x + 24, 370), stroke: st(ink, 0.9pt))
  }
  draw.line(P(20, 370), P(455, 370), stroke: st(ink, 1.4pt))

  // 灰色堰体（矩形/圆角）
  rect(465, 152, 562, 385, fill: rgb("#d0d0d0"), stroke: st(ink, 1.4pt))
  draw.line(P(455, 370), P(455, 152), stroke: st(ink, 1.5pt))
  // 堰顶圆弧
  draw.catmull(P(455, 152), P(468, 145), P(480, 140), P(492, 142),
    stroke: st(ink, 1.5pt))

  // 自由液面（蓝色）与水舌
  draw.catmull(
    P(20, 72), P(220, 72), P(360, 72), P(430, 82), P(465, 108),
    P(505, 160), P(545, 190), P(578, 208),
    stroke: st(wblue, 1.8pt),
  )
  // 水舌下缘箭头
  arr((505, 120), (545, 128), col: wblue, t: 1.6pt, scale: 0.65)
  // 水舌下游虚线
  draw.line(P(578, 208), P(560, 380), stroke: st(ink, 1.2pt, dash: (4pt, 3pt)))
  // 水舌压力 p0 标注
  txt(560, 75, [$p_0$], size: 14pt)
  txt(535, 155, [$p_0$], size: 14pt)
  txt(570, 120, [$u_t (z)$], size: 14pt)

  // 水位符号
  draw.line(P(28, 62), P(42, 76), stroke: st(wblue, 1.2pt))
  draw.line(P(58, 62), P(42, 76), stroke: st(wblue, 1.2pt))
  draw.line(P(28, 62), P(58, 62), stroke: st(wblue, 1.2pt))
  draw.line(P(30, 82), P(54, 82), stroke: st(wblue, 1.2pt))
  draw.line(P(35, 88), P(49, 88), stroke: st(wblue, 1.2pt))

  // 上游速度水头与水深
  draw.line(P(195, 25), P(195, 365), stroke: st(ink, 1.5pt))
  draw.line(P(185, 40), P(205, 28), stroke: st(ink, 1.5pt))
  draw.line(P(185, 360), P(205, 348), stroke: st(ink, 1.5pt))
  txt(150, 45, [$v_U^2\/(2g)$], size: 14pt)
  txt(155, 200, [$y_U$], size: 14pt)

  // 堰顶水头 h_WH 与 w
  draw.line(P(310, 25), P(310, 185), stroke: st(ink, 1.4pt))
  draw.line(P(300, 40), P(320, 28), stroke: st(ink, 1.4pt))
  draw.line(P(300, 180), P(320, 168), stroke: st(ink, 1.4pt))
  txt(270, 105, [$h_"WH"$], size: 14pt)
  draw.line(P(310, 185), P(310, 365), stroke: st(ink, 1.4pt))
  txt(285, 235, [$w$], size: 14pt)
  // 3–4 h_WH 虚线
  draw.line(P(315, 300), P(455, 300), stroke: st(ink, 1.4pt, dash: (4pt, 3pt)))
  txt(375, 315, [$3–4 h_"WH"$], size: 14pt)

  // z 轴与三条势流速度剖面虚线
  arr((445, 150), (445, 105), t: 1.2pt, scale: 0.55)
  txt(455, 95, [$z$], size: 14pt)
  draw.catmull(P(260, 115), P(340, 88), P(430, 95), P(490, 130),
    stroke: st(wblue, 1.3pt, dash: (2pt, 3pt)))
  draw.catmull(P(260, 180), P(350, 150), P(430, 155), P(490, 185),
    stroke: st(wblue, 1.3pt, dash: (2pt, 3pt)))
  draw.catmull(P(260, 245), P(330, 260), P(420, 255), P(490, 235),
    stroke: st(wblue, 1.3pt, dash: (2pt, 3pt)))
})
