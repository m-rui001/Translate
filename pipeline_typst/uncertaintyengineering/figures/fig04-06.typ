// =====================================================================
// 图 4.6 —— 三个不确定参数的相对频率直方图
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-06.png（829×323 px）
// 自左至右：(1) 阻尼 b_s/(N·s/m)，5–10；(2) 质量 m_A/kg，1.4–3.4；
//           (3) 摩擦力 F_μ/N，0.8–1.6。纵轴均为频率（0–10^4）。
// 竖直虚线标出两组标称/边界参数取值。
// 柱高与虚线位置均由原图逐像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 829
#set page(width: 14cm, height: 323 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 纵轴映射：0 → y=249，10000 → y=25
#let fy(v) = 249 - v / 10000 * 224

// 绘制一个面板：坐标轴、柱、刻度、标题
//   x0..x1 轴范围；v0..v1 数值范围；bars: (x 中心, 频率值) 列表；bw 柱宽；dashes 虚线 x
#let panel(x0, x1, y-axis, v0, v1, bars, bw: 6.4, dashes: (), ticks: (), xlabel: "") = {
  // 坐标轴
  draw.line(P(y-axis, 25), P(y-axis, 249), stroke: 1.1pt + c-ink)
  draw.line(P(x0, 249), P(x1, 249), stroke: 1.1pt + c-ink)
  // y 轴刻度 0 与 10^4
  draw.line(P(y-axis - 5, 25), P(y-axis, 25), stroke: 0.9pt + c-ink)
  draw.line(P(y-axis - 5, 249), P(y-axis, 249), stroke: 0.9pt + c-ink)
  // 柱
  for (xc, h) in bars {
    draw.rect(P(xc - bw / 2, fy(h)), P(xc + bw / 2, 249), fill: white, stroke: 1.0pt + c-ink)
  }
  // 竖直虚线
  for xx in dashes {
    draw.line(
      P(xx, 36), P(xx, 248),
      stroke: (paint: c-ink, thickness: 0.9pt, dash: (6pt, 4pt)),
    )
  }
  // x 刻度
  for (val, xx) in ticks {
    draw.line(P(xx, 249), P(xx, 255), stroke: 0.9pt + c-ink)
    draw.content(P(xx, 271), text(size: 9pt)[#val], anchor: "center")
  }
  // x 轴标题
  draw.content(P((x0 + x1) / 2, 296), text(size: 9.5pt)[#xlabel], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(829, 323), fill: white, stroke: none)

  // 纵轴标题与刻度文字
  draw.content(P(60, 28), text(size: 8.5pt)[$10^4$], anchor: "east")
  draw.content(P(60, 249), text(size: 8.5pt)[0], anchor: "east")
  draw.content(P(20, 137), text(size: 9pt, rotate(-90deg, reflow: true)[频率]), anchor: "center")

  // ---------- 面板 1：b_s/(N·s/m) ----------
  panel(
    75, 302, 75, 5, 10,
    (
      (101.5, (249 - 226) / 224 * 10000),
      (108.5, (249 - 193) / 224 * 10000),
      (115.5, (249 - 209) / 224 * 10000),
      (122.5, (249 - 190) / 224 * 10000),
      (129.5, (249 - 125) / 224 * 10000),
      (136.5, (249 - 89) / 224 * 10000),
      (144, (249 - 174) / 224 * 10000),
      (152, (249 - 231) / 224 * 10000),
    ),
    bw: 6.6,
    dashes: (96, 149),
    ticks: (("5", 75), ("10", 302)),
    xlabel: $b_s \/ ("N" dot "s" \/ "m")$,
  )

  // ---------- 面板 2：m_A/kg ----------
  panel(
    328, 556, 328, 1.4, 3.4,
    (
      (454.5, (249 - 198) / 224 * 10000),
      (457.5, (249 - 142) / 224 * 10000),
      (460.5, (249 - 146) / 224 * 10000),
      (463.5, (249 - 132) / 224 * 10000),
      (466.5, (249 - 148) / 224 * 10000),
      (469.5, (249 - 209) / 224 * 10000),
    ),
    bw: 2.6,
    dashes: (452, 472),
    ticks: (("1.4", 328), ("2.4", 452), ("3.4", 556)),
    xlabel: $m_A \/ "kg"$,
  )

  // ---------- 面板 3：F_μ/N ----------
  panel(
    580, 808, 580, 0.8, 1.6,
    (
      (713, (249 - 215) / 224 * 10000),
      (719.5, (249 - 167) / 224 * 10000),
      (726, (249 - 175) / 224 * 10000),
      (732.5, (249 - 152) / 224 * 10000),
      (739, (249 - 157) / 224 * 10000),
      (746, (249 - 149) / 224 * 10000),
      (753, (249 - 190) / 224 * 10000),
      (760, (249 - 234) / 224 * 10000),
    ),
    bw: 6.4,
    dashes: (711, 757),
    ticks: (("0.8", 580), ("1.2", 694), ("1.6", 808)),
    xlabel: $F_mu \/ "N"$,
  )
})
