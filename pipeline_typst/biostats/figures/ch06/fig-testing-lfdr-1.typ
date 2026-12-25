// 局部错误发现率 lfdr 的密度 f 与分布 F（上下两联图，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 9.6cm, height: 19.2cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 9.6 / 480
#let X(v) = 95 + v * 340
#let Yf(v) = 335 - v * 275 / 3.4
#let YF(v) = 775 - v * 275
#let f0 = 0.62
// 填充多边形辅助
#let fillpoly(pts, fill) = draw.line(..pts.map(p => P(u, p.at(0), p.at(1))), close: true, fill: fill, stroke: none)
#context canvas({
  bg(u, 480, 960)
  rect(u, 95, 60, 435, 335, fill: white, stroke: 1.6pt + black)
  rect(u, 95, 500, 435, 775, fill: white, stroke: 1.6pt + black)
  let fp(p) = 3.2 * calc.exp(-5.2 * p)
  let pcut = 0.06
  // 上联：灰色 f0 水平带
  draw.rect(P(u, 95, Yf(f0)), P(u, 435, 335), fill: rgb("#E5E5E5"), stroke: none)
  // 浅蓝区域（pcut..1 曲线与 f0 之间）
  let poly = ((X(pcut), Yf(f0)),)
  for k in range(0, 100) { let p = pcut + (1 - pcut) * k / 99; poly.push((X(p), Yf(fp(p)))) }
  poly.push((X(1), Yf(f0)))
  fillpoly(poly, rgb("#9CC6DF"))
  // 深蓝区域（0.04..pcut 曲线与 f0 之间）
  let poly2 = ((X(0.04), Yf(f0)),)
  for k in range(0, 20) { let p = 0.04 + (pcut - 0.04) * k / 19; poly2.push((X(p), Yf(fp(p)))) }
  poly2.push((X(pcut), Yf(f0)))
  fillpoly(poly2, rgb("#1F6FA8"))
  // 黑色曲线与 f0 水平线
  let curve = (); for k in range(0, 120) { let p = 0.04 + 0.96 * k / 119; curve.push((X(p), Yf(fp(p)))) }
  pl(u, curve, stroke: 1.5pt + black)
  ln(u, X(0.04), Yf(f0), X(1), Yf(f0), stroke: 1.3pt + black)
  ln(u, X(pcut), 60, X(pcut), 335, stroke: 3pt + rgb("#E41A1C"))
  // 上联标注
  txt(u, 265, 34, [f], size: 17pt)
  txt(u, 78, 66, "3", size: 14pt); txt(u, 78, 175, "2", size: 14pt); txt(u, 78, 298, "1", size: 14pt); txt(u, 78, 328, "0", size: 14pt)
  txt(u, 66, 205, [f#sub[0]], size: 14pt)
  txt(u, 142, 360, "p", size: 14pt); txt(u, 435, 335, "0", size: 13pt); txt(u, 435, 360, "1", size: 13pt)
  // 下联 F 面板
  // 灰色对角带（0..p）
  fillpoly(((X(0.04), YF(0.04)), (X(1), YF(1)), (X(1), YF(0.04))), rgb("#E5E5E5"))
  let FF(p) = p + 0.28 * calc.sqrt(p) * (1 - p)
  let poly3 = ((X(0.04), YF(0.04)),)
  for k in range(0, 100) { let p = 0.04 + 0.96 * k / 99; poly3.push((X(p), YF(FF(p)))) }
  poly3.push((X(1), YF(1)))
  fillpoly(poly3, rgb("#9CC6DF"))
  fillpoly(((X(0.04), YF(0.04)), (X(pcut), YF(FF(pcut))), (X(pcut), YF(pcut))), rgb("#1F6FA8"))
  // 黑色边界
  let topline = (); for k in range(0, 120) { let p = 0.04 + 0.96 * k / 119; topline.push((X(p), YF(FF(p)))) }
  pl(u, topline, stroke: 1.5pt + black)
  pl(u, ((X(0.04), YF(0.04)), (X(1), YF(1))), stroke: 1.5pt + black)
  ln(u, X(pcut), 500, X(pcut), 775, stroke: 3pt + rgb("#E41A1C"))
  txt(u, 265, 474, [F], size: 17pt)
  txt(u, 66, 504, "1.0", size: 13pt); txt(u, 66, 640, "0.5", size: 13pt); txt(u, 66, 772, "0.0", size: 13pt)
  txt(u, 142, 800, "p", size: 14pt); txt(u, 435, 775, "0", size: 13pt); txt(u, 435, 800, "1", size: 13pt)
})
