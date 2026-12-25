// =====================================================================
// 图 5.79 —— 三个被控变量（液位、油相/水相质量分数）的
// 设定值跟踪 / 模型仿真 / 实测数据对比图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_79.png（764×1386 px）
//
// 画面由上、中、下三幅子图组成：
//   上图：Level/dm 随时间变化（SEL_u1、SEL_u2、SEL_u3 三条线及测量点）
//   中图：Massfrac./g/g —— 物流 1 出口油相 / 水相组成
//   下图：Massfrac./g/g —— 物流 2 出口油相 / 水相组成
// 每幅子图包含：白底图例框（SE 实线 / Sim 虚线 / × Meas 标记）、
// 灰色网格、黑色坐标轴与刻度、曲线及测量散点。
//
// 坐标约定：沿用原图像素值（左上角原点，y 向下），经 P(x, y) 换算为 cm 画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布比例：764 : 1386，宽 14 cm
#let u = 14 / 764
#set page(width: 14cm, height: 1386 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-ink  = rgb("#000000") // 坐标轴、黑色曲线与文字
#let c-grid = rgb("#C8C8C8") // 网格线
#let c-red  = rgb("#ED1C24") // 红色曲线（油相组成 / L_u2）
#let c-cyan = rgb("#0EAEE5") // 蓝色曲线（水相组成 / L_u3）
#let c-gray = rgb("#808080") // 灰色曲线（油相出口组成）

// 线型
#let axis-stroke = stroke(paint: c-ink, thickness: 0.9pt)
#let grid-stroke = stroke(paint: c-grid, thickness: 0.6pt)

// ---------------------------------------------------------------------
// 通用绘图辅助
// ---------------------------------------------------------------------

// 折线：pts 为像素点数组
#let poly(pts, col, lw: 1.1pt, dash: none) = {
  let st = if dash == none { stroke(paint: col, thickness: lw) } else { stroke(paint: col, thickness: lw, dash: dash) }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st)
}

// 数据点 (x, y) → 像素坐标（线性映射到绘图框）
#let mapper(x0, y0, x1, y1, ymin, ymax) = {
  (t, v) => (
    x0 + (t / 4.0) * (x1 - x0),
    y1 - ((v - ymin) / (ymax - ymin)) * (y1 - y0),
  )
}

// 曲线：在 t∈[0,4] 上均匀采样 f(t) 并连成折线
#let curve(x0, y0, x1, y1, ymin, ymax, f, col, dashed: false) = {
  let M = mapper(x0, y0, x1, y1, ymin, ymax)
  let pts = ()
  for i in range(0, 81) {
    let t = 4.0 * i / 80
    pts.push(M(t, f(t)))
  }
  if dashed {
    poly(pts, col, lw: 1.0pt, dash: (4pt, 3pt))
  } else {
    poly(pts, col, lw: 1.1pt)
  }
}

// 测量点：以小叉号“×”标出
#let cross(pt, col, r: 3.6) = {
  let (x, y) = pt
  let st = stroke(paint: col, thickness: 1.0pt)
  draw.line(P(x - r, y - r), P(x + r, y + r), stroke: st)
  draw.line(P(x - r, y + r), P(x + r, y - r), stroke: st)
}

// 确定性“量测噪声”函数（避免随机数，保证每次编译结果一致）
#let nz(i) = calc.sin(i * 1.9) * 0.6 + calc.sin(i * 0.7 + 1.3) * 0.4

// 坐标框（网格 + 坐标轴 + 刻度 + 标签）
//   yticks: 刻度值数组（自下而上），yfmt: 刻度标签格式函数
#let axes(x0, y0, x1, y1, ymin, ymax, yticks, yfmt, ylabel, ylabel-pos, xlabel-pos) = {
  // 网格：时间轴每 0.5 h 一条竖线；纵轴每条刻度一条横线
  for k in range(0, 9) {
    let xt = x0 + (x1 - x0) * k / 8
    draw.line(P(xt, y0), P(xt, y1), stroke: grid-stroke)
  }
  for v in yticks {
    let yt = y1 - ((v - ymin) / (ymax - ymin)) * (y1 - y0)
    draw.line(P(x0, yt), P(x1, yt), stroke: grid-stroke)
  }
  // 坐标框（黑色）
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: axis-stroke)
  // 纵轴刻度线（向内）与刻度标签
  for v in yticks {
    let yt = y1 - ((v - ymin) / (ymax - ymin)) * (y1 - y0)
    draw.line(P(x0, yt), P(x0 + 5, yt), stroke: axis-stroke)
    draw.line(P(x1, yt), P(x1 - 5, yt), stroke: axis-stroke)
    draw.content(P(x0 - 5, yt), text(size: 9.8pt, fill: c-ink, yfmt(v)), anchor: "east")
  }
  // 横轴刻度线（向内）与刻度标签（0.0 ~ 4.0，步长 0.5）
  for k in range(0, 9) {
    let xt = x0 + (x1 - x0) * k / 8
    draw.line(P(xt, y1), P(xt, y1 - 5), stroke: axis-stroke)
    draw.line(P(xt, y0), P(xt, y0 + 5), stroke: axis-stroke)
    draw.content(P(xt, y1 + 8), text(size: 9.8pt, fill: c-ink,
    if calc.even(k) { str(k / 2) + ".0" } else { str(calc.floor(k / 2)) + ".5" }), anchor: "north")
  }
  // 坐标轴名称
  draw.content(P(ylabel-pos.at(0), ylabel-pos.at(1)), rotate(-90deg, text(size: 10.5pt, fill: c-ink, ylabel)), anchor: "center")
  draw.content(P(xlabel-pos.at(0), xlabel-pos.at(1)), text(size: 10.5pt, fill: c-ink, "时间/h"), anchor: "north")
}

// 图例：圆角白底框 + 若干行（每行 = 颜色 + 标签 + 数学符号）
//   labels: ((col, formula-func), ...)，formula-func 渲染该行的物理量符号
//   geo: (x0, x1, y0, y1, rows-y, col1-line, col1-text, col2-line, col2-text, crossx, meas-text)
#let legend(geo, rows) = {
  let (lx0, lx1, ly0, ly1) = (geo.lx0, geo.lx1, geo.ly0, geo.ly1)
  // 圆角矩形
  draw.rect(P(lx0, ly0), P(lx1, ly1), fill: white, stroke: stroke(paint: c-ink, thickness: 0.8pt), radius: 4 * u)
  for (i, (col, sym)) in rows.enumerate() {
    let ry = geo.rows.at(i)
    // 第 1 列：SE 实线
    draw.line(P(geo.c1line.at(0), ry), P(geo.c1line.at(1), ry), stroke: stroke(paint: col, thickness: 1.1pt))
    draw.content(P(geo.c1text, ry), text(size: 9.3pt, fill: c-ink)[SE #h(0.2em) #sym], anchor: "west")
    // 第 2 列：Sim 虚线
    draw.line(P(geo.c2line.at(0), ry), P(geo.c2line.at(1), ry), stroke: stroke(paint: col, thickness: 1.0pt, dash: (4pt, 3pt)))
    draw.content(P(geo.c2text, ry), text(size: 9.3pt, fill: c-ink)[Sim #h(0.2em) #sym], anchor: "west")
    // 第 3 列：Meas 标记 + 文字
    cross((geo.crossx + 6, ry), col, r: 4.0)
    draw.content(P(geo.crossx + 14, ry), text(size: 9.3pt, fill: c-ink)[Meas #h(0.2em) #sym], anchor: "west")
  }
}

// ---------------------------------------------------------------------
// 物理量符号（斜体衬线体，与原图公式一致）
// ---------------------------------------------------------------------
#let sym-L(idx) = $L_(u #idx)$
#let sym-w-s8(idx) = $w_(s 8, i #idx)$
#let sym-w-oil(idx) = $w_(i #idx)^(O i l)$

// =====================================================================
// 子图 1：液位 Level/dm
// =====================================================================
#let top-series = (
  // (颜色, 设定值函数, 仿真函数, 测量缺失/异常点表)
  (c-ink, t => 2.335 - 0.010 * t, t => 2.345 - 0.010 * t, (
    (0.55, 1.16), (0.65, 1.20), (0.75, 1.17), (0.85, 1.22), (0.95, 1.16), (1.05, 1.21),
    (1.45, 2.16), (2.05, 2.21), (2.55, 2.20), (3.05, 2.26),
  ), 0.055),
  (c-red, t => 2.507 - 0.0005 * t, t => 2.512 - 0.0005 * t, (
    (0.15, 2.60), (0.55, 2.40), (1.55, 2.39), (2.05, 2.74), (2.55, 2.42), (3.45, 2.42),
  ), 0.055),
  (c-cyan, t => 2.633 + 0.0008 * t, t => 2.636 + 0.0008 * t, (
    (0.35, 2.74), (1.15, 2.72), (1.55, 2.55), (2.55, 2.85), (3.05, 2.80), (3.45, 2.72),
  ), 0.055),
)

#let draw-top() = {
  let (x0, y0, x1, y1) = (104, 113.5, 719, 383.5)
  let (ymin, ymax) = (1.0, 3.0)
  let yticks = (1.0, 1.5, 2.0, 2.5, 3.0)
  axes(x0, y0, x1, y1, ymin, ymax, yticks, v => str(v), "液位/dm", (62, 248), (411.5, 430))
  let M = mapper(x0, y0, x1, y1, ymin, ymax)
  for (col, se-f, sim-f, outliers, amp) in top-series {
    curve(x0, y0, x1, y1, ymin, ymax, sim-f, col, dashed: true)
    curve(x0, y0, x1, y1, ymin, ymax, se-f, col)
    // 测量点：每 0.1 h 一个（从 0.05 h 起），叠加确定性噪声与异常点
    for i in range(0, 40) {
      let t = 0.05 + i * 0.1
      let v = se-f(t) + amp * nz(i)
      for (ot, ov) in outliers {
        if calc.abs(t - ot) < 0.03 { v = ov }
      }
      cross(M(t, v), col)
    }
  }
  // 图例（3 行）
  let geo = (
    lx0: 236.5, lx1: 587.5, ly0: 12.5, ly1: 105.5,
    rows: (30, 62, 94),
    c1line: (243, 281), c1text: 286,
    c2line: (356, 397), c2text: 402,
    crossx: 472,
  )
  legend(geo, (
    (c-ink, sym-L(1)),
    (c-red, sym-L(2)),
    (c-cyan, sym-L(3)),
  ))
}

// =====================================================================
// 子图 2：物流 1 出口质量分数 Massfrac./g/g
// =====================================================================
#let mid-series = (
  // (颜色, 设定值函数, 仿真函数, 测量点（时间, 数值）数组)
  (c-ink, t => 0.343 - 0.002 * t, t => 0.343 - 0.002 * t, ((0.05, 0.334), (1.0, 0.338), (2.0, 0.340), (3.0, 0.333), (3.95, 0.335))),
  (c-red, t => 0.766 - 0.005 * t, t => 0.766 - 0.005 * t, ((0.05, 0.757), (1.0, 0.758), (2.0, 0.737), (3.0, 0.755), (3.95, 0.753))),
  (c-cyan, t => 0.098 + 0.002 * t, t => 0.098 + 0.002 * t, ((0.05, 0.115), (1.0, 0.112), (2.0, 0.108), (3.0, 0.108), (3.95, 0.110))),
  (c-gray, t => 0.218 + 0.004 * t, t => 0.218 + 0.004 * t, ((0.05, 0.215), (1.0, 0.215), (2.0, 0.220), (3.0, 0.220), (3.95, 0.222))),
)

#let draw-mid() = {
  let (x0, y0, x1, y1) = (121.5, 652, 735.5, 841)
  let (ymin, ymax) = (0.0, 0.8)
  let yticks = (0.0, 0.2, 0.4, 0.6, 0.8)
  axes(x0, y0, x1, y1, ymin, ymax, yticks, v => str(v), "质量分数/g/g", (63, 747), (429, 882))
  let M = mapper(x0, y0, x1, y1, ymin, ymax)
  for (col, se-f, sim-f, meas) in mid-series {
    curve(x0, y0, x1, y1, ymin, ymax, sim-f, col, dashed: true)
    curve(x0, y0, x1, y1, ymin, ymax, se-f, col)
    for (t, v) in meas {
      cross(M(t, v), col)
    }
  }
  // 图例（4 行）
  let geo = (
    lx0: 229, lx1: 628, ly0: 516.5, ly1: 646.5,
    rows: (534, 566, 597, 629),
    c1line: (234, 274), c1text: 278,
    c2line: (361, 401), c2text: 405,
    crossx: 500,
  )
  legend(geo, (
    (c-ink, sym-w-s8(1)),
    (c-red, sym-w-oil(1)),
    (c-cyan, sym-w-s8(5)),
    (c-gray, sym-w-oil(5)),
  ))
}

// =====================================================================
// 子图 3：物流 2 出口质量分数 Massfrac./g/g
// =====================================================================
#let bot-series = (
  (c-ink, t => 0.00321 + 0.00009 * t, t => 0.00321 + 0.00009 * t, ((0.05, 0.00320), (1.0, 0.00330), (2.0, 0.00345), (3.0, 0.00355), (3.95, 0.00362))),
  (c-red, t => 0.00695 + 0.00026 * t, t => 0.00695 + 0.00026 * t, ((0.05, 0.00698), (1.0, 0.00705), (2.0, 0.00745), (3.0, 0.00765), (3.95, 0.00785))),
  (c-cyan, t => 0.00030 + 0.000005 * t, t => 0.00030 + 0.000005 * t, ((0.05, 0.00031), (1.0, 0.00030), (2.0, 0.00029), (3.0, 0.00030), (3.95, 0.00028))),
  (c-gray, t => 0.00055 - 0.000005 * t, t => 0.00055 - 0.000005 * t, ((0.05, 0.00055), (2.0, 0.00056), (3.0, 0.00055), (3.95, 0.00054))),
)

#let draw-bot() = {
  let (x0, y0, x1, y1) = (121.5, 1114, 735.5, 1304)
  let (ymin, ymax) = (0.0, 0.010)
  let yticks = (0.0, 0.002, 0.004, 0.006, 0.008, 0.010)
  axes(x0, y0, x1, y1, ymin, ymax, yticks, v => {
    if v == 0.0 { "0.000" } else if v == 0.010 { "0.010" } else { "0.00" + str(int(v * 1000 + 0.5)) }
  }, "质量分数/g/g", (63, 1209), (429, 1350))
  let M = mapper(x0, y0, x1, y1, ymin, ymax)
  for (col, se-f, sim-f, meas) in bot-series {
    curve(x0, y0, x1, y1, ymin, ymax, sim-f, col, dashed: true)
    curve(x0, y0, x1, y1, ymin, ymax, se-f, col)
    for (t, v) in meas {
      cross(M(t, v), col)
    }
  }
  // 图例（4 行）
  let geo = (
    lx0: 229, lx1: 628, ly0: 978.5, ly1: 1108.5,
    rows: (996, 1028, 1059, 1091),
    c1line: (234, 274), c1text: 278,
    c2line: (361, 401), c2text: 405,
    crossx: 500,
  )
  legend(geo, (
    (c-ink, sym-w-s8(2)),
    (c-red, sym-w-oil(2)),
    (c-cyan, sym-w-s8(4)),
    (c-gray, sym-w-oil(4)),
  ))
}

// ---------------------------------------------------------------------
// 绘制入口
// ---------------------------------------------------------------------
#canvas({
  // 白色底：固定画布边界为整页
  draw.rect((0cm, 0cm), (14cm, -1386 * u * 1cm), fill: white, stroke: none)

  draw-top()
  draw-mid()
  draw-bot()
})
