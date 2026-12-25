// =====================================================================
// 图 6.23 —— 适应性 = 适应能力 + 可适应性的概念关系图
// 原图：figures/fig06-23.png（658×425）
// 说明：菱形关系图；中央为空心加号（“+”）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 658
#let H = 425
#let wcm = 12.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let arrow(a, b, t: 1.3pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.55),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 四个概念节点
  txt(330, 34, [适应性], size: 15pt)
  txt(330, 66, [（对变化情境/环境的调整）], size: 14pt)
  txt(110, 226, [适应能力], size: 15pt)
  txt(576, 226, [可适应性], size: 15pt)
  txt(330, 370, [适应], size: 15pt)
  txt(330, 400, [（实际调整）], size: 14pt)

  // 中央加号（空心十字）
  let cx = 330
  let cy = 210
  let w = 14
  let L = 72
  let cross = ((cx - w, cy - L), (cx + w, cy - L), (cx + w, cy - w), (cx + L, cy - w),
    (cx + L, cy + w), (cx + w, cy + w), (cx + w, cy + L), (cx - w, cy + L),
    (cx - w, cy + w), (cx - L, cy + w), (cx - L, cy - w), (cx - w, cy - w))
  draw.line(..cross.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: st(1.2pt, black))

  // 箭头
  arrow((238, 80), (140, 194))
  arrow((422, 80), (522, 194))
  arrow((150, 250), (256, 366))
  arrow((510, 250), (404, 366))

  // 旁注
  txt(62, 124, [内部/], size: 14pt)
  txt(62, 152, [自主], size: 14pt)
  txt(606, 116, [外部], size: 14pt)
})
