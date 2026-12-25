// =====================================================================
// 图 9.x —— IDE 带边标签的路径规则示意（原图 ch9_ide.png，900×570 px）
// 左侧大圆角区域为调用者（截图时左侧被裁切），右侧大圆角区域为被调用者 f。
// 三条路径：m2（调用前 → 入口）、m3（被调用者内部虚线）、m4（出口 → 调用后）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let PW = 900
#let PH = 570
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 5 * u, fill: black, stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 左右大圆角区域（左侧大部分被裁掉，仅露右边缘）----
  draw.line(P(0, 0), P(65, 0), stroke: 1.3pt)
  draw.arc(P(65, 0), start: 90deg, stop: 0deg, radius: 50 * u * 1cm, stroke: 1.3pt)
  draw.line(P(115, 50), P(115, 510), stroke: 1.3pt)
  draw.arc(P(115, 510), start: 0deg, stop: -90deg, radius: 50 * u * 1cm, stroke: 1.3pt)
  draw.line(P(65, 560), P(0, 560), stroke: 1.3pt)
  draw.rect(P(480, 0), P(810, 560), radius: 48 * u * 1cm, fill: white, stroke: 1.3pt)

  // 左侧被裁切的三个程序点方框（仅露出右端）
  draw.rect(P(0, 18), P(15, 70), fill: white, stroke: 1.4pt)
  draw.rect(P(0, 235), P(15, 287), fill: white, stroke: 1.4pt)
  draw.rect(P(0, 400), P(15, 452), fill: white, stroke: 1.4pt)

  // ---- 右侧被调用者 f 内的调用/出口节点 ----
  draw.rect(P(588, 15), P(690, 70), fill: white, stroke: 1.4pt)
  draw.content(P(639, 42), text(size: 15pt)[$w$], anchor: "center")
  dot(638, 84)
  draw.content(P(642, 112), text(size: 12pt)[$d_3$], anchor: "center")

  draw.rect(P(588, 450), P(700, 505), fill: white, stroke: 1.4pt)
  draw.content(P(644, 477), text(size: 15pt)[$w'$], anchor: "center")
  dot(638, 518)
  draw.content(P(642, 546), text(size: 12pt)[$d_4$], anchor: "center")

  // ---- 路径 m2：调用前 → 入口点（实线）----
  draw.bezier(P(0, 255), P(631, 84),
    P(250, 150), P(450, 95),
    stroke: 1.3pt, mark: (end: "stealth", fill: black, scale: 1.6))
  draw.content(P(320, 265), text(size: 12pt)[$m_2$], anchor: "center")

  // ---- 路径 m3：被调用者内部（虚线）----
  draw.bezier(P(643, 89), P(643, 513),
    P(775, 180), P(775, 420),
    stroke: (thickness: 1.3pt, dash: "dashed"),
    mark: (end: "stealth", fill: black, scale: 1.6))
  draw.content(P(752, 285), text(size: 12pt)[$m_3$], anchor: "center")

  // ---- 路径 m4：入口 → 调用后（实线）----
  draw.bezier(P(0, 455), P(632, 518),
    P(260, 480), P(450, 520),
    stroke: 1.3pt, mark: (end: "stealth", fill: black, scale: 1.6))
  draw.content(P(315, 545), text(size: 12pt)[$m_4$], anchor: "center")

  // 被调用者名称 f
  draw.content(P(505, 32), text(size: 15pt, style: "italic")[f], anchor: "center")
})
