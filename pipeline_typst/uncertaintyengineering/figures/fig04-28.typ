// =====================================================================
// 图 4.28 —— 主动悬架系统舒适性帕累托线与 HiL 测量/仿真结果对比
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-28.png（655×428 px）
// 横轴 σ_Fw / F_w,0（0.04–0.12），纵轴 σ_z̈b / (m/s²)（0–0.6）。
// 下降曲线为“主动系统帕累托线”；黑色方块为仿真点（不含 HiL 影响），
// 黑色菱形为测量点（HiL），各带竖向误差棒与斜向不确定区间；
// 底部标出两点横向“偏差 11%”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 655
#set page(width: 14cm + 0.50 * 1cm, height: 428 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 坐标映射：x 0.04→90，0.12→590；y 0→372，0.6→40
#let fx(v) = 90 + (v - 0.04) / 0.08 * 500
#let fy(v) = 372 - v / 0.6 * 332

#canvas({
  draw.rect(P(0, 0), P(655, 428), fill: white, stroke: none)

  // ======================= 坐标轴与刻度 =======================
  draw.line(P(90, 35), P(90, 372), stroke: 1.1pt + c-ink)
  draw.line(P(90, 372), P(610, 372), stroke: 1.1pt + c-ink)
  // y 刻度 0..0.6
  for i in range(7) {
    let v = i * 0.1
    let yy = fy(v)
    draw.line(P(82, yy), P(90, yy), stroke: 0.9pt + c-ink)
    let lab = if i == 0 { "0" } else { "0." + str(i) }
    draw.content(P(74, yy), text(size: 11pt)[#lab], anchor: "east")
  }
  // x 刻度 0.04..0.12
  for (lab, v) in (("0.04", 0.04), ("0.06", 0.06), ("0.08", 0.08), ("0.1", 0.1), ("0.12", 0.12)) {
    let xx = fx(v)
    draw.line(P(xx, 372), P(xx, 379), stroke: 0.9pt + c-ink)
    draw.content(P(xx, 398), text(size: 11pt)[#lab], anchor: "center")
  }
  draw.content(P(350, 420), text(size: 11pt)[$sigma_(F_w) \/ F_(w,0)$], anchor: "center")
  draw.content(
    P(38, 200),
    text(size: 11pt, rotate(-90deg, reflow: true)[$sigma_(dot(dot(z))_b) \/ ("m/s"^2)$]),
    anchor: "center",
  )

  // ======================= 帕累托线（下降曲线） =======================
  // 数据点：自 (0.0575,0.52) 经 (0.071,0.335)、(0.081,0.27) 至 (0.113,0.07)
  let pareto = (
    (0.0575, 0.52), (0.0585, 0.47), (0.060, 0.42), (0.062, 0.39), (0.065, 0.365),
    (0.068, 0.35), (0.071, 0.335), (0.074, 0.318), (0.078, 0.297), (0.081, 0.278),
    (0.085, 0.258), (0.090, 0.230), (0.095, 0.198), (0.100, 0.165), (0.105, 0.132),
    (0.110, 0.098), (0.113, 0.072),
  )
  draw.line(..pareto.map(p => P(fx(p.at(0)), fy(p.at(1)))), stroke: 1.1pt + c-ink)

  // 曲线旁斜排文字“主动系统帕累托线”
  draw.content(P(232, 268), text(size: 10.5pt, rotate(-27deg, reflow: true)[主动系统帕累托线]), anchor: "center")

  // ======================= 仿真点（方块 + 误差棒 + 斜区间线） =======================
  let sx = 0.071
  let sy = 0.335
  // 竖向误差棒
  draw.line(P(fx(sx), fy(0.24)), P(fx(sx), fy(0.405)), stroke: 0.9pt + c-ink)
  draw.line(P(fx(sx) - 6, fy(0.405)), P(fx(sx) + 6, fy(0.405)), stroke: 0.9pt + c-ink)
  draw.line(P(fx(sx) - 6, fy(0.24)), P(fx(sx) + 6, fy(0.24)), stroke: 0.9pt + c-ink)
  // 斜向区间线
  draw.line(P(fx(0.064), fy(0.27)), P(fx(0.0835), fy(0.485)), stroke: 0.9pt + c-ink)
  // 实心方块
  let s = 9
  draw.rect(P(fx(sx) - s, fy(sy) - s), P(fx(sx) + s, fy(sy) + s), fill: c-ink, stroke: c-ink)

  // ======================= 测量点（菱形 + 误差棒 + 斜区间线） =======================
  let mx = 0.0805
  let my = 0.307
  draw.line(P(fx(mx), fy(0.23)), P(fx(mx), fy(0.39)), stroke: 0.9pt + c-ink)
  draw.line(P(fx(mx) - 6, fy(0.39)), P(fx(mx) + 6, fy(0.39)), stroke: 0.9pt + c-ink)
  draw.line(P(fx(mx) - 6, fy(0.23)), P(fx(mx) + 6, fy(0.23)), stroke: 0.9pt + c-ink)
  draw.line(P(fx(0.073), fy(0.27)), P(fx(0.0865), fy(0.34)), stroke: 0.9pt + c-ink)
  // 实心菱形
  let r = 11
  draw.line(
    ..((fx(mx), fy(my) - r), (fx(mx) + r, fy(my)), (fx(mx), fy(my) + r), (fx(mx) - r, fy(my))).map(p => P(p.at(0), p.at(1))),
    close: true, fill: c-ink, stroke: c-ink,
  )

  // ======================= 偏差 11% =======================
  draw.line(P(fx(sx), fy(0.09)), P(fx(mx) - 4, fy(0.09)), stroke: 1.2pt + c-ink)
  draw.line(P(fx(mx) - 2, fy(0.09)), P(fx(mx) - 14, fy(0.083)), P(fx(mx) - 14, fy(0.097)), close: true, fill: c-ink, stroke: none)
  // 两条向下延伸的辅助竖线
  draw.line(P(fx(sx), fy(0.24)), P(fx(sx), fy(0.10)), stroke: 0.6pt + c-ink)
  draw.line(P(fx(mx), fy(0.23)), P(fx(mx), fy(0.05)), stroke: 0.6pt + c-ink)
  draw.content(P(fx(0.056), 296), text(size: 10.5pt)[偏差 11%], anchor: "west")

  // ======================= 右侧说明文字 =======================
  draw.content(P(fx(0.103), 80), text(size: 10.5pt)[仿真], anchor: "center")
  draw.content(P(fx(0.103), 107), text(size: 10pt)[（不含 HiL 影响）], anchor: "center")
  draw.content(P(fx(0.103), 205), text(size: 10.5pt)[测量（HiL）], anchor: "center")
})
