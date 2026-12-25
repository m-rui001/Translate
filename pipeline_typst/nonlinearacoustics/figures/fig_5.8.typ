// =====================================================================
// 图 5.8 —— 非线性参数比 B/A 随分子浓度/参数 μ 的双对数变化
// 原图：figures/fig_5.8.png（509×346 px）
//   纵轴 B/A 对数（10⁻¹–10⁴），横轴 μ 对数（10⁻¹⁰–10⁰）
//   实线：完整理论曲线；虚线：低频/高频两条渐近线
// 坐标沿用原图像素（左上原点，y 向下）；曲线按对数域关键点插值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 509
#let H = 346
#let u = 12 / W
#set page(width: 12cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let pline(pts, stroke: 1.6pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 框：log10 μ∈[-10,0] → px 58..480；log10(B/A)∈[-1,4] → px 298..18
#let X(lm) = 58 + (480 - 58) * (lm + 10) / 10
#let Y(lv) = 298 - (298 - 18) * (lv + 1) / 5

// 主曲线关键点 (log10 μ, log10(B/A))
#let keys = ((-10.0, 0.70), (-9.5, 0.72), (-9.0, 0.80), (-8.5, 1.00), (-8.0, 1.32), (-7.0, 1.95), (-6.0, 2.62), (-5.0, 3.30), (-4.5, 3.68), (-4.2, 3.85), (-4.0, 3.90), (-3.85, 3.88), (-3.5, 3.70), (-3.0, 3.38), (-2.5, 3.00), (-2.0, 2.55), (-1.5, 2.05), (-1.0, 1.48), (-0.6, 0.98), (-0.3, 0.35), (-0.1, -0.15), (0.0, -0.42))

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
  draw.rect(P(58, 18), P(480, 298), stroke: 1.2pt)
  // 横轴刻度 10⁻¹⁰..10⁰（两两标注）
  for i in range(0, 11) {
    let lm = -10 + i
    let xp = X(lm)
    draw.line(P(xp, 298), P(xp, 308), stroke: 1pt)
    if calc.rem(i, 2) == 0 {
      let ex = -10 + i
      draw.content(P(xp, 328), text(size: 9pt)[10#super[#ex]], anchor: "center")
    }
  }
  // 纵轴刻度 10⁻¹..10⁴
  for (lab, lv) in (([10#super[-1]], -1), ([10#super[0]], 0), ([10#super[1]], 1), ([10#super[2]], 2), ([10#super[3]], 3), ([10#super[4]], 4)) {
    draw.line(P(58, Y(lv)), P(50, Y(lv)), stroke: 1pt)
    draw.content(P(46, Y(lv)), text(size: 9pt)[#lab], anchor: "east")
  }
  // 轴标题
  draw.content(P(269, 342), text(size: 10.5pt, style: "italic")[μ], anchor: "center")
  draw.content(P(26, 158), rotate(-90deg, reflow: true, text(size: 11pt)[#math.frac([$B$], [$A$])]), anchor: "center")

  // 主实线曲线
  let pts = ()
  for i in range(0, 401) {
    let lm = -10 + 10 * i / 400
    pts.push((X(lm), Y(interp(keys, lm))))
  }
  pline(pts, stroke: 1.8pt)

  // 左侧渐近虚线（斜率 1，从 μ=1e-10 的 0.1 升到 ~1e-7.8 附近与曲线相接）
  draw.line(P(X(-10), Y(-1)), P(X(-7.9), Y(1.18)), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 6pt)))
  // 右侧渐近虚线
  draw.line(P(X(-0.9), Y(1.30)), P(X(0), Y(0.78)), stroke: (paint: black, thickness: 1.4pt, dash: (8pt, 6pt)))
})
