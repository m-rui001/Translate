// =====================================================================
// 图 4.4 —— 高等离子体密度近似下平行传播的冷等离子体色散关系（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig4_4.png（787×589 px）
// 纵轴 frequency ω，横轴 wave vector k；红色 R 模、蓝色 L 模各有两支：
// 上方由截止频率 ω_R=0、ω_L=0 起始的光波支；下方从原点出发并在
// ω_ce、ω_ci 处趋平的 cyclotron modes。原点附近标 Alfvén wave。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 787
#let H = 589
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)

#let cred = rgb("#e0356a")
#let cblu = rgb("#3b3fb5")

#canvas({
  bg(W, H, u)

  // 坐标轴
  arrow((100, 525), (740, 525), u, color: ink, w: lw(1.6, u), scale: 0.9)
  arrow((100, 525), (100, 22), u, color: ink, w: lw(1.6, u), scale: 0.9)
  draw.content(P(42, 200, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: sfont, size: 17pt)[频率 $ω$]))
  draw.content(P(650, 566, u), anchor: "center", text(font: sfont, size: 17pt)[波矢 #h(0.1em) $k$])

  // 关键频率水平虚线
  let y-r0 = 200
  let y-l0 = 246
  let y-ce = 318
  let y-ci = 360
  draw.line(P(100, y-ce, u), P(730, y-ce, u), stroke: (paint: ink, thickness: lw(1.1, u), dash: (2.5pt, 2.5pt)))
  draw.line(P(100, y-ci, u), P(730, y-ci, u), stroke: (paint: ink, thickness: lw(1.1, u), dash: (2.5pt, 2.5pt)))
  draw.content(P(90, y-ce, u), anchor: "east", text(font: sfont, size: 13pt)[$ω_("ce")$])
  draw.content(P(90, y-ci, u), anchor: "east", text(font: sfont, size: 13pt)[$ω_("ci")$])
  draw.content(P(555, y-ce + 22, u), anchor: "center", text(font: sfont, size: 11pt)[电子回旋共振])
  draw.content(P(548, y-ci + 26, u), anchor: "center", text(font: sfont, size: 11pt)[离子回旋共振])

  // 上方光波支：R 模（红）从 ω_R=0 起，L 模（蓝）从 ω_L=0 起
  curve(((110, y-r0), (210, y-r0 - 8), (320, 140), (430, 80), (505, 30)), u, color: cred, w: lw(1.9, u))
  curve(((110, y-l0), (220, y-l0 - 8), (330, 170), (420, 105), (490, 55)), u, color: cblu, w: lw(1.9, u))
  // 下方回旋波支（从原点起，趋近 ω_ce 与 ω_ci）
  curve(((100, 525), (155, 480), (215, 405), (270, 350), (330, 330), (400, y-ce + 4), (460, y-ce)), u, color: cred, w: lw(1.9, u))
  curve(((100, 525), (150, 505), (210, 465), (270, 430), (340, 395), (410, y-ci + 4), (460, y-ci)), u, color: cblu, w: lw(1.9, u))

  // 截止频率标注
  draw.content(P(90, y-r0, u), anchor: "east", text(font: sfont, size: 13pt, fill: cred)[$ω_("R=0")$])
  draw.content(P(90, y-l0, u), anchor: "east", text(font: sfont, size: 13pt, fill: cblu)[$ω_("L=0")$])

  // 模式文字
  draw.content(P(392, 188, u), anchor: "center", text(font: sfont, size: 15pt, fill: cred)[R 模])
  draw.content(P(392, 222, u), anchor: "center", text(font: sfont, size: 15pt, fill: cblu)[L 模])
  draw.content(P(305, 345, u), anchor: "center", text(font: sfont, size: 12pt)[回旋模])
  // Alfvén wave 标注与向左箭头
  draw.content(P(300, 485, u), anchor: "center", text(font: sfont, size: 13pt)[Alfvén 波])
  arrow((300, 470), (155, 512), u, color: ink, w: lw(1.4, u), scale: 0.75)
})
