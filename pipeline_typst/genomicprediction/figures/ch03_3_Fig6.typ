// 图 3.6：带 L1 约束的 OLS Lasso 解（RSS 等值线与菱形可行域）
#import "../fig_common.typ": *
#let W = 1381
#let H = 1594
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(232, 1110), P(232, 8), stroke: (paint: black, thickness: 1.6pt))
  poly(P, ((212, 40), (232, 8), (252, 40)), fill: white, stroke: black, w: 1.6pt, close: true)
  draw.line(P(232, 1110), P(1365, 1110), stroke: (paint: black, thickness: 1.6pt))
  poly(P, ((1330, 1090), (1365, 1110), (1330, 1130)), fill: white, stroke: black, w: 1.6pt, close: true)
  // RSS 椭圆等值线
  let cx = 560
  let cy = 700
  for f in (1.0, 0.78, 0.58, 0.38, 0.17) {
    let pts = ellipse-pts(cx, cy, 520 * f, 210 * f, 0.70)
    poly(P, pts, color: black, w: 1.5pt)
  }
  ln(P, 70, 40, 1330, 1370, color: black, w: 1.6pt)
  ln(P, 20, 600, 1010, 1560, color: black, w: 1.6pt)
  // 可行域：绿色菱形 |β1|+|β2| ≤ 3²
  poly(P, ((230, 940), (400, 1125), (230, 1310), (60, 1125)), fill: rgb("#5abb3a"), stroke: none, close: true)
  draw.content(P(cx, cy), text(font: sans-font, size: 11pt, weight: "bold", "β*"), anchor: "center", padding: 0pt)
  draw.content(P(310, 1335), [|β_1|+|β_2| < 3^2], anchor: "west", padding: 0pt)
  draw.content(P(165, 82), text(font: sans-font, size: 15pt, "β2"), anchor: "center", padding: 0pt)
  draw.content(P(1000, 1155), text(font: sans-font, size: 15pt, "β1"), anchor: "center", padding: 0pt)
  draw.content(P(965, 62), text(font: sans-font, size: 15pt, "Contours of"), anchor: "center", padding: 0pt)
  draw.content(P(965, 122), text(font: sans-font, size: 15pt, "RSS(β)=‖y−Xβ‖²"), anchor: "center", padding: 0pt)
})
