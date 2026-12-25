// 原图 p262_x889.jpeg：三种前测水平下各条件的标准化受辅导者测验分数（点 + 95% 置信区间）
#set page(width: 13cm, height: 13 * 367 / 679 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 6.2pt, fill: luma(40))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 679
#let H = 367
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)

// 纵轴：0.0 在 y=206，每 1.0 单位 150.5 像素
#let y0 = 206.0
#let unit = 150.5
#let vy(v) = y0 - v * unit

// 三个分面：x 范围、标题、分类点 x 与（y, CI 上端, CI 下端）
#let facets = (
  (x0: 44, x1: 251, title: "前测低分组辅导者（n = 64）"),
  (x0: 258, x1: 465, title: "前测中分组辅导者（n = 74）"),
  (x0: 472, x1: 678, title: "前测高分组辅导者（n = 66）"),
)
#let groups = (
  (xs: (83, 148, 212), ys: (284.5, 220.0, 234.5), ci: ((244, 319), (157, 276), (186, 277))),
  (xs: (297, 361, 426), ys: (277.5, 202.5, 185.0), ci: ((231, 312), (138, 260), (116, 245))),
  (xs: (510, 574, 639), ys: (226.5, 142.0, 113.5), ci: ((177, 271), (91, 193), (37, 193))),
)
#let cats = ("对照组", "TM 培训", "WISE 培训")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for (fi, f) in facets.enumerate() {
    // 分面标题条与绘图区底色
    draw.rect(P(f.x0, 0), P(f.x1, 28), fill: rgb("#d1d1d1"), stroke: none)
    draw.rect(P(f.x0, 29), P(f.x1, 333), fill: rgb("#e7e7e7"), stroke: none)
    draw.content(P((f.x0 + f.x1) / 2, 14), text(size: 6.8pt, fill: luma(35), f.title), anchor: "center")

    // 水平主/次网格线
    for v in (-0.75, -0.25, 0.25, 0.75) {
      draw.line(P(f.x0, vy(v)), P(f.x1, vy(v)), stroke: 0.35pt + luma(245))
    }
    for v in (-0.5, 0, 0.5, 1) {
      draw.line(P(f.x0, vy(v)), P(f.x1, vy(v)), stroke: 0.6pt + white)
    }
    // 竖向主网格线（分类中心）
    for x in groups.at(fi).xs {
      draw.line(P(x, 29), P(x, 333), stroke: 0.5pt + white)
    }
  }

  // 左侧纵轴刻度与标题
  for (v, lab) in ((-0.5, "-0.5"), (0.0, "0.0"), (0.5, "0.5"), (1.0, "1.0")) {
    draw.content(P(39, vy(v)), text(size: 6.6pt, fill: luma(35), lab), anchor: "east")
  }
  draw.content(P(10, 181), text(size: 7pt, fill: luma(25), rotate(-90deg, reflow: true)[标准化受辅导者测验分数]), anchor: "center")

  // 各类别的误差线与红色均值点
  for (fi, g) in groups.enumerate() {
    for (i, x) in g.xs.enumerate() {
      let (ytop, ybot) = g.ci.at(i)
      draw.line(P(x, ytop), P(x, ybot), stroke: 1.9pt + black)
      draw.line(P(x - 4, ytop), P(x + 4, ytop), stroke: 1.9pt + black)
      draw.line(P(x - 4, ybot), P(x + 4, ybot), stroke: 1.9pt + black)
      draw.circle(P(x, g.ys.at(i)), radius: 5.6 * u, fill: rgb("#de2d26"), stroke: none)
      // 横轴刻度线
      draw.line(P(x, 333), P(x, 339), stroke: 0.6pt + luma(30))
      draw.content(P(x, 347), text(size: 5.9pt, fill: luma(30), cats.at(i)), anchor: "center")
    }
  }

  // 横轴总标题
  draw.content(P(350, 361), text(size: 7pt, fill: luma(25), "条件"), anchor: "center")
})
