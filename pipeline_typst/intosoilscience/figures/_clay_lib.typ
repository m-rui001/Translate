// 黏土矿物晶体结构示意图的共用绘图库（四面体片 / 八面体片 / 层间粒子）
// 说明：原图（Paige Quinton，据 Komari & Mohan 2021）为复杂的原子球棍模型，
// 这里用等价的几何图元（三角片、紫色八面体片、彩色离子球）重现其结构层次。
#import "@preview/cetz:0.5.3": draw

#let oc = rgb(246, 183, 116)      // 四面体片橙
#let oc-edge = rgb(190, 130, 70)
#let pc = rgb(148, 116, 172)      // 八面体片紫
#let pc-edge = rgb(105, 78, 128)
#let c-white = rgb(250, 250, 250)
#let c-yellow = rgb(228, 214, 110) // Si
#let c-green = rgb(122, 178, 112)  // Al / Mg / Fe
#let c-purple = rgb(142, 90, 168)  // Al（八面体位）
#let c-blue = rgb(70, 160, 215)    // 水分子 O
#let ink = rgb(40, 40, 40)

#let atom(P, u, x, y, col, r: 5.2, edge: rgb(70, 70, 70)) = {
  draw.circle(P(x, y), radius: r * u, fill: col, stroke: 0.5pt + edge)
}

// 四面体片：一排向下/向上交替的橙色三角片，顶点为 O（白球），内部为 Si（黄球）
#let tetra-sheet(P, u, x0, y0, w, h, n: 6, green-frac: 0.0) = {
  let tw = w / n
  for i in range(0, n) {
    let xa = x0 + i * tw
    let xb = xa + tw
    // 三角片（顶点朝下）
    draw.line(P(xa, y0), P(xb, y0), P((xa + xb) / 2, y0 + h), close: true, fill: oc.transparentize(15%), stroke: 0.7pt + oc-edge)
    // 内部 Si（偶尔 Al 置换）
    let is-green = green-frac > 0 and calc.rem(i, 3) == 1
    atom(P, u, (xa + xb) / 2, y0 + h * 0.38, if is-green { c-green } else { c-yellow })
    // 角顶 O
    atom(P, u, xa, y0, c-white)
    atom(P, u, (xa + xb) / 2, y0 + h, c-white)
    atom(P, u, xb, y0, c-white)
  }
}

// 八面体片：紫色斜平行四边形带，配位 Al/Mg/Fe（绿）与羟基 OH（白）
#let octa-sheet(P, u, x0, y0, w, h, n: 5, bright: true) = {
  let tw = w / n
  for i in range(0, n) {
    let xa = x0 + i * tw
    let xb = xa + tw
    let sk = h * 0.35
    draw.line(P(xa + sk, y0), P(xb + sk, y0), P(xb, y0 + h), P(xa, y0 + h), close: true, fill: pc.transparentize(12%), stroke: 0.7pt + pc-edge)
    atom(P, u, xa + tw * 0.52, y0 + h * 0.42, c-purple)
    atom(P, u, xa + tw * 0.28, y0 + h * 0.95, if bright { c-green } else { c-white })
    atom(P, u, xa + tw * 0.82, y0 + h * 0.95, c-white)
    atom(P, u, xa + tw * 0.55, y0 - 1, c-white)
  }
}

// icos 粒子：层间 K⁺ / Ca²⁺ / Na⁺ / 水分子
#let icos-circle(P, u, x, y, col, r: 6) = {
  draw.circle(P(x, y), radius: r * u, fill: col, stroke: 0.5pt + rgb(80, 80, 80))
}
#let water(P, u, x, y, s: 1) = {
  // 一个水分子：蓝 O + 两个白 H
  draw.circle(P(x, y), radius: 6 * s * u, fill: c-blue, stroke: 0.4pt + rgb(40, 100, 140))
  draw.circle(P(x - 7 * s, y + 6 * s), radius: 3.8 * s * u, fill: c-white, stroke: 0.4pt + rgb(120, 120, 120))
  draw.circle(P(x + 7 * s, y + 6 * s), radius: 3.8 * s * u, fill: c-white, stroke: 0.4pt + rgb(120, 120, 120))
}
