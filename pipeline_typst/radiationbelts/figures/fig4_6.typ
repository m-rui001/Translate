// =====================================================================
// 图 4.6 —— 冷等离子体近似中垂直传播波的色散关系（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig4_6.png（787×526 px）
// 纵轴 frequency ω，横轴 wave vector k；红色 O 模（与无磁化冷等离子体
// 电磁波相同），蓝色 X 模有三个分支：高频 X 支、趋于 ω_UHR 的 X 支、
// 趋于 ω_LHR 的磁声模支。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 787
#let H = 526
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)

#let cred = rgb("#e0356a")
#let cblu = rgb("#3b3fb5")

#canvas({
  bg(W, H, u)

  // 坐标轴
  arrow((95, 470), (745, 470), u, color: ink, w: lw(1.6, u), scale: 0.9)
  arrow((95, 470), (95, 22), u, color: ink, w: lw(1.6, u), scale: 0.9)
  draw.content(P(40, 180, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: sfont, size: 17pt)[频率 $ω$]))
  draw.content(P(665, 504, u), anchor: "center", text(font: sfont, size: 17pt)[波矢 #h(0.1em) $k$])

  // 分支曲线
  // 高频 X 模（蓝）与 O 模（红）
  curve(((100, 115), (230, 105), (360, 85), (450, 45)), u, color: cblu, w: lw(1.9, u))
  curve(((100, 185), (230, 175), (360, 140), (450, 55)), u, color: cred, w: lw(1.9, u))
  // 中频 X 模（蓝）趋于 ω_UHR
  curve(((100, 430), (200, 425), (320, 405), (420, 370), (470, 350), (515, 348)), u, color: cblu, w: lw(1.9, u))
  // 低频磁声模（蓝）趋于 ω_LHR
  curve(((100, 455), (160, 450), (210, 440), (260, 420), (320, 400), (390, 393), (455, 392)), u, color: cblu, w: lw(1.9, u))
  // 虚线频率参考（ω_pe, ω_UHR, ω_LHR）
  draw.line(P(95, 115, u), P(730, 115, u), stroke: (paint: ink, thickness: lw(1.0, u), dash: (2.5pt, 2.5pt)))
  draw.line(P(95, 348, u), P(730, 348, u), stroke: (paint: ink, thickness: lw(1.0, u), dash: (2.5pt, 2.5pt)))
  draw.line(P(95, 392, u), P(730, 392, u), stroke: (paint: ink, thickness: lw(1.0, u), dash: (2.5pt, 2.5pt)))
  draw.content(P(82, 115, u), anchor: "east", text(font: sfont, size: 12pt)[$ω_("pe")$])
  draw.content(P(82, 348, u), anchor: "east", text(font: sfont, size: 12pt)[$ω_("UHR")$])
  draw.content(P(82, 392, u), anchor: "east", text(font: sfont, size: 12pt)[$ω_("LHR")$])

  // 模式标注
  draw.content(P(540, 115, u), anchor: "center", text(font: sfont, size: 12pt, fill: cblu)[X 模])
  draw.content(P(540, 185, u), anchor: "center", text(font: sfont, size: 12pt, fill: cred)[O 模])
  draw.content(P(570, 335, u), anchor: "center", text(font: sfont, size: 12pt, fill: cblu)[X 模])
  draw.content(P(560, 425, u), anchor: "center", text(font: sfont, size: 12pt)[磁声模])
})
