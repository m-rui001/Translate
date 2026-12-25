// =====================================================================
// 图 10.13 —— 高 LET 与低 LET 辐射的细胞存活曲线（半对数，0–7 Gy）。
// 原图：fig_10.13.png（617×484 px）
// 纯 CeTZ：对数纵轴 10⁻²–10⁰、红实线（High-LET）与蓝点线（Low-LET）、图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 617
#let H = 484
#let wcm = 11
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 11pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let red = rgb("#f02020")
#let blue = rgb("#2b3f9c")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let x0 = 88
  let x1 = 595
  let y0 = 420
  let y1 = 20
  let px(d) = x0 + d / 7 * (x1 - x0)
  let py(s) = y0 - ((calc.log(calc.max(s, 1e-4), base: 10) + 2) / 2) * (y0 - y1)

  // 外框
  draw.rect(P(x0, y1), P(x1, y0), fill: none, stroke: (paint: black, thickness: 1.4pt))
  // 横轴刻度 0..7
  for d in range(0, 8) {
    draw.line(P(px(d), y0), P(px(d), y0 + 7), stroke: 1pt)
    T(px(d), y0 + 24, str(d), size: 14pt)
  }
  T((x0 + x1) / 2, 475, [剂量（Gy）], size: 17pt)
  // 纵轴刻度 10^-2..10^0
  for (log, lab) in ((-2, "10⁻²"), (-1, "10⁻¹"), (0, "10⁰")) {
    let y = py(calc.pow(10, log))
    draw.line(P(x0, y), P(x0 - 8, y), stroke: 1pt)
    T(x0 - 34, y, lab, size: 14pt)
    // 次刻度/网格
    draw.line(P(x0, y), P(x1, y), stroke: (paint: rgb("#bbbbbb"), thickness: 0.8pt, dash: "dashed"))
    for k in range(2, 10) {
      let yy = py(k * calc.pow(10, log))
      if yy > y1 and yy < y0 {
        draw.line(P(x0, yy), P(x1, yy), stroke: (paint: rgb("#e2e2e2"), thickness: 0.6pt))
      }
    }
  }
  draw.content(P(32, 220), text(size: 17pt, rotate(-90deg, reflow: true)[存活分数]), anchor: "center")

  // High-LET 红线（线性，指数：D0 ≈ 1.78 Gy? 从 1 到 0.01 在 6 Gy，斜率 -2/6=-0.333）
  // 存活 = 10^(-d/3)
  for i in range(0, 121) {
    let d = i / 120 * 6.0
    let s = calc.pow(10, -d / 3.0)
    let d2 = (i + 1) / 120 * 6.0
    let s2 = calc.pow(10, -d2 / 3.0)
    if i < 120 {
      draw.line(P(px(d), py(s)), P(px(d2), py(s2)), stroke: (paint: red, thickness: 2.8pt))
    }
  }
  // Low-LET 蓝点线（肩区弯曲后指数；7 Gy 处约 0.06）
  // 用 LQ：S = exp(-alpha D - beta D^2)，alpha≈0.42, beta≈0.018 => 7Gy exp(-2.94-0.882)=0.022? 需0.06: alpha .2 beta .025 => 7: exp(-1.4-1.225)=0.072
  for i in range(0, 121) {
    let d = i / 120 * 7.0
    let s = calc.exp(-0.20 * d - 0.025 * d * d)
    let d2 = (i + 1) / 120 * 7.0
    let s2 = calc.exp(-0.20 * d2 - 0.025 * d2 * d2)
    if i < 120 {
      draw.line(P(px(d), py(s)), P(px(d2), py(s2)), stroke: (paint: blue, thickness: 3.2pt, dash: "dotted"))
    }
  }

  // 图例
  draw.rect(P(395, 35), P(585, 125), fill: white, stroke: (paint: rgb("#888888"), thickness: 1pt))
  draw.line(P(410, 62), P(465, 62), stroke: (paint: red, thickness: 3pt))
  T(477, 62, [高 LET 辐射], size: 11pt, anchor: "west")
  draw.line(P(410, 100), P(465, 100), stroke: (paint: blue, thickness: 3.2pt, dash: "dotted"))
  T(477, 100, [低 LET 辐射], size: 11pt, anchor: "west")
})
