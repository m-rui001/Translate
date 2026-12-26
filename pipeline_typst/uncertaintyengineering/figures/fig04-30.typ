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

// 坐标映射（按原图像素量取：x 0.04→105，0.12→609；y 0→331，0.6→13）
#let fx(v) = 105 + (v - 0.04) / 0.08 * 504
#let fy(v) = 331 - v / 0.6 * 318

#canvas({
  draw.rect(P(0, 0), P(730, 436), fill: white, stroke: none)

  // 坐标轴与刻度
  draw.line(P(105, 12), P(105, 331), stroke: 1.1pt + c-ink)
  draw.line(P(105, 331), P(609, 331), stroke: 1.1pt + c-ink)
  for i in range(7) {
    let v = i * 0.1
    let yy = fy(v)
    draw.line(P(97, yy), P(105, yy), stroke: 0.9pt + c-ink)
    let lab = if i == 0 { "0" } else { "0." + str(i) }
    draw.content(P(90, yy), text(size: 11pt)[#lab], anchor: "east")
  }
  for (lab, v) in (("0.04", 0.04), ("0.06", 0.06), ("0.08", 0.08), ("0.1", 0.1), ("0.12", 0.12)) {
    let xx = fx(v)
    draw.line(P(xx, 331), P(xx, 338), stroke: 0.9pt + c-ink)
    draw.content(P(xx, 357), text(size: 11pt)[#lab], anchor: "center")
  }
  draw.content(P(355, 404), text(size: 11pt)[$sigma_(F_w) \/ F_(w,0)$], anchor: "center")
  draw.content(
    P(25, 178),
    text(size: 11pt, rotate(-90deg, reflow: true)[$sigma_(dot(dot(z))_b) \/ ("m/s"^2)$]),
    anchor: "center",
  )

  // 帕累托线
  let pareto = (
    (0.0575, 0.51), (0.0585, 0.47), (0.0600, 0.42), (0.0615, 0.405), (0.0630, 0.388),
    (0.0654, 0.360), (0.0678, 0.336), (0.0706, 0.318), (0.0741, 0.281), (0.0757, 0.270),
    (0.0773, 0.257), (0.0789, 0.245), (0.0821, 0.225), (0.0837, 0.213), (0.0853, 0.204),
    (0.0868, 0.194), (0.0900, 0.176), (0.0948, 0.149), (0.0995, 0.123), (0.1043, 0.100),
    (0.1090, 0.077), (0.1122, 0.064), (0.1133, 0.059),
  )
  draw.line(..pareto.map(p => P(fx(p.at(0)), fy(p.at(1)))), stroke: 1.1pt + c-ink)
  // 曲线旁斜排文字“主动系统帕累托线”
  draw.content(P(342, 230), text(size: 10.5pt, rotate(-30deg, reflow: true)[主动系统帕累托线]), anchor: "center")

  // 仿真点（不含 HiL）：方块 + 向右上延伸的斜区间线
  let sx = 0.0706
  let sy = 0.318
  draw.line(P(fx(sx), fy(sy)), P(fx(0.0824), fy(0.455)), stroke: 0.9pt + c-ink)
  let s = 9
  draw.rect(P(fx(sx) - s, fy(sy) - s), P(fx(sx) + s, fy(sy) + s), fill: c-ink, stroke: c-ink)

  // 两个菱形（仿真含 HiL / 测量 HiL），各带向右上延伸的斜区间线
  let dia(mx, my, x1, y1) = {
    draw.line(P(fx(mx), fy(my)), P(fx(x1), fy(y1)), stroke: 0.9pt + c-ink)
    let r = 11
    draw.line(
      ..((fx(mx), fy(my) - r), (fx(mx) + r, fy(my)), (fx(mx), fy(my) + r), (fx(mx) - r, fy(my))).map(p => P(p.at(0), p.at(1))),
      close: true, fill: c-ink, stroke: c-ink,
    )
  }
  dia(0.0775, 0.290, 0.0840, 0.387)
  dia(0.0805, 0.287, 0.0830, 0.337)

  // 图例说明（右上）
  draw.content(P(451, 89), text(size: 10pt)[仿真（不含 HiL 影响）], anchor: "west")
  draw.content(P(451, 125), text(size: 10pt)[仿真（含 HiL 影响）], anchor: "west")
  draw.content(P(451, 161), text(size: 10pt)[测量（HiL）], anchor: "west")
})
