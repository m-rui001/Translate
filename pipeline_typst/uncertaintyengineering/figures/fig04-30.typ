// =====================================================================
// 图 4.30 —— 主动悬架舒适性帕累托线与仿真/测量（含 HiL）结果对比
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-30.png（730×436 px）
// 横轴 σ_Fw / F_w,0（0.04–0.12），纵轴 σ_z̈b / (m/s²)（0–0.6）。
// 下降曲线为主动系统帕累托线；黑色方块为仿真（不含 HiL 影响）结果，
// 两个黑色菱形分别为仿真（含 HiL 影响）与测量（HiL）结果，
// 各带竖向误差棒与斜向不确定区间线；右上为三项图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 730
#set page(width: 14cm, height: 436 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-grid = rgb("#cccccc")

// 坐标映射：x 0.04→100，0.12→605；y 0→331，0.6→26
#let fx(v) = 100 + (v - 0.04) / 0.08 * 505
#let fy(v) = 331 - v / 0.6 * 305

#canvas({
  draw.rect(P(0, 0), P(730, 436), fill: white, stroke: none)

  // 网格（浅灰点线）
  for i in range(1, 6) {
    let yy = fy(i * 0.1)
    draw.line(P(100, yy), P(605, yy), stroke: (paint: c-grid, thickness: 0.6pt, dash: (2pt, 4pt)))
  }
  for v in (0.05, 0.06, 0.07, 0.08, 0.09, 0.1, 0.11) {
    let xx = fx(v)
    draw.line(P(xx, 26), P(xx, 331), stroke: (paint: c-grid, thickness: 0.6pt, dash: (2pt, 4pt)))
  }

  // 坐标轴与刻度
  draw.line(P(100, 20), P(100, 331), stroke: 1.1pt + c-ink)
  draw.line(P(100, 331), P(605, 331), stroke: 1.1pt + c-ink)
  for i in range(7) {
    let v = i * 0.1
    let yy = fy(v)
    draw.line(P(92, yy), P(100, yy), stroke: 0.9pt + c-ink)
    let lab = if i == 0 { "0" } else { "0." + str(i) }
    draw.content(P(84, yy), text(size: 11pt)[#lab], anchor: "east")
  }
  for (lab, v) in (("0.04", 0.04), ("0.06", 0.06), ("0.08", 0.08), ("0.1", 0.1), ("0.12", 0.12)) {
    let xx = fx(v)
    draw.line(P(xx, 331), P(xx, 338), stroke: 0.9pt + c-ink)
    draw.content(P(xx, 357), text(size: 11pt)[#lab], anchor: "center")
  }
  draw.content(P(352, 402), text(size: 11pt)[$sigma_(F_w) \/ F_(w,0)$], anchor: "center")
  draw.content(
    P(38, 175),
    text(size: 11pt, rotate(-90deg, reflow: true)[$sigma_(dot(dot(z))_b) \/ ("m/s"^2)$]),
    anchor: "center",
  )

  // 帕累托线
  let pareto = (
    (0.0575, 0.52), (0.0585, 0.47), (0.060, 0.42), (0.062, 0.39), (0.065, 0.365),
    (0.068, 0.35), (0.071, 0.335), (0.074, 0.318), (0.078, 0.297), (0.081, 0.278),
    (0.085, 0.258), (0.090, 0.230), (0.095, 0.198), (0.100, 0.165), (0.105, 0.132),
    (0.110, 0.098), (0.113, 0.072),
  )
  draw.line(..pareto.map(p => P(fx(p.at(0)), fy(p.at(1)))), stroke: 1.1pt + c-ink)
  draw.content(P(232, 268), text(size: 10.5pt, rotate(-27deg, reflow: true)[主动系统帕累托线]), anchor: "center")

  // 仿真点（不含 HiL）：方块
  let sx = 0.071
  let sy = 0.335
  draw.line(P(fx(sx), fy(0.24)), P(fx(sx), fy(0.405)), stroke: 0.9pt + c-ink)
  draw.line(P(fx(sx) - 6, fy(0.405)), P(fx(sx) + 6, fy(0.405)), stroke: 0.9pt + c-ink)
  draw.line(P(fx(sx) - 6, fy(0.24)), P(fx(sx) + 6, fy(0.24)), stroke: 0.9pt + c-ink)
  draw.line(P(fx(0.064), fy(0.27)), P(fx(0.0835), fy(0.485)), stroke: 0.9pt + c-ink)
  let s = 9
  draw.rect(P(fx(sx) - s, fy(sy) - s), P(fx(sx) + s, fy(sy) + s), fill: c-ink, stroke: c-ink)

  // 两个菱形（仿真含 HiL / 测量 HiL）
  let dia(mx, my, bar-lo, bar-hi, x0, y0, x1, y1) = {
    draw.line(P(fx(mx), fy(bar-lo)), P(fx(mx), fy(bar-hi)), stroke: 0.9pt + c-ink)
    draw.line(P(fx(mx) - 6, fy(bar-hi)), P(fx(mx) + 6, fy(bar-hi)), stroke: 0.9pt + c-ink)
    draw.line(P(fx(mx) - 6, fy(bar-lo)), P(fx(mx) + 6, fy(bar-lo)), stroke: 0.9pt + c-ink)
    draw.line(P(fx(x0), fy(y0)), P(fx(x1), fy(y1)), stroke: 0.9pt + c-ink)
    let r = 11
    draw.line(
      ..((fx(mx), fy(my) - r), (fx(mx) + r, fy(my)), (fx(mx), fy(my) + r), (fx(mx) - r, fy(my))).map(p => P(p.at(0), p.at(1))),
      close: true, fill: c-ink, stroke: c-ink,
    )
  }
  dia(0.0775, 0.305, 0.235, 0.39, 0.0705, 0.268, 0.0825, 0.336)
  dia(0.0815, 0.305, 0.235, 0.39, 0.0745, 0.268, 0.0865, 0.336)

  // 图例说明（右上）
  draw.content(P(506, 127), text(size: 10pt)[仿真（不含 HiL 影响）], anchor: "west")
  draw.content(P(506, 162), text(size: 10pt)[仿真（含 HiL 影响）], anchor: "west")
  draw.content(P(506, 197), text(size: 10pt)[测量（HiL）], anchor: "west")
})
