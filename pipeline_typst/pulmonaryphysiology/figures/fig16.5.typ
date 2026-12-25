// =====================================================================
// 图 16.5 —— PCO2 对血红蛋白氧饱和曲线的影响（CeTZ 手绘矢量重绘）
// 原图：figures/fig16.5.png（1500×992 px）
// 横轴：PO2（mmHg，0–140）；纵轴：血红蛋白氧饱和度（%）。
// CO2 分压升高（波尔效应）使曲线右移、P50 增大，促进组织中 O2 释放；
// 曲线自左至右依次为 PCO2 = 20、40、80 mmHg。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 992
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#ffffff")
#let INK = rgb("#111111")
#let TAN = rgb("#9a7a58")
#let MAR = rgb("#662022")

#let t(x, y, body, size: 12pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let pl(pts, col: INK, th: 1pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: th))
}

// 坐标换算：原点 (154, 798)；x 每 mmHg 8.76 px；y 每 1% 7.56 px
#let OX = 154
#let OY = 798
#let SX = 8.76
#let SY = 7.56
#let X(p) = OX + p * SX
#let Y(s) = OY - s * SY
// Hill 方程生成饱和度曲线
#let hill(p50, xmax, n: 2.5, steps: 120) = {
  let out = ()
  for i in range(steps + 1) {
    let p = xmax * i / steps
    let s = 100 * calc.pow(p, n) / (calc.pow(p, n) + calc.pow(p50, n))
    out.push((X(p), Y(s)))
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let xr = X(140)
  let yt = 42
  pl(((OX, yt), (OX, OY), (xr, OY)), th: 2.2pt)
  for i in range(15) {
    let x = X(i * 10)
    pl(((x, OY), (x, OY - 24)), th: 1.8pt)
    t(x, OY + 55, str(i * 10), size: 10pt)
  }
  for i in range(11) {
    let y = Y(i * 10)
    pl(((OX, y), (OX + 24, y)), th: 1.8pt)
    t(OX - 14, y + 7, str(i * 10), size: 10pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  t(810, 880, [PO#sub[2]], size: 13pt, weight: "bold")
  t(810, 940, [(mmHg)], size: 13pt, weight: "bold")
  draw.content(P(28, 420), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 13.5pt, weight: "bold", fill: INK)[血红蛋白饱和度 (%)]))

  // ---------- 三条不同 PCO2 的曲线 ----------
  // PCO2 = 20 mmHg（黑色，最左）
  pl(hill(21.0, 140, n: 2.2), col: INK, th: 4.2pt)
  // PCO2 = 40 mmHg（棕色，居中）
  pl(hill(33.0, 140, n: 2.2), col: TAN, th: 4.2pt)
  // PCO2 = 80 mmHg（栗色，最右）
  pl(hill(43.0, 140, n: 2.2), col: MAR, th: 4.2pt)

  // ---------- 曲线标注 ----------
  t(855, 22, [PCO#sub[2] = 20 mmHg], size: 10pt, weight: "bold")
  t(1290, 80, [PCO#sub[2] = 40 mmHg], size: 10pt, weight: "bold", fill: TAN)
  t(870, 155, [PCO#sub[2] = 80 mmHg], size: 10pt, weight: "bold", fill: MAR)
})
