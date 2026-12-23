// =====================================================================
// 图 4.60 —— 表面活性剂-油-水体系相图：(a) 温度-表面活性剂浓度相图；
//           (b) 温度-环氧乙烷加成数（EO）相图与乳化类型分区
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_60.png（1061×497 px）
//
// 内容：
//   * (a) 0–20 wt%、45–90 °C，两条 3Φ 边界汇于 (12 wt%, 66 °C)，
//         再分叉为 1Φ 侧的上下两条边界；
//   * (b) EO 5–9、55–90 °C，红线（water-in-oil）在上、黑线（oil-in-water）在下，
//         两线之间以斜短线填充；右下角插图含两条斜箭头与三组回环带。
// 坐标沿用原图像素（左上原点、y 向下），经 P(x, y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布按原图比例 1061 : 497，宽 18 cm
#let u = 18 / 1061
#set page(width: 18cm, height: 497 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 1 px 对应的磅值（线宽换算）
#let pt-per-px = (18 / 1061 * 72 / 2.54) * 1pt // ≈ 0.481 pt/px

// 调色板
#let c-ink = rgb("#1A1A1A")
#let c-red = rgb("#ED1C24")

// ---------------------------------------------------------------------
// 坐标换算
// ---------------------------------------------------------------------
// 面板 (a)：x 85..527 → 0..20 wt%；y 425..98 → 45..90 °C
#let AX(t) = 85 + t / 20 * 442
#let AY(T) = 425 - (T - 45) / 45 * 327
// 面板 (b)：EO 5..9 对应 x 648.4..1002.2（图框 604..1047 略宽于 5..9）
#let BX(e) = 648.4 + (e - 5) * 88.4
#let BY(T) = 425 - (T - 55) / 35 * 327

// ---------------------------------------------------------------------
// 通用绘图函数
// ---------------------------------------------------------------------
// Catmull-Rom 平滑折线（像素节点入参）
#let smooth-line(pts, stroke, close: false) = {
  let p = if close { pts + (pts.first(),) } else { pts }
  let ext = (p.first(), ..p, p.last())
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
  out.push(P(..p.last()))
  draw.line(..out, stroke: stroke, close: close)
}

// 折线（带端点圆角）
#let curve-stroke = stroke(paint: c-ink, thickness: 2 * pt-per-px, join: "round", cap: "round")
#let polyline(pts, stroke: curve-stroke) = draw.line(..pts.map(((x, y)) => P(x, y)), stroke: stroke)

// 实心圆点（相界数据点）
#let dot(cx, cy, col: c-ink) = draw.circle(P(cx, cy), radius: 4.4 * u, fill: col, stroke: none)

// 分段线性插值：给定节点 (x, y) 数组，求 x 处的 y
#let interp(pts, x) = {
  let y = pts.first().at(1)
  for i in range(1, pts.len()) {
    let (xa, ya) = pts.at(i - 1)
    let (xb, yb) = pts.at(i)
    if x >= xa and x <= xb {
      y = ya + (yb - ya) * (x - xa) / (xb - xa)
    }
  }
  y
}

// 面板标号：圆圈内斜体字母
#let panel-label(cx, cy, letter) = {
  draw.circle(P(cx, cy), radius: 17.5 * u, fill: none, stroke: stroke(paint: c-ink, thickness: 1.5 * pt-per-px))
  draw.content(P(cx, cy), anchor: "center", text(style: "italic", weight: "bold", size: 11.5pt, fill: c-ink, letter))
}

// ---------------------------------------------------------------------
// 面板 (a) 数据
// ---------------------------------------------------------------------
// 上边界：3Φ 上界 (6,80)→(8,76)→(10,71)→(12,66)，再向右上分叉 (14,66.8)→(16,66.4)
#let a-upper = ((217.5, 170.5), (261.6, 199.6), (305.5, 236.2), (349.8, 272.2))
#let a-right-up = ((349.8, 272.2), (393.7, 266.5), (438.5, 269.5))
// 下边界：3Φ 下界 (6,76)→(8,71)→(10,68)→(12,66)，再向右下分叉 (14,61)→(16,56.5)
#let a-lower = ((217.4, 199.6), (261.5, 236.0), (305.5, 257.7), (349.8, 272.2))
#let a-right-down = ((349.8, 272.2), (393.8, 308.5), (438.5, 341.3))

// ---------------------------------------------------------------------
// 面板 (b) 数据
// ---------------------------------------------------------------------
// 红色曲线（water-in-oil 边界）
#let b-red = ((648.2, 341.4), (736.8, 303.5), (825.3, 229.0), (913.9, 144.5), (1002.2, 125.9))
// 黑色曲线（oil-in-water 边界）
#let b-black = ((648.4, 388.4), (736.6, 350.6), (825.4, 275.6), (913.8, 210.3), (1002.5, 172.7))
// 两曲线间斜短线的列位置（原图 18 条，间距自上而下略有变化）
#let hatch-cols = (660, 678, 696, 713, 731, 749, 769, 787, 805, 823, 842, 862, 883, 902, 923, 943, 963, 981)

// 插图：回环带（相对自交点 (ox, oy) 的局部像素坐标）
#let ribbon-pts = (
  (34, -18), (26, -12), (14, -5), (4, 0), (-8, 5), (-22, 10), (-34, 11),
  (-42, 6), (-45, 0), (-42, -7), (-33, -12), (-21, -13), (-8, -9),
  (2, -3), (8, 2), (18, 8), (28, 13), (35, 19),
)
#let ribbon(ox, oy) = {
  let pts = ribbon-pts.map(((dx, dy)) => (ox + dx, oy + dy))
  smooth-line(pts, stroke(paint: c-ink, thickness: 2 * pt-per-px, join: "round", cap: "round"))
}

// 开放箭头：主干 + 两条箭翼
#let arrow-tail(x1, y1, x2, y2, bx1, by1, bx2, by2) = {
  let st = stroke(paint: c-ink, thickness: 2 * pt-per-px, cap: "round")
  draw.line(P(x1, y1), P(x2, y2), stroke: st)
  draw.line(P(x2, y2), P(bx1, by1), stroke: st)
  draw.line(P(x2, y2), P(bx2, by2), stroke: st)
}

// ---------------------------------------------------------------------
// 绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色满幅底
  draw.rect((0, 0), (18, -497 * u), fill: white, stroke: none)

  let frame = stroke(paint: c-ink, thickness: 1.6 * pt-per-px)
  let tick-st = stroke(paint: c-ink, thickness: 1.4 * pt-per-px)
  let axis-title(body) = text(size: 12pt, fill: c-ink, body)

  // ===================================================================
  // 面板 (a)
  // ===================================================================
  draw.rect(P(85, 98), P(527, 425), fill: none, stroke: frame)

  // 相界折线
  polyline(a-upper)
  polyline(a-lower)
  polyline(a-right-up)
  polyline(a-right-down)
  for (x, y) in a-upper + a-lower + a-right-up + a-right-down {
    dot(x, y)
  }

  // 面板内相区标注
  let a-lab(body, x, y) = draw.content(P(x, y), anchor: "base-west", text(size: 9.5pt, fill: c-ink, body))
  a-lab([water-in-oil], 315, 197)
  a-lab([emulsion (2Φ)], 315, 218)
  a-lab([oil-in-water], 229, 300)
  a-lab([emulsion (2Φ)], 229, 321)
  a-lab([3Φ], 252, 226)
  a-lab([1Φ], 398, 298)

  // y 轴刻度与网格刻度（步长 4.5 °C，共 11 个刻度，均在图框外左侧）
  let a-yticks = (45.0, 49.5, 54.0, 58.5, 63.0, 67.5, 72.0, 76.5, 81.0, 85.5, 90.0)
  for T in a-yticks {
    let yy = AY(T)
    draw.line(P(79, yy), P(85, yy), stroke: tick-st)
    draw.content(P(75, yy), anchor: "base-east", text(size: 9pt, fill: c-ink, str(T)))
  }
  // x 轴刻度（步长 2 wt%）
  for k in range(0, 11) {
    let t = k * 2
    let xx = AX(t)
    draw.line(P(xx, 425), P(xx, 431), stroke: tick-st)
    draw.content(P(xx, 447), anchor: "base", text(size: 9pt, fill: c-ink, str(t)))
  }
  // 轴标题
  draw.content(P(308.5, 476), anchor: "base", axis-title[Surfactant concentration [wt%]])
  draw.content(
    P(22, 261.5),
    anchor: "center",
    rotate(-90deg, reflow: true, axis-title[Temperature [°C]]),
  )

  // ===================================================================
  // 面板 (b)
  // ===================================================================
  draw.rect(P(604, 98), P(1047, 425), fill: none, stroke: frame)

  // 两条边界曲线
  smooth-line(b-black, stroke(paint: c-ink, thickness: 2.2 * pt-per-px, join: "round", cap: "round"))
  smooth-line(b-red, stroke(paint: c-red, thickness: 2.4 * pt-per-px, join: "round", cap: "round"))

  // 两曲线之间的斜短线（上端落在红线上、下端落在黑线上，自右上斜向左下）
  let hatch-st = stroke(paint: c-ink, thickness: 1.8 * pt-per-px, cap: "round")
  for c in hatch-cols {
    let yt = interp(b-red, c + 6) + 1.5
    let yb = interp(b-black, c - 6) - 1.5
    draw.line(P(c + 6, yt), P(c - 6, yb), stroke: hatch-st)
  }

  // 数据点
  for (x, y) in b-red { dot(x, y, col: c-red) }
  for (x, y) in b-black { dot(x, y) }

  // 区域标注
  draw.content(P(702, 178), anchor: "base-west", text(size: 10pt, fill: c-red)[water-in-oil])
  draw.content(P(702, 199), anchor: "base-west", text(size: 10pt, fill: c-red)[emulsion])
  draw.content(P(755, 378), anchor: "base-west", text(size: 10pt, fill: c-ink)[oil-in-water])
  draw.content(P(755, 400), anchor: "base-west", text(size: 10pt, fill: c-ink)[emulsion])
  draw.content(P(1008, 160), anchor: "base-west", text(size: 9.5pt, fill: c-ink)[3Φ])

  // 右下角插图框（白底）
  draw.rect(P(866, 266), P(1035, 412), fill: white, stroke: stroke(paint: c-ink, thickness: 1.4 * pt-per-px))
  // 插图内两条斜箭头
  arrow-tail(883.6, 350, 934, 279, 915, 283.5, 936.5, 292)
  arrow-tail(1021, 324, 968, 386, 967, 372, 982.5, 390)
  // 三组回环带（自上而下左移）
  ribbon(988, 290)
  ribbon(951, 330)
  ribbon(920, 375)

  // y 轴刻度（55–90 °C，步长 5 °C）
  for k in range(0, 8) {
    let T = 55 + 5 * k
    let yy = BY(T)
    draw.line(P(598, yy), P(604, yy), stroke: tick-st)
    draw.content(P(594, yy), anchor: "base-east", text(size: 9pt, fill: c-ink, str(T)))
  }
  // x 轴刻度（EO = 5..9）
  for k in range(0, 5) {
    let e = 5 + k
    let xx = BX(e)
    draw.line(P(xx, 425), P(xx, 431), stroke: tick-st)
    draw.content(P(xx, 448), anchor: "base", text(size: 9pt, fill: c-ink, str(e)))
  }
  // 轴标题
  draw.content(P(824, 482), anchor: "base", axis-title[Degree of Ethoxylation (EO)])
  draw.content(
    P(557, 261.5),
    anchor: "center",
    rotate(-90deg, reflow: true, axis-title[Temperature [°C]]),
  )

  // 面板标号
  panel-label(34.5, 30.5, "(a)")
  panel-label(560, 30.5, "(b)")
})
