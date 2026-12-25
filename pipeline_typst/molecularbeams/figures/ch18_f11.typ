// 图 18.11　1.4 MeV/u U³²⁺ 与 Ne 碰撞的微分截面 (dσ/dδ) 随偏转角 δ 变化（对数纵轴）
// 实心圆：实验测量值；空心方块：nCTMC 计算的反射项 (dσ/dδ)_R；实心方块：nCTMC 的穿透项 (dσ/dδ)_P
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1073
#let H = 708
#let w-cm = 12
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.4pt, lang: "zh", region: "cn")
// 像素坐标 → 画布坐标（左上原点，y 向下）
#let P(x, y) = (x * u, -y * u)

#context canvas({
  // 满幅白色底板，固定包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let frame = 1.4pt + rgb("#111111")

  // 坐标框：左 143.5、右 1060.5、上 7.5、下 607.5
  draw.rect(P(143.5, 7.5), P(1060.5, 607.5), stroke: frame, fill: none)

  // x 轴刻度（0–4，单位 10⁻⁵ rad）与刻度标签
  let xt = ((144, "0"), (366, "1"), (591, "2"), (822, "3"), (1058, "4"))
  for (x, lab) in xt {
    draw.line(P(x, 607.5), P(x, 589), stroke: 1.2pt + rgb("#111111"))
    draw.content(P(x, 628), text(size: 9.6pt, weight: "bold")[#lab], anchor: "north")
  }
  // x 轴标题
  draw.content(P(600, 660), text(size: 10.6pt, weight: "bold")[$delta slash 10^(-5) "rad"$], anchor: "north")

  // y 轴刻度（10⁻⁸、10⁻¹⁰、10⁻¹²、10⁻¹⁴）
  let yt = ((88.5, $10^(-8)$), (261, $10^(-10)$), (434.5, $10^(-12)$), (607.5, $10^(-14)$))
  for (y, lab) in yt {
    draw.line(P(143.5, y), P(162, y), stroke: 1.2pt + rgb("#111111"))
    draw.content(P(128, y), text(size: 9.6pt, weight: "bold")[#lab], anchor: "east")
  }
  // y 轴标题（竖排，自下向上阅读）
  draw.content(P(42, 315), text(size: 10.6pt, weight: "bold", rotate(-90deg, reflow: true)[$(dif sigma slash dif delta) slash "cm"^2$]))

  // ---- 数据点（由原图像素坐标量取）----
  // 实验值：实心圆
  let dots = (
    (204, 149), (221, 137), (243, 137), (265, 142), (281, 155), (298, 171),
    (310, 189), (328, 201), (339, 223), (357, 245), (376, 264), (397, 282),
    (414, 299), (442, 310), (464, 322), (510, 334), (526, 346), (550, 358),
    (574, 363), (602, 372), (624, 377), (691, 392), (729, 406), (752, 412),
    (792, 423), (828, 420), (873, 441), (917, 429), (972, 420), (1034, 466),
  )
  for (x, y) in dots {
    draw.circle(P(x, y), radius: 6.2 * u, fill: rgb("#111111"), stroke: none)
  }
  // nCTMC 反射项：空心方块
  let opn = (
    (157, 222), (168, 197), (175, 177), (226, 172), (266, 206),
    (309, 253), (352, 292), (709, 387), (944, 434),
  )
  for (x, y) in opn {
    draw.rect(P(x - 7, y - 7), P(x + 7, y + 7), fill: white, stroke: 2.2pt + rgb("#111111"))
  }
  // nCTMC 穿透项：实心方块
  let fil = (
    (170, 117), (175, 162), (188, 222), (220, 267), (265, 306),
    (304, 318), (350, 333), (481, 374), (710, 402), (946, 452),
  )
  for (x, y) in fil {
    draw.rect(P(x - 6, y - 6), P(x + 6, y + 6), fill: rgb("#111111"), stroke: none)
  }

  // ---- 左上角能量与碰撞体系标注 ----
  draw.content(P(690, 45), text(size: 10.8pt, weight: "bold")[1.4 MeV/u  U#super[32+] 轰击 Ne], anchor: "west")

  // ---- 图例 ----
  draw.circle(P(624, 160), radius: 6.2 * u, fill: rgb("#111111"), stroke: none)
  draw.content(P(680, 160), text(size: 10.2pt, weight: "bold")[$(dif sigma slash dif delta)_R$ 实验], anchor: "west")
  draw.rect(P(618, 224), P(632, 210), fill: white, stroke: 2.2pt + rgb("#111111"))
  draw.content(P(680, 222), text(size: 10.2pt, weight: "bold")[$(dif sigma slash dif delta)_R$ nCTMC], anchor: "west")
  draw.rect(P(619, 283), P(631, 271), fill: rgb("#111111"), stroke: none)
  draw.content(P(680, 283), text(size: 10.2pt, weight: "bold")[$(dif sigma slash dif delta)_P$ nCTMC], anchor: "west")
})
