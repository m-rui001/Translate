// 图 9.7  康奈尔快循环同步加速器（Synchrotron）与 CESR 存储环布局示意
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12.6cm, height: 13.54cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#let W = 887
#let H = 953
#let u = 12.6 / W
#let P(x, y) = (x * u, -y * u)
#let teal = rgb("#4fc3c8")
#let blue = rgb("#2b3ea8")
#let red = rgb("#c0392b")
#let green = rgb("#3aaa35")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // CESR 储存环（外圈，青色粗线）
  draw.circle(P(443, 470), radius: 428 * u, stroke: (paint: teal, thickness: 3.2pt), fill: none)
  // 同步加速器（内圈，蓝色）
  draw.circle(P(443, 470), radius: 368 * u, stroke: (paint: blue, thickness: 1.8pt), fill: none)
  // 右上标签与指示箭头
  draw.content(P(760, 26), anchor: "north", text(11pt, weight: "bold", fill: red)[CESR\
    储存环])
  draw.line(P(752, 118), P(730, 90), stroke: (paint: red, thickness: 1pt), mark: (end: "stealth", close: true, fill: red, scale: 0.6))
  // Synchrotron 标签
  draw.content(P(442, 172), anchor: "center", text(11pt, weight: "bold", fill: blue)[同步])
  draw.line(P(442, 200), P(478, 158), stroke: (paint: black, thickness: 0.8pt), mark: (end: "stealth", close: true, fill: black, scale: 0.55))
  // 左右传输线
  draw.content(P(258, 296), anchor: "center", text(10pt)[$e^+$])
  draw.content(P(250, 326), anchor: "center", text(11pt, weight: "bold")[传输线])
  draw.content(P(650, 296), anchor: "center", text(10pt)[$e^-$])
  draw.content(P(650, 326), anchor: "center", text(11pt, weight: "bold")[传输线])
  // 左侧/右侧输运弧线与箭头（从内环到外环）
  draw.line(P(78, 348), P(78, 300), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", close: true, fill: black, scale: 0.55))
  draw.line(P(90, 345), P(70, 410), stroke: 0.7pt)
  draw.line(P(800, 348), P(800, 300), stroke: (paint: black, thickness: 1pt), mark: (end: "stealth", close: true, fill: black, scale: 0.55))
  draw.line(P(790, 345), P(810, 410), stroke: 0.7pt)
  // 底部直线加速器
  draw.content(P(440, 612), anchor: "center", text(11pt, weight: "bold")[直线加速器])
  draw.content(P(264, 660), anchor: "center", text(10pt, weight: "bold", fill: green)[电子枪])
  draw.rect(P(298, 688), P(346, 736), fill: green, stroke: none)
  draw.content(P(466, 660), anchor: "center", text(10pt, weight: "bold", fill: blue)[Converter])
  draw.line(P(444, 692), P(444, 728), stroke: (paint: blue, thickness: 3pt))
  // 束线（青色）
  draw.line(P(346, 712), P(690, 712), stroke: (paint: teal, thickness: 4pt))
  draw.line(P(600, 712), P(640, 712), stroke: (paint: black, thickness: 1.2pt), mark: (end: "stealth", close: true, fill: black, scale: 0.6))
  draw.content(P(620, 678), anchor: "center", text(10pt)[$e^-$])
  // e+ 回弯（从直线段向下进入内环）
  draw.line(P(672, 712), P(690, 742), P(668, 776), P(600, 834), P(520, 850), P(455, 836),
    stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(540, 846), P(492, 842), stroke: (paint: black, thickness: 1.2pt), mark: (end: "stealth", close: true, fill: black, scale: 0.6))
  draw.content(P(468, 766), anchor: "center", text(10pt)[$e^+$])
  // 外侧底部：RF 腔（左右一对）、CHESS、CLEO
  draw.rect(P(152, 812), P(196, 862), fill: teal, stroke: (paint: rgb("#2b8f95"), thickness: 0.5pt))
  draw.rect(P(660, 806), P(704, 856), fill: teal, stroke: (paint: rgb("#2b8f95"), thickness: 0.5pt))
  draw.content(P(126, 864), anchor: "center", text(10pt, weight: "bold", fill: teal)[高频])
  draw.content(P(714, 876), anchor: "center", text(10pt, weight: "bold", fill: teal)[高频])
  // CHESS 谱仪（小梯形）
  draw.line(P(232, 866), P(276, 860), P(266, 900), P(242, 904), close: true, fill: white, stroke: (paint: black, thickness: 0.8pt))
  draw.line(P(592, 856), P(632, 860), P(612, 906), P(578, 902), close: true, fill: white, stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(240, 918), anchor: "center", text(9.5pt, weight: "bold")[CHESS])
  draw.content(P(598, 922), anchor: "center", text(9.5pt, weight: "bold")[CHESS])
  // CLEO 探测器（大矩形）
  draw.rect(P(378, 858), P(532, 922), fill: teal, stroke: (paint: rgb("#2b8f95"), thickness: 0.6pt))
  draw.content(P(455, 942), anchor: "center", text(11pt, weight: "bold", fill: teal)[CLEO])
})
