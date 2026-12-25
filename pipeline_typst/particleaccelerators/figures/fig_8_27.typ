// 图 8.27  磁铁边缘场系数（EFB）与局部坐标映射示意：入口/出口边缘、R1、R2、u1、u2、角度 ε、θ、ω、ψ、TS
// 原图 1051×1032 px，黑白复杂线稿（简化重绘主要曲线、箭头与全部标注）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 13.75cm, margin: 0pt)
#set text(font: ("Helvetica", "Arial", "Noto Sans SC"), size: 9.6pt)
#let W = 1051
#let H = 1032
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(4, 4), P(W - 4, H - 4), stroke: 3pt, fill: none)
  // 坐标原点 O=(312,808)
  let ox = 312
  let oy = 808
  // 入口面（斜线，上左→下左）
  draw.line(P(268, 150), P(255, 480), P(300, 810), stroke: 2.6pt)
  // 出口面（水平）
  draw.line(P(ox, oy), P(880, oy), stroke: 2.6pt)
  // 参考轴（左侧斜线）
  draw.line(P(55, 500), P(300, 792), stroke: 2.4pt)
  draw.line(P(50, 500), P(140, 512), stroke: 2.4pt)
  // 中心弧射线（O 出发）
  draw.line(P(ox, oy), P(390, 430), stroke: 2.0pt)
  draw.line(P(ox, oy), P(480, 610), stroke: 2.0pt)
  // 入口 EFB 曲线（上方从左下弯到右上）
  draw.line(..range(0, 60).map(i => {
    let t = i / 59
    P(360 + 140 * t + 60 * t * t, 260 - 150 * t)
  }), stroke: 2.4pt)
  // 横向 EFB 曲线（上方更外侧）
  draw.line(..range(0, 50).map(i => {
    let t = i / 49
    P(350 + 480 * t, 120 - 20 * t + 60 * t * t)
  }), stroke: 2.4pt)
  // 主弯曲轨迹（从入口面中点向右下再右上）
  draw.line(..range(0, 70).map(i => {
    let t = i / 69
    P(270 + 560 * t, 520 + 160 * t - 230 * t * t)
  }), stroke: 3.0pt)
  // 出口 EFB 曲线（右下向右上）
  draw.line(..range(0, 45).map(i => {
    let t = i / 44
    P(510 + 400 * t, 740 - 160 * t - 80 * t * t)
  }), stroke: 2.4pt)
  // 从 O 发出的若干射线与弧（映射坐标）
  draw.line(P(ox, oy), P(700, 640), stroke: 2.2pt)
  draw.line(P(ox, oy), P(630, 640), stroke: 2.0pt)
  draw.line(P(ox, oy), P(430, 560), stroke: 2.0pt)
  draw.line(..range(0, 30).map(i => {
    let a = (18 - i / 29 * 55) * calc.pi / 180
    P(ox + 150 * calc.cos(a), oy - 150 * calc.sin(a))
  }), stroke: 1.8pt)
  // 箭头与标注
  draw.content(P(360, 42), anchor: "center", text(size: 11pt)[侧向有效边界场])
  draw.line(P(420, 65), P(465, 110), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.4))
  draw.content(P(280, 170), anchor: "center", text(size: 11pt)[入射有效边界场])
  draw.line(P(350, 185), P(430, 215), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.4))
  draw.content(P(70, 140), anchor: "center", rotate(80deg, reflow: true, text(size: 11pt)[入射面]))
  draw.content(P(70, 180), anchor: "center", rotate(80deg, reflow: true, text(size: 11pt)[映射图]))
  draw.content(P(62, 424), anchor: "center", text(size: 11pt)[参考])
  draw.content(P(140, 474), anchor: "center", text(size: 10pt)[TE...])
  draw.content(P(170, 570), anchor: "center", rotate(78deg, reflow: true, text(size: 11pt)[RE]))
  draw.content(P(232, 565), anchor: "center", rotate(78deg, reflow: true, text(size: 11pt)[RM]))
  draw.content(P(210, 762), anchor: "center", text(size: 10pt)[ACENT])
  draw.content(P(198, 800), anchor: "center", text(size: 11pt)[在])
  draw.content(P(190, 700), anchor: "center", text(size: 10pt)[$R_1 < 0$])
  draw.line(P(180, 690), P(300, 690), stroke: (paint: blk, thickness: 2.0pt, dash: "dashed"))
  draw.content(P(390, 250), anchor: "center", text(size: 11pt)[$R_2 > 0$])
  draw.line(P(410, 258), P(520, 258), stroke: (paint: blk, thickness: 2.0pt, dash: "dashed"))
  draw.content(P(330, 370), anchor: "center", text(size: 11pt)[$theta < 0$])
  draw.content(P(355, 430), anchor: "center", text(size: 10pt)[$theta > 0$])
  draw.content(P(470, 310), anchor: "center", text(size: 11pt)[$R_3 > 0$])
  draw.line(P(455, 290), P(520, 220), stroke: (paint: blk, thickness: 2.0pt, dash: "dashed"))
  draw.content(P(650, 220), anchor: "center", text(size: 11pt)[$theta < 0$])
  draw.content(P(640, 270), anchor: "center", text(size: 11pt)[$u_2 > 0$])
  draw.content(P(710, 310), anchor: "center", text(size: 11pt)[$u_1 < 0$])
  draw.content(P(775, 268), anchor: "center", text(size: 11pt)[$R_1 > 0$])
  draw.line(P(745, 240), P(840, 160), stroke: (paint: blk, thickness: 2.2pt, dash: "dashed"))
  draw.content(P(580, 360), anchor: "center", rotate(-25deg, reflow: true, text(size: 11pt)[$omega < 0$]))
  draw.content(P(390, 300), anchor: "center", text(size: 11pt)[$omega > 0$])
  draw.content(P(360, 540), anchor: "center", text(size: 11pt)[$omega = 0$])
  draw.content(P(530, 560), anchor: "center", text(size: 11pt)[$theta = 0$])
  draw.content(P(375, 590), anchor: "center", text(size: 11pt)[$u_1 < 0$])
  draw.content(P(450, 690), anchor: "center", text(size: 11pt)[$u_1 > 0$])
  draw.content(P(640, 630), anchor: "center", text(size: 11pt)[$u_2 > 0$])
  draw.content(P(745, 710), anchor: "center", text(size: 11pt)[$theta < 0$])
  draw.content(P(640, 760), anchor: "center", text(size: 11pt)[$R_1 > 0$])
  draw.content(P(820, 700), anchor: "center", text(size: 11pt)[$R_2 > 0$])
  draw.line(P(700, 750), P(810, 820), stroke: (paint: blk, thickness: 2.2pt, dash: "dashed"))
  draw.content(P(840, 500), anchor: "center", text(size: 11pt)[出射有效边界场])
  draw.line(P(890, 515), P(900, 590), stroke: 1.2pt, mark: (end: "stealth", fill: blk, scale: 0.4))
  draw.content(P(880, 840), anchor: "center", text(size: 11pt)[出射面])
  draw.content(P(880, 875), anchor: "center", text(size: 11pt)[映射图])
  draw.content(P(700, 910), anchor: "center", text(size: 11pt)[TS\<0])
  draw.content(P(660, 870), anchor: "center", text(size: 10pt)[RS])
  draw.content(P(345, 820), anchor: "center", text(size: 12pt)[0])
  if false { draw.rect(P(0, 0), P(1, 1)) }
})
