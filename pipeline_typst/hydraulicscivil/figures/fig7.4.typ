// =====================================================================
// 图 7.4 —— 挡水墙（堰）两侧静水压强：三角形分布与净压力
// 原图：figures/fig7.4.png（956×254）
// 左：两侧水位 h1 > h2 时轴向受压；右：等效净压力 ρg(h1−h2)。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 956
#let H = 254
#let k = kit(W, H, wcm: 14.0)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let red = rgb("#e02020")
#let blue = rgb("#1f77b4")

#let ground(x0, x1, y0) = {
  draw.line(P(x0, y0), P(x1, y0), stroke: st(ink, 2.2pt))
  let x = x0 + 4
  while x < x1 - 10 {
    draw.line(P(x, y0 + 2), P(x + 12, y0 + 16), stroke: st(ink, 1.2pt))
    draw.line(P(x + 12, y0 + 2), P(x, y0 + 16), stroke: st(ink, 1.2pt))
    x += 17
  }
}
#let wtri(x, y) = {
  draw.line(P(x - 11, y - 10), P(x + 11, y - 10), P(x, y + 3), close: true,
    fill: blue, stroke: st(blue, 0.8pt))
  draw.line(P(x - 8, y + 6), P(x + 8, y + 6), stroke: st(blue, 1.0pt))
  draw.line(P(x - 5, y + 10), P(x + 5, y + 10), stroke: st(blue, 1.0pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图 =================
  ground(0, 440, 190)
  // 上游水面（h1）与下游水面（h2）
  draw.line(P(15, 20), P(235, 20), stroke: st(blue, 1.8pt))
  wtri(165, 20)
  draw.line(P(260, 75), P(420, 75), stroke: st(blue, 1.8pt))
  wtri(310, 75)
  // 堰体（窄梯形）
  draw.line(P(225, 6), P(262, 190), P(240, 190), P(225, 6), close: true,
    stroke: st(ink, 2.0pt))
  // 两侧压力箭头
  draw.line(P(190, 100), P(222, 100), stroke: st(ink, 1.8pt),
    mark: (end: "triangle", scale: 0.8, fill: ink))
  draw.line(P(275, 150), P(253, 150), stroke: st(ink, 1.8pt),
    mark: (end: "triangle", scale: 0.8, fill: ink))
  draw.line(P(275, 165), P(258, 165), stroke: st(ink, 1.8pt),
    mark: (end: "triangle", scale: 0.8, fill: ink))
  // 标注
  txt(160, 152, [$rho g h#sub[1]$], size: 16pt)
  txt(315, 158, [$rho g h#sub[2]$], size: 16pt)
  // 尺寸
  draw.line(P(52, 20), P(52, 190), stroke: st(ink, 1.5pt))
  draw.line(P(40, 28), P(64, 12), stroke: st(ink, 1.8pt))
  draw.line(P(40, 198), P(64, 182), stroke: st(ink, 1.8pt))
  txt(48, 100, [$h#sub[1]$], size: 14pt)
  draw.line(P(400, 75), P(400, 190), stroke: st(ink, 1.5pt))
  draw.line(P(388, 83), P(412, 67), stroke: st(ink, 1.8pt))
  draw.line(P(388, 198), P(412, 182), stroke: st(ink, 1.8pt))
  txt(402, 135, [$h#sub[2]$], size: 14pt)

  // ================= 右图 =================
  ground(490, 950, 190)
  draw.line(P(520, 18), P(725, 18), stroke: st(blue, 1.8pt))
  wtri(640, 18)
  draw.line(P(740, 75), P(905, 75), stroke: st(blue, 1.8pt))
  wtri(810, 75)
  // 竖直薄壁堰
  draw.line(P(722, 0), P(722, 190), stroke: st(ink, 5.0pt))
  draw.line(P(733, 0), P(733, 190), stroke: st(ink, 5.0pt))
  // 净压力（红色三角形楔形）
  draw.line(P(735, 8), P(752, 182), P(735, 190), close: true, fill: red, stroke: st(red, 1.2pt))
  draw.line(P(700, 160), P(722, 160), stroke: st(ink, 1.8pt),
    mark: (end: "triangle", scale: 0.8, fill: ink))
  // 标注
  txt(640, 155, [$rho g (h#sub[1]-h#sub[2])$], size: 16pt)
  // 尺寸
  draw.line(P(542, 18), P(542, 190), stroke: st(ink, 1.5pt))
  draw.line(P(530, 26), P(554, 10), stroke: st(ink, 1.8pt))
  draw.line(P(530, 198), P(554, 182), stroke: st(ink, 1.8pt))
  txt(520, 96, [$h#sub[1]$], size: 14pt)
  draw.line(P(892, 75), P(892, 190), stroke: st(ink, 1.5pt))
  draw.line(P(880, 83), P(904, 67), stroke: st(ink, 1.8pt))
  draw.line(P(880, 198), P(904, 182), stroke: st(ink, 1.8pt))
  txt(895, 135, [$h#sub[2]$], size: 14pt)
})
