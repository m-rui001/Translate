// =====================================================================
//  图 ch11_fig10 —— Cu 电化学迁移/生长的时间–电压关系
//  (a) 电极间隙 SEM 图（300 μm 红色标尺箭头，矢量示意近似）
//  (b) Cu Lα1_2 EDS 元素分布（青绿色铜分布 + 250 μm 标尺）
//  (c) 生长时间 t_g 随生长电压 U_g 的半对数散点与拟合线：
//      10e-3 斜率 −0.09，10e-2 斜率 −0.19
//  原图：figures/ch11_fig10.png（685×712）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray

#let kit = kit(685, 712, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)
#set page(width: 14.0cm, height: 712 * u * 1cm, margin: 0pt)
#let poly(pts, fill: none, stroke: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let blue = rgb("#2446a8")
#let redc = rgb("#c0504d")

#context canvas({
  draw.rect(P(0, 0), P(685, 712), fill: white, stroke: none)

  // ================= (a) SEM 图 =================
  txt(2, 20, [(a)], size: 14pt)
  rect(12, 26, 372, 262, fill: rgb("#8c8c8c"), stroke: st(gray, 0.5pt))
  // 颗粒状表面（细密噪点示意）
  let rf(k) = calc.rem((k + 1) * 1103515245 + 12345, 2147483647) / 2147483647
  for i in range(260) {
    let x = 14 + rf(i * 2) * 356
    let y = 28 + rf(i * 2 + 1) * 232
    draw.circle(P(x, y), radius: 1.1 * u, fill: rgb("#a8a8a8"), stroke: none)
  }
  // 左右两侧较暗的电极与中间较亮间隙
  poly(((14, 95), (118, 120), (118, 196), (14, 210)), fill: rgb("#6e6e6e"), stroke: st(rgb("#555555"), 0.8pt))
  poly(((372, 100), (265, 132), (265, 190), (372, 215)), fill: rgb("#6e6e6e"), stroke: st(rgb("#555555"), 0.8pt))
  draw.line(P(128, 160), P(262, 160), stroke: st(rgb("#d8d8d8"), 9pt))
  // 红色双向箭头 300 μm
  arr((160, 186), (240, 166), col: rgb("#d02020"), t: 2.2pt, scale: 0.5, both: true)
  txt(205, 206, [300 μm], size: 12pt, fill: rgb("#d02020"), weight: "bold", angle: -8deg)

  // ================= (b) EDS 图 =================
  txt(380, 20, [(b)], size: 14pt)
  txt(520, 22, [Cu Lα1_2], size: 9pt)
  rect(382, 30, 680, 292, fill: rgb("#0c1c1c"), stroke: st(gray, 0.5pt))
  // 铜元素分布：两侧亮区 + 中间桥
  poly(((384, 80), (520, 120), (490, 190), (384, 230)), fill: rgb("#1fbf9a"), stroke: none)
  poly(((678, 90), (540, 140), (555, 190), (678, 220)), fill: rgb("#1fbf9a"), stroke: none)
  poly(((500, 140), (548, 150), (552, 178), (505, 182)), fill: rgb("#1fbf9a"), stroke: none)
  // 颗粒感（暗色小点）
  for i in range(120) {
    let x = 392 + rf(i * 2 + 7) * 280
    let y = 40 + rf(i * 2 + 8) * 244
    if (x < 500 or x > 545) and y > 60 and y < 240 {
      draw.circle(P(x, y), radius: 1.3 * u, fill: rgb("#0c1c1c"), stroke: none)
    }
  }
  // 标尺 250 μm
  draw.line(P(388, 300), P(452, 300), stroke: st(rgb("#dddddd"), 2pt))
  txt(420, 322, [250μm], size: 9pt, fill: ink)

  // ================= (c) 半对数散点图 =================
  txt(2, 360, [(c)], size: 14pt)
  let x0 = 68
  let x1 = 640
  let y0 = 392
  let y1 = 634 // y0 = 10^2, y1 = 10^0
  let X(v) = x0 + v / 9 * (x1 - x0)
  let Y(t) = y1 - (calc.log(t, base: 10) / 2) * (y1 - y0) // t in 10^0..10^2
  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.8pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.8pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  // x 轴刻度 0..9
  for i in range(10) {
    draw.line(P(X(i), y1), P(X(i), y1 + 5), stroke: st(ink, 0.7pt))
    txt(X(i), y1 + 20, [#i], size: 9.5pt)
  }
  // y 轴刻度 10^0, 10^1, 10^2 及次刻度
  for i in range(3) {
    let y = Y(calc.pow(10, i))
    draw.line(P(x0 - 6, y), P(x0, y), stroke: st(ink, 0.7pt))
    txt(x0 - 10, y, [10#super[#i]], size: 9.5pt, anchor: "east")
  }
  for dec in (10, 100) {
    for m in range(2, 10) {
      let y = Y(m * (if dec == 10 { 1 } else { 10 }))
      draw.line(P(x0 - 3, y), P(x0, y), stroke: st(ink, 0.5pt))
    }
  }
  txt(28, 512, [生长时间 t_g / s], size: 12pt, angle: 90deg)
  txt(354, 694, [生长电压 U_g / V], size: 12pt)

  // 数据点：10e-3（蓝），10e-2（红）
  let blue-pts = ((4, 26), (5, 19), (6, 27), (7, 14), (8, 11))
  let red-pts = ((3, 14), (4, 10), (5, 5), (6, 2.5), (7, 2.7), (8, 1.3))
  for (x, y) in blue-pts { circle(X(x), Y(y), 2.3, fill: blue, stroke: none) }
  for (x, y) in red-pts { circle(X(x), Y(y), 2.3, fill: redc, stroke: none) }
  // 拟合直线：log10 t = a + b U
  let fit(col, slope, intercept) = {
    let p1 = (3.0, calc.pow(10, intercept + slope * 3.0))
    let p2 = (8.0, calc.pow(10, intercept + slope * 8.0))
    draw.line(P(X(p1.at(0)), Y(p1.at(1))), P(X(p2.at(0)), Y(p2.at(1))), stroke: st(col, 1.1pt))
  }
  fit(blue, -0.09, 1.74)
  fit(redc, -0.19, 1.65)

  // 斜率标注与箭头
  txt(330, 430, [d log₁₀ t_g], size: 11pt)
  draw.line(P(292, 434), P(370, 434), stroke: st(ink, 0.8pt))
  txt(330, 450, [d U_g], size: 11pt)
  txt(330, 478, [= −0.09], size: 11pt)
  arr((430, 450), (360, 500), col: ink, t: 0.9pt, scale: 0.45)
  txt(210, 560, [d log₁₀ t_g], size: 11pt)
  draw.line(P(172, 564), P(250, 564), stroke: st(ink, 0.8pt))
  txt(210, 580, [d U_g], size: 11pt)
  txt(210, 608, [= −0.19], size: 11pt)
  arr((245, 574), (305, 540), col: ink, t: 0.9pt, scale: 0.45)

  // 图例
  rect(565, 400, 636, 462, fill: white, stroke: st(ink, 0.7pt))
  txt(598, 414, [MB 浓度], size: 9pt)
  circle(578, 434, 2.4, fill: blue, stroke: none)
  txt(612, 434, [10e-3], size: 9pt)
  circle(578, 450, 2.4, fill: redc, stroke: none)
  txt(612, 450, [10e-2], size: 9pt)
})