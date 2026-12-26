// =====================================================================
// 图 4.28 —— 主动悬架系统舒适性帕累托线与 HiL 测量/仿真结果对比
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-28.png（655×428 px）
// 横轴 σ_Fw / F_w,0（0.04–0.12），纵轴 σ_z̈b / (m/s²)（0–0.6）。
// 下降曲线为“主动系统帕累托线”；黑色方块为仿真点（不含 HiL 影响），
// 黑色菱形为测量点（HiL），各带贯穿到横轴的竖向误差线（含斜向不确定区间线）；
// 底部标出两点横向“偏差 11%”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 655
#set page(width: 14cm + 0.50 * 1cm, height: 428 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 坐标映射（按原图像素量取：x 0.04→106，0.12→614；y 0→334，0.6→13）
#let fx(v) = 106 + (v - 0.04) / 0.08 * 508
#let fy(v) = 334 - v / 0.6 * 321

#canvas({
  draw.rect(P(0, 0), P(655, 428), fill: white, stroke: none)

  // ======================= 坐标轴与刻度 =======================
  draw.line(P(106, 12), P(106, 334), stroke: 1.1pt + c-ink)
  draw.line(P(106, 334), P(614, 334), stroke: 1.1pt + c-ink)
  // y 刻度 0..0.6
  for i in range(7) {
    let v = i * 0.1
    let yy = fy(v)
    draw.line(P(98, yy), P(106, yy), stroke: 0.9pt + c-ink)
    let lab = if i == 0 { "0" } else { "0." + str(i) }
    draw.content(P(91, yy), text(size: 11pt)[#lab], anchor: "east")
  }
  // x 刻度 0.04..0.12
  for (lab, v) in (("0.04", 0.04), ("0.06", 0.06), ("0.08", 0.08), ("0.1", 0.1), ("0.12", 0.12)) {
    let xx = fx(v)
    draw.line(P(xx, 334), P(xx, 341), stroke: 0.9pt + c-ink)
    draw.content(P(xx, 359), text(size: 11pt)[#lab], anchor: "center")
  }
  draw.content(P(370, 404), text(size: 11pt)[$sigma_(F_w) \/ F_(w,0)$], anchor: "center")
  draw.content(
    P(26, 180),
    text(size: 11pt, rotate(-90deg, reflow: true)[$sigma_(dot(dot(z))_b) \/ ("m/s"^2)$]),
    anchor: "center",
  )

  // ======================= 帕累托线（下降曲线） =======================
  let pareto = (
    (0.0575, 0.52), (0.0585, 0.47), (0.0600, 0.428), (0.0627, 0.401), (0.0650, 0.372),
    (0.0674, 0.347), (0.0690, 0.332), (0.0715, 0.311), (0.0737, 0.290), (0.0753, 0.278),
    (0.0768, 0.265), (0.0784, 0.254), (0.0824, 0.227), (0.0839, 0.217), (0.0855, 0.207),
    (0.0871, 0.198), (0.0894, 0.183), (0.0942, 0.156), (0.0989, 0.131), (0.1036, 0.106),
    (0.1083, 0.084), (0.1115, 0.069), (0.1126, 0.064),
  )
  draw.line(..pareto.map(p => P(fx(p.at(0)), fy(p.at(1)))), stroke: 1.1pt + c-ink)

  // 曲线旁斜排文字“主动系统帕累托线”
  draw.content(P(275, 203), text(size: 10.5pt, rotate(-27deg, reflow: true)[主动系统帕累托线]), anchor: "center")

  // ======================= 仿真点（方块 + 贯穿竖线 + 斜区间线） =======================
  let sx = 0.0715
  let sy = 0.320
  // 竖向线（上端为误差棒上限约 0.366，贯穿到横轴；在斜排文字处断开）
  draw.line(P(fx(sx), fy(0.366)), P(fx(sx), 186), stroke: 0.9pt + c-ink)
  draw.line(P(fx(sx), 244), P(fx(sx), 334), stroke: 0.9pt + c-ink)
  // 斜向不确定区间线（自方块中心向右上延伸）
  draw.line(P(fx(sx), fy(sy)), P(fx(0.0847), fy(0.467)), stroke: 0.9pt + c-ink)
  // 实心方块
  let s = 9
  draw.rect(P(fx(sx) - s, fy(sy) - s), P(fx(sx) + s, fy(sy) + s), fill: c-ink, stroke: c-ink)

  // ======================= 测量点（菱形 + 贯穿竖线 + 斜区间线） =======================
  let mx = 0.0805
  let my = 0.291
  draw.line(P(fx(mx), fy(0.366)), P(fx(mx), 334), stroke: 0.9pt + c-ink)
  draw.line(P(fx(mx), fy(my)), P(fx(0.0835), fy(0.322)), stroke: 0.9pt + c-ink)
  // 实心菱形
  let r = 11
  draw.line(
    ..((fx(mx), fy(my) - r), (fx(mx) + r, fy(my)), (fx(mx), fy(my) + r), (fx(mx) - r, fy(my))).map(p => P(p.at(0), p.at(1))),
    close: true, fill: c-ink, stroke: c-ink,
  )

  // ======================= 偏差 11%（两竖向误差线之间的水平箭头） =======================
  let ay = 292
  draw.line(P(fx(sx), ay), P(fx(mx) - 12, ay), stroke: 1.2pt + c-ink)
  draw.line(P(fx(mx), ay), P(fx(mx) - 13, ay - 5.5), P(fx(mx) - 13, ay + 5.5), close: true, fill: c-ink, stroke: none)
  draw.content(P(187, 297), text(size: 9pt)[偏差 11%], anchor: "west")

  // ======================= 右侧说明文字 =======================
  draw.content(P(fx(0.103), 80), text(size: 10.5pt)[仿真], anchor: "center")
  draw.content(P(fx(0.103), 107), text(size: 10pt)[（不含 HiL 影响）], anchor: "center")
  draw.content(P(fx(0.103), 164), text(size: 10.5pt)[测量（HiL）], anchor: "center")
})
