// =====================================================================
// 图 14.3  直流线路的两端口测量：源/负载变流器、V_s/Z_s、V_l/Z_l 与 PRBS 注入
// 原图：fig_14_3.png（928×344 px）。两条水平母线连接左右变流器；
// 中间黑点为测量接入点，左下 PRBS 测量盒 G 经斜线接入。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 928
#let H = 344
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let blue = rgb("#2f6fb5")

#canvas({
  draw.rect(P(0, 0), P(928, 344), fill: white, stroke: none)
  // 左右变流器方框（含对角线）
  let conv(x1, y1, x2, y2) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 1.4pt + black)
    draw.line(P(x1, y1), P(x2, y2), stroke: 1.2pt + black)
    draw.content(P(x1 + 36, y1 + 34), text(size: 15pt)[DC], anchor: "center")
    draw.content(P(x2 - 36, y2 - 34), text(size: 15pt)[DC], anchor: "center")
  }
  conv(10, 14, 132, 148)
  conv(736, 14, 858, 148)
  draw.content(P(70, 176), text(size: 15pt)[Source], anchor: "center")
  draw.content(P(794, 176), text(size: 15pt)[负载], anchor: "center")
  // 两条母线
  draw.line(P(132, 48), P(736, 48), stroke: 1.4pt + black)
  draw.line(P(132, 122), P(736, 122), stroke: 1.4pt + black)
  // 接地符号（下母线左侧）
  draw.line(P(216, 122), P(216, 142), stroke: 1.4pt + black)
  draw.line(P(206, 142), P(226, 142), stroke: 1.6pt + black)
  draw.line(P(209, 147), P(223, 147), stroke: 1.6pt + black)
  draw.line(P(213, 152), P(219, 152), stroke: 1.6pt + black)
  // 测量接入点（黑点）
  let dot(x, y) = draw.circle(P(x, y), radius: 7 * u, fill: black, stroke: none)
  dot(470, 48); dot(470, 122)
  // 斜线从黑点到 PRBS 盒
  draw.line(P(470, 48), P(300, 290), stroke: 1.2pt + black)
  draw.line(P(470, 122), P(318, 300), stroke: 1.2pt + black)
  // PRBS 测量盒（虚线与实线组合）
  draw.rect(P(278, 286), P(336, 338), fill: white, stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(278, 286), P(336, 338), stroke: 1pt + black)
  draw.content(P(306, 312), text(size: 15pt)[G], anchor: "center")
  draw.circle(P(282, 292), radius: 5 * u, fill: white, stroke: 1.2pt + black)
  draw.circle(P(334, 336), radius: 5 * u, fill: white, stroke: 1.2pt + black)
  // 电流/电压标注
  draw.line(P(387, 30), P(443, 30), stroke: 1.4pt + blue, mark: (both: ">", fill: blue, scale: 0.5))
  draw.content(P(404, 20), text(size: 12pt, fill: blue)[$i_s$], anchor: "center")
  draw.line(P(546, 30), P(602, 30), stroke: 1.4pt + blue, mark: (both: ">", fill: blue, scale: 0.5))
  draw.content(P(580, 20), text(size: 12pt, fill: blue)[$i_l$], anchor: "center")
  // V_s 绿色向下箭头
  draw.line(P(420, 70), P(420, 118), stroke: 2pt + rgb("#3a9a5a"), mark: (end: ">", fill: rgb("#3a9a5a"), scale: 0.7))
  draw.content(P(442, 86), text(size: 14pt, fill: rgb("#3a9a5a"))[$V_s$], anchor: "west")
  // V_l 绿色向下箭头
  draw.line(P(636, 70), P(636, 118), stroke: 2pt + rgb("#3a9a5a"), mark: (end: ">", fill: rgb("#3a9a5a"), scale: 0.7))
  draw.content(P(658, 86), text(size: 14pt, fill: rgb("#3a9a5a"))[$V_l$], anchor: "west")
  // Z_s 左向箭头与 Z_l 右向箭头
  draw.line(P(268, 84), P(212, 84), stroke: 1.6pt + black, mark: (end: ">", fill: black, scale: 0.6))
  draw.content(P(246, 108), text(size: 13pt)[$Z_s$], anchor: "center")
  draw.line(P(604, 84), P(656, 84), stroke: 1.6pt + black, mark: (end: ">", fill: black, scale: 0.6))
  draw.content(P(630, 108), text(size: 13pt)[$Z_l$], anchor: "center")
  // I_test 蓝色双向箭头
  draw.line(P(380, 250), P(438, 200), stroke: 1.6pt + blue, mark: (both: ">", fill: blue, scale: 0.5))
  draw.content(P(386, 266), text(size: 12pt, fill: blue)[$i_("test")$], anchor: "center")
  // PRBS measurement 文本
  draw.content(P(380, 310), text(size: 15pt)[PRBS 测量], anchor: "west")
})
