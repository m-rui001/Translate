// =====================================================================
// 图 10.47 —— 金柄铁刀（哈桑卢/伊朗西北部出土，带狮首柄端）
// 原图：figures/fig_10.47.jpg（987×382）
// 说明：单件器物侧视图：长条形深色金属刀身，左端圆钝、右端接金质柄部；
//       柄部有金箍（饰三角纹与带纹），柄端为张口狮首（侧面，含鬃毛排线、
//       眼、耳、吻部与口）；背景为白色。以矢量路径 + 渐变色调 + 细部排线重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 987
#let H = 382
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let steel = rgb("#4b4845")
#let steelHi = rgb("#736e69")
#let steelLo = rgb("#2e2c2a")
#let gold = rgb("#c9a227")
#let goldHi = rgb("#e6c75a")
#let goldLo = rgb("#8f6f14")
#let ink = rgb("#2a2418")

// 金质带纹（横带 + 三角纹）
#let band(x0, x1, y0, y1, n: 4) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: gold, stroke: (paint: ink, thickness: 0.8pt))
  // 上下细边
  draw.line(P(x0, y0 + 5), P(x1, y0 + 5), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(x0, y1 - 5), P(x1, y1 - 5), stroke: (paint: ink, thickness: 0.6pt))
  // 三角纹
  let w = (x1 - x0) / n
  for i in range(n) {
    let dir = if calc.even(i) { 1 } else { -1 }
    let cx = x0 + (i + 0.5) * w
    let yb = if dir == 1 { y0 + 5 } else { y1 - 5 }
    let yt = if dir == 1 { y0 + 5 + 22 } else { y1 - 5 - 22 }
    draw.line(close: true, P(cx - w * 0.38, yb), P(cx + w * 0.38, yb), P(cx, yt),
      fill: goldLo, stroke: (paint: ink, thickness: 0.5pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 刀身 ====================
  // 刀身轮廓：左端圆钝，右端方直（接柄）
  let blade = ((118, 168), (250, 158), (420, 160), (600, 166), (740, 170),
    (742, 230), (600, 238), (420, 244), (250, 246), (118, 240), (84, 232), (72, 214), (72, 196), (84, 178))
  draw.line(close: true, ..blade.map(p => P(p.at(0), p.at(1))), fill: steel,
    stroke: (paint: steelLo, thickness: 1.0pt))
  // 上缘高光带（亮灰）
  draw.line(close: true, P(120, 172), P(250, 163), P(420, 165), P(600, 171), P(738, 175),
    P(738, 190), P(600, 186), P(420, 180), P(250, 178), P(120, 186), P(86, 196), P(80, 190),
    fill: steelHi, stroke: none)
  // 下缘暗带
  draw.line(close: true, P(120, 232), P(250, 238), P(420, 236), P(600, 230), P(738, 224),
    P(738, 230), P(600, 238), P(420, 244), P(250, 246), P(118, 240), P(88, 232),
    fill: steelLo, stroke: none)
  // 刃口线（亮细线）
  draw.line(P(80, 230), P(240, 242), P(420, 240), P(600, 234), P(738, 228),
    stroke: (paint: rgb("#9a958e"), thickness: 1.0pt))
  // 刀面中央的细长凸脊与锈斑
  draw.line(P(96, 208), P(250, 203), P(420, 205), P(600, 207), P(738, 207),
    stroke: (paint: steelHi, thickness: 1.4pt))
  for (x, y, r) in ((160, 200, 2.2), (230, 222, 1.8), (310, 195, 2.0), (380, 226, 2.4),
    (470, 198, 1.6), (540, 222, 2.0), (620, 196, 1.8), (690, 218, 2.2)) {
    draw.circle(P(x, y), radius: r * L, fill: steelLo, stroke: none)
  }
  // 划痕（细小斜线）
  for i in range(14) {
    let x = 150 + i * 40
    draw.line(P(x, 186 + (calc.rem(i, 3)) * 8), P(x + 14, 180 + (calc.rem(i, 3)) * 8), stroke: (paint: steelHi, thickness: 0.5pt))
  }

  // ==================== 金质柄部 ====================
  // 柄箍（起棱）
  draw.rect(P(738, 158), P(760, 248), fill: goldLo, stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(744, 160), P(744, 246), stroke: (paint: goldHi, thickness: 1.2pt))
  // 三角纹带
  band(758, 826, 156, 250, n: 3)
  // 高光
  draw.line(P(760, 164), P(824, 164), stroke: (paint: goldHi, thickness: 1.4pt))
  draw.line(P(760, 242), P(824, 242), stroke: (paint: goldLo, thickness: 1.6pt))
  // 狮首后的鬃毛区
  draw.line(close: true, P(826, 150), P(856, 146), P(862, 258), P(826, 254),
    fill: gold, stroke: (paint: ink, thickness: 0.9pt))
  for i in range(9) {
    draw.line(P(830 + (calc.rem(i, 3)) * 8, 152 + i * 11), P(836 + (calc.rem(i, 3)) * 8, 168 + i * 11),
      stroke: (paint: goldLo, thickness: 0.8pt))
  }

  // 狮首（侧面，面向右，张口）
  // 头颅主体
  draw.line(close: true, P(858.0, 148), P(887.9, 140), P(911.0, 150), P(921.9, 172), P(920.6, 190),
    P(907.0, 194), P(890.6, 192), P(885.2, 210), P(879.8, 236), P(864.8, 244), P(858.0, 226),
    fill: gold, stroke: (paint: ink, thickness: 1.0pt))
  // 上颌与鼻梁（向前探出）
  draw.line(close: true, P(887.9, 148), P(916.5, 156), P(932.8, 168), P(935.5, 180), P(927.4, 188),
    P(907.0, 184), P(890.6, 178), fill: goldHi, stroke: (paint: ink, thickness: 0.9pt))
  // 下颌（张开）
  draw.line(close: true, P(883.8, 198), P(911.0, 202), P(928.7, 210), P(926.0, 224), P(904.2, 228),
    P(882.5, 222), fill: gold, stroke: (paint: ink, thickness: 0.9pt))
  // 口腔暗部
  draw.line(close: true, P(890.6, 188), P(921.9, 192), P(920.6, 204), P(889.3, 202),
    fill: rgb("#4a3a18"), stroke: none)
  // 鼻头与鼻孔
  draw.line(close: true, P(930.1, 166), P(939.6, 170), P(938.2, 182), P(930.1, 184),
    fill: rgb("#3a2f14"), stroke: (paint: ink, thickness: 0.7pt))
  // 眼
  draw.line(close: true, P(897.4, 158), P(908.3, 158), P(907.0, 166), P(898.8, 167),
    fill: ink, stroke: (paint: ink, thickness: 0.6pt))
  // 耳（圆耳）
  draw.line(close: true, P(867.5, 140), P(877.0, 128), P(885.2, 138), P(881.1, 152),
    fill: goldHi, stroke: (paint: ink, thickness: 0.9pt))
  // 鬃毛排线（头顶与颈背）
  for i in range(5) {
    draw.line(P(862 + i * 7, 146 - i * 1), P(866 + i * 7, 162), stroke: (paint: goldLo, thickness: 0.9pt))
  }
  for i in range(4) {
    draw.line(P(860, 156 + i * 8), P(878, 160 + i * 8), stroke: (paint: goldLo, thickness: 0.7pt))
  }
  // 牙齿（上颌两颗小尖牙）
  draw.line(close: true, P(917.8, 184), P(920.6, 196), P(913.8, 186), fill: goldHi, stroke: (paint: ink, thickness: 0.5pt))
  draw.line(close: true, P(908.3, 206), P(909.7, 194), P(904.2, 206), fill: goldHi, stroke: (paint: ink, thickness: 0.5pt))
  // 吻部皱褶线
  draw.line(P(913.8, 164), P(917.8, 176), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(900.2, 170), P(902.9, 180), stroke: (paint: ink, thickness: 0.6pt))
  // 高光
  draw.line(P(863.4, 156), P(886.6, 148), P(909.7, 156), stroke: (paint: goldHi, thickness: 1.6pt))
  draw.line(P(887.9, 212), P(913.8, 214), stroke: (paint: goldHi, thickness: 1.0pt))
})
