// F01608：信道 N_{A→JB} 与其测量表示（引入经典输出 j）等价示意
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 370 / 1734, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1734
#let H = 370
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt
#let ink = rgb("#111111")
#let red = rgb("#e02020")
#let blue = rgb("#26348f")
#let gray = rgb("#8c8c8c")
#let shd = rgb("#c9c9c9")

#let T(x, y, body, sz: 30, fnt: "Times New Roman") = draw.content(
  P(x, y), anchor: "center", text(font: fnt, size: L(sz * 1.55), fill: ink, body)
)
#let Box(x0, y0, x1, y1) = {
  draw.rect(P(x0 + 7, y0 + 7), P(x1 + 7, y1 + 7), fill: shd, stroke: none)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(5)))
}
#let Gauge(cx, cy, r, tipx, tipy) = {
  let pts = ()
  for i in range(25) {
    let ang = 180deg - i * 180deg / 24
    pts.push(P(cx + r * calc.cos(ang), cy - r * 0.92 * calc.sin(ang)))
  }
  draw.line(..pts, stroke: (paint: ink, thickness: L(3.8)))
  draw.line(P(cx - r * 0.1, cy - r * 0.12), P(tipx, tipy), P(tipx + 5, tipy + 5), close: true, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左侧：N_{A→JB} ============
  draw.line(P(0, 91), P(134, 91), stroke: (paint: red, thickness: L(6.5)))
  Box(134, 10, 438, 174)
  T(286, 93, [$cal(N)_(A -> J B)$], sz: 54)
  // 红线输出（B 分支）与粗黑线输出（J 分支）
  draw.line(P(438, 91), P(502, 91), P(612, 204), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(612, 204), P(710, 307), P(788, 307), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  draw.line(P(438, 143), P(507, 143), P(700, 358), P(791, 358), stroke: (paint: ink, thickness: L(12)), join: "round")
  T(75, 68, [$A$], sz: 34)
  T(780, 276, [$B$], sz: 34)
  T(790, 328, [$J$], sz: 34)

  // 分界虚线
  draw.line(P(0, 204), P(900, 204), stroke: (paint: gray, thickness: L(4), dash: "dashed"))
  T(870, 150, [$=$], sz: 40)

  // ============ 右侧：测量表示 ============
  draw.rect(P(1076, 10), P(1375, 163), radius: L(18), stroke: (paint: gray, thickness: L(4.5), dash: "dashed"))
  draw.line(P(920, 91), P(1147, 91), stroke: (paint: red, thickness: L(6.5)))
  Box(1147, 47, 1286, 160)
  Gauge(1214, 140, 36, 1244, 82)
  draw.line(P(1210, 47), P(1210, 26), stroke: (paint: ink, thickness: L(9)))
  T(1230, 22, [$k$], sz: 28)
  // 红线（B）与粗黑线（J）
  draw.line(P(1286, 91), P(1444, 91), P(1610, 260), stroke: (paint: red, thickness: L(6.5)), join: "round")
  draw.line(P(1610, 260), P(1653, 307), P(1729, 307), stroke: (paint: blue, thickness: L(6.5)), join: "round")
  draw.line(P(1286, 143), P(1455, 143), P(1642, 358), P(1733, 358), stroke: (paint: ink, thickness: L(12)), join: "round")
  T(1032, 66, [$A$], sz: 34)
  T(1500, 220, [$j$], sz: 30)
  T(1700, 276, [$B$], sz: 34)
  T(1700, 328, [$J$], sz: 34)
})
