// =====================================================================
// 图 3.28 —— 双节线组成间关系与分配系数 q 随组成的变化（两面板散点+曲线图）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_28.png（1056×520 px）
//
// 左面板 (a)：w''₁ 对 w''₁ 的双节线（三个温度 T=283.15 / 293.15 / 303.15 K）；
// 右面板 (b)：分配系数 q 对 w^F₁ 的线性关系（同三个温度）。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x,y) 换算到厘米画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 1056
#let H = 520
#let u = 19 / W // 19 cm 宽
#set page(width: 19cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色（取自原图）
// ---------------------------------------------------------------------
#let c-ink  = rgb("#1A1A1A") // 坐标轴、黑色数据与拟合线
#let c-blue = rgb("#00A6E2") // T=293.15 K
#let c-red  = rgb("#ED1C24") // T=303.15 K
#let c-txt  = rgb("#231F20")

// 线宽
#let axis-stroke = stroke(paint: c-ink, thickness: 0.9pt)
#let curve-stroke(col) = stroke(paint: col, thickness: 1.1pt)

// Catmull-Rom 样条（把控制点平滑为密集点列，输出画布坐标）
#let smooth(pts, n: 10) = {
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

// 方形数据点（边长 1.65 mm 左右的实心方块）
#let sq(x, y, col, s: 3.4) = {
  draw.rect(P(x - s, y - s), P(x + s, y + s), fill: col, stroke: none)
}

// 带短刻度的直角坐标轴：`x0,y0` 原点，`x1` 右端，`y1` 上端
#let axes(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y0), stroke: axis-stroke)
  draw.line(P(x0, y0), P(x0, y1), stroke: axis-stroke)
}

// 图例（三行：色块 + 温度说明）
#let legend(mx, tx, y0, dy) = {
  let items = ((c-ink, "T=283.15 K"), (c-blue, "T=293.15 K"), (c-red, "T=303.15 K"))
  for (i, (col, lab)) in items.enumerate() {
    let y = y0 + i * dy
    sq(mx, y, col)
    draw.content(P(tx, y), text(size: 10.5pt, fill: c-txt)[#lab], anchor: "west")
  }
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ======================= 面板 (a) =======================
  // 坐标范围：x 0~1.0 → px 74~505；y 0~1.0 → px 448~96（每 0.2 约 70.4 px）
  let ax0 = 74
  let ax1 = 505
  let ay0 = 448
  let ay1 = 96

  // 面板编号
  draw.circle(P(28, 26), radius: 19 * u, fill: white, stroke: stroke(paint: rgb("#111111"), thickness: 1.2pt))
  draw.content(P(28, 26), text(font: "Times New Roman", size: 16pt, style: "italic", weight: "bold")[a], anchor: "center")

  // 坐标轴
  axes(ax0, ay0, ax1 + 6, ay1 - 8)

  // 坐标轴刻度与刻度数字
  let vlab = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  for k in range(0, 6) {
    let f = k / 5
    let x = ax0 + f * (ax1 - ax0)
    let y = ay0 - f * (ay0 - ay1)
    // x 轴刻度（向下短线）
    draw.line(P(x, ay0), P(x, ay0 + 5), stroke: axis-stroke)
    draw.content(P(x, ay0 + 22), text(size: 10pt)[#vlab.at(k)], anchor: "center")
    // y 轴刻度（向左短线）
    draw.line(P(ax0, y), P(ax0 - 5, y), stroke: axis-stroke)
    draw.content(P(ax0 - 10, y), text(size: 10pt)[#vlab.at(k)], anchor: "east")
  }
  // 轴标签：纵轴 w''₁（旋转 90°），横轴 w''₁
  draw.content(P(24, 272), rotate(-90deg, text(size: 11pt)[w#super[′]#sub[1]]), anchor: "center")
  draw.content(P(293, 497), text(size: 11pt)[w#super[″]#sub[1]], anchor: "center")

  // 三条双节线拟合曲线（自原点 (74,448) 升至右上 (505,95)）
  let curve-red = (
    (74, 448), (100, 394), (120, 347), (160, 292), (200, 250), (240, 217),
    (280, 192), (320, 166), (360, 148), (400, 132), (440, 117), (480, 104),
    (500, 98), (505, 94),
  )
  let curve-blue = (
    (74, 448), (100, 410), (120, 362), (160, 309), (200, 267), (240, 234),
    (280, 205), (320, 181), (360, 158), (400, 140), (440, 123), (480, 106),
    (505, 94),
  )
  let curve-black = (
    (74, 448), (100, 418), (120, 375), (160, 326), (200, 286), (240, 251),
    (280, 221), (320, 194), (360, 168), (400, 147), (440, 127), (480, 108),
    (505, 96),
  )
  for (pts, col) in ((curve-red, c-red), (curve-blue, c-blue), (curve-black, c-ink)) {
    draw.line(..smooth(pts).map(p => P(p.at(0), p.at(1))), stroke: curve-stroke(col))
  }

  // 三组实验数据点（方形）
  for (x, y) in ((145.8, 318.8), (230.9, 251.4), (276.6, 223.2), (323.5, 198.0), (414.8, 144.2)) {
    sq(x, y, c-ink)
  }
  for (x, y) in ((148.5, 312.4), (185.8, 280.8), (236.8, 257.0), (278.5, 213.5), (323.0, 181.6), (415.7, 134.8)) {
    sq(x, y, c-blue)
  }
  for (x, y) in ((149.0, 284.1), (235.3, 215.2), (279.5, 192.6), (324.0, 166.1), (419.4, 141.8)) {
    sq(x, y, c-red)
  }

  // 面板 (a) 图例（位于图右下方空白处）
  legend(338, 353, 281, 23.2)

  // ======================= 面板 (b) =======================
  // 坐标范围：x 0~0.6 → px 607~1017.5（68.4 px/0.1）；
  //           q 1.10~1.35 → px 412~119（1172 px/单位）
  let bx0 = 607
  let bx1 = 1017.5
  let by0 = 447
  let by1 = 88

  draw.circle(P(547, 26), radius: 19 * u, fill: white, stroke: stroke(paint: rgb("#111111"), thickness: 1.2pt))
  draw.content(P(547, 26), text(font: "Times New Roman", size: 16pt, style: "italic", weight: "bold")[b], anchor: "center")
  axes(bx0, by0, 1050, by1)

  // x 轴刻度与数字（0.0 ~ 0.6）
  for k in range(0, 7) {
    let f = k / 6
    let x = bx0 + f * (bx1 - bx0)
    draw.line(P(x, by0), P(x, by0 + 5), stroke: axis-stroke)
    draw.content(P(x, by0 + 22), text(size: 10pt)[#("0." + str(k))], anchor: "center")
  }
  // y 轴刻度与数字（1.10 ~ 1.35，步长 0.05）
  let qvals = ("1.10", "1.15", "1.20", "1.25", "1.30", "1.35")
  for k in range(0, 6) {
    let q = 1.10 + k * 0.05
    let y = 412 - (q - 1.10) * 1172
    draw.line(P(bx0, y), P(bx0 - 5, y), stroke: axis-stroke)
    draw.content(P(bx0 - 10, y), text(size: 10pt)[#qvals.at(k)], anchor: "east")
  }
  // 轴标签：纵轴 q（旋转 90°），横轴 w^F₁
  draw.content(P(558, 272), rotate(-90deg, text(size: 11pt)[q]), anchor: "center")
  draw.content(P(826, 497), text(size: 11pt)[w#super[F]#sub[1]], anchor: "center")

  // 三条线性拟合直线（截距与斜率由原图端点量取）
  let bline(x0, y0, x1, y1, col) = draw.line(P(x0, y0), P(x1, y1), stroke: curve-stroke(col))
  bline(642, 262, 1005, 119, c-ink)   // T=283.15 K
  bline(640, 350, 1005, 183, c-blue)  // T=293.15 K
  bline(641, 421, 1005, 277, c-red)   // T=303.15 K

  // 三组实验数据点（方形）
  for (x, y) in ((687, 225), (767, 189), (806, 196), (845, 179), (926, 171)) {
    sq(x, y, c-ink)
  }
  for (x, y) in ((686.5, 277.1), (767, 257), (806, 260), (846, 258), (926, 249)) {
    sq(x, y, c-blue)
  }
  for (x, y) in ((687, 358), (766.9, 346.1), (806.9, 335.1), (846, 337), (926, 335)) {
    sq(x, y, c-red)
  }

  // 面板 (b) 图例
  legend(901, 918, 370, 23.2)
})
