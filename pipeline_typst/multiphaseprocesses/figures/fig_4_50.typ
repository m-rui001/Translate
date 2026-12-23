// =====================================================================
// 图 4.50 —— 1-辛醇/水体系中液滴无量纲浓度随时间的衰减
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_50.png（733×555 px）
//
// 内容：
//   * 坐标系：时间 t（0–40 s）对无量纲浓度 c*（0–1.2）；
//   * 红色曲线 = fluid particle（流体粒子），黑色曲线 = solid particle（固体粒子）；
//   * 4 种 TX-100 浓度对应 4 类标记：
//       ■ 10 mmol L⁻¹、◆ 1 mmol L⁻¹、▲ 0.1 mmol L⁻¹、●/○ 0 mmol L⁻¹；
//     另有绿色三角形标记；曲线下方斜排标注 c_TX-100 = 0 mmol/L；
//   * 右侧两个示意图：胶束（带刺圆）与囊泡（双分子层圆）；
//   * 左下角白底圆角图例框（遮住其后的曲线与标记）。
// 坐标沿用原图像素（左上原点、y 向下），经 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布按原图比例 733 : 555，宽 16 cm
#let u = 16 / 733
#set page(width: 16cm, height: 555 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 1 px 对应的磅值（用于线宽换算）
#let pt-per-px = (16 / 733 * 72 / 2.54) * 1pt // ≈ 0.619 pt/px

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-ink   = rgb("#222020") // 坐标框、黑曲线、文字
#let c-grid  = rgb("#BBBDC0") // 网格线与浅灰标记
#let c-gray  = rgb("#6D6E70") // 深灰标记
#let c-red   = rgb("#ED1C24") // fluid particle 曲线
#let c-blue  = rgb("#0EAEE5") // 蓝色圆点/空心圆
#let c-green = rgb("#9ACF79") // 绿色三角
#let c-orange = rgb("#FCBD2A") // 橙色三角

// 绘图区（像素）
#let x0 = 111
#let x1 = 696
#let ytop = 24
#let ybot = 460
// 数据坐标 → 像素
#let DX(t) = x0 + t / 40 * (x1 - x0)
#let DY(c) = ybot - c / 1.2 * (ybot - ytop)

// ---------------------------------------------------------------------
// 曲线采样点（原图像素，逐点量取）
// ---------------------------------------------------------------------
// 红色曲线（fluid particle）
#let red-pts = (
  (111, 96), (125, 99.5), (150, 108), (175, 115.5), (187, 120),
  (212, 126.5), (237, 133), (262, 141), (287, 148), (312, 154.5),
  (337, 161), (362, 167.5), (387, 174), (412, 180.5), (437, 186),
  (462, 191), (487, 197.5), (512, 203.5), (537, 208), (562, 214.5),
  (587, 220), (612, 225), (637, 229.5), (662, 235), (687, 240.5), (706, 243),
)
// 黑色曲线（solid particle）；x≈400–458 段被图例遮挡，取样按原图外推
#let black-pts = (
  (111, 96), (124, 104), (140, 116), (160, 128.5), (184, 146),
  (196, 154), (220, 168), (244, 182), (262, 192), (280, 201),
  (298, 210), (316, 219), (334, 228), (346, 235), (370, 247),
  (400, 265), (430, 274), (458, 281), (472, 285), (492, 292),
  (512, 300), (532, 306), (552, 311.5), (572, 318), (592, 323),
  (612, 328), (632, 333.5), (652, 340), (672, 345), (692, 350), (706, 353),
)
// 采样点列 → Catmull-Rom 平滑折线（每段细分 10 份）
#let smooth-line(pts, stroke) = {
  let ext = (pts.first(), ..pts, pts.last())
  let out = ()
  for i in range(1, ext.len() - 2) {
    let (p0, p1, p2, p3) = (ext.at(i - 1), ext.at(i), ext.at(i + 1), ext.at(i + 2))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    for k in range(0, 10) {
      let t = k / 10
      let s = 1 - t
      let bx = s * s * s * p1.at(0) + 3 * s * s * t * c1.at(0) + 3 * s * t * t * c2.at(0) + t * t * t * p2.at(0)
      let by = s * s * s * p1.at(1) + 3 * s * s * t * c1.at(1) + 3 * s * t * t * c2.at(1) + t * t * t * p2.at(1)
      out.push(P(bx, by))
    }
  }
  out.push(P(..pts.last()))
  draw.line(..out, stroke: stroke)
}

// ---------------------------------------------------------------------
// 数据标记
// ---------------------------------------------------------------------
// 方块（边长 12 px）
#let square(cx, cy, col) = draw.rect(P(cx - 6, cy - 6), P(cx + 6, cy + 6), fill: col, stroke: none)
// 菱形（半对角线 7 px）
#let diamond(cx, cy, col) = draw.line(
  P(cx, cy - 7), P(cx + 7, cy), P(cx, cy + 7), P(cx - 7, cy), close: true, fill: col, stroke: none,
)
// 正三角形（顶点向上，高 14 px、底宽 14 px）
#let tri(cx, cy, col) = draw.line(
  P(cx, cy - 8), P(cx + 7, cy + 6), P(cx - 7, cy + 6), close: true, fill: col, stroke: none,
)
// 实心圆（半径 6.5 px）
#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 6.5 * u, fill: c-blue, stroke: none)
// 空心圆（半径 8 px，线宽 ≈2.5 px）
#let ring(cx, cy) = draw.circle(
  P(cx, cy), radius: 6.7 * u, fill: none,
  stroke: stroke(paint: c-blue, thickness: 2.4 * pt-per-px),
)

// ---------------------------------------------------------------------
// 右侧示意图：胶束（带刺圆）与囊泡（双分子层圆）
// ---------------------------------------------------------------------
// 胶束：圆心 (631, 227)，本体半径 39 px，外周 20 个向外的三角形刺（尖端 r=49）
#let micelle(cx, cy, rb: 39, rt: 49, n: 20) = {
  draw.circle(P(cx, cy), radius: rb * u, fill: none, stroke: stroke(paint: c-ink, thickness: 2.2 * pt-per-px))
  for k in range(0, n) {
    let a = (k + 0.5) * 360deg / n
    let da = 3.6deg
    let b1 = (cx + rb * calc.cos(a - da), cy + rb * calc.sin(a - da))
    let b2 = (cx + rb * calc.cos(a + da), cy + rb * calc.sin(a + da))
    let tip = (cx + rt * calc.cos(a), cy + rt * calc.sin(a))
    draw.line(P(..b1), P(..tip), P(..b2), close: true, fill: c-ink, stroke: none)
  }
}

// 囊泡：圆心 (630.5, 330.5)，外半径 40 px、内半径 33 px（双分子层），
// 腔内左右各一个纵向「豆形」小囊（外轮廓 + 内小椭圆）
#let vesicle(cx, cy, ro: 40, ri: 33) = {
  draw.circle(P(cx, cy), radius: ro * u, fill: none, stroke: stroke(paint: c-ink, thickness: 2.2 * pt-per-px))
  draw.circle(P(cx, cy), radius: ri * u, fill: none, stroke: stroke(paint: c-ink, thickness: 2.2 * pt-per-px))
  // 左右对称的两个豆形小囊
  for sgn in (-1, 1) {
    let ox = cx + sgn * 13
    // 外豆形：以椭圆为基础，靠中线一侧略扁平
    let outer = ()
    for k in range(0, 40) {
      let a = k * 360deg / 40
      let rx = 12
      let ry = 20
      // 靠中线（-sgn 方向）稍作压扁
      let px = ox + sgn * rx * calc.cos(a) - sgn * 2 * calc.pow(calc.max(0, -sgn * calc.cos(a)), 2)
      let py = cy + ry * calc.sin(a)
      outer.push(P(px, py))
    }
    draw.line(..outer, close: true, fill: none, stroke: stroke(paint: c-ink, thickness: 1.9 * pt-per-px))
    // 内部小椭圆
    let inner = ()
    for k in range(0, 24) {
      let a = k * 360deg / 24
      inner.push(P(ox - sgn * 1 + 5 * calc.cos(a), cy + 10 * calc.sin(a)))
    }
    draw.line(..inner, close: true, fill: none, stroke: stroke(paint: c-ink, thickness: 1.6 * pt-per-px))
  }
}

// ---------------------------------------------------------------------
// 绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色满幅底
  draw.rect((0, 0), (16, -555 * u), fill: white, stroke: none)

  let frame-stroke = stroke(paint: c-ink, thickness: 2 * pt-per-px)
  let grid-stroke = stroke(paint: c-grid, thickness: 1.4 * pt-per-px)
  let curve-stroke = stroke(paint: c-ink, thickness: 2.6 * pt-per-px, join: "round", cap: "round")

  // ---- 网格线（先画，置于数据之下）----
  for t in (10, 20, 30) {
    draw.line(P(DX(t), ytop), P(DX(t), ybot), stroke: grid-stroke)
  }
  for c in (0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(x0, DY(c)), P(x1, DY(c)), stroke: grid-stroke)
  }

  // ---- 绘图区边框 ----
  draw.rect(P(x0, ytop), P(x1, ybot), fill: none, stroke: frame-stroke)

  // ---- 两条衰减曲线 ----
  smooth-line(black-pts, curve-stroke)
  // 红色曲线略粗，置于黑曲线之上
  smooth-line(red-pts, stroke(paint: c-red, thickness: 2.8 * pt-per-px, join: "round", cap: "round"))

  // ---- 数据标记（按图例类别分组）----

  // ■ 10 mmol L⁻¹（黑/深灰方块）
  let sq = (
    (141.5, 104.5, c-ink), (171.5, 107.5, c-ink), (198.8, 108.8, c-ink), (234.5, 111.2, c-ink),
    (258.0, 113.0, c-gray), (292.0, 117.5, c-ink), (330.0, 122.0, c-gray), (405.0, 127.0, c-gray),
  )
  for (mx, my, col) in sq { square(mx, my, col) }

  // ◆ 1 mmol L⁻¹（深灰/浅灰菱形）
  let dm = (
    (142.8, 115.0, c-gray), (167.7, 126.8, c-gray), (201.5, 133.5, c-gray),
    (235.5, 142.5, c-gray), (259.0, 152.0, c-grid), (294.3, 147.3, c-gray),
    (330.5, 176.5, c-grid), (549.3, 211.0, c-grid),
  )
  for (mx, my, col) in dm { diamond(mx, my, col) }

  // ▲ 0.1 mmol L⁻¹（橙色三角形）
  let og = ((258.2, 169.5), (330.2, 196.7), (404.8, 214.6), (549.2, 273.6))
  for (mx, my) in og { tri(mx, my, c-orange) }

  // 绿色三角形（另一组实验点）
  let gr = ((143.0, 123.1), (174.7, 131.5), (199.3, 145.1), (233.5, 160.5), (287.5, 181.2))
  for (mx, my) in gr { tri(mx, my, c-green) }

  // ● 0 mmol L⁻¹（蓝色实心圆）
  let bl = ((136.9, 125.1), (174.5, 142.6), (214.8, 158.8), (237.9, 172.0), (269.2, 194.6))
  for (mx, my) in bl { dot(mx, my) }

  // ○ 蓝色空心圆
  let rg = ((222.0, 159.0), (337.0, 224.0), (416.0, 261.0), (569.5, 294.0))
  for (mx, my) in rg { ring(mx, my) }

  // ---- 右侧示意图（不填充，曲线从其内部穿过）----
  micelle(631, 227)
  vesicle(630.5, 330.5)

  // ---- 图内文字标注 ----
  let lab(body, x, y) = draw.content(P(x, y), anchor: "base-west", text(size: 13pt, fill: c-ink, body))

  lab([10 mmol L#super[-1]], 427, 133)
  lab([1 mmol L#super[-1]], 418, 180)
  lab([0.1 mmol L#super[-1]], 438, 249)

  // 沿黑曲线斜排的浓度标注 c_TX-100 = 0 mmol/L（旋转约 -29°）
  draw.content(
    P(240, 213),
    anchor: "center",
    rotate(29deg, reflow: true, text(size: 15pt, fill: c-ink)[$c_("TX-100") = 0$ mmol/L]),
  )

  // ---- 左下角图例框（白底、黑色圆角边框，覆盖其后的曲线与标记）----
  draw.rect(
    P(123, 265), P(458, 448),
    fill: white, stroke: stroke(paint: c-ink, thickness: 2 * pt-per-px), radius: 8 * u,
  )
  let leg(body, y) = draw.content(P(145, y), anchor: "base-west", text(size: 12.5pt, fill: c-ink, body))
  leg([1-octanol/water], 290)
  leg([$c_("PADA,0") = 0.25$ [mg L#super[-1]], TX-100], 322)
  leg([$d_p = 2.0$ mm], 353)

  // 图例中的线型示例（线段在左、说明文字在右）
  draw.line(P(158, 389), P(206, 389), stroke: stroke(paint: c-red, thickness: 2.8 * pt-per-px))
  draw.content(P(216, 397), anchor: "base-west", text(size: 12.5pt, fill: c-ink)[fluid particle])
  draw.line(P(158, 425), P(206, 425), stroke: stroke(paint: c-ink, thickness: 2.8 * pt-per-px))
  draw.content(P(216, 433), anchor: "base-west", text(size: 12.5pt, fill: c-ink)[solid particle])

  // ---- 坐标轴刻度文字 ----
  let tick(body, x, y, anchor) = draw.content(P(x, y), anchor: anchor, text(size: 13pt, fill: c-ink, body))
  // y 轴刻度（右对齐于 x = 84）
  let yticks = (("1.2", 24), ("1", 96.7), ("0.8", 169.3), ("0.6", 242), ("0.4", 314.7), ("0.2", 387.3), ("0", 460))
  for (s, yy) in yticks { tick(s, 90, yy + 1, "base-east") }
  // x 轴刻度（居中于对应位置，基线 y ≈ 503）
  for (s, t) in (("0", 0), ("10", 10), ("20", 20), ("30", 30), ("40", 40)) {
    tick(s, DX(t), 502, "base")
  }

  // 轴标题
  draw.content(P(377, 538), anchor: "center", text(size: 14pt, fill: c-ink)[Time t [s]])
  draw.content(
    P(22, 247),
    anchor: "center",
    rotate(-90deg, reflow: true, text(size: 14pt, fill: c-ink)[Dimensionless concentration $c^*$ [-]]),
  )
})
