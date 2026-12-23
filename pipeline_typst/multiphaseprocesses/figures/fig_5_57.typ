// =====================================================================
// 图 5.57 —— 三元组成图与参数化曲线 x_A/x_B/x_C 的并排展示（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_57.png（1062×510 px）
//
// 左图：等边三元相图（mole % A / B / C 三个坐标轴，0–100，每 20 一条灰网格），
//       蓝色手绘包络曲线、曲线上的黑色取样点，以及两两相连的灰色联结线；
// 右图：以参数化变量 t∈[0,1] 为横轴、mole % 为纵轴的坐标图，
//       六条曲线（实线/虚线 × 蓝/红/绿）分别表示 x_A^I, x_B^I, x_C^I, x_A^II, x_B^II, x_C^II；
//       右侧圆角图例框列出六条曲线。
//
// 绘制约定：
//   * 全部由 CeTZ 显式绘制；曲线用实测采样点 + draw.hobby 平滑连接；
//   * 坐标沿用原图像素（左上原点，y 向下），经 P(x, y) 换算到画布（cm）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// ---------- 画布：按原图比例 1062 : 510，宽 22 cm ----------
#let u = 22 / 1062
#set page(width: 22cm, height: 510 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------- 调色板（取自原图） ----------
#let c-ink    = rgb("#221F20") // 文字、三角外框、坐标框
#let c-grid   = rgb("#939597") // 三元图网格线
#let c-tie    = rgb("#6D6E70") // 联结线与轴刻度数字
#let c-blue   = rgb("#0EAEE5") // 蓝色曲线 / 包络线 / 图例样本
#let c-red    = rgb("#ED1C24") // 红色曲线
#let c-green  = rgb("#89C763") // 绿色曲线
#let c-white  = rgb("#FFFFFF")

// ---------- 线型 ----------
#let frame-stroke = stroke(paint: c-ink, thickness: 1.1pt, join: "round")
#let grid-stroke  = stroke(paint: c-grid, thickness: 0.7pt)
#let tick-stroke  = stroke(paint: c-ink, thickness: 1.1pt, cap: "butt")
#let tie-stroke   = stroke(paint: c-tie, thickness: 1.1pt)
// 右图曲线：原图线宽约 3.5 px；虚线为长划（约 8 px 实、7 px 空）
#let curve-w = 1.9pt
#let solid-curve(c) = stroke(paint: c, thickness: curve-w, cap: "round", join: "round")
#let dashed-curve(c) = stroke(
  paint: c,
  thickness: curve-w,
  cap: "round",
  join: "round",
  dash: (array: (4.6pt, 3.6pt)),
)

// =====================================================================
// 左图：三元相图几何
// =====================================================================
#let T = (277.0, 35.5)   // 顶点（C = 100 %）
#let L = (44.5, 437.0)   // 左下顶点（B = 100 %）
#let R = (509.0, 437.0)  // 右下顶点（A = 100 %）

// 边上按比例 f∈[0,1] 取点（T → 目标点）
#let lerp(a, b, f) = (a.at(0) + (b.at(0) - a.at(0)) * f, a.at(1) + (b.at(1) - a.at(1)) * f)

// 三元图网格：A=const 平行于左边 T–L；B=const 平行于右边 T–R；C=const 为水平线
#let ternary-grid() = {
  for f in (0.2, 0.4, 0.6, 0.8) {
    // C = 100f：水平线，连接 T–L 与 T–R 上的对应点
    let p1 = lerp(T, L, f)
    let p2 = lerp(T, R, f)
    draw.line(P(..p1), P(..p2), stroke: grid-stroke)
    // A = 100f：连接底边 L–R 与右边 T–R
    let q1 = lerp(L, R, f)
    let q2 = lerp(T, R, f)
    draw.line(P(..q1), P(..q2), stroke: grid-stroke)
    // B = 100f：连接左边 T–L 与底边 L–R
    let r1 = lerp(T, L, f)
    let r2 = lerp(R, L, f)
    draw.line(P(..r1), P(..r2), stroke: grid-stroke)
  }
}

// 三元图蓝色包络曲线（由原图逐列提取的像素点）
#let blue-envelope = (
  (82, 436), (90, 428), (100, 417), (110, 410), (120, 401), (130, 393),
  (140, 384), (150, 377), (160, 370), (170, 362), (180, 355), (190, 349),
  (200, 343), (210, 336), (220, 331), (230, 325), (240, 321), (250, 317),
  (260, 312), (270, 309), (280, 306), (290, 304), (300, 303), (310, 301),
  (320, 301), (330, 302), (340, 304), (350, 307), (360, 311), (370, 317),
  (380, 323), (390, 328), (400, 334), (412, 340), (420, 346), (430, 355),
  (440, 365), (450, 375), (460, 388), (470, 399), (480, 412), (490, 424),
  (500, 435),
)

// 曲线上的黑色取样点（左支升段 L、右支降段 R，均由原图检出）
#let dots-L = (
  (99.5, 419.5), (118.9, 402.6), (139.0, 386.5), (159.5, 370.5),
  (180.5, 355.5), (202.0, 341.5), (224.0, 328.8), (246.5, 318.0),
  (269.2, 309.5), (292.0, 303.8), (314.6, 301.6), (336.1, 303.4),
  (345.9, 305.4),
)
#let dots-R = (
  (500.1, 435.7), (494.4, 429.4), (488.8, 422.0), (483.4, 415.4),
  (477.8, 408.2), (472.2, 401.3), (466.0, 394.0), (459.4, 386.4),
  (451.8, 378.0), (443.5, 369.0), (433.6, 359.4), (422.5, 348.5),
  (409.6, 337.6), (402.8, 332.7),
)
// 左端点处的小黑点
#let dot-start = (80.5, 435.9)

// =====================================================================
// 右图：参数化坐标图几何
// =====================================================================
#let fx0 = 605.0  // 绘图区左边界（t = 0）
#let fx1 = 947.0  // 绘图区右边界（t = 1）
#let fy0 = 436.0  // 下边界（mole % = 0）
#let fy1 = 101.0  // 上边界（mole % = 100）

// 数据坐标 (t, mole%) → 原图像素坐标 → 画布坐标
#let DP(t, p) = P(fx0 + t * (fx1 - fx0), fy0 - p / 100 * (fy0 - fy1))

// 六条曲线在 t = 0, 0.1, …, 1 处的 mole % 数值（对原图实测点做多项式拟合后取样）
#let c-a1 = (7.7, 10.1, 12.6, 15.5, 18.6, 22.1, 26.0, 30.3, 35.1, 40.5, 46.4) // x_A^I 蓝实线
#let c-b1 = (92.5, 85.2, 77.7, 70.0, 62.2, 54.5, 46.9, 39.6, 32.8, 26.4, 20.7) // x_B^I 红实线
#let c-c1 = (0.4, 5.3, 10.3, 15.1, 19.7, 24.0, 27.7, 30.7, 32.7, 33.7, 33.3) // x_C^I 绿实线
#let c-a2 = (98.2, 95.5, 93.0, 90.5, 88.0, 85.4, 82.5, 79.2, 75.4, 71.1, 66.1) // x_A^II 蓝虚线
#let c-b2 = (2.2, 2.7, 3.1, 3.5, 3.9, 4.3, 4.9, 5.7, 6.7, 7.9, 9.5) // x_B^II 红虚线
#let c-c2 = (0.1, 2.3, 4.4, 6.5, 8.7, 10.9, 13.2, 15.7, 18.5, 21.6, 25.0) // x_C^II 绿虚线

// 将 mole % 数组转成绘图坐标点序列
#let curve-pts(vals) = vals.enumerate().map(((i, p)) => DP(i / 10, p))

// 图例条目：(颜色, 是否虚线, 上标罗马数字, 下标字母, 行中心 y)
#let legend-rows = (
  (c-blue,  false, "I",  "A", 117.5),
  (c-red,   false, "I",  "B", 146.5),
  (c-green, false, "I",  "C", 175.5),
  (c-blue,  true,  "II", "A", 204.5),
  (c-red,   true,  "II", "B", 233.5),
  (c-green, true,  "II", "C", 262.5),
)

// =====================================================================
#canvas({
  // 白色底矩形，固定画布边界
  draw.rect((0pt, 0pt), (22cm, -510 * u * 1cm), fill: c-white, stroke: none)

  // ===================================================================
  // 一、左图：三元相图
  // ===================================================================
  // 1) 灰色网格（每 20%）
  ternary-grid()

  // 2) 联结线：L[i] 与 R[i+1] 一一相连（i = 0…11），另加 L[12]→R[13]
  for i in range(12) {
    draw.line(P(..dots-L.at(i)), P(..dots-R.at(i + 1)), stroke: tie-stroke)
  }
  draw.line(P(..dots-L.at(12)), P(..dots-R.at(13)), stroke: tie-stroke)

  // 3) 蓝色包络曲线
  let env-pts = blue-envelope.map(((x, y)) => P(x, y))
  draw.hobby(..env-pts, stroke: solid-curve(c-blue))

  // 4) 黑色取样点（曲线两端与所有联结线端点）
  for pt in dots-L + dots-R + (dot-start,) {
    draw.circle(P(..pt), radius: 2.3 * u, fill: c-ink, stroke: none)
  }

  // 5) 等边三角形外框（黑线）
  draw.line(P(..T), P(..L), stroke: frame-stroke)
  draw.line(P(..L), P(..R), stroke: frame-stroke)
  draw.line(P(..R), P(..T), stroke: frame-stroke)

  // 6) 三边刻度短线：底边水平刻度垂直向下，两腰刻度水平向外
  for f in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    // 底边 A 轴刻度
    let pb = lerp(L, R, f)
    draw.line(P(pb.at(0), pb.at(1)), P(pb.at(0), pb.at(1) + 9), stroke: tick-stroke)
    // 左边 B 轴刻度（向外 = 向左 9 px）
    let pl = lerp(T, L, f)
    draw.line(P(pl.at(0), pl.at(1)), P(pl.at(0) - 9, pl.at(1)), stroke: tick-stroke)
    // 右边 C 轴刻度（向外 = 向右 9 px）
    let pr = lerp(T, R, f)
    draw.line(P(pr.at(0), pr.at(1)), P(pr.at(0) + 9, pr.at(1)), stroke: tick-stroke)
  }

  // 7) 三边刻度数字（位置取自原图文字包围盒中心）
  let tick-size = 10.5pt
  // 底边：A 从 0 到 100
  let bottom-labels = (("0", 38.5), ("20", 132.5), ("40", 227.0), ("60", 319.0), ("80", 412.0), ("100", 500.5))
  for (s, x) in bottom-labels {
    draw.content(P(x, 454.5), anchor: "center", text(size: tick-size, fill: c-ink, s))
  }
  // 左边：B 从顶部 0 到底左 100
  let left-labels = (("0", 268.0, 21.5), ("20", 216.5, 100.5), ("40", 170.0, 180.5), ("60", 124.0, 260.0), ("80", 76.5, 340.5), ("100", 26.5, 421.5))
  for (s, x, y) in left-labels {
    draw.content(P(x, y), anchor: "center", text(size: tick-size, fill: c-ink, s))
  }
  // 右边：C 从顶部 100 到底右 0
  let right-labels = (("100", 303.0, 32.5), ("80", 346.0, 115.5), ("60", 388.0, 197.0), ("40", 433.0, 277.0), ("20", 479.0, 357.0), ("0", 527.0, 436.5))
  for (s, x, y) in right-labels {
    draw.content(P(x, y), anchor: "center", text(size: tick-size, fill: c-ink, s))
  }

  // 8) 三个轴标题：底边水平、左腰逆时针转 60°、右腰顺时针转 60°
  draw.content(
    P(274.5, 486.5),
    anchor: "center",
    text(size: 10.5pt, fill: c-ink, "mole % A"),
  )
  draw.content(
    P(115.0, 201.0),
    anchor: "center",
    rotate(-60deg, text(size: 10.5pt, fill: c-ink, "mole % B")),
  )
  draw.content(
    P(442.0, 222.5),
    anchor: "center",
    rotate(60deg, text(size: 10.5pt, fill: c-ink, "mole % C")),
  )

  // ===================================================================
  // 二、右图：参数化曲线图
  // ===================================================================
  // 1) 坐标框
  draw.rect(P(fx0, fy1), P(fx1, fy0), fill: none, stroke: frame-stroke)

  // 2) 四边向内的刻度线（原图约 4.5 px）
  let tick-len = 4.5
  for f in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    let x = fx0 + f * (fx1 - fx0)
    draw.line(P(x, fy0), P(x, fy0 - tick-len), stroke: tick-stroke) // 底边
    draw.line(P(x, fy1), P(x, fy1 + tick-len), stroke: tick-stroke) // 顶边
  }
  for f in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    let y = fy0 - f * (fy0 - fy1)
    draw.line(P(fx0, y), P(fx0 + tick-len, y), stroke: tick-stroke) // 左边
    draw.line(P(fx1, y), P(fx1 - tick-len, y), stroke: tick-stroke) // 右边
  }

  // 3) 六条数据曲线（先虚线后实线，避免实线被压住）
  draw.hobby(..curve-pts(c-a2), stroke: dashed-curve(c-blue))
  draw.hobby(..curve-pts(c-b2), stroke: dashed-curve(c-red))
  draw.hobby(..curve-pts(c-c2), stroke: dashed-curve(c-green))
  draw.hobby(..curve-pts(c-a1), stroke: solid-curve(c-blue))
  draw.hobby(..curve-pts(c-b1), stroke: solid-curve(c-red))
  draw.hobby(..curve-pts(c-c1), stroke: solid-curve(c-green))

  // 4) 坐标刻度数字
  let axis-size = 10.5pt
  // x 轴：0, 0.2, …, 1
  let x-labels = (("0", 605.5), ("0.2", 673.5), ("0.4", 740.5), ("0.6", 809.5), ("0.8", 878.0), ("1", 947.5))
  for (s, x) in x-labels {
    draw.content(P(x, 450.5), anchor: "center", text(size: axis-size, fill: c-ink, s))
  }
  // y 轴：0, 20, …, 100（右对齐于 x=601）
  let y-labels = (
    ("0", 436.5), ("20", 369.5), ("40", 301.5),
    ("60", 235.0), ("80", 167.5), ("100", 100.5),
  )
  for (s, y) in y-labels {
    draw.content(P(601, y), anchor: "east", text(size: axis-size, fill: c-ink, s))
  }

  // 5) 轴标题（加粗）：y 轴竖排（逆时针 90°），x 轴位于图下方
  draw.content(
    P(557, 268.5),
    anchor: "center",
    rotate(-90deg, text(size: 10.5pt, weight: "bold", fill: c-ink, "mole %")),
  )
  draw.content(
    P(790.5, 488.5),
    anchor: "center",
    text(size: 10.5pt, weight: "bold", fill: c-ink, "parametrization variable t"),
  )

  // 6) 右侧圆角图例框
  draw.rect(
    P(963, 101), P(1048, 280),
    radius: 9 * u,
    fill: c-white,
    stroke: stroke(paint: c-ink, thickness: 1.1pt),
  )
  for (col, is-dash, sup, sub, y) in legend-rows {
    let st = if is-dash { dashed-curve(col) } else { solid-curve(col) }
    draw.line(P(968, y), P(1021, y), stroke: st)
    let sp = sup
    let sb = sub
    draw.content(
      P(1024, y),
      anchor: "west",
      text(size: 11pt, fill: c-ink, $upright(x)_#sb^#sp$),
    )
  }
})
