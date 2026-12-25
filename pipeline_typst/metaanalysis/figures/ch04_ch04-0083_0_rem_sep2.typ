// ============================================================
// 图 4.3 随机效应模型参数的示意图
// 原图：ch04_ch04-0083_0_rem_sep2.png（1000×667）
// 大曲线 = 真实效应量分布（均值 μ），小曲线 = 某研究效应量估计。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let W = 1000
#let H = 667
#let k = kit(W, H, wcm: 11.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 高斯曲线采样（基线 y、峰值 y、中心 mu、宽度 sigma）
#let gauss(mu, peak, base, sigma) = range(0, 240).map(i => {
  let x = 60 + i * 3.8
  let y = base - (base - peak) * calc.exp(-((x - mu) * (x - mu)) / (2 * sigma * sigma))
  (x, y)
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 真实效应量分布（大曲线） ----
  draw.line(..gauss(480, 5, 545, 195).map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#555555"), 0.9pt))
  // ---- 单个研究分布（小曲线） ----
  draw.line(..gauss(527, 360, 545, 78).map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#555555"), 0.9pt))

  // ---- 均值虚线 ----
  ln((480, 5), (480, 545), stroke: st(rgb("#555555"), 0.8pt, dash: (2pt, 2pt)))
  ln((527, 360), (527, 545), stroke: st(rgb("#555555"), 0.8pt, dash: (2pt, 2pt)))

  // ---- 基线与标注 ----
  ln((50, 575), (940, 575), stroke: st(rgb("#555555"), 0.8pt))
  txt(215, 573, [$hat(theta)_k$], size: 10pt)
  txt(480, 573, [$theta_k$], size: 10pt)
  txt(531, 549, [$mu$], size: 10pt)

  // ---- 下方花括号（ε_k 与 ζ_k） ----
  // ε_k：215 → 480
  draw.catmull(
    P(245, 592), P(300, 594), P(380, 594), P(455, 594), P(478, 590),
    stroke: st(rgb("#555555"), 0.8pt),
  )
  draw.catmull(
    P(245, 592), P(250, 603), P(290, 605), P(350, 605), P(410, 605), P(460, 603), P(478, 590),
    stroke: st(rgb("#555555"), 0.8pt),
  )
  txt(365, 635, [$epsilon_k$], size: 10pt)
  // ζ_k：480 → 527
  draw.catmull(
    P(492, 592), P(505, 596), P(518, 596), P(526, 590),
    stroke: st(rgb("#555555"), 0.8pt),
  )
  draw.catmull(
    P(492, 592), P(494, 603), P(505, 605), P(517, 605), P(525, 603), P(526, 590),
    stroke: st(rgb("#555555"), 0.8pt),
  )
  txt(509, 635, [$zeta_k$], size: 10pt)

  // ---- 右侧说明文字与引线 ----
  txt(770, 196, [Distribution of\ true effect sizes], size: 10pt, anchor: "west")
  ln((715, 200), (770, 200), stroke: st(rgb("#555555"), 1.2pt))
  ln((715, 200), (565, 400), stroke: st(rgb("#555555"), 1.2pt))
})
