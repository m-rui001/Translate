// =====================================================================
// 图 3.7 —— 癸烷（decane）/ 丁醇（butanol）/ DMF 三元液液平衡相图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_7.png（581×551 px）
//
// 等边三元相图：三条边刻度 0.1，灰色虚线网格；绿色闭合双节线（binodal），
// 两条黑色系线（tie lines）连接两相端点，灰色三角形为实验数据点。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x,y) 换算到厘米画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 581
#let H = 551
#let u = 14 / W // 14 cm 宽
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色（取自原图）
// ---------------------------------------------------------------------
#let c-ink   = rgb("#1A1A1A")
#let c-grid  = rgb("#BFC1C3") // 灰色虚线网格
#let c-green = rgb("#7DC242") // 双节线（绿色）
#let c-mk    = rgb("#C4C5C7") // 三角形数据点填充
#let c-white = white

// ---------------------------------------------------------------------
// 三角形几何常量（原图像素）
// ---------------------------------------------------------------------
#let tx_ = 283.0  // 顶点（顶部）
#let ty_ = 52.0
#let lx_ = 47.0   // 左下角
#let ly_ = 458.0
#let rx_ = 513.0  // 右下角

// 重心坐标 → 像素坐标：t 为顶点组分分数，r 为右下角组分分数（t+r ≤ 1）
#let tri(t, r) = (lx_ + t * (tx_ - lx_) + r * (rx_ - lx_), ly_ + t * (ty_ - ly_))

// Catmull-Rom 样条（平滑控制点）
#let smooth(pts, closed: false, n: 10) = {
  let m = pts.len()
  let get(i) = {
    let k = calc.rem(i, m)
    if k < 0 { k += m }
    pts.at(k)
  }
  let out = ()
  let segs = if closed { m } else { m - 1 }
  for i in range(segs) {
    let p0 = if closed or i > 0 { get(i - 1) } else { get(i) }
    let p1 = get(i)
    let p2 = get(i + 1)
    let p3 = if closed or i + 2 < m { get(i + 2) } else { get(i + 1) }
    for j in range(n) {
      let t = j / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  if not closed { out.push(pts.last()) }
  out
}

// 灰色三角形数据点（顶点朝上，高约 17 px）
#let tri-mk(x, y, s: 8.5) = {
  draw.line(
    P(x, y - s), P(x + s * 0.95, y + s * 0.72), P(x - s * 0.95, y + s * 0.72),
    close: true,
    fill: c-mk,
    stroke: stroke(paint: c-ink, thickness: 1.1pt),
  )
}

// 虚线：沿两点连线按 dash/gap 画短段
#let dashed(p0, p1, col, th: 0.8pt, dash: 9, gap: 6) = {
  let dx = p1.at(0) - p0.at(0)
  let dy = p1.at(1) - p0.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let n = int(len / (dash + gap)) + 1
  for i in range(n) {
    let t0 = i * (dash + gap) / len
    let t1 = calc.min((i * (dash + gap) + dash) / len, 1)
    if t0 < 1 {
      draw.line(
        P(p0.at(0) + dx * t0, p0.at(1) + dy * t0),
        P(p0.at(0) + dx * t1, p0.at(1) + dy * t1),
        stroke: stroke(paint: col, thickness: th),
      )
    }
  }
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 灰色虚线网格（步长 0.1，三方向） ----------
  for k in range(1, 10) {
    let f = k / 10
    // t = f（平行于底边）
    dashed(tri(f, 0), tri(f, 1 - f), c-grid)
    // r = f（平行于左边）
    dashed(tri(0, f), tri(1 - f, f), c-grid)
    // t + r = 1 - f（平行于右边）
    dashed(tri(0, 1 - f), tri(1 - f, 0), c-grid)
  }

  // ---------- 三角形边框 ----------
  draw.line(P(lx_, ly_), P(rx_, ly_), P(tx_, ty_), close: true, stroke: stroke(paint: c-ink, thickness: 1.4pt))

  // ---------- 边上刻度短线（每 0.1） ----------
  for k in range(1, 10) {
    let f = k / 10
    // 底边（竖直短线）
    let p = tri(0, f)
    draw.line(P(p.at(0), ly_ - 5), P(p.at(0), ly_ + 5), stroke: stroke(paint: c-ink, thickness: 1.0pt))
    // 左边（垂直于左边的短线）
    let q = tri(1 - f, 0)
    draw.line(P(q.at(0) - 4.3, q.at(1) - 2.5), P(q.at(0) + 4.3, q.at(1) + 2.5), stroke: stroke(paint: c-ink, thickness: 1.0pt))
    // 右边（垂直于右边的短线）
    let s = tri(1 - f, f)
    draw.line(P(s.at(0) - 4.3, s.at(1) + 2.5), P(s.at(0) + 4.3, s.at(1) - 2.5), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  }

  // ---------- 刻度数字 ----------
  let vals = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  for k in range(0, 6) {
    let f = k / 5
    // 左边：decane 分数（0.0 在顶点，1.0 在左下角）
    let pl = tri(1 - f, 0)
    draw.content(P(pl.at(0) - 22, pl.at(1) - 22), text(size: 14pt)[#vals.at(k)], anchor: "center")
    // 右边：butanol 分数（1.0 在顶点，0.0 在右下角）
    let pr = tri(1 - f, f)
    draw.content(P(pr.at(0) + 22, pr.at(1) - 8), text(size: 14pt)[#vals.at(5 - k)], anchor: "center")
    // 底边：DMF 分数（0.0 在左下，1.0 在右下）
    let pb = tri(0, f)
    draw.content(P(pb.at(0), ly_ + 20), text(size: 14pt)[#vals.at(k)], anchor: "center")
  }

  // ---------- 轴标题 ----------
  draw.content(
    P(97, 228),
    rotate(-60deg, text(size: 14.5pt)[x#sub[decane]]),
    anchor: "center",
  )
  draw.content(
    P(466, 228),
    rotate(60deg, text(size: 14.5pt)[x#sub[butanol]]),
    anchor: "center",
  )
  draw.content(P(283, 518), text(size: 14.5pt)[x#sub[DMF]], anchor: "center")

  // ---------- 绿色双节线：一条闭合包络（大环） ----------
  // 说明：上支自左端 (133,403) 经顶部 (275,325) 向右下延伸至 (498,448)；
  //       下支自 (498,448) 沿底部缓弯回到 (89,436)，再连回左端 (133,403)。
  let binodal = (
    // 上支：左端 → 顶部 → 右下
    (133, 403), (160, 378), (190, 357), (230, 338), (270, 326),
    (310, 328), (345, 338), (385, 350), (411, 352), (438, 368),
    (458, 388), (474, 412), (489, 432), (498, 448),
    // 下支：右下 → 底部缓弯 → 左下
    (486, 431), (464, 419), (420, 418), (350, 420), (280, 423),
    (210, 427), (150, 431), (105, 437), (89, 437),
    // 左侧短连边：回到左端
    (110, 420), (133, 403),
  )
  // 上支与下支分别平滑（支点处折角更贴合原图的尖角轮廓）
  let upper = (
    (133, 403), (160, 378), (190, 357), (230, 338), (270, 326),
    (310, 328), (345, 338), (385, 350), (411, 352), (438, 368),
    (458, 388), (474, 412), (489, 432), (498, 448),
  )
  let inner = (
    (133, 403), (180, 380), (230, 365), (290, 354), (345, 349),
    (380, 350), (411, 352),
  )
  let lower = (
    (89, 437), (105, 437), (150, 431), (210, 427), (280, 423),
    (350, 420), (420, 418), (464, 419), (486, 431), (498, 448),
  )
  let gstroke = stroke(paint: c-green, thickness: 1.4pt)
  draw.line(..smooth(upper).map(p => P(p.at(0), p.at(1))), stroke: gstroke)
  draw.line(..smooth(inner).map(p => P(p.at(0), p.at(1))), stroke: gstroke)
  draw.line(..smooth(lower).map(p => P(p.at(0), p.at(1))), stroke: gstroke)
  // 左侧短连边
  draw.line(P(89, 437), P(105, 424), P(133, 403), stroke: gstroke)

  // ---------- 黑色系线（tie lines） ----------
  draw.line(P(174, 381), P(411, 352), stroke: stroke(paint: c-ink, thickness: 1.3pt))
  draw.line(P(100, 437), P(475, 416), stroke: stroke(paint: c-ink, thickness: 1.3pt))

  // ---------- 灰色三角形数据点 ----------
  for (x, y) in (
    (86, 455), (102.5, 432.5), (109, 425), (115, 416), (121, 412), (129, 401),
    (177.5, 385), (259, 342.5), (279, 338.5), (337.5, 330), (351, 327.5),
    (411, 351), (444, 372.5), (459, 386), (464, 399), (475, 415), (500, 445),
  ) { tri-mk(x, y) }
})
