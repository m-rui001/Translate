// =====================================================================
// 图 5.65 —— 目标函数曲面的三维示意（两幅叠加，含公式与图题裁切片段）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_65.png（1062×718 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算到画布；
//   * 原图为书页局部截图：顶部右侧保留公式 (5.53c)(5.53d) 的右半段；
//     中部为完整的 J(u1,u2) 曲面图（红点为名义模型最优点）；
//   * 右侧为英文图题 Figure 5.64；下方第二幅相同曲面图只露出上半部分
//     （绿色点为其最优点），页面高度按原图裁切；
//   * 曲面采用高度场 h(u1,u2) 的正交投影网格绘制（19×19 网格，
//     颜色按 h 由蓝→青→黄→橙映射），全部由 CeTZ 代码生成。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1062×718，宽 18 cm
#let u = 18 / 1062
#set page(width: 18cm, height: 718 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "SimSun"), size: 9.5pt, fill: black, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 三维盒体参数（plot1，像素）：
//   底面四角：L 左 (31,399)、B 后 (269,332)、R 右 (452,418)、F 前 (214,480)
//   投影：pixel = L + u1*(R-B) + u2*(B-L) - (0,185)*h
// ---------------------------------------------------------------------
#let Lx = 31;  #let Ly = 399
#let e1x = 183; #let e1y = 86     // u1 方向（L→R 底边）
#let e2x = 238; #let e2y = -67    // u2 方向（L→B 底边）
#let zh = 185                     // 单位高度对应的像素

// 高度场（第一幅 = 名义模型）：左前低（蓝）、向后抬升，脊线在 u1≈0.6、u2≈0.65
// 峰值 h≈0.91，对应原图红点投影位置 (301, 241)
#let a1(u) = 0.17 + 1.25 * u - 0.62 * u * u + 0.04 * u * u * u
#let g1(u) = {
  let rise = 1 - calc.exp(-(u * u) / (0.42 * 0.42))
  let drop = 1 - 0.55 * calc.max(0, u - 0.62) * calc.max(0, u - 0.62) / 0.1444
  let du = u - 0.62
  let dv = 0.65
  0.63 + 0.30 * rise * drop
}
#let hfield(u1, u2) = a1(u1) + (g1(u1) - a1(u1)) * u2 + 0.34 * u2 * (1 - u2)

// 高度场（第二幅）：整体更高，峰值约 1.0，位于 (u1≈0.2, u2≈0.72)
#let hfield2(u1, u2) = {
  let f2 = 1 - 0.42 * calc.exp(-u2 / 0.22)
  let f1 = 1 - 0.5 * u1 * u1
  f2 * f1
}

// 投影：返回画布坐标（dy 为整幅图的竖向平移，plot2 用 +420）
//   第二幅使用 hfield2
#let SP(u1, u2, dy: 0, second: false) = {
  let h = if second { hfield2(u1, u2) } else { hfield(u1, u2) }
  (Lx + u1 * e1x + u2 * e2x, Ly + dy + u1 * e1y + u2 * e2y - zh * h)
}

// 颜色映射：h ∈ [0.19, 1.33] → 蓝 → 青 → 浅绿 → 黄 → 橙
#let stops = (
  (0.19, (28, 107, 181)),
  (0.34, (42, 165, 204)),
  (0.50, (126, 201, 143)),
  (0.62, (233, 225, 74)),
  (0.85, (240, 222, 80)),
  (1.00, (246, 204, 80)),
  (1.20, (236, 180, 88)),
  (1.33, (230, 170, 90)),
)
#let cmap(h) = {
  let h = calc.max(0.19, calc.min(1.33, h))
  for i in range(1, stops.len()) {
    let (a, ca) = stops.at(i - 1)
    let (b, cb) = stops.at(i)
    if h <= b {
      let t = (h - a) / (b - a)
      return color.rgb(
        int(calc.round(ca.at(0) + t * (cb.at(0) - ca.at(0)))),
        int(calc.round(ca.at(1) + t * (cb.at(1) - ca.at(1)))),
        int(calc.round(ca.at(2) + t * (cb.at(2) - ca.at(2)))),
      )
    }
  }
  stops.last().at(1)
}

// 灰线样式
#let wall-stroke = stroke(paint: rgb("#9A9A9A"), thickness: 0.7pt)
#let box-stroke  = stroke(paint: rgb("#5A5A5A"), thickness: 1.0pt)

// 绘制一幅曲面图（dy 平移量；dot 为最优点像素坐标与颜色）
#let plot3d(dy: 0, dot: none, second: false) = {
  // 平移后的坐标工具
  let Q(x, y) = P(x, y + dy)

  // -------------------------------------------------------------------
  // 1. 盒体：三条竖棱、顶部两条斜棱、底部地板网格
  // -------------------------------------------------------------------
  // 三条竖棱：左 (31,212)-(31,399)、后 (269,148)-(269,332)、右 (452,236)-(452,418)
  draw.line(Q(31, 212), Q(31, 399), stroke: wall-stroke)
  draw.line(Q(269, 148), Q(269, 332), stroke: wall-stroke)
  draw.line(Q(452, 236), Q(452, 418), stroke: wall-stroke)
  // 顶部两条斜棱
  draw.line(Q(31, 212), Q(269, 148), stroke: wall-stroke)
  draw.line(Q(269, 148), Q(452, 236), stroke: wall-stroke)
  // 左后墙竖向网格（x=111、189）
  for x in (111, 189) {
    let t = (x - 31) / (269 - 31)
    let ytop = 212 + t * (148 - 212)
    draw.line(Q(x, ytop), Q(x, 399 + t * (332 - 399)), stroke: wall-stroke)
  }
  // 右后墙竖向网格（x=330、390）
  for x in (330, 390) {
    let t = (x - 269) / (452 - 269)
    let ytop = 148 + t * (236 - 148)
    draw.line(Q(x, ytop), Q(x, 332 + t * (418 - 332)), stroke: wall-stroke)
  }
  // 地板外缘（L→B→R 及两条前缘）
  draw.line(Q(31, 399), Q(269, 332), Q(452, 418), stroke: box-stroke)
  draw.line(Q(31, 399), Q(214, 480), Q(452, 418), stroke: box-stroke)
  // 地板网格：平行于两条底边的各两条线
  for t in (1 / 3, 2 / 3) {
    // 平行于 L→B 方向（位于 L→F 上的分点）
    let ax = 31 + t * (214 - 31)
    let ay = 399 + t * (480 - 399)
    let bx = 269 + t * (452 - 269)
    let by = 332 + t * (418 - 332)
    draw.line(Q(ax, ay), Q(bx, by), stroke: wall-stroke)
    // 平行于 L→F 方向（位于 L→B 上的分点）
    let cx = 31 + t * (269 - 31)
    let cy = 399 + t * (332 - 399)
    let dx = 214 + t * (452 - 214)
    let dy2 = 480 + t * (418 - 480)
    draw.line(Q(cx, cy), Q(dx, dy2), stroke: wall-stroke)
  }
  // 地板前缘小刻度（沿 L→F 与 F→R 两条边）
  for t in (1 / 3, 2 / 3) {
    draw.line(Q(31 + t * 183, 399 + t * 81), Q(31 + t * 183 + 6, 399 + t * 81 + 3), stroke: wall-stroke)
    draw.line(Q(452 - t * 238, 418 - t * 68), Q(452 - t * 238 + 6, 418 - t * 68 + 3), stroke: wall-stroke)
  }

  // -------------------------------------------------------------------
  // 2. 曲面网格（19×19 高度场，按“后→前”顺序绘制以保证遮挡关系）
  // -------------------------------------------------------------------
  let n = 18
  for j in range(0, n).rev() {
    for i in range(0, n) {
      let u0 = i / n
      let u1 = (i + 1) / n
      let v0 = j / n
      let v1 = (j + 1) / n
      let p00 = SP(u0, v0, dy: dy, second: second)
      let p10 = SP(u1, v0, dy: dy, second: second)
      let p11 = SP(u1, v1, dy: dy, second: second)
      let p01 = SP(u0, v1, dy: dy, second: second)
      let hc = if second {
        (hfield2(u0, v0) + hfield2(u1, v0) + hfield2(u1, v1) + hfield2(u0, v1)) / 4
      } else {
        (hfield(u0, v0) + hfield(u1, v0) + hfield(u1, v1) + hfield(u0, v1)) / 4
      }
      let col = cmap(hc)
      draw.line(
        P(p00.at(0), p00.at(1)), P(p10.at(0), p10.at(1)),
        P(p11.at(0), p11.at(1)), P(p01.at(0), p01.at(1)),
        close: true, fill: col, stroke: stroke(paint: col, thickness: 0.4pt),
      )
    }
  }

  // -------------------------------------------------------------------
  // 3. 坐标轴名与最优点
  // -------------------------------------------------------------------
  // 纵轴名 J
  draw.content(Q(16, 295), text(size: 13pt, style: "italic")[J], anchor: "center")
  // 最优点（红/绿实心圆点）：按 (u1,u2) 投到曲面上，确保落在曲面内
  if dot != none {
    let (du1, du2, dcol) = dot
    let dp = SP(du1, du2, dy: dy, second: second)
    draw.circle(P(dp.at(0), dp.at(1)), radius: 5.2 * u, fill: dcol, stroke: none)
  }
}

#canvas({
  // 白色画布底板：固定边界
  draw.rect(P(0, 0), P(1062, 718), fill: white, stroke: none)

  // ===================================================================
  // 1. 顶部公式片段（书页左侧被裁切，仅还原可见部分）
  // ===================================================================
  draw.content(
    P(405, 30),
    text(size: 15pt)[$bold(upright(G))(bold(upright(y))_m, bold(upright(u))) <= 0$],
    anchor: "west",
  )
  draw.content(P(1052, 30), text(size: 14pt)[(5.53c)], anchor: "east")
  draw.content(
    P(405, 92),
    text(size: 15pt)[$bold(upright(u))^L <= bold(upright(u)) <= bold(upright(u))^U .$],
    anchor: "west",
  )
  draw.content(P(1052, 92), text(size: 14pt)[(5.53d)], anchor: "east")

  // ===================================================================
  // 2. 第一幅曲面图（完整）＋ x 轴标签 u2、u1
  // ===================================================================
  plot3d(dy: 0, dot: (0.62, 0.65, rgb("#D90000")))
  // 横轴标签 u2（左前缘外侧）与 u1（右前缘外侧）
  draw.content(P(122, 434), text(size: 13pt)[u#sub[2]], anchor: "east")
  draw.content(P(347, 448), text(size: 13pt)[u#sub[1]], anchor: "west")

  // ===================================================================
  // 3. 右侧图题（自动换行，两行）
  // ===================================================================
  draw.content(
    P(480, 394),
    block(width: 560 * u * 1cm)[
      #text(size: 10.5pt)[#text(weight: "bold")[Figure 5.64:] Illustration of the objective function of the nominal model and its optimum.]
    ],
    anchor: "north-west",
  )

  // ===================================================================
  // 4. 第二幅曲面图（下移 420 px，页面在 y=718 处裁切，仅露上半部）
  // ===================================================================
  plot3d(dy: 420, dot: (0.2, 0.72, rgb("#00B050")), second: true)
  draw.content(P(16, 700), text(size: 13pt, style: "italic")[J], anchor: "center")
})
