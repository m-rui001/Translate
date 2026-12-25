// 图 13.11　自旋翻转概率随 Γ−Γ_theo 的变化（单位 10⁻⁶）
// 灰色带为理论不确定度区间，红线为拟合，黑方块为测量点。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1105
#let H = 855
#let w-cm = 9.5
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 3.5pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let red = rgb("#cc2222")
  // 绘图区：左 155 右 1090；上 5 下 705
  let X(g) = 155 + (g + 155) / 375 * 935
  let Y(p) = 705 - p / 65 * 700
  draw.rect(P(155, 5), P(1090, 705), stroke: 1.5pt + ink, fill: none)
  // x 轴：-150..200 每 50
  for k in range(0, 8) {
    let g = -150 + k * 50
    draw.line(P(X(g), 705), P(X(g), 683), stroke: 1.1pt + ink)
    draw.line(P(X(g), 5), P(X(g), 27), stroke: 1.1pt + ink)
    draw.content(P(X(g), 742), text(size: 6.8pt)[#g])
  }
  // y 轴：0..60 每 10
  for k in range(0, 7) {
    draw.line(P(155, Y(k * 10)), P(177, Y(k * 10)), stroke: 1.1pt + ink)
    draw.line(P(1090, Y(k * 10)), P(1068, Y(k * 10)), stroke: 1.1pt + ink)
    draw.content(P(108, Y(k * 10)), text(size: 6.8pt)[#(k * 10)])
  }
  draw.content(P(50, 350), text(size: 7.2pt, rotate(-90deg, reflow: true)[自旋翻转概率（%）]))
  draw.content(P(620, 800), text(size: 7.6pt)[$Γ - Γ_("理论") thin (10^(-6))$])

  // 高斯峰：σ≈10，峰高 50
  let gau(g, h: 50, s: 10.0) = h * calc.exp(-0.5 * (g / s) * (g / s))
  // 灰色不确定度带（下界 0.82×gauss，上界 1.10×gauss，中心处截平）
  let band(sign, h, s) = {
    let pts = ()
    for k in range(0, 161) {
      let g = -40 + k * 0.5
      let hh = if sign > 0 { calc.min(55, h * 1.10) } else { h * 0.82 }
      pts.push(P(X(g), Y(if sign > 0 { calc.min(55, gau(g, h: h * 1.10, s: s)) } else { gau(g, h: h * 0.82, s: s) })))
    }
    pts
  }
  let upper = ()
  let lower = ()
  for k in range(0, 161) {
    let g = -40 + k * 0.5
    upper.push(P(X(g), Y(calc.min(55, gau(g, h: 53.2, s: 10.6)))))
    lower.push(P(X(g), Y(gau(g, h: 41.5, s: 9.6))))
  }
  // 填充灰带：上界正向 + 下界反向闭合
  let poly = upper + lower.rev()
  draw.line(..poly, fill: rgb("#cccccc"), stroke: none, close: true)
  // 红色拟合曲线
  let fit = ()
  for k in range(0, 401) {
    let g = -155 + k * 1
    fit.push(P(X(g), Y(gau(g, h: 49.5, s: 10.2))))
  }
  draw.line(..fit, stroke: 1.8pt + red)

  // 测量点（黑方块）
  for (g, p) in ((-79, 0), (-73, 0), (-67, 0), (-61, 0), (-54, 0), (-47, 0), (-40, 0), (-33, 0), (-26, 0), (-19, 0), (-13, 0), (-7, 2), (-1, 43), (2, 45), (9, 39.5), (15, 23.5), (22, 8.5), (27, 0), (34, 0), (40, 0), (47, 0), (54, 0), (61, 0), (67, 0)) {
    draw.rect(P(X(g) - 5.5, Y(p) - 5.5), P(X(g) + 5.5, Y(p) + 5.5), fill: ink, stroke: none)
  }
})
