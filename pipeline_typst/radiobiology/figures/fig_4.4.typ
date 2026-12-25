// =====================================================================
// 图 4.4 —— 丝状阳极（wire anode）平行板电离室结构示意
// 原图：pipeline_typst/radiobiology/figures/fig_4.4.png（934×374 px）
// 上下阴极板之间为高压区，中间一排阳极丝；入射粒子沿径迹电离，
// 电子漂向阳极丝、正离子漂向阴极；信号经电阻 R 与放大器 A 输出。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 934
#set page(width: W * 1cm, height: 374 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb(40, 90, 160)
#let c-red = rgb(200, 40, 40)
#let c-green = rgb(50, 150, 70)

#context canvas({
  draw.rect(P(0, 0), P(934, 374), fill: white, stroke: none)

  // ================= 电离室主体 =================
  draw.rect(P(185, 55), P(740, 200), fill: rgb(222, 222, 222), stroke: none)
  draw.line(P(185, 55), P(740, 55), stroke: 4pt + c-blue)
  draw.line(P(185, 200), P(740, 200), stroke: 4pt + c-blue)
  // 一排阳极丝（灰色圆点）
  for i in range(11) {
    draw.circle(P(205 + i * 52, 128), radius: 9 * u, fill: rgb(130, 130, 130), stroke: none)
  }

  // 右侧标注
  draw.content(P(770, 32), text(size: 12pt, weight: "bold")[阴极], anchor: "mid-west")
  draw.content(P(770, 128), text(size: 12pt, weight: "bold")[阳极（丝）], anchor: "mid-west")
  draw.content(P(775, 225), text(size: 12pt, weight: "bold")[阴极], anchor: "mid-west")

  // ================= 左侧高压回路 =================
  // 上极板 → 左 → 下
  draw.line(P(185, 55), P(88, 55), P(88, 245), stroke: 1.6pt + c-blue)
  // 下极板 → 左 → 下（与同一竖线相连）
  draw.line(P(185, 200), P(88, 200), stroke: 1.6pt + c-blue)
  // 高压电池符号（多条水平线）
  draw.line(P(78, 252), P(98, 252), stroke: 2pt + c-blue)
  draw.line(P(70, 266), P(106, 266), stroke: 2pt + c-blue)
  draw.line(P(78, 280), P(98, 280), stroke: 2pt + c-blue)
  draw.line(P(70, 294), P(106, 294), stroke: 2pt + c-blue)
  draw.line(P(78, 308), P(98, 308), stroke: 2pt + c-blue)
  draw.line(P(88, 245), P(88, 252), stroke: 1.6pt + c-blue)
  draw.line(P(88, 308), P(88, 335), stroke: 1.6pt + c-blue)
  // 接地
  draw.line(P(65, 335), P(111, 335), stroke: 2pt + c-blue)
  draw.line(P(73, 343), P(103, 343), stroke: 2pt + c-blue)
  draw.line(P(81, 351), P(95, 351), stroke: 2pt + c-blue)
  draw.content(P(48, 272), text(size: 13pt, weight: "bold")[HV], anchor: "center")

  // ================= 阳极输出：电阻 R 与接地 =================
  // 从阳极丝 (257,128) 向下引线
  draw.line(P(257, 128), P(257, 260), stroke: 1.6pt + black)
  // R（绿色电阻）
  draw.rect(P(247, 240), P(267, 300), fill: c-green, stroke: black + 1.5pt)
  draw.content(P(228, 270), text(size: 12pt, weight: "bold")[R], anchor: "center")
  // 接地
  draw.line(P(257, 300), P(257, 328), stroke: 1.6pt + black)
  draw.line(P(232, 328), P(282, 328), stroke: 2pt + black)
  draw.line(P(241, 337), P(273, 337), stroke: 2pt + black)
  draw.line(P(250, 346), P(264, 346), stroke: 2pt + black)

  // ================= 放大器 A 与输出 =================
  draw.line(P(257, 235), P(430, 235), stroke: 1.6pt + black)
  draw.line(P(400, 215), P(400, 280), P(465, 248), fill: white, stroke: 1.8pt + black, close: true)
  draw.content(P(418, 247), text(size: 12pt, weight: "bold")[A], anchor: "center")
  draw.line(P(465, 248), P(665, 248), stroke: 1.8pt + black)
  draw.circle(P(670, 248), radius: 5 * u, fill: black, stroke: none)
  draw.content(P(625, 278), text(size: 12pt, weight: "bold")[O/P], anchor: "center")

  // ================= 电离径迹与电荷 =================
  // 黑色斜线（径迹）：从腔内右下方到顶部左侧
  draw.line(P(520, 215), P(412, 55), stroke: 2.2pt + black)
  draw.line(P(412, 55), P(414, 78), stroke: 2.2pt + black)
  draw.line(P(412, 55), P(430, 68), stroke: 2.2pt + black)
  draw.content(P(380, 38), text(size: 13pt, weight: "bold")[p+], anchor: "center")
  // 红色箭头：电子漂向阳极丝
  draw.line(P(478, 80), P(478, 118), stroke: 2pt + c-red)
  draw.line(P(478, 118), P(473, 108), stroke: 2pt + c-red)
  draw.line(P(478, 118), P(483, 108), stroke: 2pt + c-red)
  draw.content(P(468, 68), text(size: 13pt, fill: c-red, weight: "bold")[e-], anchor: "center")
  // 红色箭头：正离子漂向阴极
  draw.line(P(417, 150), P(417, 188), stroke: 2pt + c-red)
  draw.line(P(417, 188), P(412, 178), stroke: 2pt + c-red)
  draw.line(P(417, 188), P(422, 178), stroke: 2pt + c-red)
  draw.content(P(428, 158), text(size: 13pt, fill: c-red, weight: "bold")[I+], anchor: "mid-west")

  // 阴极标签（左上）
  draw.content(P(720, 12), text(size: 12pt, weight: "bold")[阴极], anchor: "mid-west")
})
