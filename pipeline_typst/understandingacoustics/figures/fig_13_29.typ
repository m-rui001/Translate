// 图 13.29：一端带活塞的圆柱声腔截面（活塞运动向管内辐射声波，右端以 ∞ 表示无限长）
#set page(width: 14cm, height: 3.12cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 20pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 811
#let H = 181
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

#let ell(cx, cy, rx, ry, n: 72) = range(0, n).map(i => {
  let a = i * 2 * calc.pi / n
  P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左端椭圆截面
  draw.line(..ell(48, 90, 46, 82), close: true, stroke: 2.6pt + ink)
  // 管壁上下两条长线
  draw.line(P(48, 8), P(642, 8), stroke: 2.6pt + ink)
  draw.line(P(48, 172), P(642, 172), stroke: 2.6pt + ink)
  // 活塞斜线
  draw.line(P(48, 176), P(97, 18), stroke: 2.2pt + ink)
  // 活塞上的质点（圆点）
  draw.circle(P(59, 160), radius: 10 * u, fill: ink, stroke: none)
  // 传播方向箭头与 ∞ 符号
  draw.line(P(648, 82), P(735, 82), stroke: 2.4pt + ink)
  draw.line(P(735, 82), P(714, 73), stroke: 2.4pt + ink)
  draw.line(P(735, 82), P(714, 91), stroke: 2.4pt + ink)
  draw.content(P(774, 82), anchor: "center", text(size: 24pt, fill: ink)[∞])
})
