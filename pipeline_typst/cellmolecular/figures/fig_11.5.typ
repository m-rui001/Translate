// =====================================================================
// 图 11.5 —— Nirenberg 用 poly(U) 取代组分 2 破译 UUU 密码子（CeTZ 手工重绘）
// 原图：fig_11.5.png（994×523 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 994
#let H = 523
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1A1AE8")
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(497, 38), text(size: 7.81pt, weight: "bold", fill: ink)[尼伦贝格用聚（U）替代组分2], anchor: "center")
  // 组分标题
  draw.content(P(155, 130), text(size: 7.81pt, weight: "bold", fill: ink)[核糖体], anchor: "center")
  draw.content(P(250, 175), text(size: 8.64pt, weight: "bold", fill: ink)[+], anchor: "center")
  draw.content(P(385, 130), text(size: 7.81pt, weight: "bold", fill: ink)[聚尿苷酸 Poly(U)], anchor: "center")
  draw.content(P(525, 175), text(size: 8.64pt, weight: "bold", fill: ink)[+], anchor: "center")
  draw.content(P(670, 115), text(size: 7.81pt, weight: "bold", fill: ink)[RNA], anchor: "center")
  draw.content(P(670, 165), text(size: 7.81pt, weight: "bold", fill: ink)[来自胞质溶胶], anchor: "center")
  draw.content(P(780, 175), text(size: 8.64pt, weight: "bold", fill: ink)[+], anchor: "center")
  draw.content(P(885, 115), text(size: 7.81pt, weight: "bold", fill: ink)[无 RNA], anchor: "center")
  draw.content(P(885, 165), text(size: 7.81pt, weight: "bold", fill: ink)[胞质溶胶], anchor: "center")
  // 编号
  for (x, n) in ((110, "1"), (645, "3"), (920, "4")) {
    draw.content(P(x, 230), text(size: 8.23pt, weight: "bold", fill: ink, n), anchor: "center")
  }
  // 大花括号：左段 (10,240)-(500,300)，右段 (530,240)-(980,300)，在中间汇合向下
  draw.bezier(P(12, 240), P(12, 270), P(30, 285), P(60, 285), stroke: 2.4pt)
  draw.line(P(60, 285), P(470, 285), stroke: 2.4pt)
  draw.bezier(P(470, 285), P(495, 285), P(495, 315), P(497, 350), stroke: 2.4pt)
  draw.bezier(P(978, 240), P(978, 270), P(960, 285), P(930, 285), stroke: 2.4pt)
  draw.line(P(930, 285), P(530, 285), stroke: 2.4pt)
  draw.bezier(P(530, 285), P(505, 285), P(505, 315), P(503, 350), stroke: 2.4pt)
  draw.line(P(500, 350), P(500, 425), stroke: 2.4pt)
  draw.line(P(490, 412), P(500, 428), P(510, 412), stroke: 2.4pt)
  // 弯箭头标注
  draw.bezier(P(562, 365), P(550, 345), P(570, 340), P(600, 340), stroke: 2.4pt)
  draw.line(P(588, 332), P(602, 340), P(590, 349), stroke: 2.4pt)
  draw.content(P(720, 342), text(size: 6.58pt, weight: "bold", fill: ink)[20种氨基酸之一，ATP], anchor: "center")
  // 底部文字
  draw.content(P(497, 460), text(size: 6.79pt, weight: "bold", fill: ink)[Polypeptide is made only if a.a.= #text(fill: blue, style: "italic")[Phe] (polyphenylalanine)], anchor: "center")
  draw.content(P(497, 505), text(size: 7.81pt, weight: "bold", fill: ink)[#text(fill: blue)[UUU] must code for #text(fill: blue, style: "italic")[Phe]], anchor: "center")
})
