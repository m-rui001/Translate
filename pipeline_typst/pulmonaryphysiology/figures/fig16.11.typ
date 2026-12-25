// =====================================================================
// 图 16.11 —— CO2 解离曲线（CeTZ 手绘矢量重绘）
// 原图：figures/fig16.11.png（1500×1239 px）
// 横轴：CO2 分压（mmHg，0–80）；纵轴：CO2 浓度（mL/100 mL）。
// 三条曲线自左至右依次为 %HbO2 = 0、75、97.5（氧合越高，CO2 解离曲线越右移，
// 即 Haldane 效应）；下方点线为物理溶解的 CO2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1239
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#ffffff")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")
#let TAN = rgb("#9a7a58")

#let t(x, y, body, size: 12pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let pl(pts, col: INK, th: 1pt, dash: none) = {
  let st = if dash == none { (paint: col, thickness: th) } else { (paint: col, thickness: th, dash: dash) }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// 坐标换算：原点 (214, 1014)；x 每 mmHg 14.46 px；y 每 1 mL/100mL 14.5 px
#let OX = 214
#let OY = 1014
#let SX = 14.46
#let SY = 14.5
#let X(p) = OX + p * SX
#let Y(c) = OY - c * SY

// 解离曲线控制点（CO2 分压 mmHg, 浓度 mL/100mL）
#let curve-pts = (
  (12.5, 32.0), (20, 38.6), (27, 43.8), (40.5, 52.2),
  (54, 58.3), (67, 62.2),
)

// Catmull-Rom 样条采样
#let cr(pts, n: 12) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < pts.len() { pts.at(i + 2) } else { pts.at(i + 1) }
    for k in range(n) {
      let s = k / n
      let s2 = s * s
      let s3 = s2 * s
      let f(a0, a1, a2, a3) = 0.5 * (2 * a1 + (-a0 + a2) * s + (2 * a0 - 5 * a1 + 4 * a2 - a3) * s2 + (-a0 + 3 * a1 - 3 * a2 + a3) * s3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out.push(pts.at(pts.len() - 1))
  out
}
// 对控制点整体平移浓度偏移生成曲线
#let shifted(dc) = {
  let out = ()
  for p in cr(curve-pts, n: 12) { out.push((X(p.at(0)), Y(p.at(1) + dc))) }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  pl(((OX, 17), (OX, OY), (X(80), OY)), th: 2.2pt)
  // 横轴刻度 0–80
  for p in (0, 20, 40, 60, 80) {
    let x = X(p)
    pl(((x, OY), (x, OY - 24)), th: 1.8pt)
    t(x, OY + 52, str(p), size: 10pt)
  }
  // 纵轴刻度 0–60
  for c in (0, 20, 40, 60) {
    let y = Y(c)
    pl(((OX, y), (OX + 24, y)), th: 1.8pt)
    t(OX - 30, y + 7, str(c), size: 10pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  t(830, 1118, [CO#sub[2] partial pressure], size: 13.5pt, weight: "bold")
  t(830, 1192, [(mmHg)], size: 13.5pt, weight: "bold")
  draw.content(P(42, 560), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 13.5pt, weight: "bold", fill: INK)[CO#sub[2] concentration (mL/100mL)]))

  // ---------- 三条不同氧合程度的 CO2 解离曲线 ----------
  // %HbO2 = 0（棕色，最上）：在曲线上方加 4.0 浓度单位
  pl(shifted(4.1), col: TAN, th: 4.2pt)
  // %HbO2 = 75（黑色，居中）
  pl(shifted(0.0), col: INK, th: 4.2pt)
  // %HbO2 = 97.5（栗色，最下）：减 1.6 单位
  pl(shifted(-2.7), col: MAR, th: 4.2pt)

  // ---------- 物理溶解的 CO2（栗色点线）----------
  pl(((OX, OY), (X(80), Y(7.0))), col: MAR, th: 4.2pt, dash: (6pt, 6pt))

  // ---------- 曲线与溶解线标注 ----------
  t(1230, 28, [% HbO#sub[2] = 0], size: 10pt, fill: TAN)
  t(1310, 122, [% HbO#sub[2] = 75], size: 10pt)
  t(1295, 205, [% HbO#sub[2] = 97.5], size: 10pt, fill: MAR)
  t(1270, 872, [溶解], size: 11pt)
})
