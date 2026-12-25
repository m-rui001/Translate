// 图 6.5 冷流体流过热平板时的热边界层（外推厚度 δt'）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 9.84cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1128
#let ph = 822
#let u = 13.5 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // y 轴
  arrow((440, 565), (440, 45), stroke: 2.2pt)
  L(420, 48, [y], size: 13pt)
  // 加热平板（微弯粗线）与下方剖面线
  let plate(x) = 568 - 0.00008 * (x - 450) * (x - 450) + 0.02 * (x - 450)
  let pl = ()
  for i in range(0, 61) {
    let x = 68 + (940 - 68) * i / 60.0
    pl = pl + (P(x, plate(x)),)
  }
  draw.line(..pl, stroke: 3.6pt)
  for k in range(0, 58) {
    let x = 78 + k * 15
    draw.line(P(x, plate(x) + 3), P(x - 16, plate(x) + 20), stroke: 1.2pt)
  }
  // x 轴箭头（沿板面方向）
  arrow((940, plate(940)), (1040, plate(940) + 40), stroke: 2.0pt)
  L(1055, 626, [x], size: 13pt)
  // T 轴（水平）
  arrow((410, 690), (895, 690), stroke: 2.0pt)
  L(915, 692, [T], size: 13pt)
  L(425, 745, $T_infinity$, size: 13pt)
  L(730, 745, $T_w$, size: 13pt)
  // T 轴刻度与竖向引线
  draw.line(P(440, 680), P(440, 700), stroke: 1.4pt)
  draw.line(P(730, 680), P(730, 700), stroke: 1.4pt)
  draw.line(P(440, 535), P(440, 692), stroke: 1.4pt)
  draw.line(P(730, 535), P(730, 692), stroke: 1.4pt)
  // 热边界层温度曲线：壁面 Tw 处沿 y 下降（向左趋近 T∞）
  let tp = ()
  for i in range(0, 61) {
    let s = i / 60.0
    let yy = 680 - 610 * s
    let xx = 730 - 290 * (1 - calc.exp(-3.6 * s)) / (1 - calc.exp(-3.6))
    tp = tp + (P(xx, yy),)
  }
  draw.line(..tp, stroke: 2.8pt)
  // δt 标注（y 轴上的特征高度）
  draw.line(P(415, 230), P(462, 230), stroke: 1.4pt)
  L(385, 230, $delta_t$, size: 13pt)
  // 说明文字
  L(495, 230, [y 的取值], size: 15pt, anchor: "start")
  L(495, 290, [$(T_w - T) = 99% "of" (T_w - T_infinity)$], size: 15pt, anchor: "start")
  // δt' 外推标注与切线虚线
  draw.line(P(400, 405), P(462, 405), stroke: 1.4pt)
  L(330, 405, $y = delta_t'$, size: 13pt)
  // 壁面处切线与水平基准
  draw.line(P(500, 415), P(735, 525), stroke: 2.2pt, dash: (20pt, 10pt))
  draw.line(P(560, 535), P(770, 535), stroke: 1.6pt)
  draw.line(P(698, 518), P(775, 535), stroke: 1.4pt)
  draw.line(P(725, 520), P(725, 548), stroke: 1.4pt)
})
