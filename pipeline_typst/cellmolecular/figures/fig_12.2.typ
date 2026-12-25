// =====================================================================
// 图 12.2 —— lac 操纵子基因组织及其与 lac I 调控基因的邻近关系（CeTZ 手工重绘）
// 原图：fig_12.2.png（1343×674 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1343
#let H = 674
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let green = rgb("#4A7A3A")
#let peach = rgb("#F2BFA0")
#let lgreen = rgb("#9CC88C")
#let red = rgb("#F00A0A")
#let purple = rgb("#B88AE8")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(672, 48), text(size: 8.23pt, weight: "bold", style: "italic", fill: ink)[乳糖操纵子基因组织和邻近性], anchor: "center")
  draw.content(P(672, 128), text(size: 8.23pt, weight: "bold", fill: ink)[to the #text(style: "italic")[lac I] Regulatory Gene], anchor: "center")
  // lac operon 大括号
  draw.line(P(528, 300), P(528, 276), P(1255, 276), P(1255, 300), stroke: 2.4pt)
  draw.content(P(890, 258), text(size: 7.4pt, weight: "bold", style: "italic", fill: ink)[乳糖操纵子], anchor: "center")
  // regulatory (I) gene 绿色标注与转录箭头
  draw.content(P(285, 205), text(size: 7.4pt, weight: "bold", fill: green)[调节性], anchor: "center")
  draw.content(P(285, 260), text(size: 7.4pt, weight: "bold", fill: green)[(I) 基因], anchor: "center")
  draw.line(P(190, 342), P(190, 305), P(260, 305), stroke: 2.4pt)
  draw.line(P(248, 296), P(262, 305), P(248, 314), stroke: 2.4pt)
  // DNA 双线
  draw.line(P(0, 345), P(W, 345), stroke: 3pt)
  draw.line(P(0, 425), P(W, 425), stroke: 3pt)
  // 各基因框
  draw.rect(P(60, 347), P(162, 423), fill: peach, stroke: 2pt)
  draw.rect(P(208, 347), P(370, 423), fill: lgreen, stroke: 2pt)
  draw.content(P(288, 385), text(size: 8.23pt, weight: "bold", style: "italic", fill: ink)[lac I], anchor: "center")
  draw.rect(P(520, 347), P(598, 423), fill: peach, stroke: 2pt)
  // 启动子转录箭头（lac operon 前）
  draw.line(P(665, 350), P(665, 310), P(735, 310), stroke: 2.4pt)
  draw.line(P(722, 300), P(737, 310), P(722, 320), stroke: 2.4pt)
  // 结构基因
  draw.rect(P(760, 347), P(920, 423), fill: red, stroke: 2pt)
  draw.content(P(840, 385), text(size: 8.23pt, weight: "bold", style: "italic", fill: ink)[lac Z], anchor: "center")
  draw.rect(P(922, 347), P(1085, 423), fill: purple, stroke: 2pt)
  draw.content(P(1003, 385), text(size: 8.23pt, weight: "bold", style: "italic", fill: ink)[lac Y], anchor: "center")
  draw.rect(P(1087, 347), P(1228, 423), fill: white, stroke: 2pt)
  draw.content(P(1157, 385), text(size: 8.23pt, weight: "bold", style: "italic", fill: ink)[lac A], anchor: "center")
  draw.content(P(1090, 476), text(size: 7.4pt, weight: "bold", fill: ink)[结构基因], anchor: "center")
  // operator 花括号
  draw.line(P(570, 445), P(570, 490), P(712, 490), P(712, 445), stroke: 2.4pt)
  draw.content(P(640, 535), text(size: 7.4pt, weight: "bold", fill: ink)[操纵区], anchor: "center")
  // 两个 promoters 箭头
  draw.line(P(330, 606), P(160, 445), stroke: 2.4pt)
  draw.line(P(165, 456), P(158, 443), P(172, 442), stroke: 2.4pt)
  draw.line(P(330, 606), P(490, 440), stroke: 2.4pt)
  draw.line(P(476, 444), P(492, 438), P(484, 452), stroke: 2.4pt)
  draw.content(P(330, 632), text(size: 7.81pt, weight: "bold", fill: ink)[启动子], anchor: "center")
})
