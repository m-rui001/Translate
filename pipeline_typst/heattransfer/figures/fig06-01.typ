// 图 6.1 厚度为 δ 的边界层（平板上的速度分布）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 8.53cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1177
#let ph = 744
#let u = 13.5 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 平板（粗线）与下方剖面线
  let plate = ((58, 492), (965, 530))
  draw.line(P(plate.at(0).at(0), plate.at(0).at(1)), P(plate.at(1).at(0), plate.at(1).at(1)), stroke: 4.0pt)
  for k in range(0, 60) {
    let t = k / 59.0
    let x = 62 + (960 - 62) * t
    let y = 492 + (530 - 492) * t
    draw.line(P(x, y + 3), P(x - 22, y + 20), stroke: 1.2pt)
  }
  // 沿板面向右的 x 轴延伸箭头
  arrow((965, 530), (1065, 574), stroke: 1.8pt)
  L(1085, 585, [x], size: 12pt)
  // y 轴（竖直）
  arrow((407, 490), (407, 55), stroke: 1.8pt)
  L(386, 48, [y], size: 12pt)
  L(402, 565, [0], size: 12pt)
  // u 方向水平轴箭头
  arrow((410, 486), (905, 470), stroke: 1.8pt)
  L(930, 462, [u], size: 12pt)
  // 边界层速度剖面（y 向上，u 向右）：自壁面 u=0 光滑增长至 u∞
  let prof = ()
  for i in range(0, 61) {
    let s = i / 60.0
    // y 从壁面 486 到自由流 90
    let yy = 486 - 400 * s
    // 三次型近似动力边界层：u/u∞ = 3/2 s - 1/2 s³（δ 处到 1）
    let un = 1.5 * s - 0.5 * s * s * s
    let xx = 407 + 300 * un
    prof = prof + (P(xx, yy),)
  }
  draw.line(..prof, stroke: 3.2pt)
  // 自由流竖直参考线
  draw.line(P(703, 85), P(703, 410), stroke: 1.6pt)
  draw.line(P(695, 480), P(695, 545), stroke: 1.6pt)
  // y = δ 水平虚线
  draw.line(P(350, 272), P(745, 272), stroke: 1.8pt, dash: (18pt, 10pt))
  L(300, 272, $y = delta$, size: 13pt)
  // 不同高度上的速度箭头（指向剖面）
  for yy in (120, 175, 232, 350, 405, 452, 476) {
    let s = (486 - yy) / 400.0
    let un = calc.min(1.0, 1.5 * s - 0.5 * s * s * s)
    let xe = 407 + 300 * un
    arrow((407, yy), (xe - 4, yy), stroke: 2.6pt)
  }
  // u∞ 与 0.99u∞ 标注
  L(703, 585, $u_infinity$, size: 12pt)
  L(670, 690, $0.99 u_infinity$, size: 11pt)
  draw.line(P(618, 675), P(600, 630), P(690, 530), stroke: 1.5pt)
})
