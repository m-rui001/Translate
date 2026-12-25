// =====================================================================
// p145_0 —— 牧草高度与产草量（feed-on-offer）及补充料采食量关系
// 原图：p145_0.jpg（950×570）
// 内容：横轴 Pasture height (cm) 0–14，纵轴 Feed-on-offer (kg/ha) or DMI (g/day) 0–3500；
//       黑色实线（随牧草高度线性上升的产草量）、蓝色菱形点线（线性上升的补充量）、
//       红色虚线（先快后慢的曲线）。
// 说明：坐标按原图像素量取（x 轴 0 在 125，每 1cm 约 53.5px；y 轴 0 在 480，每 500 为 56px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 950
#let H = 570
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

#let c-blue = rgb("#1f4fa0")
#let c-red = rgb("#d01020")

// 像素换算：x 轴 0 → 125，每 1cm 53.5px；y 轴 0 → 480，每 500 为 56px
#let X(v) = 125 + v * 53.5
#let Y(v) = 480 - v * 0.112

// 蓝色菱形点线的像素坐标（(1,450) 起，依次到 14cm）
#let blue-pts = ((178, 430), (232, 397), (342, 332), (448, 281), (555, 230), (662, 180), (768, 128), (874, 77), (895, 64))
// 红色虚线的像素坐标
#let red-pts = ((180, 430), (232, 325), (285, 270), (340, 240), (390, 222), (500, 203), (600, 192), (700, 183), (800, 175), (890, 163))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(100, 480), P(930, 480), stroke: st(rgb("#888888"), 0.8pt))
  draw.line(P(100, 480), P(100, 35), stroke: st(rgb("#888888"), 0.8pt))
  // x 刻度 0–14 每 2
  for i in range(0, 8) {
    let v = i * 2
    let x = X(v)
    draw.line(P(x, 480), P(x, 488), stroke: st(rgb("#888888"), 0.8pt))
    txt(x, 502, str(v), size: 8pt)
  }
  // y 刻度 0–3500 每 500
  for i in range(0, 8) {
    let v = i * 500
    let y = Y(v)
    draw.line(P(92, y), P(100, y), stroke: st(rgb("#888888"), 0.8pt))
    if v == 0 { txt(86, y, [0], size: 8pt, anchor: "east") } else { txt(86, y, str(v), size: 8pt, anchor: "east") }
  }
  // 轴标题
  txt(480, 542, [草层高度（cm）], size: 9pt, weight: "bold")
  txt(42, 258, [牧草供应量（kg/ha）或干物质（g/日）], size: 8.6pt, weight: "bold", angle: -90deg)

  // ---------------- 三条曲线 ----------------
  pl(blue-pts, stroke: st(c-blue, 1.9pt))
  for pt in blue-pts { draw.line(P(pt.at(0), pt.at(1) - 5), P(pt.at(0) + 5, pt.at(1)), P(pt.at(0), pt.at(1) + 5), P(pt.at(0) - 5, pt.at(1)), close: true, fill: c-blue, stroke: none) }
  pl(red-pts, stroke: st(c-red, 1.9pt, dash: (array: (5pt, 3pt))))
})
