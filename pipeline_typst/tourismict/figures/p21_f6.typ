// =====================================================================
// p21_f6 —— 网络方法对旅游目的地治理的贡献（CeTZ 手工重绘）
// 原图：pipeline_typst/tourismict/figures/p21_f6.png（861×538 px）
// 外层点线椭圆 = RQ2 范围；内层点划线椭圆 = RQ1 范围；
// 中心紫色椭圆 NETWORK APPROACH 向五个主题椭圆发出彩色箭头；
// 外围五个彩色矩形给出对应治理议题。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 861×538，宽 15 cm
#let u = 15 / 861
#set page(width: 15cm, height: 538 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 配色（取自原图）
#let c-purple = rgb("#7b5aa6")
#let c-teal = rgb("#56a8c4")
#let c-orange = rgb("#f08a3c")
#let c-mint = rgb("#b7e6cf")
#let c-yellow = rgb("#e3df37")
#let c-lime = rgb("#c3e05a")
#let c-green = rgb("#59c95e")

// 椭圆主题节点
#let oval(cx, cy, rx, ry, fill, body, tc: white, fs: 8.2pt) = {
  let lines = if type(body) == array { body } else { (body,) }
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: none)
  draw.content(P(cx, cy), anchor: "center",
    text(size: fs, fill: tc, weight: "bold", lines.join([#linebreak()])))
}
// 彩色矩形议题框
#let tag(x1, y1, x2, y2, fill, body, tc: black, fs: 7.8pt) = {
  let lines = if type(body) == array { body } else { (body,) }
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: none)
  draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), anchor: "center",
    text(size: fs, fill: tc, lines.join([#linebreak()])))
}
// 由中心向外的粗短箭头
#let spoke(x1, y1, x2, y2, col) = draw.line(
  P(x1, y1), P(x2, y2),
  stroke: 4pt + col,
  mark: (end: "stealth", fill: col, scale: 0.9),
)

#context canvas({
  draw.rect(P(0, 0), P(861, 538), fill: white, stroke: none)

  // 外层 RQ2 点线椭圆、内层 RQ1 点划线椭圆
  draw.circle(P(430, 280), radius: (420 * u, 250 * u), fill: none,
    stroke: (paint: black, thickness: 1.3pt, dash: "dotted"))
  draw.circle(P(427, 283), radius: (225 * u, 155 * u), fill: none,
    stroke: (paint: black, thickness: 1.3pt, dash: (5pt, 2pt, 1pt, 2pt)))

  // 范围标注
  draw.content(P(161, 144), anchor: "center", text(size: 10pt, weight: "bold", fill: black, "RQ2"))
  draw.content(P(325, 164), anchor: "center", text(size: 10pt, weight: "bold", fill: black, "RQ1"))

  // 中心主题
  oval(419, 284, 67, 29, c-purple, ([网络], [方法]), fs: 8pt)

  // 五个主题椭圆
  oval(421, 163, 68, 35, c-teal, ([连接强度]))
  oval(278, 247, 66, 35, c-orange, ([领导者]))
  oval(572, 250, 66, 35, c-green, ([转折点]))
  oval(317, 372, 66, 36, c-lime, ([知识枢纽]), tc: black)
  oval(519, 381, 66, 36, c-green, ([场所]), tc: black)

  // 中心向外的五支彩色箭头
  spoke(418, 242, 418, 211, c-teal)
  spoke(361, 275, 345, 266, c-orange)
  spoke(477, 270, 501, 258, c-green)
  spoke(389, 302, 369, 322, c-lime)
  spoke(449, 302, 464, 322, c-green)

  // 外围五个议题框
  tag(353, 72, 486, 121, c-teal, ([基准比较]), tc: white)
  tag(89, 172, 222, 218, c-orange, ([结构变化]), tc: white)
  tag(633, 172, 767, 218, c-mint, ([游客流理解]))
  tag(94, 373, 225, 420, c-yellow, ([创新扩散]))
  tag(630, 373, 761, 420, c-green, ([目的地边界]))
})
