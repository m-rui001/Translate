// 图 5.14 薄刀片的初始冷却（t < t4 前可视为无限厚）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14.77cm, height: 10.26cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 988
#let ph = 686
#let u = 14.77 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.2pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 坐标轴
  arrow((120, 555), (120, 58), stroke: 1.4pt)
  L(88, 62, [T], size: 13pt)
  arrow((108, 555), (945, 555), stroke: 1.3pt)
  L(952, 570, [x], size: 13pt)
  // Ti 与 T∞ 标注
  L(80, 200, $T_i$, size: 13pt)
  L(82, 555, $T_infinity$, size: 13pt)
  L(135, 585, [0], size: 12pt)
  L(775, 660, [ℓ  of blade], size: 12pt)
  // 刀片末端竖虚线
  draw.line(P(750, 90), P(750, 678), stroke: 1.2pt, dash: (12pt, 8pt))
  // t=0 标注
  L(330, 100, [t = 0], size: 12pt)
  draw.line(P(220, 105), P(262, 105), stroke: 1.0pt)
  arrow((238, 115), (196, 188), stroke: 1.1pt)
  // 四条冷却曲线：从 (120,555) 出发的指数饱和廓线
  let prof(rate, n: 80) = {
    let pts = ()
    for i in range(0, n + 1) {
      let s = i / n
      let xx = 120 + 630 * s
      let yy = 555 - 358 * (1 - calc.exp(-rate * s)) / (1 - calc.exp(-rate))
      pts = pts + (P(xx, yy),)
    }
    pts
  }
  draw.line(..prof(40.0), stroke: 2.6pt)
  draw.line(..prof(12.0), stroke: 2.6pt)
  draw.line(..prof(5.0), stroke: 2.6pt)
  draw.line(..prof(1.15), stroke: 2.6pt)
  // 引线标注 t1..t4
  L(535, 520, $t = t_1$, size: 11pt)
  draw.line(P(430, 468), P(492, 520), stroke: 1.0pt)
  L(535, 462, $t = t_2$, size: 11pt)
  draw.line(P(400, 420), P(492, 462), stroke: 1.0pt)
  L(535, 402, $t = t_3$, size: 11pt)
  draw.line(P(360, 372), P(492, 402), stroke: 1.0pt)
  L(535, 346, $t = t_4$, size: 11pt)
  draw.line(P(345, 322), P(455, 346), stroke: 1.0pt)
})
