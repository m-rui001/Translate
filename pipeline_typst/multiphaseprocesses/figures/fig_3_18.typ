// =====================================================================
// 图 3.18 —— 十六烷（Hexadecane）/ 乙醇（Ethanol）/ 水 三元体系的液液平衡相图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_18.png（766×544 px）
//
// 内容：等边三角形三元相图（三条边均标 w / g g⁻¹，步长 0.1 网格），
//       黑色双节线（binodal curve）、浅灰菱形/深灰三角形实验点，
//       以及两条通向纯组分顶点的虚线系线。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x,y) 换算到厘米画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 766
#let H = 544
#let u = 17 / W // 17 cm 宽
#set page(width: 17cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.1pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 配色（取自原图）
// ---------------------------------------------------------------------
#let c-ink   = rgb("#221F20") // 边框与双节线
#let c-grid  = rgb("#BDBFC0") // 三角网格细线
#let c-mk    = rgb("#939597") // 菱形/三角形数据点填充
#let c-white = white

// ---------------------------------------------------------------------
// 三角形几何常量（原图像素）
// ---------------------------------------------------------------------
#let ax = 411.5
#let ay = 51     // 顶点（top）
#let by = 446    // 底边 y
#let lx = 184    // 底边左端点（Hexadecane 角）
#let rx = 639    // 底边右端点（Ethanol 角）

// 重心坐标 → 像素坐标：t 为顶点组分分数（0~1），r 为右角组分分数（0~1-t）
//   x = 左角 + t·(顶−左) + r·(右−左)；y = 底 + t·(顶−底)
#let tri-pt(t, r) = (lx + t * (ax - lx) + r * (rx - lx), by + t * (ay - by))

// Catmull-Rom 样条（把控制点平滑为密集点列）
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
      out.push((x * u, -y * u))
    }
  }
  out.push((pts.last().at(0) * u, -pts.last().at(1) * u))
  out
}

// 菱形数据点（边长约 12 px 的旋转正方形）
#let diamond(x, y, s: 7) = {
  draw.line(
    P(x, y - s), P(x + s, y), P(x, y + s), P(x - s, y),
    close: true, fill: c-mk, stroke: stroke(paint: c-ink, thickness: 0.9pt),
  )
}

// 三角形数据点（高约 18 px 的等边三角）
#let tri-mk(x, y, s: 9) = {
  draw.line(
    P(x, y - s), P(x + s * 0.95, y + s * 0.72), P(x - s * 0.95, y + s * 0.72),
    close: true, fill: c-mk, stroke: stroke(paint: c-ink, thickness: 0.9pt),
  )
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 三角形内部浅灰网格（步长 0.1） ----------
  let grid-stroke = stroke(paint: c-grid, thickness: 0.8pt)
  for k in range(1, 10) {
    let f = k / 10
    // 平行于底边：t = f 的线，r 从 0 到 1-f
    draw.line(P(..tri-pt(f, 0)), P(..tri-pt(f, 1 - f)), stroke: grid-stroke)
    // 平行于左边：r = f 的线，t 从 0 到 1-f
    draw.line(P(..tri-pt(0, f)), P(..tri-pt(1 - f, f)), stroke: grid-stroke)
    // 平行于右边：左角分数 = f，即 t + r = 1 - f → 从 (0, 1-f) 到 (1-f, 0)
    draw.line(P(..tri-pt(0, 1 - f)), P(..tri-pt(1 - f, 0)), stroke: grid-stroke)
  }

  // ---------- 三角形黑色边框 ----------
  draw.line(
    P(lx, by), P(rx, by), P(ax, ay),
    close: true, stroke: stroke(paint: c-ink, thickness: 1.2pt),
  )

  // ---------- 三条边上的刻度短线（每 0.1） ----------
  let tick = 5 // 刻度短线半长
  for k in range(1, 10) {
    let f = k / 10
    // 底边上的竖直刻度
    let bx = lx + f * (rx - lx)
    draw.line(P(bx, by - tick), P(bx, by + tick), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    // 左边（Hexadecane 侧）：垂直于左边沿的刻度
    let p = tri-pt(f, 0)
    draw.line(P(p.at(0) - tick * 0.866, p.at(1) - tick * 0.5), P(p.at(0) + tick * 0.866, p.at(1) + tick * 0.5), stroke: stroke(paint: c-ink, thickness: 0.9pt))
    // 右边（Ethanol/水侧）：垂直于右边沿的刻度
    let q = tri-pt(f, 1 - f)
    draw.line(P(q.at(0) - tick * 0.866, q.at(1) + tick * 0.5), P(q.at(0) + tick * 0.866, q.at(1) - tick * 0.5), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  }

  // ---------- 刻度数字 ----------
  // 刻度数字文本（0.0 ~ 1.0，步长 0.2）
  let vals = ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0")
  // 左边：Hexadecane 分数（0.0 在顶点，1.0 在左下角），沿边旋转 −60°
  draw.content(P(ax - 24, ay - 26), text(size: 8.87pt)[0.0], anchor: "center")
  for k in range(1, 6) {
    let f = k / 5
    // 左边上 Hexadecane 分数 = 1 − t，故取 t = 1 − f
    let p = tri-pt(1 - f, 0)
    draw.content(
      P(p.at(0) - 30, p.at(1) - 18),
      text(size: 8.87pt)[#vals.at(k)],
      anchor: "center",
    )
  }
  // 右边：1.0 在顶点，0.0 在右下角
  draw.content(P(ax + 34, ay - 2), text(size: 8.87pt)[1.0], anchor: "center")
  for k in range(1, 6) {
    let f = 1 - k / 5
    let p = tri-pt(f, 1 - f)
    draw.content(
      P(p.at(0) + 34, p.at(1) - 2),
      text(size: 8.87pt)[#vals.at(5 - k)],
      anchor: "center",
    )
  }
  for k in range(0, 6) {
    let f = k / 5
    let bx = lx + f * (rx - lx)
    draw.content(P(bx, by + 27), text(size: 8.87pt)[#vals.at(k)], anchor: "center")
  }
  // 三边轴标题（w / g g⁻¹）
  draw.content(P(232, 214), rotate(-60deg, text(size: 9.43pt)[w / g g#super[−1]]), anchor: "center")
  draw.content(P(590, 212), rotate(60deg, text(size: 9.43pt)[w / g g#super[−1]]), anchor: "center")
  draw.content(P(405, 518), text(size: 9.43pt)[w / g g#super[−1]], anchor: "center")
  // 两个底角组分名
  draw.content(P(86, 492), text(size: 9.98pt)[十六烷], anchor: "center")
  draw.content(P(704, 492), text(size: 9.98pt)[乙醇], anchor: "center")

  // ---------- 双节线（binodal curve）：左端在左边沿附近，右端落向右下 ----------
  let binodal = (
    (346, 208), (372, 187), (400, 171), (425, 163), (446, 159),
    (464, 159), (481, 166), (495, 180), (506, 204), (516, 240),
    (526, 282), (541, 315), (559, 346), (579, 372), (600, 397),
    (618, 418), (630, 432),
  )
  draw.line(..smooth(binodal), stroke: stroke(paint: c-ink, thickness: 1.2pt))

  // ---------- 两条通向纯组分顶点的虚线系线 ----------
  let dash-line(p0, p1) = {
    let dx = p1.at(0) - p0.at(0)
    let dy = p1.at(1) - p0.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let n = int(len / 16)
    for i in range(n) {
      let t0 = i / n
      let t1 = (i + 0.55) / n
      draw.line(
        P(p0.at(0) + dx * t0, p0.at(1) + dy * t0),
        P(p0.at(0) + dx * t1, p0.at(1) + dy * t1),
        stroke: stroke(paint: c-ink, thickness: 1.0pt),
      )
    }
  }
  // 左：双节线左端 → 左下角（纯十六烷）
  dash-line((352, 203), (lx, by))
  // 右：双节线右端 → 右下角（纯乙醇）
  dash-line((604, 396), (rx, by))

  // ---------- 实验数据点：菱形（上支/右支）与三角形（两相端点） ----------
  // 左侧富十六烷相区的两个三角形
  tri-mk(337, 204)
  tri-mk(347, 216)
  // 上支双节线上的菱形点列
  for (x, y) in (
    (365, 210), (378, 203), (390, 194), (402, 186), (414, 178),
    (428, 171), (441, 164),
  ) {
    diamond(x, y)
  }
  // 右支双节线上的菱形点列
  for (x, y) in (
    (518, 279), (531, 310), (539, 322), (547, 348), (559, 372),
    (577, 388), (590, 398),
  ) {
    diamond(x, y)
  }
  // 右侧富乙醇相区的三角形
  tri-mk(530, 344)
  tri-mk(552, 360)
  tri-mk(560, 377)
  tri-mk(595, 399)
  tri-mk(598, 417)
})
