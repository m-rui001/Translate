// 图 1.60：多种炸药的峰值压力随按装药尺寸缩放的距离的变化
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 572
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 对数-对数散点图：Scaled Range (R/W^(1/3)) 10⁻²–10⁴，Pressure 200–300 dB
  let x0 = 88
  let x1 = 820
  let y0 = 30
  let y1 = 500
  let fx(v) = x0 + (calc.log(v, base: 10) + 2) / 6 * (x1 - x0)
  let fy(v) = y1 - (v - 200) / 100 * (y1 - y0)
  box(P, x0, y0, x1, y1, fill: white, stroke: luma(30), sw: 0.9pt)
  for (k, v) in enumerate(("10⁻²", "10⁻¹", "10⁰", "10¹", "10²", "10³", "10⁴")) {
    let xx = fx(calc.pow(10, k - 2))
    ln(P, ((xx, y0), (xx, y1)), paint: luma(220), thick: 0.4pt)
    ln(P, ((xx, y1), (xx, y1 + 8)), thick: 0.7pt)
    tx(P, xx, y1 + 24, v, size: 8pt)
  }
  for v in rstep(200, 301, 10) {
    let yy = fy(v)
    ln(P, ((x0, yy), (x1, yy)), paint: luma(220), thick: 0.4pt)
    ln(P, ((x0, yy), (x0 - 8, yy)), thick: 0.7pt)
    tx(P, x0 - 13, yy, str(v), size: 8pt, anchor: "east")
  }
  tx(P, 454, y1 + 50, "无量纲距离 (R/W^(1/3))", size: 10pt)
  tx(P, 25, 265, "声压 (dB re 1 μPa)", size: 10pt, rot: -90deg)
  // 经验线 Eq. (1)：斜率约 −20 dB/十倍程
  curve(P, ((fx(0.1), fy(295)), (fx(0.3), fy(279)), (fx(1), fy(270)), (fx(3), fy(260)), (fx(10), fy(250)), (fx(30), fy(240)), (fx(100), fy(230)), (fx(300), fy(220)), (fx(1000), fy(210)), (fx(2000), fy(202))), n: 4, paint: ink, thick: 1.6pt)
  // 文献散点
  let vir = ((180, 219), (210, 219), (250, 220), (280, 213), (320, 211), (400, 212), (500, 210), (600, 211), (1000, 209), (1100, 211), (2000, 204))
  for pt in vir { circ(P, fx(pt.at(0)), fy(pt.at(1)), 5, fill: red, stroke: none) }
  let mur = ((0.15, 293), (0.25, 286), (0.40, 284), (0.7, 275), (1.5, 271), (2.5, 267), (4, 260), (8, 259), (12, 255))
  for pt in mur {
    let (xx, yy) = (fx(pt.at(0)), fy(pt.at(1)))
    poly(P, ((xx, yy - 6), (xx - 5, yy + 5), (xx + 5, yy + 5)), fill: gold, stroke: ink, sw: 0.4pt)
  }
  let aro = ((0.7, 279), (1.2, 273), (2, 270), (3, 266), (5, 262), (8, 258), (12, 255), (40, 245), (60, 241), (100, 232), (160, 225), (220, 223))
  for pt in aro { box(P, fx(pt.at(0)) - 4, fy(pt.at(1)) - 4, fx(pt.at(0)) + 4, fy(pt.at(1)) + 4, fill: rgb("#2f4bd0"), stroke: none) }
  let cole = ((1.5, 272), (2, 270), (3, 266), (4, 263), (6, 260), (9, 258), (13, 254), (20, 250))
  for pt in cole {
    let (xx, yy) = (fx(pt.at(0)), fy(pt.at(1)))
    poly(P, ((xx, yy - 6), (xx + 5, yy + 5), (xx - 5, yy + 5)), fill: grn, stroke: ink, sw: 0.4pt)
  }
  // 图例
  box(P, 570, 40, 805, 170, fill: white, stroke: luma(90), sw: 0.6pt)
  let leg = (("Virginia Beach 2012", "red"), ("Murata 2002", "gold"), ("Arons 1954", "blue"), ("Cole 1948", "green"), ("Eq. (1)", "line"))
  for (i, (lab, kind)) in leg.enumerate() {
    let yy = 58 + i * 22
    if kind == "red" { circ(P, 590, yy, 5, fill: red, stroke: none) }
    else if kind == "gold" { poly(P, ((590, yy - 5), (585, yy + 5), (595, yy + 5)), fill: gold, stroke: ink, sw: 0.4pt) }
    else if kind == "blue" { box(P, 586, yy - 4, 594, yy + 4, fill: rgb("#2f4bd0"), stroke: none) }
    else if kind == "green" { poly(P, ((590, yy - 5), (595, yy + 5), (585, yy + 5)), fill: grn, stroke: ink, sw: 0.4pt) }
    else { ln(P, ((580, yy), (600, yy)), paint: ink, thick: 1.2pt, dash: "dashed") }
    tx(P, 608, yy, lab, size: 8pt, anchor: "west")
  }
})
