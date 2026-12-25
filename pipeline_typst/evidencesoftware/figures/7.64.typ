// =====================================================================
// 图 7.64 —— 五个 ANTLR 版本的项目结构网络图（红节点、青色边）
// 原图：figures/7.64.png（747×1216 px）
// 子图标题：antlr-2.4.0、antlr-3.0、antlr-2.7.3、antlr-3.1、antlr-2.7.7。
// 节点位置为近似重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 9.5
#let u = W / 747
#set page(width: W*1cm, height: 1216 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let RD = rgb("#D02020")
#let CY = rgb("#20C0C0")
#let rnd(i) = { let v = calc.sin(i * 12.9898 + 1.9) * 43758.5453; v - calc.floor(v) }

#let net(cx, cy, title, n, seed) = {
  draw.content(P(cx, cy - 30), text(size: 8.5pt)[#title], anchor: "center")
  let pts = ()
  for i in range(n) {
    let a = 6.283185 * i / n + 0.3 * rnd(i + seed)
    let r = 30 + 85 * rnd(i + seed + 10)
    pts.push((cx + r * calc.cos(a), cy + 20 + r * 0.75 * calc.sin(a)))
  }
  for i in range(n) {
    for k in range(1, 3) {
      let j = calc.rem(i * 2 + k * 3 + seed, n)
      draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(j).at(0), pts.at(j).at(1)), stroke: 0.8pt + CY)
    }
  }
  for (x, y) in pts { draw.circle(P(x, y), radius: 5.5 * u, fill: RD, stroke: none) }
}

#context canvas({
  draw.rect(P(0, 0), P(747, 1216), fill: white, stroke: none)
  net(190, 150, "antlr-2.4.0", 6, 1)
  net(560, 150, "antlr-3.0", 10, 2)
  net(190, 470, "antlr-2.7.3", 8, 3)
  net(560, 470, "antlr-3.1", 9, 4)
  net(180, 820, "antlr-2.7.7", 10, 5)
})
