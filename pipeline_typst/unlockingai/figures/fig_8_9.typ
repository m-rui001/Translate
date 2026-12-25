// =====================================================================
// 图 8.9  汽车零部件语义知识图谱（对象 / 特征 / 方法 / 参数）
// 原图：fig_8_9.png（1087×700 px）。蓝色椭圆为对象节点，绿色矩形为
// 特征值，黄色矩形为方法/参数；实线为部件/特征关系，虚线为连接关系。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.5
#let u = W / 1087
#let H = 740
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh")
#let obj-fill = rgb("#b9d3ea")
#let obj-stroke = rgb("#2f6699")
#let feat-fill = rgb("#cfe8c9")
#let feat-stroke = rgb("#4f8a4a")
#let meth-fill = rgb("#f6e2a9")
#let meth-stroke = rgb("#b38a2e")
#let blue = rgb("#2b6aa3")
#let green = rgb("#3f8a3a")
#let orange = rgb("#c06a1e")
#let brown = rgb("#a06a20")

#let oval(cx, cy, rx, ry, t) = {
  let pts = ()
  for i in range(65) {
    let a = 2 * calc.pi * i / 64
    pts.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: obj-fill, stroke: 0.9pt + obj-stroke)
  draw.content(P(cx, cy), text(size: 6.4pt, t), anchor: "center")
}
#let box(x1, y1, x2, y2, t, fill-h, stroke-h, fs: 6.4pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill-h, stroke: 0.9pt + stroke-h, radius: 2pt)
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs, t), anchor: "center")
}
#let rel(x1, y1, x2, y2, col, w: 1pt) = draw.line(P(x1, y1), P(x2, y2), stroke: w + col)
#let tag(x, y, t, col, rot: 0deg) = draw.content(P(x, y), text(size: 5.8pt, fill: col, rotate(rot)[#t]), anchor: "center")

#canvas({
  draw.rect(P(0, 0), P(1087, 740), fill: white, stroke: none)

  // ===== 关系线（先画，节点覆盖端点）=====
  // 汽车 → 车轮 / 挡风玻璃 / 电机（部件）
  rel(516, 56, 480, 150, blue)
  rel(598, 56, 720, 150, blue)
  rel(615, 50, 918, 150, blue)
  // 车轮 → 特征框与方法
  rel(442, 164, 270, 150, green)
  rel(442, 176, 230, 205, green)
  rel(452, 184, 320, 265, orange)
  // 车轮 → 轮胎 / 轮辋
  rel(482, 192, 462, 420, blue)
  rel(548, 184, 710, 420, blue)
  // 轮辋 → 特征框
  rel(716, 420, 680, 360, green)
  rel(736, 420, 720, 322, green)
  // 轮胎 → 特征框与方法
  rel(406, 432, 210, 430, green)
  rel(404, 450, 180, 488, green)
  rel(426, 460, 250, 550, orange)
  // 轮胎 → 轮毂（部件）
  rel(446, 462, 448, 628, blue)
  // 轮辋 → 模板匹配方法
  rel(720, 460, 700, 525, orange)
  // 轮辋 → 轮毂 / 辐条 / 喇叭（部件，绕开模板匹配框）
  draw.line(P(705, 458), P(535, 482), P(472, 628), stroke: 1pt + blue)
  draw.line(P(758, 460), P(800, 500), P(758, 625), stroke: 1pt + blue)
  rel(782, 458, 918, 628, blue)
  // 轮胎 ↔ 轮辋（连接，虚线）
  draw.line(P(504, 440), P(688, 440), stroke: (paint: blue, thickness: 0.9pt, dash: "dashed"))
  // 轮毂 ↔ 辐条 ↔ 喇叭（连接，虚线）
  draw.line(P(504, 650), P(662, 650), stroke: (paint: blue, thickness: 0.9pt, dash: "dashed"), mark: (both: ">", fill: blue, scale: 0.35))
  draw.line(P(778, 650), P(888, 650), stroke: (paint: blue, thickness: 0.9pt, dash: "dashed"), mark: (both: ">", fill: blue, scale: 0.35))

  // ===== 节点 =====
  oval(560, 40, 58, 24, [对象::汽车])
  oval(500, 170, 60, 24, [对象::车轮])
  oval(760, 170, 80, 24, [对象::挡风玻璃])
  oval(950, 170, 56, 24, [对象::电机])
  oval(450, 440, 52, 22, [对象::轮胎])
  oval(740, 440, 50, 22, [对象::轮辋])
  oval(450, 650, 52, 22, [对象::轮毂])
  oval(720, 650, 56, 22, [对象::辐条])
  oval(940, 650, 50, 22, [对象::喇叭])

  // 特征值（绿色）
  box(125, 28, 255, 54, ['汽车'], feat-fill, feat-stroke, fs: 7pt)
  box(120, 138, 265, 164, ['车轮'], feat-fill, feat-stroke, fs: 7pt)
  box(120, 195, 225, 221, ['4'], feat-fill, feat-stroke, fs: 7pt)
  box(95, 420, 210, 446, ['轮胎'], feat-fill, feat-stroke, fs: 7pt)
  box(95, 478, 180, 504, ['1'], feat-fill, feat-stroke, fs: 7pt)
  box(570, 298, 690, 324, ['轮辋'], feat-fill, feat-stroke, fs: 7pt)
  box(570, 345, 660, 371, ['1'], feat-fill, feat-stroke, fs: 7pt)

  // 方法与参数（黄色）
  box(100, 252, 310, 296, [方法：#linebreak()2D 圆霍夫], meth-fill, meth-stroke, fs: 6.4pt)
  box(120, 325, 300, 353, [参数::原点], meth-fill, meth-stroke, fs: 6.4pt)
  box(120, 372, 300, 400, [参数::半径], meth-fill, meth-stroke, fs: 6.4pt)
  box(55, 550, 255, 578, [方法::3D U-Net], meth-fill, meth-stroke, fs: 6.4pt)
  box(555, 525, 765, 572, [方法：#linebreak()模板匹配], meth-fill, meth-stroke, fs: 6.4pt)

  // 参数括号
  draw.line(P(105, 325), P(105, 400), stroke: 1pt + orange)
  draw.line(P(105, 325), P(115, 325), stroke: 1pt + orange)
  draw.line(P(105, 400), P(115, 400), stroke: 1pt + orange)
  draw.line(P(105, 362), P(115, 362), stroke: 1pt + orange)
  tag(82, 362, [参数], orange, rot: -90deg)

  // ===== 关系文字 =====
  tag(400, 52, [特征::标签], green)
  tag(370, 145, [特征::标签], green)
  tag(340, 198, [特征::出现], green)
  tag(345, 245, [特征::方法], orange, rot: 14deg)
  tag(305, 424, [特征::标签], green)
  tag(280, 480, [特征::出现], green)
  tag(338, 505, [特征::方法], orange, rot: 38deg)
  tag(512, 310, [特征::标签], green)
  tag(512, 358, [特征::出现], green)
  tag(694, 493, [特征::方法], orange, rot: -73deg)
  // 部件关系
  tag(492, 104, [关系::部件], brown, rot: -75deg)
  tag(655, 100, [关系::部件], brown, rot: 32deg)
  tag(775, 88, [关系::部件], brown, rot: 16deg)
  tag(432, 300, [关系::部件], brown, rot: -86deg)
  tag(648, 290, [关系::部件], brown, rot: 55deg)
  tag(700, 405, [关系::部件], brown, rot: 0deg)
  tag(610, 468, [关系::部件], brown, rot: -10deg)
  tag(802, 528, [关系::部件], brown, rot: 78deg)
  tag(850, 535, [关系::部件], brown, rot: -58deg)
  // 连接关系
  tag(596, 424, [关系::连接], blue)
  tag(583, 628, [关系::连接], blue)
  tag(833, 628, [关系::连接], blue)

  // 省略号与向下分支
  tag(760, 222, [……], black)
  tag(950, 222, [……], black)
  tag(450, 712, [……], black)
  tag(720, 712, [……], black)
  tag(940, 712, [……], black)
  let down(x, y) = {
    draw.line(P(x, y), P(x - 14, y + 16), stroke: 0.9pt + blue, mark: (end: ">", fill: blue, scale: 0.3))
    draw.line(P(x, y), P(x + 14, y + 16), stroke: 0.9pt + blue, mark: (end: ">", fill: blue, scale: 0.3))
  }
  down(760, 194); down(950, 194); down(450, 672); down(720, 672); down(940, 672)
})
