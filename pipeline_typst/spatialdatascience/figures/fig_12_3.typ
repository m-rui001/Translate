// =====================================================================
// 图 12.3 —— 2017 年农村背景站点 NO2 的试验变异函数（样本变异函数点与标签）
// 原图：figures/fig_12_3.png（1268×858 px）
//
// 坐标系沿用原图像素（左上原点、y 向下）。R 默认风格：四边框 + 朝外刻度；
// 蓝色空心圆为各距离分箱的半方差估计，右侧黑色数字为分箱编号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 18 / 1268
#set page(width: 18cm, height: 858 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let vtext(s) = rotate(-90deg, reflow: true, text(size: 10pt, s))

// 蓝色空心圆（半方差估计点，像素坐标）及对应分箱编号
#let pts = (
  (895.2, 51.2), (751.0, 95.0), (603.9, 114.2), (1111.1, 166.1), (968.0, 172.9), (823.0, 185.5),
  (679.2, 215.1), (1036.6, 231.6), (388.2, 234.6), (1185.0, 268.0), (533.1, 299.1), (318.1, 318.0),
  (460.7, 392.1), (246.9, 400.0), (177.8, 714.0),
)
#let labs = ("121", "132", "138", "129", "147", "148", "99", "142", "67", "155", "118", "45", "85", "33", "5")

#context canvas({
  import draw: *
  rect(P(0, 0), P(1268, 858), fill: white, stroke: none)

  // 绘图区边框与刻度（左 134.5，右 1244，上 23.5，下 739.5）
  draw.rect(P(134.5, 23.5), P(1244, 739.5), fill: none, stroke: 1.1pt + black)
  // x 轴刻度：50000..300000
  let xt = ((294.5, "50000"), (454.5, "100000"), (615.0, "150000"), (775.0, "200000"), (935.0, "250000"), (1095.0, "300000"))
  for (x, s) in xt {
    draw.line(P(x, 739.5), P(x, 754), stroke: 1.1pt + black)
    draw.line(P(x, 23.5), P(x, 9), stroke: 1.1pt + black)
    draw.content(P(x, 780), text(size: 9.5pt, s))
  }
  // y 轴刻度：5,10,15（水平文字）
  let yt = ((562.5, "5"), (385.5, "10"), (208.5, "15"))
  for (y, s) in yt {
    draw.line(P(134.5, y), P(120, y), stroke: 1.1pt + black)
    draw.line(P(1244, y), P(1258, y), stroke: 1.1pt + black)
    draw.content(P(105, y), anchor: "east", text(size: 9.5pt, s))
  }
  // 轴标题（旋转/水平）
  draw.content(P(29, 382), vtext("γ(h)"))
  draw.content(P(689, 835), text(size: 11pt, "距离 h [m]"))

  // 数据点：蓝色空心圆 + 黑色编号
  for (i, p) in pts.enumerate() {
    draw.circle(P(p.at(0), p.at(1)), radius: 5.4 * u, fill: none, stroke: 1.3pt + rgb("#0000ff"))
    draw.content(P(p.at(0) + 17, p.at(1)), anchor: "west", text(size: 9.5pt, labs.at(i)))
  }
})