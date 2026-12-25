// =====================================================================
// 图 5.7 —— 非线性系数比 |β₂(ω)|/|β₂(0)| 随 ω/ω₀ 的变化（半对数）
// 原图：figures/fig_5.7.png（514×357 px）
//   纵轴对数（10⁻³–10³），横轴 ω/ω₀（0–3）
//   实线：实际色散曲线；虚线：ω/ω₀=0.5 与 1.0 处的共振尖峰（升至 10³）
// 坐标沿用原图像素（左上原点，y 向下）；曲线按对数关键点插值绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 514
#let H = 357
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.6pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 框：x∈[0,3] → px 68..460；log10 y∈[-3,3] → px 305..18
#let X(x) = 68 + (460 - 68) * x / 3
#let Y(lg) = 305 - (305 - 18) * (lg + 3) / 6

// 对数域关键点 (x, log10 y)
#let keys = ((0.0, 0.0), (0.20, 0.28), (0.38, 0.72), (0.46, 1.10), (0.50, 1.18), (0.54, 1.05), (0.60, 0.82), (0.70, 0.60), (0.80, 0.52), (0.90, 0.72), (0.98, 1.05), (1.00, 1.26), (1.05, 1.05), (1.12, 0.65), (1.25, 0.05), (1.38, -0.85), (1.50, -1.85), (1.55, -2.95), (1.58, -2.65), (1.65, -2.38), (1.78, -2.32), (1.95, -2.38), (2.20, -2.50), (2.50, -2.68), (2.80, -2.86), (3.00, -2.98))

// 分段线性插值（对数域）
#let interp(keys, x) = {
  let k = 0
  while k < keys.len() - 2 and x > keys.at(k + 1).at(0) { k += 1 }
  let a = keys.at(k)
  let b = keys.at(k + 1)
  let t = (x - a.at(0)) / (b.at(0) - a.at(0))
  a.at(1) + (b.at(1) - a.at(1)) * t
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 外框
  draw.rect(P(68, 18), P(460, 305), stroke: 1.2pt)
  // 横轴刻度
  for i in range(0, 7) {
    let xv = i * 0.5
    let xp = X(xv)
    draw.line(P(xp, 305), P(xp, 313), stroke: 1pt)
    draw.content(P(xp, 330), text(size: 9.5pt)[#(if i == 0 {0} else if i == 6 {3} else {xv})], anchor: "center")
  }
  // 纵轴对数刻度
  for (lab, lg) in (([10#super[-3]], -3), ([10#super[-2]], -2), ([10#super[-1]], -1), ("1", 0), ([10#super[1]], 1), ([10#super[2]], 2), ([10#super[3]], 3)) {
    draw.line(P(68, Y(lg)), P(60, Y(lg)), stroke: 1pt)
    draw.content(P(56, Y(lg)), text(size: 9.5pt)[#lab], anchor: "east")
  }
  // 轴标题
  draw.content(P(264, 348), text(size: 10pt)[ω/ω#sub[0]], anchor: "center")
  draw.content(P(28, 162), rotate(-90deg, reflow: true, text(size: 10pt, weight: "bold")[$|beta_2 (omega)| slash |beta_2 (0)|$]), anchor: "center")

  // 实线曲线
  let pts = ()
  for i in range(0, 301) {
    let x = 3 * i / 300
    pts.push((X(x), Y(interp(keys, x))))
  }
  pline(pts, stroke: 1.7pt)

  // 虚线尖峰：x=0.5 与 x=1.0 处升至 10³
  draw.line(P(X(0.5), Y(1.18)), P(X(0.5), Y(3)), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)))
  draw.line(P(X(0.48), Y(0.95)), P(X(0.5), Y(3)), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)))
  draw.line(P(X(0.5), Y(3)), P(X(0.54), Y(1.05)), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)))
  draw.line(P(X(1.0), Y(1.26)), P(X(1.0), Y(3)), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)))
  draw.line(P(X(0.97), Y(1.15)), P(X(1.0), Y(3)), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)))
  draw.line(P(X(1.0), Y(3)), P(X(1.04), Y(1.05)), stroke: (paint: black, thickness: 1.4pt, dash: (6pt, 4pt)))
})
