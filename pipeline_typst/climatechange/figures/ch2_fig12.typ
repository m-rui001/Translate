// =====================================================================
// 图 2-12 —— 冒纳罗亚观测站大气 CO₂ 浓度（1958–2024）
// 原图：figures/ch2_fig12.png（1063×758）
// 红色月均值（季节振荡）+ 黑色年趋势线（Scripps / NOAA）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1063
#let H = 758
#let kit = kit(W, H, wcm: 13.5)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 13.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")

#let c-red = rgb("#d62728")
#let frame = rgb("#333333")

// 坐标映射
#let X(yr) = 132 + (yr - 1958) * (1012 - 132) / (2024.5 - 1958)
#let Y(v) = 696 - (v - 310) * (696 - 43) / (430 - 310)

// 年趋势控制点（ppm），1958–2024
#let trend-pts = ((1958, 315.0), (1960, 316.9), (1965, 320.1), (1970, 325.4), (1975, 331.2), (1980, 338.8), (1985, 346.2), (1990, 354.2), (1995, 361.2), (2000, 369.5), (2005, 379.6), (2010, 389.8), (2015, 401.0), (2020, 414.2), (2024, 424.6))

#let trend(yr) = {
  // 分段线性插值；超出末端时按最后斜率外推
  let v = trend-pts.at(0).at(1)
  for i in range(trend-pts.len() - 1) {
    let (y0, v0) = trend-pts.at(i)
    let (y1, v1) = trend-pts.at(i + 1)
    if yr >= y0 and yr <= y1 { v = v0 + (v1 - v0) * (yr - y0) / (y1 - y0) }
    if yr > y1 { v = v1 + (v1 - v0) * (yr - y1) / (y1 - y0) * 0.9 }
  }
  v
}

// 月值：年趋势 + 季节振荡（振幅随浓度略增），峰值在 5 月前后
#let monthly = {
  let m = ()
  for k in range(0, 67 * 12) {
    let yr = 1958.2 + k / 12.0
    if yr <= 2024.35 {
      let amp = 2.6 + (trend(yr) - 315) * 0.018
      let ph = (yr - 1958.2) * 2 * calc.pi
      let seas = amp * (0.82 * calc.sin(ph) + 0.18 * calc.sin(2 * ph + 0.4))
      m.push((yr, trend(yr) + seas))
    }
  }
  m
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 图框
  rect(97, 42, 1027, 700, stroke: st(frame, 0.9pt))
  // 主刻度
  for v in range(320, 421, step: 20) {
    ln((97, Y(v)), (91, Y(v)), stroke: st(frame, 0.8pt))
    ln((1027, Y(v)), (1033, Y(v)), stroke: st(frame, 0.8pt))
    txt(85, Y(v), str(v), size: 10pt, anchor: "east")
  }
  for v in range(310, 431, step: 10) {
    if calc.rem(v - 320, 20) != 0 {
      ln((97, Y(v)), (94, Y(v)), stroke: st(frame, 0.6pt))
      ln((1027, Y(v)), (1030, Y(v)), stroke: st(frame, 0.6pt))
    }
  }
  for yr in range(1960, 2021, step: 10) {
    ln((X(yr), 700), (X(yr), 706), stroke: st(frame, 0.8pt))
    ln((X(yr), 42), (X(yr), 48), stroke: st(frame, 0.8pt))
    txt(X(yr), 722, str(yr), size: 10pt)
  }
  for yr in range(1958, 2026, step: 1) {
    if calc.rem(yr, 10) != 0 {
      ln((X(yr), 700), (X(yr), 703), stroke: st(frame, 0.5pt))
    }
  }

  // 坐标轴标题
  txt(14, 370, [CO₂], size: 9.0pt, angle: 90deg)
  txt(41, 370, [摩尔分数（ppm）], size: 9.0pt, angle: 90deg)
  txt(562, 748, [年份], size: 11pt)
  txt(562, 17, [冒纳罗亚观测站大气 CO₂], size: 13pt)

  // 机构文字
  txt(125, 96, [斯克里普斯海洋研究所], size: 10pt, anchor: "west")
  txt(125, 122, [NOAA 全球监测实验室], size: 10pt, anchor: "west")

  // 红色月均值折线
  pl(monthly.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(c-red, 1.6pt))

  // 黑色年趋势（每 12 点取月均值）
  let ann = ()
  for p in monthly {
    ann.push((X(p.at(0)), Y(p.at(1))))
  }
  // 用滑动 12 个月平均的稀疏控制点绘制平滑黑线
  let black = ()
  for i in range(10, monthly.len() - 10, step: 12) {
    let s = 0.0
    for j in range(-5, 6) { s += monthly.at(i + j).at(1) }
    black.push((X(monthly.at(i).at(0)), Y(s / 11)))
  }
  pl(black, stroke: st(ink, 1.5pt))

  // 右下角机构标识（简化矢量：圆形 + 文字）
  draw.circle(P(742, 618), radius: 14 * u, fill: rgb("#3a7d44"), stroke: none)
  txt(764, 609, [SCRIPPS], size: 8.6pt, weight: "bold", anchor: "west")
  txt(764, 624, [研究所], size: 5.0pt, anchor: "west")
  txt(764, 639, [海洋研究所], size: 7.0pt, anchor: "west")
  txt(800, 665, [加州大学圣迭戈分校], size: 7.6pt, anchor: "west")
  draw.circle(P(972, 626), radius: 27 * u, fill: rgb("#1c5fa8"), stroke: none)
  txt(972, 624, [NOAA], size: 8.0pt, fill: white)
  // 右侧竖排日期
  txt(1044, 560, [2024 年 3 月 5 日], size: 5.0pt, fill: luma(120), angle: 90deg)
})
