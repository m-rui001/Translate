// =====================================================================
// 图 12.14 —— 启动子近端与远端元件（增强子）调控转录（CeTZ 手工重绘）
// 原图：fig_12.14.png（1014×669 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1014
#let H = 669
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let green = rgb("#00A86B")
#let red = rgb("#F26A6A")
#let blue = rgb("#1A2AE8")
#let magenta = rgb("#F000F0")
#let yellow = rgb("#F8F800")
#let lgreen = rgb("#8AE08A")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(505, 42), text(size: 9.77pt, weight: "bold", fill: ink)[启动子远端元件], anchor: "center")
  // 三条引线汇聚到标题下方
  draw.line(P(495, 80), P(105, 315), stroke: 2.4pt)
  draw.line(P(495, 80), P(360, 255), stroke: 2.4pt)
  draw.line(P(495, 80), P(645, 315), stroke: 2.4pt)
  draw.line(P(495, 80), P(880, 315), stroke: 2.4pt)
  // DNA 线
  draw.rect(P(10, 360), P(1004, 385), fill: white, stroke: 1.4pt)
  // 左侧远端增强子绿色
  draw.rect(P(68, 362), P(112, 388), fill: green, stroke: 1.2pt)
  draw.line(P(63, 358), P(63, 345), P(117, 345), P(117, 358), stroke: 1.2pt)
  draw.content(P(60, 328), text(size: 6.84pt, weight: "bold", fill: ink)[增强子], anchor: "center")
  // 启动子近端元件（红）
  draw.rect(P(280, 360), P(335, 388), fill: red, stroke: 1.2pt)
  // 启动子（蓝）
  draw.rect(P(335, 360), P(395, 388), fill: blue, stroke: 1.2pt)
  // 外显子/内含子
  draw.rect(P(408, 360), P(465, 388), fill: magenta, stroke: 1.2pt)
  draw.rect(P(465, 360), P(585, 388), fill: yellow, stroke: 1.2pt)
  draw.rect(P(585, 360), P(642, 388), fill: magenta, stroke: 1.2pt)
  draw.rect(P(642, 360), P(672, 388), fill: yellow, stroke: 1.2pt)
  draw.rect(P(672, 360), P(732, 388), fill: lgreen, stroke: 1.2pt)
  draw.rect(P(732, 360), P(760, 388), fill: yellow, stroke: 1.2pt)
  draw.rect(P(760, 360), P(815, 388), fill: magenta, stroke: 1.2pt)
  // 外显子/内含子标签
  draw.content(P(430, 410), text(size: 5.37pt, weight: "bold", fill: ink)[外显子], anchor: "center")
  draw.content(P(525, 410), text(size: 5.37pt, weight: "bold", fill: ink)[内含子], anchor: "center")
  draw.content(P(600, 410), text(size: 5.37pt, weight: "bold", fill: ink)[外显子], anchor: "center")
  draw.content(P(710, 410), text(size: 5.37pt, weight: "bold", fill: ink)[内含子], anchor: "center")
  draw.content(P(785, 410), text(size: 5.37pt, weight: "bold", fill: ink)[外显子], anchor: "center")
  // 右侧远端增强子
  draw.rect(P(912, 362), P(956, 388), fill: green, stroke: 1.2pt)
  draw.line(P(907, 358), P(907, 345), P(961, 345), P(961, 358), stroke: 1.2pt)
  draw.content(P(900, 328), text(size: 6.84pt, weight: "bold", fill: ink)[增强子], anchor: "center")
  // 中右增强子（黄绿色）
  draw.rect(P(672, 360), P(732, 388), fill: lgreen, stroke: 1.2pt)
  draw.line(P(667, 358), P(667, 340), P(737, 340), P(737, 358), stroke: 1.2pt)
  draw.content(P(660, 318), text(size: 6.84pt, weight: "bold", fill: ink)[增强子], anchor: "center")
  // promoter start site 标注 + 折线
  draw.content(P(435, 255), text(size: 6.35pt, weight: "bold", fill: ink, rotate(-32deg, reflow: true)[启动子]), anchor: "center")
  draw.content(P(435, 290), text(size: 6.35pt, weight: "bold", fill: ink, rotate(-32deg, reflow: true)[起始位点]), anchor: "center")
  draw.line(P(375, 290), P(375, 330), P(350, 330), P(350, 358), stroke: 1.6pt)
  draw.line(P(343, 348), P(350, 360), P(357, 348), stroke: 1.6pt)
  // 左下方近端元件标注
  draw.content(P(155, 450), text(size: 6.59pt, weight: "bold", fill: ink)[启动子近端], anchor: "center")
  draw.content(P(175, 485), text(size: 6.59pt, weight: "bold", fill: ink)[元素], anchor: "center")
  draw.line(P(245, 420), P(360, 388), stroke: 2pt)
  // 底部说明 4 行
  draw.content(P(507, 530), text(size: 7.81pt, weight: "bold", fill: ink)[许多激素，无论是直接], anchor: "center")
  draw.content(P(507, 570), text(size: 7.81pt, weight: "bold", fill: ink)[or via #text(style: "italic")[信号转导],], anchor: "center")
  draw.content(P(507, 610), text(size: 7.81pt, weight: "bold", fill: ink)[通过……介导转录], anchor: "center")
  draw.content(P(507, 650), text(size: 7.81pt, weight: "bold", fill: ink)[binding to #text(fill: green)[增强子] elements.], anchor: "center")
})
