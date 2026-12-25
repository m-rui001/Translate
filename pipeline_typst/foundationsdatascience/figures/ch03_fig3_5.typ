// 图 3.5：球面高斯分布的最佳拟合子空间（左侧几何图与右侧三条说明）
#set page(width: 16cm, height: 8.77cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1778.0
#let PH = 975.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左侧几何图 ----------
  // 三条坐标轴
  draw.line(P(90, 25), P(90, 760), stroke: 1.0pt)
  draw.line(P(15, 780), P(100, 700), stroke: 1.0pt)
  draw.line(P(90, 710), P(580, 710), stroke: 1.0pt)

  // 倾斜的二维子空间（平行四边形）
  draw.line(P(120, 470), P(500, 20), stroke: 0.9pt)
  draw.line(P(500, 20), P(505, 510), stroke: 0.9pt)
  draw.line(P(505, 510), P(120, 955), stroke: 0.9pt)
  draw.line(P(120, 955), P(120, 470), stroke: 0.9pt)

  // 穿过原点与中心的直线
  draw.line(P(10, 815), P(525, 170), stroke: 1.6pt)

  // 圆（球面高斯）与中心
  draw.circle(P(310, 545), radius: 112 * u, stroke: 1.2pt)
  draw.circle(P(310, 545), radius: 6 * u, fill: black)
  // 注：圆与平行四边形共同表达高斯分布及其主子空间

  // ---------- 右侧三条性质 ----------
  let lines = (
    (100, [1. 对球面高斯分布的最佳拟合]),
    (155, [一维子空间，是穿过其中心]),
    (210, [与原点的直线。]),
    (310, [2. 任何包含该直线的 $k$ 维子空间，]),
    (365, [都是该高斯分布的最佳拟合]),
    (420, [$k$ 维子空间。]),
    (520, [3. $k$ 个球面高斯分布的最佳拟合]),
    (575, [$k$ 维子空间，是包含它们中心的]),
    (630, [子空间。]),
  )
  for (y, s) in lines {
    draw.content(P(590, y), anchor: "west", text(size: 14pt, s))
  }
})
