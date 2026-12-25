// 图 6.18 层流或湍流中的剪应力 τyx（速度剖面与壁面剪应力）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 8.11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1311
#let ph = 788
#let u = 13.5 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.8pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 坐标轴 x、y
  arrow((654, 525), (654, 42), stroke: 3.2pt)
  L(654, 32, [y], size: 15pt)
  arrow((180, 510), (1250, 500), stroke: 3.2pt)
  L(1270, 520, [x], size: 15pt)
  // 水平平板（透视平行四边形，粗线）
  draw.line(P(590, 430), P(1145, 430), P(710, 608), P(142, 608), P(590, 430), stroke: 4.6pt)
  // 平板中面参考线（x 轴穿过处）
  draw.line(P(590, 510), P(1145, 505), stroke: 2.2pt)
  // 速度剖面（波浪线）：从板下方向上游延伸到上方
  let prof = ()
  let base = ((620, 740), (650, 690), (660, 640), (670, 600), (700, 565), (735, 535), (760, 520), (790, 490), (820, 465), (855, 442), (880, 410), (900, 380), (905, 350), (922, 320), (930, 290), (948, 262), (960, 232), (945, 205), (975, 178), (990, 150), (1005, 128))
  for p in base { prof = prof + (P(p.at(0), p.at(1)),) }
  draw.line(..prof, stroke: 3.0pt)
  // 剖面锯齿（湍流脉动感）：小幅折线扰动叠加在右侧轮廓
  // 单独绘制若干小折线
  for k in range(0, 14) {
    let y = 150 + k * 22
    let xx = 985 - (if k > 6 { (k - 6) * 18 } else { 0 })
    draw.line(P(xx, y), P(xx + 14, y + 6), P(xx, y + 12), P(xx + 10, y + 18), stroke: 2.0pt)
  }
  // 水平速度箭头（u 剖面）
  for k in range(0, 5) {
    let y = 455 - k * 72
    let xe = 800 + k * 32
    arrow((664, y), (xe, y), stroke: 3.4pt)
  }
  // 平板下方小箭头
  arrow((664, 670), (708, 668), stroke: 3.0pt)
  // u 标注
  L(760, 320, [u], size: 18pt)
  // 公式标注 τyx 与引线
  L(300, 300, $tau_(y x) ( = mu (partial u) \/ (partial y) " in laminar flow")$, size: 17pt)
  // 引线（弯曲）
  draw.line(P(438, 292), P(555, 292), P(640, 300), P(610, 380), P(575, 425), stroke: 2.6pt)
})
