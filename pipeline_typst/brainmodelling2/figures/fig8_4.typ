// 图 8.4  双区室模型中不同参数下脑内总示踪剂含量随时间的变化
// 2 列 × 3 行共 6 个面板；标题用 Typst 数学排版，横轴刻度与 Time (h) 仅底行显示。
#set page(width: 13cm, height: 6.51cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let PXW = 979
#let PXH = 490
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt
// 纵向文字旋转
#let zrot(body) = rotate(-90deg, reflow: true, body)

#let cols = (rgb(40, 95, 185), rgb(235, 125, 35), rgb(50, 165, 75), rgb(215, 55, 55))
#let conc(t, peak, tp: 18, lam: 0.045) = { if t <= tp { peak * t / tp } else { peak * calc.exp(-lam * (t - tp)) } }

// 六个子图：标题（内容块，保证数学正常排版）、四组图例标签、基线峰值与参数变化幅度
#let panels = (
  ([$D_p^"eff"$ (mm²/s)], ("0.1", "1.0", "5.0", "10.0"), 0.052, (0.022, 0.045, 0.062, 0.070)),
  ([$n_p$ (-)], ("0.2", "0.4", "0.6", "0.8"), 0.052, (0.062, 0.056, 0.050, 0.044)),
  ([$t_"ep"$ (s⁻¹)], ("1e-5", "5e-5", "1e-4", "2e-4"), 0.052, (0.070, 0.060, 0.052, 0.040)),
  ([$t_"pb"$ (s⁻¹)], ("0.2e-5", "1e-5", "5e-5", "2e-4"), 0.052, (0.068, 0.056, 0.048, 0.040)),
  ([$k_e$ (mm/s)], ("1e-6", "1e-5", "1e-4", "1e-3"), 0.052, (0.060, 0.052, 0.046, 0.042)),
  ([$k_p$ (mm/s)], ("1e-6", "1e-5", "1e-4", "1e-3"), 0.052, (0.064, 0.056, 0.050, 0.044)),
)

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  for (pi, (title, labels, base, peaks)) in panels.enumerate() {
    let col = calc.rem(pi, 2)
    let row = calc.quo(pi, 2)
    let x0 = 95 + col * 475
    let x1 = x0 + 275
    let y0 = 155 + row * 145
    let y1 = y0 - 105
    let sx(t) = x0 + t / 72 * (x1 - x0)
    let sy(v) = y0 - v / 0.10 * (y0 - y1)
    draw.line(P(x0, y0), P(x1, y0), stroke: (paint: black, thickness: 0.7pt))
    draw.line(P(x0, y0), P(x0, y1), stroke: (paint: black, thickness: 0.7pt))
    for t in (0, 20, 40, 60) {
      let x = sx(t)
      draw.line(P(x, y0), P(x, y0 + 4), stroke: (paint: black, thickness: 0.5pt))
      if row == 2 { draw.content(P(x, y0 + 14), text(size: fs(17))[#t]) }
    }
    for v in (0, 0.05, 0.10) {
      let y = sy(v)
      draw.line(P(x0 - 4, y), P(x0, y), stroke: (paint: black, thickness: 0.5pt))
      if col == 0 { draw.content(P(x0 - 8, y), anchor: "east", text(size: fs(17))[#(if v == 0 { "0" } else { str(v) })]) }
    }
    // 曲线
    for (ci, pk) in peaks.enumerate() {
      let pts = ()
      for k in range(0, 41) { let t = k / 40 * 72; pts.push(P(sx(t), sy(conc(t, pk, lam: 0.04 + ci * 0.004)))) }
      draw.line(..pts, stroke: (paint: cols.at(ci), thickness: 1.0pt))
    }
    // 标题（居中于绘图区上方）
    draw.content(P(x0 + 138, y1 - 20), text(size: fs(20))[#title])
    // 图例
    for (ci, lab) in labels.enumerate() {
      let ly = y1 - 6 + ci * 22
      draw.line(P(x1 + 14, ly), P(x1 + 36, ly), stroke: (paint: cols.at(ci), thickness: 1.2pt))
      draw.content(P(x1 + 42, ly), anchor: "west", text(size: fs(16))[#lab])
    }
    if row == 2 { draw.content(P(x0 + 138, y0 + 34), text(size: fs(18))[Time (h)]) }
  }
  // 总纵轴标题
  content(P(42, 245), zrot(text(size: fs(20))[示踪剂总含量（mmol）]))
})
