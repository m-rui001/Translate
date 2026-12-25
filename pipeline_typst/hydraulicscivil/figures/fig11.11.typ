// =====================================================================
// 图 11.11 —— 带泵管流的能量图（左）与管道特性曲线（右）
// 原图：figures/fig11.11.png（1197×392）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1197
#let H = 392
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let wblue = rgb("#1a7fc1")
#let red = rgb("#d61a1a")
#let green = rgb("#20a020")
#let dash-pat = (7pt, 4pt)
#let ddot = (8pt, 3pt, 1pt, 3pt)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左侧：容器、泵与管路 ----------------
  // 左容器
  draw.line(P(20, 235), P(20, 315), stroke: st(ink, 1.5pt))
  draw.line(P(20, 315), P(105, 315), stroke: st(ink, 1.5pt))
  draw.line(P(105, 290), P(105, 315), stroke: st(ink, 1.5pt))
  draw.line(P(0, 235), P(105, 235), stroke: st(wblue, 1.5pt))
  draw.line(P(45, 215), P(62, 235), stroke: st(wblue, 1.3pt))
  draw.line(P(45, 255), P(62, 235), stroke: st(wblue, 1.3pt))
  draw.line(P(79, 215), P(62, 235), stroke: st(wblue, 1.3pt))
  draw.line(P(79, 255), P(62, 235), stroke: st(wblue, 1.3pt))
  draw.line(P(42, 255), P(82, 255), stroke: st(wblue, 1.3pt))
  draw.line(P(48, 262), P(76, 262), stroke: st(wblue, 1.3pt))

  // 右容器
  draw.line(P(480, 180), P(480, 278), stroke: st(ink, 1.5pt))
  draw.line(P(480, 278), P(560, 278), stroke: st(ink, 1.5pt))
  draw.line(P(560, 180), P(560, 278), stroke: st(ink, 1.5pt))
  draw.line(P(480, 180), P(560, 180), stroke: st(wblue, 1.5pt))
  draw.line(P(520, 160), P(535, 180), stroke: st(wblue, 1.3pt))
  draw.line(P(520, 200), P(535, 180), stroke: st(wblue, 1.3pt))
  draw.line(P(550, 160), P(535, 180), stroke: st(wblue, 1.3pt))
  draw.line(P(550, 200), P(535, 180), stroke: st(wblue, 1.3pt))
  draw.line(P(517, 200), P(553, 200), stroke: st(wblue, 1.3pt))
  draw.line(P(522, 207), P(548, 207), stroke: st(wblue, 1.3pt))

  // 斜管路（左容器 → 右容器）
  draw.line(P(105, 305), P(480, 262), stroke: st(ink, 1.5pt))
  draw.line(P(105, 320), P(480, 278), stroke: st(ink, 1.5pt))
  // 泵：竖连杆 + 圆 + 三角
  draw.line(P(130, 315), P(130, 340), stroke: st(ink, 1.5pt))
  draw.circle(P(130, 355), radius: 10 * u, fill: white, stroke: st(ink, 1.5pt))
  pl(((130, 345), (122, 361), (138, 361)), stroke: st(ink, 1.3pt), close: true)
  // 流量箭头 Q
  arr((190, 320), (245, 305), t: 1.3pt, scale: 0.6)
  txt(260, 330, [$Q$], size: 15pt)

  // 能量线：EGL 红、HGL 绿
  draw.line(P(0, 235), P(130, 235), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(0, 235), P(130, 235), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(P(130, 235), P(130, 115), stroke: st(red, 1.5pt))
  draw.line(P(130, 235), P(130, 140), stroke: st(green, 1.5pt))
  draw.line(P(130, 115), P(476, 165), stroke: st(red, 1.5pt, dash: ddot))
  draw.line(P(130, 140), P(476, 185), stroke: st(green, 1.5pt, dash: dash-pat))
  draw.line(P(476, 165), P(476, 180), stroke: st(red, 1.5pt))
  draw.line(P(476, 185), P(476, 180), stroke: st(green, 1.5pt))

  // 泵扬程 H_p 尺寸线
  draw.line(P(150, 115), P(150, 240), stroke: st(ink, 1.2pt))
  draw.line(P(150, 115), P(160, 125), stroke: st(ink, 1.2pt))
  draw.line(P(150, 240), P(160, 230), stroke: st(ink, 1.2pt))
  txt(180, 170, [$H_p$], size: 15pt)

  // ---------------- 右侧：管道特性曲线 ----------------
  // 坐标轴
  draw.line(P(690, 30), P(690, 340), stroke: st(ink, 1.5pt),
    mark: (end: "stealth", scale: 0.7, fill: ink))
  draw.line(P(690, 340), P(1140, 340), stroke: st(ink, 1.5pt),
    mark: (end: "stealth", scale: 0.7, fill: ink))
  txt(640, 40, [$H_p$], size: 15pt)
  txt(1100, 328, [$Q$], size: 15pt)

  // 特性曲线
  draw.catmull(
    P(695, 230), P(760, 226), P(830, 220), P(900, 210), P(970, 192),
    P(1030, 165), P(1080, 135), P(1110, 108),
    stroke: st(ink, 1.8pt),
  )
  // H_geo 与 H_loss 标注
  txt(645, 220, [$H_"geo"$], size: 14pt)
  draw.line(P(690, 230), P(740, 230), stroke: st(ink, 1.0pt))
  txt(642, 130, [$H_"loss"$], size: 14pt)
  draw.line(P(708, 145), P(708, 225), stroke: st(ink, 1.3pt),
    mark: (start: "stealth", end: "stealth", scale: 0.55, fill: ink))
})
