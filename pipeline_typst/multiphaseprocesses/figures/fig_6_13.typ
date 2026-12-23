// =====================================================================
// 图 6.13 —— 多尺度化学过程设计框架（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_13.png（1042×523 px）
//
// 内容：
//   * 四个青色圆角框：反应网络、需求、概念设计、工厂设计；
//   * 反应网络：A/A'/D/D' 四个黄色方框 + B→C 弧形箭头；
//   * 概念设计：相图黄色楔形（青边）、三个团聚体团块、虚线演变路径、红色双箭头；
//   * 工厂设计：灰色装置块内的小反应器与大型分离器流程示意；
//   * 坐标沿用原图像素（左上原点，y 向下），P(x,y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：1042 px → 15 cm
#let u = 15 / 1042
#set page(width: 15cm, height: 523 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-cyan  = rgb("#0EAEE5") // 框架、标题栏、蓝色液相
#let c-yellow = rgb("#FDBD29") // 黄色方框与黄色液相
#let c-gray  = rgb("#BBBDC0") // 团聚体与装置块灰底
#let c-grayline = rgb("#6E6E6E") // 灰色轮廓与管线
#let c-ink   = rgb("#1A1A1A") // 主线条与文字
#let c-red   = rgb("#ED1C24") // 红色双箭头
#let c-dash  = rgb("#A0A0A0") // 概念设计中的虚线路径

#let box-stroke  = stroke(paint: c-cyan, thickness: 1.25pt)
#let ink-stroke  = stroke(paint: c-ink, thickness: 1.1pt)
#let pipe-stroke = stroke(paint: c-grayline, thickness: 0.55pt)
#let dash-stroke = stroke(paint: c-dash, thickness: 0.9pt, dash: "dashed")

// ---------------------------------------------------------------------
// 基础图元
// ---------------------------------------------------------------------
// 开口箭头：从 a 指向 b，箭杆 + 两条张开的翼线（原图统一采用“>”形开口箭头）
#let open-arrow(a, b, stroke-w: 1.1pt, wing: 11, col: c-ink, dash: none) = {
  let (ax, ay) = a
  let (bx, by) = b
  let dx = bx - ax
  let dy = by - ay
  let L = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / L, dy / L) // 单位方向
  let st = if dash == none { stroke(paint: col, thickness: stroke-w) }
           else { stroke(paint: col, thickness: stroke-w, dash: dash) }
  draw.line(P(ax, ay), P(bx, by), stroke: st)
  // 翼线：自箭尖向后 ±145° 方向
  let ang = calc.atan2(dy, dx)
  let w1 = ang + 145deg
  let w2 = ang - 145deg
  draw.line(P(bx, by), P(bx + wing * calc.cos(w1), by + wing * calc.sin(w1)), stroke: stroke(paint: col, thickness: stroke-w))
  draw.line(P(bx, by), P(bx + wing * calc.cos(w2), by + wing * calc.sin(w2)), stroke: stroke(paint: col, thickness: stroke-w))
}

// 圆角框 + 左上角青色标题栏（标题栏左上、右上、右下为圆角，左下与框线融合）
#let titled-box(x0, y0, x1, y1, tab-w, title) = {
  let r = 14
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: white, stroke: box-stroke)
  // 标题栏：先画圆角矩形，再补一个小方块把左下角补成直角
  let ty = y0 + 56
  draw.rect(P(x0, y0), P(x0 + tab-w, ty), radius: 10 * u, fill: c-cyan, stroke: none)
  draw.rect(P(x0, y0 + 40), P(x0 + 12, ty), fill: c-cyan, stroke: none)
  draw.content(P(x0 + 17, y0 + 26), text(size: 9.5pt, fill: c-ink)[#title], anchor: "west")
}

// 不规则团聚体团块：以 (cx,cy) 为中心、半径 r 的 24 点闭合平滑多边形，
// 半径按角度做小幅谐波起伏，模拟原图手绘的“土豆”形轮廓。
#let blob(cx, cy, r, phase, fill-col) = {
  let pts = ()
  for i in range(24) {
    let th = i * 15deg
    let rr = r * (1 + 0.10 * calc.sin(3 * th + phase * 1rad) + 0.05 * calc.cos(5 * th + 2 * phase * 1rad))
    pts.push(P(cx + rr * calc.cos(th), cy + rr * calc.sin(th)))
  }
  draw.line(..pts, close: true, fill: fill-col, stroke: stroke(paint: c-grayline, thickness: 0.8pt))
}

// 指向团块的短黑箭头（开口箭头）
#let short-arrow(a, b) = open-arrow(a, b, stroke-w: 1pt, wing: 8)

// ---------------------------------------------------------------------
// 工厂设计：容器与管线辅助
// ---------------------------------------------------------------------
// 带椭圆顶/底的小罐：上部白色、下部 `liq-col` 液相（液面 `liq-top`）
#let small-tank(cx, top, bot, w, liq-top, liq-col, dome: 11, bot-ry: 7) = {
  let hw = w / 2
  // 罐体白色底：矩形 + 顶部半椭圆 + 底部半椭圆
  draw.rect(P(cx - hw, top + dome), P(cx + hw, bot - bot-ry), fill: white, stroke: none)
  // 画布 y 向上（P 取负）：顶部封头向上凸 → 0°→180°；底部封头向下凸 → 180°→360°
  draw.arc(P(cx, top + dome), start: 0deg, stop: 180deg, radius: (hw * u, dome * u), fill: white, stroke: none)
  draw.arc(P(cx, bot - bot-ry), start: 180deg, stop: 360deg, radius: (hw * u, bot-ry * u), fill: white, stroke: none)
  // 液相：矩形 + 底部半椭圆
  draw.rect(P(cx - hw, liq-top), P(cx + hw, bot - bot-ry), fill: liq-col, stroke: none)
  draw.arc(P(cx, bot - bot-ry), start: 180deg, stop: 360deg, radius: (hw * u, bot-ry * u), fill: liq-col, stroke: none)
  // 液面上的 3 条短横线（示意弯月面）
  for k in range(3) {
    let lw = hw * (0.62 - 0.16 * k)
    let yy = liq-top + 4 + k * 4
    draw.line(P(cx - lw, yy), P(cx + lw, yy), stroke: stroke(paint: c-grayline, thickness: 0.55pt))
  }
  // 液面线
  draw.line(P(cx - hw, liq-top), P(cx + hw, liq-top), stroke: stroke(paint: c-ink, thickness: 0.8pt))
  // 罐体轮廓：顶弧、两侧直壁、底弧
  draw.arc(P(cx, top + dome), start: 0deg, stop: 180deg, radius: (hw * u, dome * u), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.line(P(cx - hw, top + dome), P(cx - hw, bot - bot-ry), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.line(P(cx + hw, top + dome), P(cx + hw, bot - bot-ry), stroke: stroke(paint: c-ink, thickness: 1pt))
  draw.arc(P(cx, bot - bot-ry), start: 180deg, stop: 360deg, radius: (hw * u, bot-ry * u), stroke: stroke(paint: c-ink, thickness: 1pt))
}

// 搅拌器：竖直轴 + U 形桨叶（无填充）
#let stirrer(cx, y0, y1, hw: 13) = {
  draw.line(P(cx, y0), P(cx, y1), stroke: stroke(paint: c-ink, thickness: 0.8pt))
  let pts = ((cx - hw, y1 - 16), (cx - hw, y1 - 3))
  for i in range(1, 8) {
    let th = (180 + i * 22.5) * 1deg
    pts.push((cx + hw * calc.cos(th), y1 - 3 - 7 * calc.sin(th)))
  }
  pts.push((cx + hw, y1 - 16))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-ink, thickness: 0.8pt))
}

// 塔底/塔顶 U 形夹套（比内罐略宽的细线）
#let jacket(cx, ytop, ybot, hw, ry) = {
  draw.line(P(cx - hw, ytop), P(cx - hw, ybot - ry), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.arc(P(cx, ybot - ry), start: 180deg, stop: 360deg, radius: (hw * u, ry * u), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(cx + hw, ybot - ry), P(cx + hw, ytop), stroke: stroke(paint: c-ink, thickness: 0.9pt))
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为原图全幅 1042×523
  draw.rect(P(0, 0), P(1042, 523), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 一、四个青框及连接箭头
  // -------------------------------------------------------------------
  titled-box(13.5, 189.5, 316.5, 507.5, 188, [反应网络])
  titled-box(369.5, 189.5, 671.5, 507.5, 188, [概念设计])
  titled-box(723.5, 189.5, 1026.5, 507.5, 189, [工厂设计])
  titled-box(376.5, 14.5, 1023.5, 173.5, 176, [需求])

  // 反应网络 → 概念设计（水平箭头）
  open-arrow((322, 374), (366, 374), stroke-w: 1.4pt, wing: 11, col: c-cyan)
  // 概念设计 → 工厂设计（水平箭头）
  open-arrow((677, 374), (718, 374), stroke-w: 1.4pt, wing: 11, col: c-cyan)
  // 反应网络 → 需求：先竖直向上再折向右，进入需求框左侧
  draw.line(P(343, 357), P(343, 92), stroke: stroke(paint: c-cyan, thickness: 1.4pt))
  open-arrow((343, 92), (372, 92), stroke-w: 1.4pt, wing: 11, col: c-cyan)

  // -------------------------------------------------------------------
  // 二、反应网络内部
  // -------------------------------------------------------------------
  // 黄色圆角方框（青色描边）
  let ybox(x0, y0, w, h, lab) = {
    draw.rect(P(x0, y0), P(x0 + w, y0 + h), radius: 6 * u,
      fill: c-yellow, stroke: stroke(paint: c-cyan, thickness: 1.2pt))
    draw.content(P(x0 + w / 2, y0 + h / 2), text(size: 8.5pt, fill: c-ink, lab), anchor: "center")
  }
  ybox(47, 267, 36, 33, [A'])
  ybox(47, 365, 36, 33, [A])
  ybox(247, 365, 37, 33, [D])
  ybox(248, 463, 37, 33, [D'])

  // A → A'（竖直向上）
  open-arrow((65, 360), (65, 304), stroke-w: 1.1pt, wing: 10)
  // A → D（水平向右，位置偏上）
  open-arrow((85, 366), (244, 366), stroke-w: 1.1pt, wing: 10)
  // B → C：下凹弧线，两端为 B、C 标注
  {
    let p0 = (117, 344)
    let c1 = (160, 386)
    let p2 = (208, 342)
    draw.bezier(P(p0.at(0), p0.at(1)), P(p2.at(0), p2.at(1)), P(c1.at(0), c1.at(1)), stroke: ink-stroke)
    // 箭尖处的切线方向 = p2 - c1
    let tx = p2.at(0) - c1.at(0)
    let ty = p2.at(1) - c1.at(1)
    let L = calc.sqrt(tx * tx + ty * ty)
    let (ux, uy) = (tx / L, ty / L)
    let wing = 11
    draw.line(P(p2.at(0), p2.at(1)), P(p2.at(0) - 0.85 * wing * ux - 0.55 * wing * uy, p2.at(1) - 0.85 * wing * uy + 0.55 * wing * ux), stroke: ink-stroke)
    draw.line(P(p2.at(0), p2.at(1)), P(p2.at(0) - 0.85 * wing * ux + 0.55 * wing * uy, p2.at(1) - 0.85 * wing * uy - 0.55 * wing * ux), stroke: ink-stroke)
  }
  draw.content(P(116, 329), text(size: 9pt, fill: c-ink)[B], anchor: "center")
  draw.content(P(212, 327), text(size: 9pt, fill: c-ink)[C], anchor: "center")
  // D → D'（竖直向下）
  open-arrow((265, 402), (265, 460), stroke-w: 1.1pt, wing: 10)
  // D → A 的虚线返回箭头（位于方框底边高度，向左）
  open-arrow((244, 397), (89, 397), stroke-w: 1.1pt, wing: 10, dash: "dashed")

  // -------------------------------------------------------------------
  // 三、需求内部
  // -------------------------------------------------------------------
  // 左侧三项需求
  for (i, s) in ([模型建模], [实验研究], [参数识别]).enumerate() {
    draw.content(P(398, 89 + i * 26), text(size: 8pt, fill: c-ink)[·#s], anchor: "west")
  }
  // 中间大括号“}”：上下横钩 + 竖直段 + 中间右凸尖角
  {
    let xr = 700
    let xv = 679
    let y0 = 70
    let y1 = 157
    let ym = 113
    let bs = stroke(paint: c-ink, thickness: 1.2pt)
    draw.bezier(P(xr, y0), P(xv, y0 + 8), P(xv, y0), stroke: bs)
    draw.line(P(xv, y0 + 8), P(xv, ym - 10), stroke: bs)
    draw.line(P(xv, ym - 10), P(xr, ym), P(xv, ym + 10), stroke: bs)
    draw.line(P(xv, ym + 10), P(xv, y1 - 8), stroke: bs)
    draw.bezier(P(xv, y1 - 8), P(xr, y1), P(xv, y1), stroke: bs)
  }
  // 大括号右侧的黑箭头
  open-arrow((706, 113), (770, 113), stroke-w: 1.6pt, wing: 13)
  // 右侧说明文字
  draw.content(P(862, 88), text(size: 10.5pt, fill: c-ink)[决定质量], anchor: "center")
  draw.content(P(864, 113), text(size: 8pt, fill: c-ink)[#("# 每个 ...")], anchor: "center")
  draw.content(P(862, 140), text(size: 13pt, fill: c-ink)[后续步骤], anchor: "center")

  // -------------------------------------------------------------------
  // 四、概念设计内部
  // -------------------------------------------------------------------
  // 相图黄色楔形区域（青色描边）
  draw.line(
    P(390, 486), P(528, 411), P(667, 411), P(638, 486), close: true,
    fill: c-yellow, stroke: stroke(paint: c-cyan, thickness: 1pt),
  )
  // 坐标轴（带开口箭头）
  open-arrow((389, 486), (389, 266), stroke-w: 1.4pt, wing: 11)
  open-arrow((389, 486), (657, 486), stroke-w: 1.4pt, wing: 11)
  // 沿黄色楔形左边界上升的粗黑箭头
  open-arrow((390, 485), (532, 409), stroke-w: 1.6pt, wing: 11)

  // 三个团块：上灰、中蓝、下灰
  blob(471, 304, 23, 0.6, c-gray)
  blob(470, 388, 22, 2.1, c-cyan)
  blob(493, 458, 20, 4.0, c-gray)

  // 团块周围的短黑箭头（指向团块）
  // 上方灰色团块：左上、右、左下三支
  short-arrow((443, 273), (459, 287))
  short-arrow((502, 329), (490, 314))
  short-arrow((445, 343), (460, 329))
  // 中间蓝色团块：左上、左、右、左下四支
  short-arrow((447, 360), (462, 375))
  short-arrow((430, 402), (448, 398))
  short-arrow((508, 406), (491, 397))
  short-arrow((495, 414), (482, 405))
  // 下方灰色团块：左上、左、左下、右四支
  short-arrow((452, 441), (468, 452))
  short-arrow((456, 470), (473, 465))
  short-arrow((474, 479), (489, 469))
  short-arrow((534, 462), (515, 461))

  // 灰色虚线演变路径
  draw.bezier(P(447, 319), P(421, 377), P(408, 333), stroke: dash-stroke, fill: none)
  draw.bezier(P(491, 399), P(558, 412), P(516, 411), stroke: dash-stroke, fill: none)
  draw.bezier(P(479, 411), P(535, 445), P(506, 434), stroke: dash-stroke, fill: none)

  // 红色双箭头（沿黄色区域上边界方向）
  {
    let a = (537, 444)
    let b = (565, 419)
    let col = c-red
    let st = stroke(paint: col, thickness: 1.3pt)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st)
    // 两端实心箭头
    let ang = calc.atan2(b.at(1) - a.at(1), b.at(0) - a.at(0))
    let head(px, py, dir) = {
      let w = 5
      let h = 9
      let nx = calc.cos(dir)
      let ny = calc.sin(dir)
      let bx = px + h * nx
      let by = py + h * ny
      draw.line(
        P(px, py), P(bx - w * ny, by + w * nx), P(bx + w * ny, by - w * nx),
        close: true, fill: col, stroke: none,
      )
    }
    head(b.at(0), b.at(1), ang)
    head(a.at(0), a.at(1), ang + 180deg)
  }

  // -------------------------------------------------------------------
  // 五、工厂设计内部（流程示意）
  // -------------------------------------------------------------------
  // 灰色装置块
  draw.rect(P(814, 282), P(993, 397), radius: 9 * u, fill: c-gray,
    stroke: stroke(paint: c-grayline, thickness: 0.9pt))

  // 装置块内左侧进料：三条水平粗箭头汇入竖向锯齿形混合器
  for i in range(3) {
    let yy = 280 + i * 20
    open-arrow((756, yy), (793, yy), stroke-w: 1.6pt, wing: 10)
  }
  // 竖向锯齿（进料分配）
  let zig = ((796, 272), (804, 278), (797, 288), (805, 295), (797, 305), (805, 312), (797, 322), (804, 326))
  draw.line(..zig.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-ink, thickness: 1.1pt))
  // 左侧小方框（泵/阀）及向下管线
  draw.rect(P(799, 343), P(817, 362), fill: white, stroke: stroke(paint: c-ink, thickness: 0.8pt))
  draw.line(P(808, 326), P(808, 343), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(808, 362), P(808, 371), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  // 阀门的“V”形符号
  draw.line(P(801, 372), P(808, 380), P(815, 372), stroke: stroke(paint: c-ink, thickness: 0.7pt))
  // 小方框出来的竖管向下 → 进入左侧大罐
  draw.line(P(811, 380), P(811, 458), stroke: pipe-stroke)
  draw.line(P(811, 458), P(818, 458), stroke: pipe-stroke)

  // 顶部粗进料箭头 → 细管向右 → 向下进入右侧大罐
  open-arrow((827, 263), (873, 263), stroke-w: 1.5pt, wing: 10)
  draw.line(P(873, 263), P(940, 263), stroke: pipe-stroke)
  draw.line(P(940, 263), P(940, 393), stroke: pipe-stroke)
  open-arrow((940, 393), (944, 403), stroke-w: 0.7pt, wing: 7, col: c-grayline)

  // 虚线物流路径（装置块内）
  let dpipe(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))),
    stroke: stroke(paint: c-grayline, thickness: 0.6pt, dash: (3pt, 2pt)))
  dpipe(((806, 276), (935, 276), (935, 384), (877, 384), (877, 334)))
  dpipe(((862, 340), (862, 378), (886, 378)))
  dpipe(((890, 276), (890, 310)))

  // ---- 三个小罐 ----
  // 1 号小罐（左，黄色）
  draw.line(P(843, 283), P(843, 290), stroke: stroke(paint: c-grayline, thickness: 0.6pt))
  open-arrow((843, 286), (843, 294), stroke-w: 0.7pt, wing: 6, col: c-grayline)
  small-tank(845, 292, 357, 36, 333, c-yellow)
  // 2 号小罐（中，蓝色，带夹套与搅拌器）
  draw.line(P(871, 306), P(871, 326), stroke: stroke(paint: c-grayline, thickness: 0.6pt))
  open-arrow((871, 320), (875, 332), stroke-w: 0.7pt, wing: 6, col: c-grayline)
  draw.line(P(902, 291), P(902, 322), stroke: stroke(paint: c-grayline, thickness: 0.6pt))
  open-arrow((902, 316), (902, 326), stroke-w: 0.7pt, wing: 6, col: c-grayline)
  draw.line(P(912, 306), P(912, 324), stroke: stroke(paint: c-grayline, thickness: 0.6pt))
  open-arrow((912, 318), (908, 330), stroke-w: 0.7pt, wing: 6, col: c-grayline)
  jacket(891, 352, 388, 27, 22)
  small-tank(891, 325, 378, 42, 341, c-cyan, dome: 13, bot-ry: 12)
  stirrer(891, 315, 371, hw: 12)
  // 3 号小罐（右，黄色）
  draw.line(P(944, 282), P(944, 296), stroke: stroke(paint: c-grayline, thickness: 0.6pt))
  open-arrow((944, 290), (945, 300), stroke-w: 0.7pt, wing: 6, col: c-grayline)
  small-tank(945, 298, 363, 36, 326, c-yellow)

  // 小罐之间的细管线
  draw.line(P(845, 357), P(845, 382), stroke: pipe-stroke)
  draw.line(P(845, 382), P(871, 382), stroke: pipe-stroke)
  draw.line(P(891, 378), P(891, 390), stroke: pipe-stroke)
  draw.line(P(891, 390), P(944, 390), stroke: pipe-stroke)
  draw.line(P(945, 363), P(945, 390), stroke: pipe-stroke)
  draw.line(P(944, 390), P(988, 390), stroke: pipe-stroke)
  draw.line(P(988, 390), P(988, 452), stroke: pipe-stroke)
  open-arrow((988, 452), (977, 452), stroke-w: 0.7pt, wing: 7, col: c-grayline)

  // ---- 左侧大罐（两液相：上蓝下黄，带夹套） ----
  draw.line(P(874, 390), P(874, 408), stroke: pipe-stroke)
  open-arrow((874, 404), (869, 412), stroke-w: 0.7pt, wing: 7, col: c-grayline)
  // 罐体：外夹套 + 内罐
  {
    let cx = 854
    let hw = 29
    let top = 410
    let bot = 472
    // 白色罐体
    draw.rect(P(cx - hw, top + 14), P(cx + hw, bot - 9), fill: white, stroke: none)
    draw.arc(P(cx, top + 14), start: 0deg, stop: 180deg, radius: (hw * u, 14 * u), fill: white, stroke: none)
    draw.arc(P(cx, bot - 9), start: 180deg, stop: 360deg, radius: (hw * u, 9 * u), fill: white, stroke: none)
    // 蓝色层（432~450）与黄色层（450~底）
    draw.rect(P(cx - hw, 432), P(cx + hw, 450), fill: c-cyan, stroke: none)
    draw.rect(P(cx - hw, 450), P(cx + hw, bot - 9), fill: c-yellow, stroke: none)
    draw.arc(P(cx, bot - 9), start: 180deg, stop: 360deg, radius: (hw * u, 9 * u), fill: c-yellow, stroke: none)
    // 液面短横线
    for (yy, lw) in ((434, 20), (438, 16), (442, 12), (452, 20), (456, 16), (460, 12)) {
      draw.line(P(cx - lw, yy), P(cx + lw, yy), stroke: stroke(paint: c-grayline, thickness: 0.55pt))
    }
    draw.line(P(cx - hw, 432), P(cx + hw, 432), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    draw.line(P(cx - hw, 450), P(cx + hw, 450), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    // 内罐轮廓
    draw.arc(P(cx, top + 14), start: 0deg, stop: 180deg, radius: (hw * u, 14 * u), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.line(P(cx - hw, top + 14), P(cx - hw, bot - 9), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.line(P(cx + hw, top + 14), P(cx + hw, bot - 9), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.arc(P(cx, bot - 9), start: 180deg, stop: 360deg, radius: (hw * u, 9 * u), stroke: stroke(paint: c-ink, thickness: 1pt))
    // 外夹套（略宽、略高，仅细线）
    draw.line(P(cx - 31, 420), P(cx - 31, 462), stroke: pipe-stroke)
    draw.arc(P(cx, 462), start: 180deg, stop: 360deg, radius: (31 * u, 14 * u), stroke: pipe-stroke)
    draw.line(P(cx + 31, 462), P(cx + 31, 420), stroke: pipe-stroke)
  }

  // ---- 右侧大罐（蓝色液相，带夹套与搅拌器） ----
  {
    let cx = 947
    let hw = 29
    let top = 403
    let bot = 480
    // 白色罐体
    draw.rect(P(cx - hw, top + 26), P(cx + hw, bot - 12), fill: white, stroke: none)
    draw.arc(P(cx, top + 26), start: 0deg, stop: 180deg, radius: (hw * u, 26 * u), fill: white, stroke: none)
    draw.arc(P(cx, bot - 12), start: 180deg, stop: 360deg, radius: (hw * u, 12 * u), fill: white, stroke: none)
    // 蓝色液相（445~底）
    draw.rect(P(cx - hw, 445), P(cx + hw, bot - 12), fill: c-cyan, stroke: none)
    draw.arc(P(cx, bot - 12), start: 180deg, stop: 360deg, radius: (hw * u, 12 * u), fill: c-cyan, stroke: none)
    // 液面短横线
    for (yy, lw) in ((447, 20), (451, 16), (455, 12)) {
      draw.line(P(cx - lw, yy), P(cx + lw, yy), stroke: stroke(paint: c-grayline, thickness: 0.55pt))
    }
    draw.line(P(cx - hw, 445), P(cx + hw, 445), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    // 内罐轮廓
    draw.arc(P(cx, top + 26), start: 0deg, stop: 180deg, radius: (hw * u, 26 * u), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.line(P(cx - hw, top + 26), P(cx - hw, bot - 12), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.line(P(cx + hw, top + 26), P(cx + hw, bot - 12), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.arc(P(cx, bot - 12), start: 180deg, stop: 360deg, radius: (hw * u, 12 * u), stroke: stroke(paint: c-ink, thickness: 1pt))
    // 外夹套
    draw.line(P(cx - 32, 452), P(cx - 32, 468), stroke: pipe-stroke)
    draw.arc(P(cx, 468), start: 180deg, stop: 360deg, radius: (32 * u, 15 * u), stroke: pipe-stroke)
    draw.line(P(cx + 32, 468), P(cx + 32, 452), stroke: pipe-stroke)
    // 搅拌器
    stirrer(cx, 408, 474, hw: 13)
  }

  // 罐底出料与底部粗箭头
  draw.line(P(854, 472), P(854, 489), stroke: pipe-stroke)
  draw.line(P(901, 402), P(901, 489), stroke: pipe-stroke)
  draw.line(P(901, 489), P(947, 489), stroke: pipe-stroke)
  draw.line(P(947, 480), P(947, 489), stroke: pipe-stroke)
  open-arrow((872, 489), (824, 489), stroke-w: 1.5pt, wing: 10)
})
