// CpG 甲基化样本聚类树（ctrl1/ctrl2 与 test1/test2 两组）。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  draw.content(P(520, 120), text(size: 7.4pt, weight: "bold")[CpG 甲基化聚类], anchor: "center")
  // 高度轴：0..0.7 映射到 y 220..760（0 在下）
  let py(h) = 760 - h / 0.7 * 540
  let yax = 150
  draw.line(P(yax, py(0)), P(yax, py(0.62)), stroke: 1.0pt + black)
  for h in (0.0, 0.2, 0.4, 0.6) {
    draw.line(P(yax - 10, py(h)), P(yax, py(h)), stroke: 1.0pt + black)
    draw.content(P(yax - 28, py(h)), text(size: 6.0pt, rot(90deg, reflow: true)[#h]), anchor: "center")
  }
  draw.content(P(44, 480), text(size: 6.4pt, rot(-90deg, reflow: true)[Height]), anchor: "center")
  // 四个叶节点
  let xs = (300, 430, 600, 730)
  let names = ("ctrl1", "ctrl2", "test1", "test2")
  let cols = (rgb("#e01010"), rgb("#e01010"), rgb("#1a3ae0"), rgb("#1a3ae0"))
  for (i, x) in xs.enumerate() {
    draw.line(P(x, py(0)), P(x, py(0.18)), stroke: 1.2pt + black)
    draw.circle(P(x, py(0)), radius: 5 * u, fill: cols.at(i), stroke: none)
    draw.content(P(x + 14, 800), text(size: 5.7pt, fill: cols.at(i), rot(90deg, reflow: true)[#(names.at(i))]), anchor: "center")
  }
  // 左侧分支（ctrl 组）高度 0.18
  draw.line(P(xs.at(0), py(0.18)), P(xs.at(1), py(0.18)), stroke: 1.2pt + black)
  draw.line(P((xs.at(0) + xs.at(1)) / 2, py(0.18)), P((xs.at(0) + xs.at(1)) / 2, py(0.655)), stroke: 1.2pt + black)
  // 右侧分支（test 组）高度 0.33
  draw.line(P(xs.at(2), py(0.33)), P(xs.at(3), py(0.33)), stroke: 1.2pt + black)
  draw.line(P((xs.at(2) + xs.at(3)) / 2, py(0.33)), P((xs.at(2) + xs.at(3)) / 2, py(0.655)), stroke: 1.2pt + black)
  // 根连接（高度 0.655）
  draw.line(P((xs.at(0) + xs.at(1)) / 2, py(0.655)), P((xs.at(2) + xs.at(3)) / 2, py(0.655)), stroke: 1.2pt + black)
  draw.content(P(520, 868), text(size: 6.0pt)[Samples], anchor: "center")
  draw.content(P(480, 900), text(size: 5.7pt)[距离方法：“相关性”；聚类方法：“Ward”], anchor: "center")
})
