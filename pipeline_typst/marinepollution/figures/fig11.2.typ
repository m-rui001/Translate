// =====================================================================
// 图 11.2 —— CO2、HCO3^- 与 CO3^2- 的相对贡献随 pH 的变化（专栏 11.11）
// 原图：figures/fig11.2.jpg（652×493 px，书内中文版）
// 横轴 pH_T 4–12，纵轴百分比 0–100%；按碳酸两级解离常数（pK1≈5.9，
// pK2≈9.0）计算三种形态的分布分数：CO2（虚线）、HCO3^-（实线）、
// CO3^2-（虚线）；灰色竖线标示海水 pH≈8.1。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let px-w = 652
#let px-h = 493
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let c-ink = rgb("#111111")

// 坐标换算
#let X(pH) = 95 + (pH - 4) * 67
#let Y(pct) = 406 - pct / 100 * 396

// 碳酸体系分布分数（pK1=5.9, pK2=9.0）
#let ka1 = calc.pow(10, -5.9)
#let ka2 = calc.pow(10, -9.0)
#let frac(h) = {
  let den = h * h + ka1 * h + ka1 * ka2
  (h * h / den, ka1 * h / den, ka1 * ka2 / den)
}

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 坐标框 ----------
  draw.rect(P(95, 10), P(632, 406), fill: none, stroke: (paint: c-ink, thickness: 1.2pt))
  // 刻度
  for i in range(6) {
    let v = i * 20
    let yy = Y(v)
    draw.line(P(95, yy), P(103, yy), stroke: (paint: c-ink, thickness: 1.0pt))
    draw.content(P(84, yy), anchor: "east", text(size: 10pt, fill: c-ink)[#v])
  }
  for i in range(5) {
    let ph = 4 + i * 2
    let xx = X(ph)
    draw.line(P(xx, 406), P(xx, 398), stroke: (paint: c-ink, thickness: 1.0pt))
    draw.content(P(xx, 430), anchor: "center", text(size: 11pt, fill: c-ink)[#ph])
  }
  // 轴标题（左缘略微裁切，保持原图版式）
  draw.content(P(10, 200), anchor: "center",
    text(size: 9pt, rotate(-90deg, reflow: true)[百分比]))
  draw.content(P(363, 478), anchor: "center", text(size: 12pt, fill: c-ink)[$"pH"_T$])

  // ---------- 灰色竖线（海水 pH ≈ 8.1） ----------
  draw.line(P(371, 10), P(371, 406), stroke: (paint: rgb("#8a8a8a"), thickness: 0.8pt))

  // ---------- 三条分布曲线 ----------
  let n = 160
  for species in range(3) {
    let pts = ()
    for i in range(n + 1) {
      let ph = 4 + 8 * i / n
      let h = calc.pow(10, -ph)
      let f = frac(h).at(species)
      pts.push(P(X(ph), Y(f * 100)))
    }
    if species == 1 {
      draw.line(..pts, stroke: (paint: c-ink, thickness: 2.2pt))
    } else {
      draw.line(..pts, stroke: (paint: c-ink, thickness: 2.2pt, dash: (6pt, 4pt)))
    }
  }

  // ---------- 曲线标注 ----------
  draw.content(P(132, 74), anchor: "center", text(size: 12pt, weight: "bold", fill: c-ink)[$"CO"_2$])
  draw.content(P(392, 84), anchor: "center", text(size: 12pt, weight: "bold", fill: c-ink)[$"HCO"_3^-$])
  draw.content(P(548, 76), anchor: "center", text(size: 12pt, weight: "bold", fill: c-ink)[$"CO"_3^(2-)$])
})
