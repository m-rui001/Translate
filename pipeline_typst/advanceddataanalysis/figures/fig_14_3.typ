// 图 14.3：两幅并排的三维透视密度线框图（条件 0 与 1），z 轴为 概率密度
#set page(width: 11cm, height: (11 * 441 / 810) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 810
#let H = 441
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// 每个面板一个投影：panel 0 原点 (255,372)，panel 1 原点 (660,372)
#let proj(cx, pg, yr, z) = {
  let a = (pg + 3.4) / 1.0
  let b = (yr - 1965) / 30.0
  (cx - 160 * a + 145 * b, 372 - 88 * a - 76 * b - 66 * z)
}
// 面板 0 的条件密度：高平台随年份略降
#let d0(pg, yr) = {
  let f = (yr - 1965) / 30.0
  let s = 1 / (1 + calc.exp(-(pg + 3.29) / 0.095))
  calc.min(3.9, 4.05 * s * (1 - 0.45 * f * f) + 0.15)
}
// 面板 1 的条件密度：随年份上升并在末端达到峰
#let d1(pg, yr) = {
  let f = (yr - 1965) / 30.0
  let s = 1 / (1 + calc.exp(-(pg + 3.22 - 0.08 * f) / 0.12))
  calc.min(3.9, 4.1 * s * (0.42 + 0.58 * f * f) + 0.12)
}
// 画一个面板
#let panel(cx, dens, title) = {
  let q(pg, yr, z) = {
    let r = proj(cx, pg, yr, z)
    P(r.at(0), r.at(1))
  }
  let zmax = 4.0
  // 立方体边
  draw.line(q(-3.4, 1965, 0), q(-2.4, 1965, 0), stroke: 0.7pt + ink)
  draw.line(q(-3.4, 1965, 0), q(-3.4, 1995, 0), stroke: 0.7pt + ink)
  draw.line(q(-2.4, 1965, 0), q(-2.4, 1965, zmax), stroke: 0.7pt + ink)
  draw.line(q(-3.4, 1995, 0), q(-3.4, 1995, zmax), stroke: 0.7pt + ink)
  draw.line(q(-2.4, 1965, zmax), q(-2.4, 1995, zmax), stroke: 0.7pt + ink)
  draw.line(q(-2.4, 1995, zmax), q(-3.4, 1995, zmax), stroke: 0.7pt + ink)
  draw.line(q(-3.4, 1995, zmax), q(-3.4, 1965, zmax), stroke: 0.7pt + ink)
  draw.line(q(-3.4, 1965, zmax), q(-2.4, 1965, zmax), stroke: 0.7pt + ink)
  draw.line(q(-2.4, 1995, 0), q(-2.4, 1995, zmax), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
  draw.line(q(-2.4, 1995, 0), q(-2.4, 1965, 0), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
  draw.line(q(-2.4, 1995, 0), q(-3.4, 1995, 0), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
  // 线框
  for i in range(0, 18) {
    let yr = 1965 + i * (30.0 / 17)
    let pts2 = ()
    for j in range(0, 29) {
      let pg = -3.4 + j * (1.0 / 28)
      pts2.push(q(pg, yr, dens(pg, yr)))
    }
    draw.line(..pts2, stroke: 0.3pt + ink)
  }
  for j in range(0, 15) {
    let pg = -3.4 + j * (1.0 / 14)
    let pts2 = ()
    for i in range(0, 26) {
      let yr = 1965 + i * (30.0 / 25)
      pts2.push(q(pg, yr, dens(pg, yr)))
    }
    draw.line(..pts2, stroke: 0.3pt + ink)
  }
  // 刻度与标签
  for (k, lab) in ((-3.4, [-3.4]), (-3.2, [-3.2]), (-3.0, [-3.0]), (-2.8, [-2.8]), (-2.6, [-2.6]), (-2.4, [-2.4])) {
    let r = proj(cx, k, 1965, 0)
    draw.line(P(r.at(0), r.at(1)), P(r.at(0) - 6, r.at(1) + 9), stroke: 0.6pt + ink)
    draw.content(P(r.at(0) - 10, r.at(1) + 18), text(size: 5.6pt, fill: ink, lab), anchor: "north-east")
  }
  for (k, lab) in ((1965, [1965]), (1970, [1970]), (1975, [1975]), (1980, [1980]), (1985, [1985]), (1990, [1990]), (1995, [1995])) {
    let r = proj(cx, -3.4, k, 0)
    draw.line(P(r.at(0), r.at(1)), P(r.at(0) + 8, r.at(1) + 8), stroke: 0.6pt + ink)
    draw.content(P(r.at(0) + 10, r.at(1) + 18), text(size: 5.6pt, fill: ink, lab), anchor: "north-west")
  }
  for (k, lab) in ((1, [1]), (2, [2]), (3, [3]), (4, [4])) {
    let r = proj(cx, -2.4, 1965, k)
    draw.line(P(r.at(0), r.at(1)), P(r.at(0) - 7, r.at(1) + 4), stroke: 0.6pt + ink)
    draw.content(P(r.at(0) - 11, r.at(1)), text(size: 5.6pt, fill: ink, lab), anchor: "east")
  }
  draw.content(P(cx - 12, 398), text(size: 7.5pt)[人口增长率], anchor: "north-east")
  draw.content(P(cx + 62, 410), text(size: 7.5pt)[年份], anchor: "north-west")
  draw.content(P(cx - 185, 235), text(size: 7.5pt)[概率密度], anchor: "center")
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(5, 5), P(806, 436), stroke: 0.9pt + ink)
  draw.line(P(403, 5), P(403, 436), stroke: 0.9pt + ink)
  draw.rect(P(5, 5), P(806, 47), stroke: 0.9pt + ink)
  draw.content(P(202, 25), text(size: 9pt)[0], anchor: "center")
  draw.content(P(605, 25), text(size: 9pt)[1], anchor: "center")
  panel(255, d0, [0])
  panel(660, d1, [1])
})
