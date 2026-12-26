// 图 4.3：平均适应度 w̄(p) 随等位基因频率 p 变化
// 数值例（4.3 节）：w11 = 1.0，w12 = 1.4，w22 = 0.7
// w̄(p) = w11 p² + 2 w12 p(1-p) + w22 (1-p)² = -1.1 p² + 1.4 p + 0.7
// 峰值位于 p̂ = 1.4 / (2 × 1.1) = 0.63636…，w̄(p̂) = 1.14545…
// 纵轴范围扩展到 1.16，避免原图在 1.1 处截断峰值造成的“断口”
#set page(width: 8.52cm, height: 6.70cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 995
#let H = 781
#let u = 8.52 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 适应度模型与坐标映射
#let w11 = 1.0
#let w12 = 1.4
#let w22 = 0.7
#let wbar(p) = w11 * p * p + 2 * w12 * p * (1 - p) + w22 * (1 - p) * (1 - p)
#let pstar = (w12 - w22) / (2 * w12 - w11 - w22) // 由 dw̄/dp = 0 解得，即 0.63636…
#let xpos(p) = 135 + p * (973 - 135)

// 纵轴：0.68 至 1.16 线性映射到画布 y = 659 至 8
#let ymin = 0.68
#let ymax = 1.16
#let ypos(v) = 659 + (v - ymin) / (ymax - ymin) * (8 - 659)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 坐标轴 ----
  draw.line(P(135, 8), P(135, 659), stroke: 1.0pt + ink)
  draw.line(P(135, 659), P(973, 659), stroke: 1.0pt + ink)

  // 纵轴刻度 0.7~1.1
  for (v, s) in ((0.7, "0.7"), (0.8, "0.8"), (0.9, "0.9"), (1.0, "1.0"), (1.1, "1.1")) {
    let y = ypos(v)
    draw.line(P(135, y), P(148, y), stroke: 1.0pt + ink)
    draw.content(P(121, y), anchor: "east", text(size: 11pt, fill: ink)[#s])
  }

  // 横轴刻度 0、p̂、1
  for x in (135, xpos(pstar), 973) {
    draw.line(P(x, 659), P(x, 647), stroke: 1.0pt + ink)
  }
  draw.content(P(148, 691), anchor: "center", text(size: 11pt, fill: ink)[0])
  draw.content(P(xpos(pstar), 691), anchor: "center", text(size: 11.5pt, fill: ink)[$hat(p)$])
  draw.content(P(973, 691), anchor: "center", text(size: 11pt, fill: ink)[1])

  // ---- 轴标题 ----
  draw.content(P(32, 330), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[$overline(w)$]))
  draw.content(P(552, 748), anchor: "center", text(size: 11pt, fill: ink)[$p$])

  // ---- p̂ 处竖直点线（Δp = 0） ----
  draw.line(P(xpos(pstar), 8), P(xpos(pstar), 659), stroke: (paint: ink, thickness: 0.8pt, dash: (0.9pt, 1.8pt)))

  // ---- 平均适应度曲线：按精确二次式密集采样，峰值完整可见 ----
  let pts = ()
  let n = 240
  for i in range(0, n + 1) {
    let p = i / n
    pts.push(P(xpos(p), ypos(wbar(p))))
  }
  draw.line(..pts, stroke: 1.2pt + ink)
})
