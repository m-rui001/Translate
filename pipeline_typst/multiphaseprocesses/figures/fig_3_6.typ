// =====================================================================
// 图 3.6 —— 溶解度 x 随温度的变化 (a) 与过量摩尔焓 h^E 随组成的变化 (b)
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_6.png（942×454 px）
//
// (a) 半对数坐标：纵轴 x（10⁻⁴~10⁻¹，对数），横轴 T / °C（20~100）；
//     橙色三角与蓝色菱形两组数据，各配一条黑色拟合线。
// (b) 线性坐标：纵轴 h^E / J·mol⁻¹（0~1500），横轴 x_{n-dodecane}（0~1）；
//     四组数据（C4 蓝菱形、C6 绿星、C8 橙三角、C10 灰方块）及对应平滑曲线。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x,y) 换算到厘米画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 942
#let H = 454
#let u = 19 / W // 19 cm 宽
#set page(width: 19cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.3pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色（取自原图）
// ---------------------------------------------------------------------
#let c-ink  = rgb("#1A1A1A")
#let c-blue = rgb("#00A6E2") // C4 系列
#let c-org  = rgb("#FDBE2E") // C8 系列
#let c-grn  = rgb("#7DB343") // C6 系列
#let c-gry  = rgb("#7F7F7F") // C10 系列

// 线型
#let axis-stroke = stroke(paint: c-ink, thickness: 1.0pt)
#let tick-stroke = stroke(paint: c-ink, thickness: 0.8pt)
#let curve-stroke(col) = stroke(paint: col, thickness: 1.6pt)

// ---------------------------------------------------------------------
// 曲线平滑（Catmull-Rom）
// ---------------------------------------------------------------------
#let smooth(pts, n: 12) = {
  let m = pts.len()
  let out = ()
  for i in range(m - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, m - 1))
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.last())
  out
}

// ---------------------------------------------------------------------
// 数据符号 helper
// ---------------------------------------------------------------------
#let mk-diamond(x, y, col, r: 8.2) = {
  draw.line(
    P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y),
    close: true, fill: col, stroke: stroke(paint: c-ink, thickness: 0.7pt),
  )
}

#let mk-tri(x, y, col, s: 7.2) = {
  draw.line(
    P(x, y - s * 1.05), P(x + s, y + s * 0.82), P(x - s, y + s * 0.82),
    close: true, fill: col, stroke: stroke(paint: c-ink, thickness: 0.7pt),
  )
}

#let mk-star(x, y, col, r: 6.8) = {
  let pts = ()
  for i in range(10) {
    let ang = (-90 + i * 36) * 1deg
    let rr = if calc.even(i) { r } else { r * 0.45 }
    pts.push(P(x + rr * calc.cos(ang), y + rr * calc.sin(ang)))
  }
  draw.line(
    ..pts, close: true,
    fill: col, stroke: stroke(paint: c-ink, thickness: 0.7pt),
  )
}

#let mk-square(x, y, col, s: 6.3) = {
  draw.rect(
    P(x - s, y - s), P(x + s, y + s),
    fill: col, stroke: stroke(paint: c-ink, thickness: 0.7pt),
  )
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 面板编号（圆圈内斜体粗字母）
  draw.circle(P(69, 34), radius: 16 * u, fill: none, stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.content(P(69, 34), text(size: 7.55pt, style: "italic", weight: "bold")[a], anchor: "center")
  draw.circle(P(572, 34), radius: 16 * u, fill: none, stroke: stroke(paint: c-ink, thickness: 1.1pt))
  draw.content(P(572, 34), text(size: 7.55pt, style: "italic", weight: "bold")[b], anchor: "center")

  // ======================= 面板 (a) =======================
  // 绘图区：x 65~426（T=20~100 °C，4.5125 px/°C）
  //         y 91~365（log10 x 从 -0.7 到 -4.0，每十倍 68.3 px，x=1e-4 在 y=365）
  let ax0 = 65
  let ax1 = 426
  let ay0 = 91
  let ay1 = 365
  let tx(T) = ax0 + (T - 20) * (ax1 - ax0) / 80
  let lx(v) = ay1 - (calc.log(v, base: 10) + 4) * 68.3

  // 坐标框
  draw.rect(P(ax0, ay0), P(ax1, ay1), fill: none, stroke: axis-stroke)

  // x 轴刻度：每 10 °C 小刻度，每 20 °C 大刻度并标数字
  for k in range(0, 9) {
    let T = 20 + k * 10
    let x = tx(T)
    let len = if calc.rem(k, 2) == 0 { 7 } else { 4 }
    draw.line(P(x, ay1), P(x, ay1 - len), stroke: tick-stroke)
    draw.line(P(x, ay0), P(x, ay0 + len), stroke: tick-stroke)
  }
  for k in range(0, 5) {
    let T = 20 + k * 20
    draw.content(P(tx(T), ay1 + 25), text(size: 8.81pt)[#str(T)], anchor: "center")
  }
  // y 轴对数刻度：主刻度（10^-1~10^-4）标数字，次刻度（2~9）短刻度
  for k in range(1, 5) {
    let y = lx(calc.pow(10, -k))
    draw.line(P(ax0, y), P(ax0 + 7, y), stroke: tick-stroke)
    draw.line(P(ax1, y), P(ax1 - 7, y), stroke: tick-stroke)
    draw.content(
      P(ax0 - 9, y),
      text(size: 8.5pt)[10#super[#str(-k)]],
      anchor: "east",
    )
  }
  for k in range(0, 3) {
    let base = calc.pow(10, -k - 1)
    for m in range(2, 10) {
      let y = lx(base * m)
      let len = if m == 5 { 5 } else { 3 }
      draw.line(P(ax0, y), P(ax0 + len, y), stroke: tick-stroke)
      draw.line(P(ax1, y), P(ax1 - len, y), stroke: tick-stroke)
    }
  }
  // 轴标签
  draw.content(P(37, 111), text(size: 8.81pt)[x], anchor: "center")
  draw.content(P(245, 414), text(size: 8.81pt)[T / °C], anchor: "center")

  // 两条黑色拟合直线
  draw.line(P(93, 160), P(402, 153), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.line(P(94, 275), P(402, 290), stroke: stroke(paint: c-ink, thickness: 1.3pt))

  // 橙色三角数据（近水平，随 T 升高 x 略增）
  for (x, y) in (
    (109.8, 159.9), (155.1, 158.9), (200.1, 151.0), (245.5, 148.9),
    (290.4, 144.8), (335.6, 138.9), (381.0, 134.0),
  ) { mk-tri(x, y, c-org) }
  // 蓝色菱形数据（1.5e-3 附近，随 T 略降）
  for (x, y) in (
    (109.6, 280.1), (155.2, 286.8), (200.0, 281.5), (245.5, 281.0),
    (290.8, 282.2), (335.8, 280.8), (381.0, 284.4),
  ) { mk-diamond(x, y, c-blue) }

  // ======================= 面板 (b) =======================
  // 绘图区：x 563~924（x_{n-dodecane} 0~1）
  //         y 91~365（h^E 1500~0，0.1827 px/(J/mol)）
  let bx0 = 563
  let bx1 = 924
  let by0 = 91
  let by1 = 365
  let bx(v) = bx0 + v * (bx1 - bx0)
  let hy(v) = by1 - v * (by1 - by0) / 1500

  // 坐标框
  draw.rect(P(bx0, by0), P(bx1, by1), fill: none, stroke: axis-stroke)

  // x 轴刻度：每 0.1 小刻度，每 0.2 大刻度并标数字
  for k in range(0, 11) {
    let v = k / 10
    let x = bx(v)
    let len = if calc.rem(k, 2) == 0 { 8 } else { 4.5 }
    draw.line(P(x, by1), P(x, by1 - len), stroke: tick-stroke)
    draw.line(P(x, by0), P(x, by0 + len), stroke: tick-stroke)
  }
  let xlabs = ("0", "0.2", "0.4", "0.6", "0.8", "1")
  for k in range(0, 6) {
    draw.content(P(bx(k / 5), by1 + 25), text(size: 8.81pt)[#xlabs.at(k)], anchor: "center")
  }
  // y 轴刻度：每 150 小刻度，每 300 大刻度并标数字
  for k in range(0, 11) {
    let v = k * 150
    let y = hy(v)
    let len = if calc.rem(k, 2) == 0 { 8 } else { 4.5 }
    draw.line(P(bx0, y), P(bx0 + len, y), stroke: tick-stroke)
    draw.line(P(bx1, y), P(bx1 - len, y), stroke: tick-stroke)
  }
  for k in range(0, 6) {
    draw.content(P(bx0 - 10, hy(k * 300) - 1 + 3.4 * k), text(size: 8.5pt)[#str(k * 300)], anchor: "east")
  }
  // 轴标签
  draw.content(P(510, 72), text(size: 8.18pt)[h#super[E] / J/mol], anchor: "center")
  draw.content(P(737, 426), text(size: 8.81pt)[x#sub[正十二烷]], anchor: "center")

  // 四条过量焓曲线（均自 (0,0) 出发、在 x≈0.5 达峰、回到 (1,0)）
  let c4 = (
    (565, 359), (573, 336), (581, 315), (589, 293), (597, 276), (605, 257), (613, 241),
    (621, 224), (629, 209), (637, 196), (645, 183), (653, 172), (661, 161), (669, 151),
    (677, 142), (685, 134), (693, 127), (701, 121), (709, 116), (717, 112), (725, 109),
    (733, 107), (741, 105), (749, 104), (757, 106), (765, 111), (773, 112), (781, 116),
    (789, 121), (797, 126), (805, 133), (813, 141), (821, 149), (829, 159), (837, 170),
    (845, 181), (853, 194), (861, 208), (869, 224), (877, 241), (885, 258), (893, 277),
    (901, 296), (909, 316), (917, 337), (bx(1), hy(0)),
  )
  let c6 = (
    (565, 362), (573, 340), (581, 321), (589, 313), (597, 300), (605, 286), (613, 274),
    (621, 262), (629, 250), (637, 239), (645, 229), (653, 220), (661, 211), (669, 203),
    (677, 196), (685, 189), (693, 182), (701, 177), (709, 171), (717, 168), (725, 165),
    (733, 163), (741, 159), (749, 157), (757, 158), (765, 159), (773, 161), (781, 163),
    (789, 166), (797, 170), (805, 175), (813, 180), (821, 187), (829, 194), (837, 203),
    (845, 212), (853, 222), (861, 233), (869, 245), (877, 259), (885, 274), (893, 290),
    (901, 304), (909, 325), (917, 348), (bx(1), hy(0)),
  )
  let c8 = (
    (565, 362), (573, 346), (581, 337), (589, 325), (597, 313), (605, 302), (613, 293),
    (621, 283), (629, 272), (637, 264), (645, 255), (653, 247), (661, 240), (669, 230),
    (677, 226), (685, 220), (693, 215), (701, 209), (709, 203), (717, 201), (725, 196),
    (733, 197), (741, 194), (749, 192), (757, 191), (765, 191), (773, 192), (781, 193),
    (789, 194), (797, 198), (805, 201), (813, 207), (821, 211), (829, 217), (837, 224),
    (845, 230), (853, 241), (861, 252), (869, 265), (877, 275), (885, 284), (893, 297),
    (901, 312), (909, 331), (917, 343), (bx(1), hy(0)),
  )
  let c10 = (
    (565, 362), (573, 353), (581, 342), (589, 333), (597, 326), (605, 317), (613, 309),
    (621, 296), (629, 287), (637, 280), (645, 273), (653, 266), (661, 259), (669, 252),
    (677, 247), (685, 241), (693, 236), (701, 231), (709, 228), (717, 224), (725, 221),
    (733, 218), (741, 216), (749, 215), (757, 214), (765, 213), (773, 213), (781, 214),
    (789, 215), (797, 218), (805, 220), (813, 225), (821, 229), (829, 233), (837, 238),
    (845, 244), (853, 252), (861, 261), (869, 270), (877, 280), (885, 291), (893, 302),
    (901, 316), (909, 330), (917, 344), (bx(1), hy(0)),
  )
  for (pts, col) in ((c4, c-blue), (c6, c-grn), (c8, c-org), (c10, c-gry)) {
    draw.line(..smooth(pts).map(p => P(p.at(0), p.at(1))), stroke: curve-stroke(col))
  }

  // ---- 数据点 ----
  // C4 蓝色菱形
  for (x, y) in (
    (589.8, 291.9), (612.2, 239.8), (657.5, 166.5), (684.4, 137.0),
    (708.8, 117.8), (747.8, 108.2), (762.5, 113.5), (784.8, 126.8),
    (818.2, 161.2), (851.2, 209.8), (901.0, 306.0),
  ) { mk-diamond(x, y, c-blue) }
  // C6 绿色星形
  for (x, y) in (
    (584.6, 322.9), (610.4, 284.5), (646.1, 228.7), (682.3, 191.7),
    (710.9, 167.6), (745.1, 157.9), (763.2, 158.9), (780.0, 167.6),
    (852.7, 236.4), (876.1, 274.6), (899.5, 318.0),
  ) { mk-star(x, y, c-grn) }
  // C8 橙色三角
  for (x, y) in (
    (574.8, 346.9), (596.9, 312.0), (633.3, 263.9), (666.9, 230.9),
    (704.2, 205.1), (727.7, 195.0), (758.3, 191.9), (788.6, 196.2),
    (810.7, 208.2), (837.7, 230.0), (867.0, 265.9), (892.0, 313.0),
    (912.3, 341.1),
  ) { mk-tri(x, y, c-org) }
  // C10 灰色方块
  for (x, y) in (
    (592.8, 328.9), (609.5, 306.0), (633.5, 281.0), (670.0, 250.5),
    (703.0, 229.9), (742.5, 217.0), (765.5, 215.0), (790.3, 218.0),
    (815.0, 230.0), (841.0, 251.7), (864.5, 277.3), (887.4, 306.5),
    (904.5, 333.4),
  ) { mk-square(x, y, c-gry) }

  // ---- 系列标签（C4、C6、C8、C10） ----
  draw.content(P(682, 111), text(size: 7.24pt)[C#sub[4]], anchor: "center")
  draw.content(P(714, 150), text(size: 7.24pt)[C#sub[6]], anchor: "center")
  draw.content(P(738, 180), text(size: 7.24pt)[C#sub[8]], anchor: "center")
  draw.content(P(771, 241), text(size: 7.24pt)[C#sub[10]], anchor: "center")
})
