// =====================================================================
// 图 7.4 —— ICME、激波和鞘区（左）与 SIR（右）示意（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig7_4.png（1161×617 px）
// 左：太阳、ICME 磁通量绳（黑色螺旋边界 + 黄色云团 + 蓝色螺旋磁力线）、
//     红色激波面、鞘区、地球与行星际磁场 B；
// 右：快流/慢流相互作用区（SIR）、红色流界面、DRS/DFS、B 与地球位置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1161
#let H = 617
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

#let sunc = rgb("#f2c81e")
#let bcol = rgb("#3f4f9c")
#let rcol = rgb("#e03545")

#canvas({
  bg(W, H, u)

  // ================= 左：ICME + 激波 + 鞘区 =================
  // 太阳（左上）
  circ(245, 55, 34, u, fill: sunc, color: none, w: 0pt)
  draw.content(P(160, 62, u), anchor: "center", text(font: cfont, size: 12pt)[太阳])

  // 黄色磁通量绳云团（柔边：多层浅黄椭圆）
  for (k, col) in ((1.0, rgb("#fbf3d0")), (0.85, rgb("#f8e9ae")), (0.68, rgb("#f5dd8a"))) {
    oval(320, 260, 150 * k, 185 * k, u, fill: col, color: none, w: 0pt)
  }

  // 磁通量绳边界（黑色闭合卵形/水滴形）
  let rope = ((240, 92), (200, 120), (168, 200), (162, 290), (185, 375), (240, 425),
              (310, 438), (385, 420), (438, 360), (458, 275), (452, 190), (420, 125), (300, 92))
  curve(rope, u, color: ink, w: lw(3.2, u), close: true)

  // 蓝色螺旋磁力线（沿通量绳边界内外缠绕的波浪线）
  for sign in (-1, 1) {
    let ps = ()
    for k in range(0, 61) {
      let t = k / 60
      let yy = 108 + t * 322
      let xx = if sign < 0 { 198 + 22 * calc.sin(t * 2 * calc.pi * 5.5) - 28 * calc.sin(t * calc.pi) } else { 425 - 22 * calc.sin(t * 2 * calc.pi * 5.5) + 28 * calc.sin(t * calc.pi) }
      ps.push((xx, yy))
    }
    curve(ps, u, color: bcol, w: lw(1.3, u))
  }

  // 行星际磁场 B：从太阳右侧绕出的多条蓝色磁力线
  for k in range(0, 7) {
    let off = k * 24
    curve(((280, 55 + k * 3), (430 + off, 30 + k * 8), (560 + off * 0.4, 120 + k * 12),
           (620 + off * 0.2, 300 + k * 8), (600, 470 + k * 12), (540, 540 + k * 8)),
      u, color: bcol, w: lw(1.1, u))
  }
  // 指向外侧/下方的蓝色箭头
  arrow((100, 150), (55, 130), u, color: bcol, w: lw(1.3, u), scale: 0.7)
  arrow((120, 490), (65, 525), u, color: bcol, w: lw(1.3, u), scale: 0.7)
  arrow((215, 500), (185, 560), u, color: bcol, w: lw(1.3, u), scale: 0.7)
  arrow((510, 350), (540, 430), u, color: bcol, w: lw(1.3, u), scale: 0.7)
  // 磁尾状的蓝色外弧
  curve(((420, 90), (490, 130), (540, 240), (555, 350), (540, 450)), u, color: bcol, w: lw(1.2, u))

  // 鞘区波动界线（细蓝波浪）
  let wav = ()
  for k in range(0, 61) {
    let t = k / 60
    wav.push((140 + t * 300, 440 + 12 * calc.sin(t * 2 * calc.pi * 9)))
  }
  curve(wav, u, color: bcol, w: lw(1.1, u))

  // 红色激波面（大弧，从左中向下弯到右中）
  curve(((18, 205), (22, 330), (70, 430), (160, 490), (290, 525), (420, 510), (520, 450), (565, 345)),
    u, color: rcol, w: lw(2.6, u))

  // 中文标注
  draw.content(P(75, 228, u), anchor: "center", text(font: cfont, size: 12pt)[激波])
  draw.content(P(185, 432, u), anchor: "center", text(font: cfont, size: 12pt)[鞘区])
  draw.rect(P(200, 282, u), P(360, 320, u), fill: white, stroke: none)
  draw.content(P(280, 300, u), anchor: "center", text(font: cfont, size: 12pt)[磁通量绳])
  draw.content(P(475, 490, u), anchor: "center", text(fill: bcol, size: 16pt, weight: "bold")[B])
  draw.content(P(145, 510, u), anchor: "center", text(font: pfont, size: 11pt, style: "italic")[E])
  draw.content(P(200, 510, u), anchor: "center", text(font: cfont, size: 12pt)[地球])

  // ================= 右：SIR（快流/慢流相互作用） =================
  // 太阳（右上）
  circ(910, 48, 30, u, fill: sunc, color: none, w: 0pt)

  // 快流（左侧）与慢流（右侧）的磁力线
  for k in range(0, 6) {
    curve(((840 + k * 10, 95 + k * 6), (760 - k * 4, 230 + k * 8), (690 - k * 10, 370 + k * 10), (640 - k * 12, 520 + k * 10)),
      u, color: bcol, w: lw(1.1, u))
  }
  for k in range(0, 5) {
    curve(((910 + k * 8, 90 + k * 6), (980 + k * 6, 200 + k * 8), (1020 + k * 2, 350 + k * 8), (1000, 480 + k * 8)),
      u, color: bcol, w: lw(1.1, u))
  }
  // 快流-慢流之间的红色流界面（向外弯曲）
  curve(((895, 95), (875, 180), (850, 290), (830, 410), (820, 500)), u, color: rcol, w: lw(2.4, u))
  // DRS（左）与 DFS（右）黑线
  curve(((720, 480), (760, 440), (785, 400), (820, 350), (850, 330), (880, 320)), u, color: ink, w: lw(2.4, u))
  curve(((880, 500), (890, 440), (880, 400), (885, 360), (900, 330)), u, color: ink, w: lw(2.2, u))
  // 从小太阳下方发出的多条黑色小箭头（流界面/压缩）
  for k in range(-3, 4) {
    let sx = 880 + k * 12
    arrow((sx, 95), (sx + k * 10, 135), u, color: ink, w: lw(1.0, u), scale: 0.6)
  }
  // 太阳右侧小箭头
  arrow((985, 95), (1030, 105), u, color: ink, w: lw(1.2, u), scale: 0.7)

  // 标注
  draw.content(P(745, 265, u), anchor: "center", text(font: cfont, size: 12pt)[快流])
  draw.content(P(1075, 265, u), anchor: "center", text(font: cfont, size: 12pt)[慢流])
  draw.content(P(680, 480, u), anchor: "center", text(font: pfont, size: 11pt)[DRS])
  draw.content(P(930, 545, u), anchor: "center", text(font: pfont, size: 11pt)[DFS])
  draw.content(P(1015, 430, u), anchor: "center", text(fill: bcol, size: 16pt, weight: "bold")[B])
  // 地球（右下蓝点）
  draw.circle(P(880, 560, u), radius: 13 * u, fill: rgb("#3f4f9c"), stroke: none)
})
