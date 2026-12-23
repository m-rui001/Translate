// =====================================================================
// 图 5.59 —— 三元体系（水/DMF/十二烷/十一醛）液液相图与局部放大（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_59.png（1061×549 px）
//
// 结构：
//   * 左侧等边三角形三元相图：三条坐标轴（mole % DMF / dodecane / tridecanal），
//     20% 间隔的浅灰三角网格、刻度与坐标标题；
//   * 双结线（binodal）以内的两相区：由密排黑色圆点构成的包络线 +
//     其下方密排的灰色结线（tie lines，近似水平并被包络线裁剪）；
//   * 右下角 100% DMF 附近的放大方框，以及引出到右侧放大图的连接线；
//   * 右侧放大图：左边框/下边框 + 斜线 + 带白色圆点的蓝色计算曲线 +
//     水平结线；
//   * 右上方圆角图例：sample data / surrogate model。
//
// 坐标约定：直接沿用原图像素（左上角原点，y 向下），P(x,y) 换算到画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1061×549，宽 22 cm
#let u = 22 / 1061
#set page(width: 22cm, height: 549 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Helvetica", "DejaVu Sans", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板
#let c-ink   = rgb("#1A1A1A") // 主轮廓、文字、样品点
#let c-grid  = rgb("#9E9E9E") // 三角网格线
#let c-tie   = rgb("#6E6E6E") // 结线（两相区内部细线）
#let c-frame = rgb("#2B2B2B") // 放大图粗边框
#let c-blue  = rgb("#3DBDEA") // 代理模型曲线
#let c-box   = rgb("#7A7A7A") // 图例圆角边框

// 通用几何工具 ---------------------------------------------------------
#let lerp(a, b, t) = (a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t)

// 折线上按等弧长取点（步长 step，单位 px）
#let resample(poly, step) = {
  let out = ()
  let carry = 0.0
  for i in range(poly.len() - 1) {
    let (x0, y0) = poly.at(i)
    let (x1, y1) = poly.at(i + 1)
    let dx = x1 - x0
    let dy = y1 - y0
    let len = calc.sqrt(dx * dx + dy * dy)
    let d = carry
    while d <= len {
      let t = d / len
      out.push((x0 + dx * t, y0 + dy * t))
      d += step
    }
    carry = d - len
  }
  out
}

// 沿折线等弧长取点时，同时返回切向单位向量（用于放大图中的圆点朝向等）
#let along(poly, step) = {
  let out = ()
  let carry = 0.0
  for i in range(poly.len() - 1) {
    let (x0, y0) = poly.at(i)
    let (x1, y1) = poly.at(i + 1)
    let dx = x1 - x0
    let dy = y1 - y0
    let len = calc.sqrt(dx * dx + dy * dy)
    let d = carry
    while d <= len {
      let t = d / len
      out.push((x0 + dx * t, y0 + dy * t))
      d += step
    }
    carry = d - len
  }
  out
}

// 单值函数反解：在折线 branch 上由 y 求 x（兼容 y 递增/递减）
#let x-at-y(branch, y) = {
  for i in range(branch.len() - 1) {
    let (x0, y0) = branch.at(i)
    let (x1, y1) = branch.at(i + 1)
    if y >= calc.min(y0, y1) and y <= calc.max(y0, y1) and y0 != y1 {
      return x0 + (x1 - x0) * (y - y0) / (y1 - y0)
    }
  }
  if y <= calc.min(branch.first().at(1), branch.last().at(1)) { branch.first().at(0) } else { branch.last().at(0) }
}

// =====================================================================
// 主三角形三元相图
// =====================================================================
#let T  = (298.5, 39.0)  // 顶点：100% tridecanal
#let BL = (48.0, 469.0)  // 左下：100% dodecane（0% DMF）
#let BR = (548.0, 469.0) // 右下：100% DMF

// 三角形三个顶点上分别取 fraction t 的点（用于三角形网格）
#let grid-t = (0.2, 0.4, 0.6, 0.8)

#let ternary-grid() = {
  for t in grid-t {
    // 平行于底边：连接两腰上等分点
    draw.line(P(..lerp(T, BL, t)), P(..lerp(T, BR, t)), stroke: stroke(paint: c-grid, thickness: 0.8pt))
    // 平行于左边：连接右顶点出发的两条边上的等分点
    draw.line(P(..lerp(BR, T, t)), P(..lerp(BR, BL, t)), stroke: stroke(paint: c-grid, thickness: 0.8pt))
    // 平行于右边：连接左下顶点出发的两条边上的等分点
    draw.line(P(..lerp(BL, T, t)), P(..lerp(BL, BR, t)), stroke: stroke(paint: c-grid, thickness: 0.8pt))
  }
}

// 三角形三边轮廓
#let ternary-frame() = {
  draw.line(P(..T), P(..BL), P(..BR), close: true, stroke: stroke(paint: c-ink, thickness: 1.3pt))
}

// 三条轴上的 20% 刻度短线（向外 = 0.2、0.4、0.6、0.8；同时画出 0 与 100 端点小刻度）
#let ternary-ticks() = {
  let tick = 9
  // 左腰单位方向与向外法向
  let dl = (BL.at(0) - T.at(0), BL.at(1) - T.at(1))
  let nl = calc.sqrt(dl.at(0) * dl.at(0) + dl.at(1) * dl.at(1))
  let el = (dl.at(0) / nl, dl.at(1) / nl)
  let outl = (el.at(1), -el.at(0)) // 指向三角形外侧（左上）
  // 右腰
  let dr = (BR.at(0) - T.at(0), BR.at(1) - T.at(1))
  let nr = calc.sqrt(dr.at(0) * dr.at(0) + dr.at(1) * dr.at(1))
  let er = (dr.at(0) / nr, dr.at(1) / nr)
  let outr = (-er.at(1), er.at(0)) // 指向外侧（右上）
  for t in grid-t {
    // 底边刻度：竖直向下
    let p = lerp(BL, BR, t)
    draw.line(P(p.at(0), p.at(1)), P(p.at(0), p.at(1) + tick), stroke: stroke(paint: c-ink, thickness: 1pt))
    // 左腰刻度
    let p = lerp(T, BL, t)
    draw.line(P(..p), P(p.at(0) + outl.at(0) * tick, p.at(1) + outl.at(1) * tick), stroke: stroke(paint: c-ink, thickness: 1pt))
    // 右腰刻度
    let p = lerp(T, BR, t)
    draw.line(P(..p), P(p.at(0) + outr.at(0) * tick, p.at(1) + outr.at(1) * tick), stroke: stroke(paint: c-ink, thickness: 1pt))
  }
  // 三个顶点的小刻度（0 / 100）
  draw.line(P(BL.at(0), BL.at(1)), P(BL.at(0) - 10, BL.at(1) + 4), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.line(P(BR.at(0), BR.at(1)), P(BR.at(0) + 8, BR.at(1) + 6), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.line(P(T.at(0), T.at(1)), P(T.at(0) - 8, T.at(1) - 9), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.line(P(T.at(0), T.at(1)), P(T.at(0) + 10, T.at(1) - 7), stroke: stroke(paint: c-ink, thickness: 1pt))
}

// 刻度数字
#let tick-label(x, y, body) = draw.content(P(x, y), text(size: 11pt, fill: c-ink, body), anchor: "center")

#let ternary-numbers() = {
  // 底边：mole % DMF，自左向右 0→100
  for (x, s) in ((36, "0"), (134, "20"), (234, "40"), (334, "60"), (434, "80"), (529, "100")) {
    tick-label(x, 496, s)
  }
  // 左腰：mole % dodecane，自顶点 0 → 左下 100
  for (x, y, s) in ((288, 23, "0"), (235, 107, "20"), (185, 193, "40"), (136, 279, "60"), (85, 366, "80"), (27, 452, "100")) {
    tick-label(x, y, s)
  }
  // 右腰：mole % tridecanal，自右下 0 → 顶点 100
  for (x, y, s) in ((562, 463, "0"), (517, 381, "20"), (465, 295, "40"), (414, 209, "60"), (363, 122, "80"), (329, 37, "100")) {
    tick-label(x, y, s)
  }
}

// 三条轴的标题（沿边旋转，与边平行）
#let ternary-axis-titles() = {
  draw.content(P(90, 222), text(size: 12pt, fill: c-ink)[mole % dodecane], anchor: "center", angle: 58deg)
  draw.content(P(452, 230), text(size: 12pt, fill: c-ink)[mole % n-undecanal], anchor: "center", angle: -58deg)
  draw.content(P(258, 524), text(size: 12pt, fill: c-ink)[mole % DMF], anchor: "center")
}

// ---------------------------------------------------------------------
// 双结线（binodal）与两相区结线
// ---------------------------------------------------------------------
// 左支：从 (88,456) 单调上升到峰顶 (300,328)
#let bin-left = (
  (88, 456), (100, 449), (112, 442), (125, 434), (140, 425), (153, 413),
  (170, 398), (190, 383), (210, 371), (230, 358), (250, 348),
  (270, 338), (290, 331), (300, 328),
)
// 右支：从峰顶单调下降，进入放大框左缘 (512,438)
#let bin-right = (
  (300, 328), (320, 337), (340, 346), (360, 353), (380, 360), (400, 367),
  (420, 374), (440, 382), (455, 387), (470, 394), (485, 403),
  (498, 414), (508, 427), (512, 438),
)

// 两相区内的结线：近似水平、被双结线裁剪
#let tie-lines-main() = {
  let y = 333.0
  while y <= 468 {
    // 左边界：双结线左支与起点 x=88
    let xl = if y <= 456 { x-at-y(bin-left, y) } else { 88.0 }
    // 右边界：双结线右支与放大框左缘
    let xr = if y <= 438 { x-at-y(bin-right, y) } else { 512.0 }
    if xr > xl + 2 {
      // 结线略微向右上倾斜（还原原图微小倾角）
      draw.line(P(xl, y), P(xr, y - 0.02 * (xr - xl)), stroke: stroke(paint: c-tie, thickness: 0.5pt))
    }
    y += 2.9
  }
}

// 双结线样品点：沿两段折线密排黑色小圆点
#let binodal-dots() = {
  let pts = resample(bin-left, 1.8) + resample(bin-right, 1.8)
  for (x, y) in pts {
    if x < 512 {
      draw.circle(P(x, y), radius: 2.0 * u, fill: c-ink, stroke: none)
    }
  }
}

// 放大框（主图中的小方框）与两条引出连接线
#let zoom-box() = {
  draw.rect(P(510, 435), P(553, 478), fill: white, stroke: stroke(paint: c-ink, thickness: 1.5pt))
  // 上方连接线：放大框左上角 → 放大图左上角
  draw.line(P(510, 435), P(705, 159), stroke: stroke(paint: c-ink, thickness: 1.5pt))
  // 下方连接线：放大框右下角 → 放大图左下角（沿底边）
  draw.line(P(548, 478), P(705, 478), stroke: stroke(paint: c-ink, thickness: 1.5pt))
}

// =====================================================================
// 右侧放大图
// =====================================================================
#let x-in0 = 705.0
#let x-in1 = 1048.0
#let y-in0 = 159.0
#let y-in1 = 479.0

// 放大图中代理模型曲线（蓝色，带白色圆点）
#let zoom-curve = (
  (707, 170), (727, 195), (752, 225), (775, 255), (798, 285), (821, 315),
  (844, 345), (870, 375), (891, 405), (914, 435), (937, 465), (947, 477),
)

// 放大图中由 y 求蓝色曲线的 x
#let zoom-x-at-y(y) = x-at-y(zoom-curve, y)

#let zoom-inset() = {
  // 白底（覆盖可能溢出的内容）
  draw.rect(P(x-in0, y-in0), P(x-in1, y-in1), fill: white, stroke: none)
  // 放大图内的水平结线：左边框 → 蓝色曲线
  let y = y-in0 + 8.0
  while y <= y-in1 - 4 {
    let xr = zoom-x-at-y(y)
    if xr > x-in0 + 3 {
      draw.line(P(x-in0, y), P(xr, y), stroke: stroke(paint: c-tie, thickness: 0.55pt))
    }
    y += 8.2
  }
  // 细斜线：放大图中三元系另一条边的投影（自顶边中点附近到右下角附近）
  draw.line(P(860, y-in0), P(1042, 470), stroke: stroke(paint: c-ink, thickness: 1pt))
  // 蓝色代理模型曲线
  draw.line(..zoom-curve.map(p => P(..p)), stroke: stroke(paint: c-blue, thickness: 2.6pt, join: "round"))
  // 白色圆点（黑细边），沿蓝线等距排布
  let dots = along(zoom-curve, 15.5)
  for (x, y) in dots {
    if y > y-in0 + 6 and y < y-in1 - 3 {
      draw.circle(P(x, y), radius: 4.6 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 0.8pt))
    }
  }
  // 粗边框（左、上、右、下四边），画在内容之上
  draw.rect(P(x-in0, y-in0), P(x-in1, y-in1), fill: none, stroke: stroke(paint: c-frame, thickness: 2.2pt))
}

// =====================================================================
// 图例（圆角矩形）
// =====================================================================
#let legend() = {
  draw.rect(
    P(704, 54), P(929, 122),
    radius: 10 * u,
    fill: white,
    stroke: stroke(paint: c-box, thickness: 1.7pt),
  )
  // 第一行：sample data（小实心点）
  draw.circle(P(729, 82), radius: 2.2 * u, fill: c-ink, stroke: none)
  draw.content(P(742, 82), text(size: 11.5pt, fill: c-ink)[sample data], anchor: "west")
  // 第二行：surrogate model（空心圆）
  draw.circle(P(730, 108), radius: 4.5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.content(P(742, 108), text(size: 11.5pt, fill: c-ink)[surrogate model], anchor: "west")
}

// =====================================================================
// 绘制顺序
// =====================================================================
#canvas({
  // 白色底板，固定画布边界为原图 1061×549 px
  draw.rect(P(0, 0), P(1061, 549), fill: white, stroke: none)

  // 1) 三元相图网格、外框、刻度与文字
  ternary-grid()
  ternary-frame()
  ternary-ticks()
  ternary-numbers()
  ternary-axis-titles()

  // 2) 两相区：结线 + 双结线样品点
  tie-lines-main()
  binodal-dots()

  // 3) 局部放大框与连接线
  zoom-box()

  // 4) 放大图
  zoom-inset()

  // 5) 图例
  legend()
})
