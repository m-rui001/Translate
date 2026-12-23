// =====================================================================
// 图 2.9 —— 温度-组成（T–γ）相图与对应的三组分相三角、试管相态示意
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_2_9.png（766×531 px）
//
// 左侧：T–γ 相图（纵轴温度 T、横轴组成 γ），含双节线环区、三相区与五支试管图标；
// 右侧：三幅三组分三角形（A-B-C）与右侧的三支试管图标（B^em / ME / A^ex）。
// 所有坐标沿用原图像素（左上原点，y 向下），由 P(x,y) 换算到厘米画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 766
#let H = 531
#let u = 17 / W // 17 cm 宽
#set page(width: 17cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-yel  = rgb("#FDBE2E") // 油相 / B-rich 相（黄色）
#let c-blu  = rgb("#1BB3E6") // 水相 / A-rich 相（蓝色）
#let c-gry  = rgb("#B0B0B0") // 微乳相 ME（灰色）
#let c-ink  = rgb("#1A1A1A") // 轴线、轮廓与文字
#let c-dot  = rgb("#1BB3E6") // 黄底上的蓝点
#let c-dot2 = rgb("#FDBE2E") // 蓝底上的黄点

// 轮廓线样式
#let s-line = stroke(paint: c-ink, thickness: 0.9pt)

// ---------------------------------------------------------------------
// 试管图标 helper
// ---------------------------------------------------------------------
// 竖直圆底试管：`cx` 中心 x，`y0` 管口，`y1` 管底顶点，`hw` 半宽（固定 14）
//   layers: ((颜色, y起, y止), ...)，最底层自动补圆底
//   dots: ((颜色, y起, y止, x偏置), ...) 为离散小圆点区域
#let vial(cx, y0, y1, layers, dots: (), hw: 14, yround: 14) = {
  // 内部各液层
  for (col, a, b) in layers {
    draw.rect(P(cx - hw, a), P(cx + hw, b), fill: col, stroke: none)
  }
  // 最底层圆底填充
  let last-col = layers.last().at(0)
  draw.arc(
    P(cx - hw, y1 - yround),
    start: 180deg, stop: 360deg,
    radius: (hw * u, yround * u),
    fill: last-col, stroke: none,
  )
  // 离散小圆点（乳液滴）
  for (col, a, b, off) in dots {
    let row = 0
    let y = a + 4
    while y < b - 2 {
      let x = cx - hw + 4 + if calc.odd(row) { 3.5 } else { 0 }
      while x < cx + hw - 2 {
        draw.circle(P(x + off, y), radius: 1.5 * u, fill: col, stroke: none)
        x += 7
      }
      y += 6.5
      row += 1
    }
  }
  // 黑色轮廓：两条直壁 + 圆底
  draw.line(P(cx - hw, y0), P(cx - hw, y1 - yround), stroke: s-line)
  draw.line(P(cx + hw, y0), P(cx + hw, y1 - yround), stroke: s-line)
  draw.arc(
    P(cx - hw, y1 - yround),
    start: 180deg, stop: 360deg,
    radius: (hw * u, yround * u),
    stroke: s-line,
  )
}

// 由液面分割的单层/双层/三层试管简写（无圆点的普通分层）
//   specs: ((颜色, 起始y), ...) 各层按顺序至管底
#let simple-vial(cx, y0, y1, specs) = {
  let layers = ()
  for (i, (col, ya)) in specs.enumerate() {
    let yb = if i + 1 < specs.len() { specs.at(i + 1).at(1) } else { y1 }
    layers.push((col, ya, yb))
  }
  vial(cx, y0, y1, layers)
}

// 带点乳液试管简写：`specs` 中每层为 (颜色, 起始y, 点颜色或 none)
#let dotted-vial(cx, y0, y1, specs) = {
  let layers = ()
  let dots = ()
  for (i, (col, ya, dcol)) in specs.enumerate() {
    let yb = if i + 1 < specs.len() { specs.at(i + 1).at(1) } else { y1 }
    layers.push((col, ya, yb))
    if dcol != none {
      dots.push((dcol, ya, yb, 0))
    }
  }
  vial(cx, y0, y1, layers, dots: dots)
}

// Catmull-Rom 样条：把折线控制点 `pts`（(x,y) 数组）平滑成密集点列，
//   closed 为真时首尾闭合；每个控制点间隔细分为 `n` 段。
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
      let x = 0.5 * ((2 * p1.at(0)) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * ((2 * p1.at(1)) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  if not closed { out.push(pts.last()) }
  out
}

// 采样点列 → 画布坐标折线
#let draw-curve(pts, closed: false, n: 10, sw: 0.9pt) = {
  let sp = smooth(pts, closed: closed, n: n)
  draw.line(..sp.map(p => P(p.at(0), p.at(1))), close: closed, stroke: stroke(paint: c-ink, thickness: sw))
}

// 三组分三角形：顶点 A(左下)、B(右下)、C(顶)，黑色边框
#let tri(ax, ay, bx, by, cx, cy) = {
  draw.line(P(ax, ay), P(bx, by), P(cx, cy), close: true, stroke: stroke(paint: c-ink, thickness: 0.9pt))
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 左侧：T–γ 相图 =====================
  let ox = 48   // 坐标原点 x
  let oy = 467  // 坐标原点 y（横轴）
  // 坐标轴与箭头
  draw.line(P(ox, oy), P(ox, 52), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  draw.line(P(ox, 40), P(ox - 5, 55), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  draw.line(P(ox, 40), P(ox + 5, 55), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  draw.line(P(ox, oy), P(458, oy), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  draw.line(P(470, oy), P(455, oy - 5), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  draw.line(P(470, oy), P(455, oy + 5), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  // 轴标签
  draw.content(P(18, 30), text(size: 11pt)[T], anchor: "center")
  draw.content(P(486, 480), text(size: 12pt)[γ], anchor: "center")

  // 温度刻度：Tu（上临界）、T~（中部）、Tl（下临界）
  draw.content(P(18, 165), text(size: 10pt)[T#sub[u]], anchor: "center")
  draw.content(P(22, 276), text(size: 10pt)[T̃], anchor: "center")
  draw.content(P(18, 366), text(size: 10pt)[T#sub[l]], anchor: "center")

  // 三条水平/竖直虚线参考线
  let dash-h(y, x0, x1) = {
    let x = x0
    while x < x1 {
      draw.line(P(x, y), P(calc.min(x + 5, x1), y), stroke: stroke(paint: c-ink, thickness: 0.7pt))
      x += 8
    }
  }
  let dash-v(x, y0, y1) = {
    let y = y0
    while y < y1 {
      draw.line(P(x, y), P(x, calc.min(y + 5, y1)), stroke: stroke(paint: c-ink, thickness: 0.7pt))
      y += 8
    }
  }
  dash-h(168, ox, 130)  // Tu 水平虚线
  dash-h(362, ox, 96)   // Tl 水平虚线
  dash-v(92, 278, oy)   // γ0 竖直虚线
  dash-v(300, 245, oy)  // γ~ 竖直虚线
  draw.content(P(92, 488), text(size: 10pt)[γ#sub[0]], anchor: "center")
  draw.content(P(300, 488), text(size: 10pt)[γ̃], anchor: "center")

  // 双节线（binodal）闭合环：左端切于 γ0 线，右端汇聚于三相点 (300,274)
  let binodal-pipe = (
    (300, 274), (282, 226), (252, 188), (212, 169), (165, 168),
    (125, 190), (98, 235), (92, 274), (100, 315), (125, 350),
    (165, 368), (215, 366), (255, 340), (283, 305),
  )
  draw-curve(binodal-pipe, closed: true, n: 12)

  // 三相区标志：实心黑点 + 向右张开的两条直线（分别指向上、下两支）
  draw.circle(P(300, 274), radius: 3.6 * u, fill: c-ink, stroke: none)
  draw.line(P(300, 274), P(412, 100), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(300, 274), P(407, 424), stroke: stroke(paint: c-ink, thickness: 0.9pt))

  // 区域数字标注（1、3、带横线的 2）
  let two-bar(x, y) = {
    draw.content(P(x, y), text(size: 12pt)[2], anchor: "center")
    draw.line(P(x - 5, y - 10), P(x + 5, y - 10), stroke: stroke(paint: c-ink, thickness: 0.8pt))
  }
  draw.content(P(390, 270), text(size: 12pt)[1], anchor: "center")
  draw.content(P(190, 274), text(size: 12pt)[3], anchor: "center")
  two-bar(190, 95)
  two-bar(190, 384)

  // ---------- 上排试管（T > Tu 单相区，5 支） ----------
  // 管口 y=70，管底 y=152
  simple-vial(68, 70, 152, ((c-yel, 70), (c-blu, 112)))
  dotted-vial(126, 70, 152, ((c-yel, 70, c-dot), (c-blu, 112, c-dot)))
  dotted-vial(246, 70, 152, ((c-yel, 70, c-dot), (c-blu, 120, none)))
  dotted-vial(356, 70, 152, ((c-yel, 70, c-dot), (c-blu, 128, none)))
  dotted-vial(441, 70, 152, ((c-yel, 70, c-dot),))

  // ---------- 中排试管（两相/三相区，4 支） ----------
  // 管口 y=224，管底 y=308
  simple-vial(68, 224, 308, ((c-yel, 224), (c-blu, 266)))
  simple-vial(126, 224, 308, ((c-yel, 224), (c-gry, 266), (c-blu, 284)))
  simple-vial(246, 224, 308, ((c-yel, 224), (c-gry, 245), (c-blu, 300)))
  vial(356, 224, 308, ((c-gry, 224, 308),))

  // ---------- 下排试管（T < Tl 两相区，5 支） ----------
  // 管口 y=383，管底 y=468
  simple-vial(68, 383, 468, ((c-yel, 383), (c-blu, 425)))
  dotted-vial(126, 383, 468, ((c-yel, 383, none), (c-blu, 410, c-dot2)))
  dotted-vial(246, 383, 468, ((c-yel, 383, none), (c-blu, 416, c-dot2)))
  dotted-vial(356, 383, 468, ((c-yel, 383, none), (c-blu, 432, c-dot2)))
  dotted-vial(441, 383, 468, ((c-blu, 383, c-dot2),))

  // ===================== 右侧：三组分三角形与试管 =====================

  // ---------- 上方三角形：单相 + 两相穹顶（A-rich / B-rich） ----------
  {
    let A = (511, 145)
    let B = (636, 145)
    let C = (573, 19)
    tri(..A, ..B, ..C)
    // 三角形内双节线穹顶：从左底角 A 拱起，在 (570,88) 达峰，落回右底角 B
    let dome1 = (
      (513, 144), (520, 126), (533, 107), (550, 93), (570, 87),
      (592, 92), (609, 106), (623, 126), (634, 144),
    )
    draw-curve(dome1, n: 8, sw: 0.8pt)
    // 系线（tie lines）：自 A 点向穹顶右侧扇形展开
    for i in range(4) {
      let t = i / 3
      let ex = 586 + t * 45
      let ey = 95 + t * 44
      draw.line(P(512, 143), P(ex, ey), stroke: stroke(paint: c-ink, thickness: 0.55pt))
    }
    // 穹顶左支上的实心黑点（临界/组成点）
    draw.circle(P(547, 105), radius: 2.6 * u, fill: c-ink, stroke: none)
    // 标注
    draw.content(P(573, 74), text(size: 10pt)[1], anchor: "center")
    draw.content(P(578, 118), text(size: 9.5pt)[2], anchor: "center")
    draw.line(P(573, 110), P(583, 110), stroke: stroke(paint: c-ink, thickness: 0.7pt))
    // 顶点标签
    draw.content(P(511, 158), text(size: 10pt)[A], anchor: "center")
    draw.content(P(641, 158), text(size: 10pt)[B], anchor: "center")
    draw.content(P(573, 12), text(size: 10pt)[C], anchor: "center")
    // 右侧试管：上为黄色带蓝点（B^em），下为蓝色（A^ex）
    dotted-vial(695, 38, 146, ((c-yel, 38, c-dot), (c-blu, 98, none)))
    draw.content(P(718, 62), text(size: 10pt)[B#super[em]], anchor: "west")
    draw.content(P(718, 120), text(size: 10pt)[A#super[ex]], anchor: "west")
  }

  // ---------- 中间三角形：三相区（2–3–2 水平分层） ----------
  {
    let A = (510, 321)
    let B = (637, 321)
    let C = (573, 195)
    tri(..A, ..B, ..C)
    // 两个相互交叠的拱形（左右两相穹顶）
    let arch-l = (
      (511, 320), (514, 304), (525, 291), (543, 285), (560, 291),
      (572, 303), (580, 314), (583, 320),
    )
    let arch-r = (
      (636, 320), (633, 305), (622, 292), (604, 286), (588, 292),
      (576, 303), (568, 314), (565, 320),
    )
    draw-curve(arch-l, n: 8, sw: 0.65pt)
    draw-curve(arch-r, n: 8, sw: 0.65pt)
    // 底部一组密集水平系线
    for i in range(5) {
      let y = 306 + i * 3.5
      let half = 60 - i * 4
      draw.line(P(573 - half, y), P(573 + half, y), stroke: stroke(paint: c-ink, thickness: 0.55pt))
    }
    // 标注
    draw.content(P(573, 244), text(size: 10pt)[1], anchor: "center")
    draw.content(P(522, 288), text(size: 9.5pt)[2], anchor: "center")
    draw.content(P(624, 288), text(size: 9.5pt)[2], anchor: "center")
    draw.content(P(573, 292), text(size: 9.5pt)[3], anchor: "center")
    draw.content(P(573, 305), text(size: 9.5pt)[2], anchor: "center")
    draw.line(P(568, 311), P(578, 311), stroke: stroke(paint: c-ink, thickness: 0.7pt))
    draw.content(P(510, 334), text(size: 10pt)[A], anchor: "center")
    draw.content(P(642, 334), text(size: 10pt)[B], anchor: "center")
    draw.content(P(573, 188), text(size: 10pt)[C], anchor: "center")
    // 右侧试管：黄色（贝克斯）/ 灰色 ME / 蓝色 A^ex
    simple-vial(695, 207, 311, ((c-yel, 207), (c-gry, 237), (c-blu, 278)))
    draw.content(P(718, 217), text(size: 10pt)[贝克斯], anchor: "west")
    draw.content(P(718, 260), text(size: 10pt)[ME], anchor: "west")
    draw.content(P(718, 300), text(size: 10pt)[A#super[ex]], anchor: "west")
  }

  // ---------- 下方三角形：两相穹顶（蓝 A^ex 相 + 黄点乳液） ----------
  {
    let A = (511, 481)
    let B = (637, 481)
    let C = (574, 358)
    tri(..A, ..B, ..C)
    // 穹顶：自 A 角附近拱起，峰在 (574, 405)，落到 B 角
    let dome3 = (
      (516, 481), (526, 462), (541, 442), (558, 423), (574, 407),
      (591, 402), (606, 412), (620, 431), (631, 456), (636, 481),
    )
    draw-curve(dome3, n: 8, sw: 0.8pt)
    // 系线：自 B 点向穹顶左侧扇形展开
    for i in range(4) {
      let t = i / 3
      let ex = 560 - t * 40
      let ey = 410 + t * 40
      draw.line(P(634, 479), P(ex, ey), stroke: stroke(paint: c-ink, thickness: 0.55pt))
    }
    draw.circle(P(601, 421), radius: 2.4 * u, fill: c-ink, stroke: none)
    draw.content(P(574, 418), text(size: 10pt)[1], anchor: "center")
    draw.content(P(578, 452), text(size: 9.5pt)[2], anchor: "center")
    draw.line(P(573, 444), P(583, 444), stroke: stroke(paint: c-ink, thickness: 0.7pt))
    draw.content(P(511, 494), text(size: 10pt)[A], anchor: "center")
    draw.content(P(642, 494), text(size: 10pt)[B], anchor: "center")
    draw.content(P(574, 351), text(size: 10pt)[C], anchor: "center")
    // 右侧试管：黄色 B^em / 蓝色带黄点 A^ex
    dotted-vial(695, 361, 469, ((c-yel, 361, none), (c-blu, 410, c-dot2)))
    draw.content(P(718, 384), text(size: 10pt)[B#super[em]], anchor: "west")
    draw.content(P(718, 446), text(size: 10pt)[A#super[ex]], anchor: "west")
  }
})
