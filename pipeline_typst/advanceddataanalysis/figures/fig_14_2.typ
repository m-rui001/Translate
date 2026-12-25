// 图 14.2：二元密度 概率密度 随 popgro 与 年份 变化的三维透视线框图（persp 风格）
#set page(width: 11cm, height: 11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 790
#let H = 790
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// 三维点 (popgro, 年份, 概率密度) → 屏幕像素（斜投影，按原图坐标轴方向量取）
#let proj(pg, yr, z) = {
  let a = (pg + 3.4) / 1.0       // popgro 归一化 0..1
  let b = (yr - 1965) / 30.0     // 年份 归一化 0..1
  (460 - 270 * a + 248 * b, 665 - 148 * a - 128 * b - 105 * z)
}
#let Q(pg, yr, z) = {
  let q = proj(pg, yr, z)
  P(q.at(0), q.at(1))
}
// 条件密度（脊状，随年份升高）
#let dens(pg, yr) = {
  let yrfrac = (yr - 1965) / 30.0
  let s = 1 / (1 + calc.exp(-(pg + 3.26 - 0.03 * yrfrac) / 0.105))
  calc.min(3.15, (0.90 + 2.15 * yrfrac) * s + 0.12)
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 外框与立方体边
  draw.rect(P(8, 8), P(781, 782), stroke: 0.9pt + ink)
  let zmax = 3.2
  // 底面前边与左边
  draw.line(Q(-3.4, 1965, 0), Q(-2.4, 1965, 0), stroke: 0.8pt + ink)
  draw.line(Q(-3.4, 1965, 0), Q(-3.4, 1995, 0), stroke: 0.8pt + ink)
  // 竖边（z 轴在 (-2.4,1965)）
  draw.line(Q(-2.4, 1965, 0), Q(-2.4, 1965, zmax), stroke: 0.8pt + ink)
  draw.line(Q(-3.4, 1995, 0), Q(-3.4, 1995, zmax), stroke: 0.8pt + ink)
  // 顶面边
  draw.line(Q(-2.4, 1965, zmax), Q(-2.4, 1995, zmax), stroke: 0.8pt + ink)
  draw.line(Q(-2.4, 1995, zmax), Q(-3.4, 1995, zmax), stroke: 0.8pt + ink)
  draw.line(Q(-3.4, 1995, zmax), Q(-3.4, 1965, zmax), stroke: 0.8pt + ink)
  draw.line(Q(-3.4, 1965, zmax), Q(-2.4, 1965, zmax), stroke: 0.8pt + ink)
  // 隐藏边（虚线）
  draw.line(Q(-2.4, 1995, 0), Q(-2.4, 1995, zmax), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  draw.line(Q(-2.4, 1995, 0), Q(-2.4, 1965, 0), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  draw.line(Q(-2.4, 1995, 0), Q(-3.4, 1995, 0), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  // 线框曲面：固定 年份 的曲线与固定 popgro 的曲线
  for i in range(0, 20) {
    let yr = 1965 + i * (30.0 / 19)
    let pts2 = ()
    for j in range(0, 33) {
      let pg = -3.4 + j * (1.0 / 32)
      pts2.push(Q(pg, yr, dens(pg, yr)))
    }
    draw.line(..pts2, stroke: 0.35pt + ink)
  }
  for j in range(0, 33) {
    let pg = -3.4 + j * (1.0 / 32)
    let pts2 = ()
    for i in range(0, 25) {
      let yr = 1965 + i * (30.0 / 24)
      pts2.push(Q(pg, yr, dens(pg, yr)))
    }
    draw.line(..pts2, stroke: 0.35pt + ink)
  }
  // 刻度：popgro（前排底边）
  for (k, lab) in ((-3.4, [-3.4]), (-3.2, [-3.2]), (-3.0, [-3.0]), (-2.8, [-2.8]), (-2.6, [-2.6]), (-2.4, [-2.4])) {
    let q = proj(k, 1965, 0)
    draw.line(P(q.at(0), q.at(1)), P(q.at(0) - 8, q.at(1) + 12), stroke: 0.7pt + ink)
    draw.content(P(q.at(0) - 16, q.at(1) + 26), text(size: 7pt, fill: ink, lab), anchor: "north-east")
  }
  // 刻度：年份（右下底边）
  for (k, lab) in ((1965, [1965]), (1970, [1970]), (1975, [1975]), (1980, [1980]), (1985, [1985]), (1990, [1990]), (1995, [1995])) {
    let q = proj(-3.4, k, 0)
    draw.line(P(q.at(0), q.at(1)), P(q.at(0) + 10, q.at(1) + 10), stroke: 0.7pt + ink)
    draw.content(P(q.at(0) + 14, q.at(1) + 24), text(size: 7pt, fill: ink, lab), anchor: "north-west")
  }
  // 刻度：概率密度（左侧竖轴）
  for (k, lab) in ((0.5, [0.5]), (1.0, [1.0]), (1.5, [1.5]), (2.0, [2.0]), (2.5, [2.5]), (3.0, [3.0])) {
    let q = proj(-2.4, 1965, k)
    draw.line(P(q.at(0), q.at(1)), P(q.at(0) - 9, q.at(1) + 5), stroke: 0.7pt + ink)
    draw.content(P(q.at(0) - 14, q.at(1)), text(size: 7pt, fill: ink, lab), anchor: "east")
  }
  draw.content(P(285, 640), text(size: 9pt)[人口增长率], anchor: "north-west")
  draw.content(P(575, 700), text(size: 9pt)[年份], anchor: "north-west")
  draw.content(P(72, 360), text(size: 9pt)[概率密度], anchor: "center")
})
