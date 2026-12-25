// =====================================================================
// 图 12.18 —— 第二信使介导的信号转导与 cAMP 结构（CeTZ 手工重绘）
// 原图：fig_12.18.png（1069×868 px）
// 左：激素→受体→腺苷酸环化酶→cAMP→激酶→磷酸化级联；右：cAMP 结构式
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1069
#let H = 868
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#E01515")
#let blue = rgb("#3A8AE0")
#let gold = rgb("#E0B020")
#let orange = rgb("#F0A080")
#let green = rgb("#3AA030")
#let purple = rgb("#8A50C0")
// 红色激素（五边形）
#let hormone(x, y, s: 1) = draw.line(P(x, y - 24 * s), P(x + 20 * s, y + 18 * s), P(x - 20 * s, y + 18 * s), close: true, fill: red, stroke: none)
// 蓝色受体
#let receptor(x, y, s: 1) = {
  draw.line(P(x - 28 * s, y - 30 * s), P(x + 28 * s, y - 30 * s), P(x + 24 * s, y + 26 * s), P(x - 24 * s, y + 26 * s), close: true, fill: blue, stroke: none)
  draw.line(P(x - 14 * s, y - 30 * s), P(x - 8 * s, y - 4 * s), P(x + 8 * s, y - 4 * s), P(x + 14 * s, y - 30 * s), close: true, fill: white, stroke: none)
}
// 金色腺苷酸环化酶
#let cyclase(x, y, w: 70) = draw.rect(P(x - w / 2, y - 18), P(x + w / 2, y + 18), fill: gold, stroke: none)
// 橙色 cAMP 团块
#let orange-blob(cx, cy) = {
  draw.line(P(cx - 40, cy - 18), P(cx - 10, cy - 30), P(cx + 30, cy - 22), P(cx + 45, cy), P(cx + 35, cy + 22), P(cx + 10, cy + 26), P(cx - 25, cy + 20), P(cx - 42, cy + 4), close: true, fill: orange, stroke: stroke(paint: rgb("#C06A40"), thickness: 1pt))
  draw.bezier(P(cx - 22, cy), P(cx - 10, cy - 12), P(cx + 12, cy - 2), P(cx + 22, cy - 12), stroke: 1pt)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(520, 34), text(size: 13.98pt, weight: "bold", style: "italic", fill: ink)[第二信使介导的信号转导], anchor: "center")
  draw.content(P(520, 82), text(size: 13.98pt, weight: "bold", fill: ink)[例如，无法进入细胞的激素：], anchor: "center")
  // 细胞膜圆角矩形
  draw.rect(P(25, 155), P(610, 775), radius: 60 * u, stroke: 3pt)
  // 膜上：激素、受体、腺苷酸环化酶
  hormone(42, 200, s: 1)
  receptor(120, 190)
  hormone(155, 165, s: 1)
  draw.content(P(140, 150), text(size: 11.35pt, weight: "bold", fill: ink)[1], anchor: "center")
  draw.line(P(190, 140), P(275, 140), stroke: 2.4pt)
  draw.line(P(262, 132), P(278, 140), P(262, 148), stroke: 2.4pt)
  draw.content(P(225, 118), text(size: 11.35pt, weight: "bold", fill: ink)[2], anchor: "center")
  receptor(300, 175)
  hormone(325, 155, s: 1)
  cyclase(355, 200, w: 70)
  cyclase(455, 200, w: 60)
  for k in range(3) {
    draw.line(P(392 + k * 16, 200), P(402 + k * 16, 200), stroke: 1.6pt)
  }
  draw.content(P(405, 172), text(size: 10.48pt, weight: "bold", fill: ink)[3], anchor: "center")
  // ATP → cAMP
  draw.content(P(330, 265), text(size: 11.35pt, weight: "bold", fill: red)[ATP], anchor: "center")
  draw.line(P(345, 280), P(366, 280), P(366, 300), P(385, 300), stroke: 2pt)
  draw.line(P(378, 293), P(387, 300), P(378, 307), stroke: 2pt)
  orange-blob(400, 300)
  draw.content(P(520, 290), text(size: 11.35pt, weight: "bold", fill: ink)[cAMP（第二信使）], anchor: "center")
  draw.content(P(340, 285), text(size: 11.35pt, weight: "bold", fill: ink)[#text(fill: red)[ATP]], anchor: "center")
  orange-blob(520, 305)
  // 4. cAMP 激活激酶（虚线上指到粉红/黑色激酶）
  for k in range(5) {
    draw.circle(P(465 - k * 22, 300), radius: 1.8 * u, fill: ink, stroke: none)
  }
  draw.line(P(350, 302), P(370, 300), stroke: 2pt)
  draw.content(P(385, 240), text(size: 11.35pt, weight: "bold", fill: ink)[4], anchor: "center")
  draw.line(P(250, 290), P(130, 260), stroke: 1.6pt)
  // 粉红激酶（左）与黑色激酶、ATP/ADP 级联
  draw.rect(P(85, 255), P(140, 285), radius: 14 * u, fill: rgb("#F0B8A8"), stroke: 1pt)
  draw.line(P(105, 268), P(175, 268), stroke: 2.4pt)
  draw.line(P(140, 268), P(200, 300), stroke: 2.4pt)
  draw.line(P(200, 300), P(300, 295), stroke: stroke(paint: ink, thickness: 2.4pt, dash: (1pt, 6pt)))
  draw.line(P(190, 300), P(280, 370), stroke: 2.4pt)
  draw.content(P(75, 345), text(size: 9.61pt, weight: "bold", fill: red)[ATP], anchor: "center")
  draw.content(P(120, 320), text(size: 9.61pt, weight: "bold", fill: ink)[ADP], anchor: "center")
  draw.content(P(170, 415), text(size: 9.61pt, weight: "bold", fill: red, rotate(-38deg, reflow: true)[磷酸化]), anchor: "center")
  draw.content(P(170, 445), text(size: 10.48pt, weight: "bold", fill: ink)[级联], anchor: "center")
  draw.content(P(215, 485), text(size: 11.35pt, weight: "bold", fill: ink)[5], anchor: "center")
  // 级联的下行箭头与小 ATP/ADP 标注
  draw.line(P(250, 350), P(320, 400), stroke: 2.4pt)
  for (x, y, s, c) in ((230, 400, "ATP", red), (300, 370, "ADP", ink), (270, 425, "ATP", red), (330, 410, "ADP", ink), (310, 460, "ATP", red), (370, 445, "ADP", ink), (360, 490, "ATP", red), (400, 470, "ADP", ink)) {
    draw.content(P(x, y), text(size: 8.73pt, weight: "bold", fill: c, rotate(-42deg, reflow: true, s)), anchor: "center")
  }
  // 细胞质效应（紫色）
  draw.content(P(335, 340), text(size: 10.48pt, weight: "bold", fill: purple)[胞质效应], anchor: "center")
  draw.line(P(330, 345), P(330, 365), stroke: 2pt)
  draw.line(P(322, 358), P(330, 368), P(338, 358), stroke: 2pt)
  draw.line(P(330, 370), P(400, 420), stroke: 2pt)
  draw.line(P(330, 370), P(430, 430), stroke: 2pt)
  // 细胞核（椭圆）
  draw.circle(P(455, 470), radius: 105 * u, fill: white, stroke: 2.4pt)
  // 核内绿色 DNA 链（空心小圆串）
  for k in range(11) {
    draw.circle(P(360 + k * 20, 500 + k * 2), radius: 7 * u, fill: rgb("#B0E0A0"), stroke: stroke(paint: green, thickness: 1.6pt))
  }
  // 转录因子 + 磷酸化 P
  draw.rect(P(420, 455), P(450, 485), radius: 8 * u, fill: rgb("#8A4A10"), stroke: none)
  draw.line(P(435, 450), P(445, 420), stroke: 1.6pt)
  draw.line(P(445, 420), P(465, 420), stroke: 2pt)
  draw.content(P(485, 410), text(size: 12.23pt, weight: "bold", fill: red)[P], anchor: "center")
  // 核内黑色转录箭头
  draw.bezier(P(360, 540), P(420, 530), P(460, 550), P(500, 530), stroke: 2.4pt)
  draw.line(P(490, 522), P(504, 530), P(490, 538), stroke: 2.4pt)
  draw.content(P(455, 590), text(size: 10.48pt, weight: "bold", fill: purple)[核效应], anchor: "center")
  // 翻译（底部橙黄核糖体 + 红色多肽）
  for (x, y) in ((200, 620), (245, 625), (285, 620), (320, 630)) {
    draw.rect(P(x - 18, y - 12), P(x + 18, y + 12), radius: 6 * u, fill: orange, stroke: 1pt)
    draw.bezier(P(x - 6, y - 14), P(x - 2, y - 28), P(x + 8, y - 26), P(x + 4, y - 14), stroke: stroke(paint: red, thickness: 2pt))
  }
  draw.content(P(260, 662), text(size: 11.35pt, weight: "bold", fill: ink)[翻译], anchor: "center")
  // 底部 5 条编号说明
  let lines = (
    (solve: [1. A #text(fill: red)[激素] binds membrane #text(fill: blue)[受体]]),
    (solve: [2. A #text(fill: blue)[激素受体] changes shape, binds #text(fill: gold)[腺苷酸环化酶] enzyme]),
    (solve: [3. 由ATP合成的cAMP]),
    (solve: [4. cAMP 激活一种激酶……]),
    (solve: [5. leading to a #text(fill: red)[磷酸化级联] with #text(fill: purple)[胞质的] and/or #text(fill: purple)[核的] effects.]),
  )
  for (i, l) in lines.enumerate() {
    draw.content(P(25, 715 + i * 31), text(size: 8.04pt, weight: "bold", fill: ink, l.solve), anchor: "west")
  }
  // ================= 右侧：cAMP 化学结构 =================
  draw.content(P(820, 250), text(size: 14.85pt, weight: "bold", fill: ink)[环磷酸腺苷（cAMP）], anchor: "center")
  // 几何常数
  let b = 1.8pt
  // 腺嘌呤六元环
  let h6 = ((870, 385), (905, 360), (945, 372), (960, 410), (940, 445), (900, 438))
  for i in range(6) {
    let a = h6.at(i)
    let c = h6.at(calc.rem(i + 1, 6))
    draw.line(P(a.at(0), a.at(1)), P(c.at(0), c.at(1)), stroke: b)
  }
  // 五元环（与六元环稠合）
  let h5 = ((870, 385), (840, 355), (805, 375), (815, 415), (850, 432))
  for i in range(5) {
    let a = h5.at(i)
    let c = h5.at(calc.rem(i + 1, 5))
    draw.line(P(a.at(0), a.at(1)), P(c.at(0), c.at(1)), stroke: b)
  }
  // 嘌呤上的杂原子与基团
  draw.content(P(900, 330), text(size: 10.48pt, weight: "bold", fill: ink)[C], anchor: "center")
  draw.content(P(990, 385), text(size: 10.48pt, weight: "bold", fill: ink)[N], anchor: "center")
  draw.content(P(985, 440), text(size: 10.48pt, weight: "bold", fill: ink)[N], anchor: "center")
  draw.content(P(915, 462), text(size: 10.48pt, weight: "bold", fill: ink)[N], anchor: "center")
  draw.content(P(815, 350), text(size: 10.48pt, weight: "bold", fill: ink)[HC], anchor: "center")
  draw.content(P(780, 385), text(size: 10.48pt, weight: "bold", fill: ink)[N], anchor: "center")
  draw.content(P(965, 315), text(size: 10.48pt, weight: "bold", fill: ink)[NH#sub[2]], anchor: "center")
  draw.line(P(955, 330), P(965, 345), stroke: b)
  // 核糖环（五元环）
  let r5 = ((745, 505), (785, 480), (835, 495), (840, 540), (785, 560))
  for i in range(5) {
    let a = r5.at(i)
    let c = r5.at(calc.rem(i + 1, 5))
    draw.line(P(a.at(0), a.at(1)), P(c.at(0), c.at(1)), stroke: b)
  }
  draw.content(P(760, 490), text(size: 10.48pt, weight: "bold", fill: ink)[O], anchor: "center")
  draw.content(P(735, 470), text(size: 10.48pt, weight: "bold", fill: ink)[H#sub[2]C], anchor: "center")
  draw.line(P(750, 490), P(735, 478), stroke: b)
  draw.content(P(720, 520), text(size: 10.48pt, weight: "bold", fill: ink)[HC], anchor: "center")
  draw.content(P(775, 590), text(size: 10.48pt, weight: "bold", fill: ink)[OH], anchor: "center")
  draw.content(P(865, 525), text(size: 10.48pt, weight: "bold", fill: ink)[CH], anchor: "center")
  draw.line(P(838, 510), P(850, 520), stroke: b)
  // 糖与碱基连接（N-C 键）
  draw.line(P(845, 470), P(825, 445), stroke: 1.6pt)
  // 磷酸基团
  draw.content(P(680, 570), text(size: 12.23pt, weight: "bold", fill: ink)[P], anchor: "center")
  draw.content(P(650, 540), text(size: 9.61pt, weight: "bold", fill: ink)[O#super[-]], anchor: "center")
  draw.content(P(660, 615), text(size: 9.61pt, weight: "bold", fill: ink)[O], anchor: "center")
  draw.line(P(720, 560), P(705, 540), stroke: b)
  draw.line(P(730, 555), P(760, 545), stroke: b)
  draw.line(P(690, 575), P(730, 590), stroke: b)
  draw.line(P(700, 585), P(720, 600), stroke: 1pt)
  draw.line(P(660, 555), P(650, 548), stroke: b)
  draw.line(P(680, 595), P(665, 605), stroke: b)
  draw.line(P(730, 590), P(755, 560), stroke: b)
})
