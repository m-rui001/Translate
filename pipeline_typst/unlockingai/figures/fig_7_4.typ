// =====================================================================
// 图 7.4  约束规划图：从起点 A 到终点 B 的路径与各边约束
// 原图：fig_7_4.png（932×324 px）。绿色 A、蓝色 B，中间灰蓝节点 C/D/E/F，
// 粗箭头标注 C=1 / C=2 / C=3。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 932
#let H = 324
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let dark = rgb("#4a5a64")
#let green = rgb("#12a88a")
#let blue = rgb("#1273a8")

#canvas({
  draw.rect(P(0, 0), P(932, 324), fill: white, stroke: none)
  // 节点
  let node(cx, cy, r, t, col) = {
    draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)
    draw.content(P(cx, cy), text(size: 14pt, fill: white, t), anchor: "center")
  }
  node(48, 154, 36, [A], green)
  node(252, 46, 36, [C], dark)
  node(456, 88, 36, [F], dark)
  node(310, 226, 36, [D], dark)
  node(506, 178, 36, [E], dark)
  node(890, 152, 36, [B], blue)
  // 粗箭头 + 白色约束标签
  let wide(x1, y1, x2, y2, label, lx, ly, rot: 0deg, col: dark) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: 11pt + col, mark: (end: ">", fill: col, scale: 1.4))
    draw.content(P(lx, ly), text(size: 12pt, fill: white, rotate(rot)[#label]), anchor: "center")
  }
  wide(74, 132, 224, 58, [C=2], 142, 84, rot: -28deg)
  wide(76, 178, 270, 214, [C=3], 166, 200, rot: 14deg)
  wide(280, 78, 360, 132, [C=1], 314, 106, rot: 70deg)
  wide(332, 52, 610, 68, [C=1], 472, 54, rot: 3deg)
  wide(346, 244, 470, 198, [C=1], 404, 224, rot: -20deg)
  wide(536, 164, 600, 112, [C=1], 572, 132, rot: -48deg)
  wide(490, 116, 772, 150, [C=1], 630, 140, rot: 6deg)
  wide(712, 86, 796, 130, [C=2], 754, 96, rot: 36deg)
})
