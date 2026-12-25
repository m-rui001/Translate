// =====================================================================
// 图 4.3 —— 平行传播右旋哨声模与垂直传播 X 模的色散曲面（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig4_3.png（974×939 px）
// 三维坐标：纵轴 ω/ω_cp（0–160）；左下轴 k_∥ r_Lp（10^-4–10^-1）；
// 右下轴 k_⊥ r_Lp（10^-3–10^0）。灰色曲面为两支色散面：
// 左侧低 k_∥ 处陡升的 whistler mode 与右侧高 k_⊥ 处抬升的 X mode。
// 3D 曲面为定性矢量近似（保留峰位、坐标与标注）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 974
#let H = 939
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)

#canvas({
  bg(W, H, u)

  // 三维坐标轴
  arrow((175, 850), (175, 120), u, color: ink, w: lw(1.6, u), scale: 0.9)
  arrow((175, 850), (885, 850), u, color: ink, w: lw(1.6, u), scale: 0.9)
  arrow((175, 850), (70, 910), u, color: ink, w: lw(1.6, u), scale: 0.9)
  draw.content(P(155, 90, u), anchor: "center", text(font: pfont, size: 10pt)[$ω \/ ω_("cp")$])
  draw.content(P(900, 870, u), anchor: "center", text(font: pfont, size: 10pt)[$k_⊥ r_("Lp")$])
  draw.content(P(50, 930, u), anchor: "center", text(font: pfont, size: 10pt)[$k_∥ r_("Lp")$])

  // 纵轴刻度
  for (k, lab) in ((0, "0"), (40, "40"), (80, "80"), (120, "120"), (160, "160")) {
    let yy = 850 - k / 160 * 700
    draw.line(P(175, yy, u), P(188, yy, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(162, yy, u), anchor: "east", text(font: pfont, size: 8pt)[#lab])
  }
  // 右下轴刻度：10^-3, 10^-2, 10^-1, 10^0
  for (i, lab) in ((0, "10^-3"), (1, "10^-2"), (2, "10^-1"), (3, "10^0")) {
    let xx = 300 + i * 180
    draw.line(P(xx, 850, u), P(xx, 838, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(xx, 872, u), anchor: "center", text(font: pfont, size: 8pt)[#$lab$])
  }
  // 左下轴刻度：10^-4, 10^-3, 10^-2, 10^-1
  for (i, lab) in ((0, "10^-4"), (1, "10^-3"), (2, "10^-2"), (3, "10^-1")) {
    let t = 0.2 + i * 0.22
    let xx = 175 - t * 105
    let yy = 850 + t * 60
    draw.line(P(xx, yy, u), P(xx - 11, yy - 4, u), stroke: (paint: ink, thickness: lw(1.0, u)))
    draw.content(P(xx - 16, yy + 14, u), anchor: "east", text(font: pfont, size: 8pt)[#$lab$])
  }

  // ---------- 灰色色散曲面（分层多边形 + 轮廓线） ----------
  // 曲面底面网格：沿 k_∥ 方向从后（左）到前（右），高度随 k_⊥ 变化
  // 主曲面块（高能 plateau，灰）
  let surf = (
    (250, 760), (270, 330), (320, 300), (360, 385), (430, 330), (500, 345),
    (560, 360), (640, 380), (700, 430), (760, 520), (800, 650), (780, 790),
    (700, 830), (560, 810), (420, 800), (320, 790),
  )
  poly(surf, u, fill: rgb("#c9c9c9"), color: rgb("#7a7a7a"), w: lw(1.2, u))
  // 上层较亮面（指示鞍部）
  let top = (
    (300, 380), (380, 300), (470, 290), (560, 320), (640, 370),
    (610, 420), (520, 400), (430, 390), (360, 410),
  )
  poly(top, u, fill: rgb("#e2e2e2"), color: rgb("#8a8a8a"), w: lw(1.0, u))
  // 曲面上若干纬线/轮廓（灰黑细线）
  for k in range(0, 6) {
    let yy = 350 + k * 80
    curve(((290 + k * 20, yy), (420, yy + 15), (560, yy + 10), (680, yy + 40), (760, yy + 90)),
      u, color: rgb("#777777"), w: lw(0.8, u))
  }
  // 右侧 X 模抬升面（较深灰）
  let xmode = ((560, 560), (640, 470), (720, 430), (800, 470), (840, 590), (790, 700), (680, 720), (600, 660))
  poly(xmode, u, fill: rgb("#bdbdbd"), color: rgb("#6a6a6a"), w: lw(1.0, u))
  // 曲面上的高亮边缘（浅灰）
  curve(((270, 330), (320, 300), (360, 385), (430, 330), (500, 345), (600, 360), (700, 430)),
    u, color: rgb("#8a8a8a"), w: lw(1.4, u))

  // 文字标注
  draw.content(P(300, 700, u), anchor: "center", text(font: pfont, size: 11pt)[哨声模])
  draw.content(P(795, 760, u), anchor: "center", text(font: pfont, size: 11pt)[X 模])
})
