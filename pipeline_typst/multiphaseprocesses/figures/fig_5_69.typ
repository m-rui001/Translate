// =====================================================================
// 图 5.68 + 5.69 —— 修正自适应（modifier adaptation）中目标函数
// 由名义模型逐步修正的示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_69.png（970×1436 px）
//
// 画面分为上下两部分：
//   上半：四个三维曲面 (a)~(d)，每个曲面画在 MATLAB 风格的三维坐标盒中，
//         曲面颜色表示目标函数 J 的大小（蓝→青→绿→黄），峰值处有彩色圆点；
//         下方是原图的图注 "Figure 5.68: ..."；
//   下半：目标函数 J(u1, u2) 的二维等高线图，含四个彩色工作点及连接它们的
//         虚线（修正步骤），坐标轴标注 u1、u2。
//
// 坐标约定：沿用原图像素值（左上角原点，y 向下），经 P(x, y) 换算到 cm 画布。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布比例：970 : 1436，宽 18 cm
#let u = 18 / 970
#let px-w = 970
#let px-h = 1436
#set page(width: 18cm, height: 507 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, if y < 929 { -(10000 + 929 - y) * u } else { -(y - 929) * u })

// ---------------------------------------------------------------------
// 基础工具
// ---------------------------------------------------------------------
#let c-ink = rgb("#231F20")
#let c-grid = rgb("#A8A8A8")

// 浮点数线性插值（用于颜色逐分量混合）
#let lf(a, b, t) = a + (b - a) * t
#let clamp01(x) = calc.max(0.0, calc.min(1.0, x))
#let rgb3(c) = rgb(c.at(0), c.at(1), c.at(2))
#let mixc(c1, c2, t) = {
  let t = clamp01(t)
  rgb(
    int(lf(c1.at(0), c2.at(0), t) + 0.5),
    int(lf(c1.at(1), c2.at(1), t) + 0.5),
    int(lf(c1.at(2), c2.at(2), t) + 0.5),
  )
}

// 三维曲面配色（取自原图）：低值深蓝 → 青 → 绿 → 橙 → 黄
#let surf-stops = (
  (0.00, (44, 92, 163)),
  (0.16, (63, 155, 196)),
  (0.30, (74, 184, 185)),
  (0.42, (118, 191, 137)),
  (0.60, (248, 196, 84)),
  (0.78, (250, 214, 78)),
  (0.92, (246, 238, 70)),
)
#let surf-color(z) = {
  let z = clamp01(z)
  let res = rgb(44, 92, 163)
  for i in range(0, surf-stops.len() - 1) {
    let (t0, c0) = surf-stops.at(i)
    let (t1, c1) = surf-stops.at(i + 1)
    if z >= t0 and z <= t1 {
      res = mixc(c0, c1, (z - t0) / (t1 - t0))
    }
  }
  if z >= surf-stops.last().at(0) { res = rgb(247, 237, 70) }
  res
}

// ---------------------------------------------------------------------
// 三维坐标盒（MATLAB 风格）：以面板 (a) 的原图像素坐标测量为准
//   F: 底面最靠前的角（u1=0, u2=0）
//   e1, e2, ez: 三个坐标轴的屏幕投影向量（像素）
//   e1 指向右后（u1 轴），e2 指向左后（u2 轴），ez 竖直向上
// ---------------------------------------------------------------------
#let F = (238, 398)
#let e1 = (222, -68)
#let e2 = (-188, -88)
#let ez = (0, -180)
// 盒高（像素）
#let box-h = 180

// 底板平面上的点 → 像素坐标（不含高度偏移）
#let base(u1, u2) = (
  F.at(0) + e1.at(0) * u1 + e2.at(0) * u2,
  F.at(1) + e1.at(1) * u1 + e2.at(1) * u2,
)
// 三维点 (u1, u2, zz) → 像素坐标（面板 a 基准）
#let p3(u1, u2, zz) = (
  F.at(0) + e1.at(0) * u1 + e2.at(0) * u2,
  F.at(1) + e1.at(1) * u1 + e2.at(1) * u2 - box-h * zz,
)

// 在面板偏移 (ox, oy) 处绘制三维坐标盒（灰色网格 + 黑色坐标轴 + 刻度）
#let draw-box(ox, oy) = {
  let Q(u1, u2, zz) = {
    let (x, y) = p3(u1, u2, zz)
    P(ox + x, oy + y)
  }
  let gstroke = stroke(paint: c-grid, thickness: 0.6pt)
  let astroke = stroke(paint: c-ink, thickness: 0.9pt)
  // ---- 底面网格：u1、u2 各 3 等分 ----
  for k in (1, 2) {
    draw.line(Q(k / 3, 0, 0), Q(k / 3, 1, 0), stroke: gstroke)
    draw.line(Q(0, k / 3, 0), Q(1, k / 3, 0), stroke: gstroke)
  }
  // ---- 左后墙（u2 = 1）：u1 方向网格线 + z 方向网格线 ----
  for k in (1, 2) {
    draw.line(Q(k / 3, 1, 0), Q(k / 3, 1, 1), stroke: gstroke)
    draw.line(Q(0, 1, k / 3), Q(1, 1, k / 3), stroke: gstroke)
  }
  // ---- 右后墙（u1 = 1）：u2 方向网格线 + z 方向网格线 ----
  for k in (1, 2) {
    draw.line(Q(1, k / 3, 0), Q(1, k / 3, 1), stroke: gstroke)
    draw.line(Q(1, 0, k / 3), Q(1, 1, k / 3), stroke: gstroke)
  }
  // ---- 盒体轮廓（灰色）：顶部两条边 + 后竖棱 + 右后竖棱 ----
  draw.line(Q(0, 1, 1), Q(1, 1, 1), stroke: gstroke)
  draw.line(Q(1, 1, 1), Q(1, 0, 1), stroke: gstroke)
  draw.line(Q(1, 1, 0), Q(1, 1, 1), stroke: gstroke)
  draw.line(Q(1, 0, 0), Q(1, 0, 1), stroke: gstroke)

  // ---- 黑色坐标轴：左侧竖轴 J（u1=0,u2=1）、底面两条前棱 ----
  draw.line(Q(0, 1, 0), Q(0, 1, 1), stroke: astroke)
  draw.line(Q(0, 1, 0), Q(0, 0, 0), stroke: astroke)
  draw.line(Q(0, 0, 0), Q(1, 0, 0), stroke: astroke)

  // ---- 刻度线：J 轴向左，底面前棱向外（向下）----
  let (lx, ly) = p3(0, 1, 0)
  for k in (1, 2) {
    // J 轴刻度（短横线，位于轴线左侧）
    draw.line(
      P(ox + lx, oy + ly - box-h * k / 3),
      P(ox + lx - 6, oy + ly - box-h * k / 3),
      stroke: astroke,
    )
  }
  for k in (1, 2) {
    // 底面左棱（u2 方向）刻度：垂直于棱、指向下
    let (x, y) = p3(0, k / 3, 0)
    draw.line(P(ox + x, oy + y), P(ox + x - 2, oy + y + 6), stroke: astroke)
    // 底面右棱（u1 方向）刻度
    let (x, y) = p3(k / 3, 0, 0)
    draw.line(P(ox + x, oy + y), P(ox + x - 2, oy + y + 6), stroke: astroke)
  }
}

// ---------------------------------------------------------------------
// 曲面绘制
//   曲面 z(u1, u2) 用旋转坐标下的二次函数模拟目标函数：
//     dx = u1 - c1, dy = u2 - c2
//     p  = (dx + dy) / √2  （沿 F→B 对角线方向，曲面脊线方向）
//     q  = (dy - dx) / √2  （垂直对角线方向，曲面陡降方向）
//     z  = z0 - (p/sp)² - (q/sq)²，并截断在 [0, 1]
//   prm = (c1, c2, sp, sq, z0)
//   为了正确遮挡，按“远→近”（u1+u2 由大到小）逐格填充颜色。
// ---------------------------------------------------------------------
#let draw-surface(ox, oy, prm, n: 22) = {
  let (c1, c2, sp, sq, z0) = prm
  let half = calc.sqrt(2.0)
  let zf(a, b) = {
    let dx = a - c1
    let dy = b - c2
    let p = (dx + dy) / half
    let q = (dy - dx) / half
    clamp01(z0 - (p / sp) * (p / sp) - (q / sq) * (q / sq))
  }
  let pt(a, b) = {
    let (x, y) = p3(a, b, zf(a, b))
    P(ox + x, oy + y)
  }
  for s in range(2 * n - 2, -1, step: -1) {
    let i0 = calc.max(0, s - (n - 1))
    let i1 = calc.min(n - 1, s)
    for i in range(i0, i1 + 1) {
      let j = s - i
      let a = i / n
      let b = j / n
      let a2 = (i + 1) / n
      let b2 = (j + 1) / n
      let col = surf-color(zf((a + a2) / 2, (b + b2) / 2))
      draw.line(
        pt(a, b),
        pt(a2, b),
        pt(a2, b2),
        pt(a, b2),
        close: true,
        fill: col,
        // 极细的同色描边，消除相邻色块之间的白缝
        stroke: stroke(paint: col, thickness: 0.25pt),
      )
    }
  }
}

// 峰值标记圆点（颜色取自原图）
#let marker(x, y, col, r: 5.0) = {
  draw.circle(P(x, y), radius: r * u, fill: col, stroke: none)
}

// 面板小写字母圆圈（斜体衬线字母 + 细圆圈）
#let panel-letter(x, y, ch) = {
  draw.circle(P(x, y), radius: 9.5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 0.7pt))
  draw.content(P(x, y - 0.5), text(font: "Times New Roman", style: "italic", size: 11pt, fill: c-ink, ch), anchor: "center")
}

// 坐标轴文字：J（竖排，逆时针旋转 90°）、u1、u2（含下标）
#let axis-label-j(x, y) = {
  draw.content(
    P(x, y),
    rotate(-90deg, text(font: "Times New Roman", style: "italic", size: 11pt, fill: c-ink, "J")),
    anchor: "center",
  )
}
#let axis-label-u(x, y, idx) = {
  draw.content(
    P(x, y),
    text(font: "Times New Roman", style: "italic", size: 11pt, fill: c-ink)[u#sub(idx)],
    anchor: "north-west",
  )
}

// 单个三维曲面面板：坐标盒 + 曲面 + 圆点 + 标注
#let panel(ox, oy, prm, dot) = {
  draw-box(ox, oy)
  draw-surface(ox, oy, prm)
  let (dx, dy, dcol) = dot
  marker(ox + dx, oy + dy, dcol)
}

// ---------------------------------------------------------------------
// 第二部分：二维等高线图（u1–u2 平面）
//   等高线为一族同心椭圆（二次目标函数的等值线）：
//     中心 (397, 1103) px，长轴倾角 -32°（屏幕坐标，指向上右），
//     第 k 条等高线半长轴 A_k = 95·√k，短长轴比 0.42。
//   各条等高线按原图配色：内圈深蓝，外圈依次过渡到青、绿、橙黄。
// ---------------------------------------------------------------------
#let contour-box = (x0: 62, y0: 943, x1: 623, y1: 1386) // 绘图框（像素）
#let cont-c = (397, 1103) // 椭圆族中心
#let cont-ang = -32deg // 长轴相对 +x 轴的夹角（屏幕 y 向下）
#let cont-a0 = 28 // 半长轴系数（px，每圈线性递增）
#let cont-ratio = 0.42 // 短半轴 / 半长轴
#let cont-kmax = 32 // 等高线条数

// 第 k 条等高线的颜色：内蓝 → 青 → 绿 → 橙黄（取自原图）
#let contour-color(k) = {
  let stops = (
    (0, (48, 62, 158)),
    (10, (44, 70, 166)),
    (16, (42, 110, 190)),
    (20, (36, 166, 212)),
    (24, (90, 192, 165)),
    (27, (126, 196, 132)),
    (30, (236, 200, 92)),
    (32, (248, 200, 108)),
  )
  let res = rgb3(stops.first().at(1))
  for i in range(0, stops.len() - 1) {
    let (k0, c0) = stops.at(i)
    let (k1, c1) = stops.at(i + 1)
    if k >= k0 and k <= k1 {
      res = mixc(c0, c1, (k - k0) / (k1 - k0))
    }
  }
  if k >= stops.last().at(0) { res = rgb3(stops.last().at(1)) }
  res
}

// 求所有椭圆与矩形边框的交点角度（用于把等高线裁剪到绘图框内）
#let ellipse-angles(cx, cy, A, B, ang) = {
  let cm = calc.cos(ang)
  let sm = calc.sin(ang)
  // e_major = (cm, sm)，e_minor = (-sm, cm)
  // x(θ) = cx + A·cm·cosθ - B·sm·sinθ ； y(θ) = cy + A·sm·cosθ + B·cm·sinθ
  // 形如 p·cosθ + q·sinθ = c，解 θ = atan2(q,p) ± acos(c / √(p²+q²))
  let solve(p, q, c) = {
    let R = calc.sqrt(p * p + q * q)
    let out = ()
    if R > 1e-9 and calc.abs(c) <= R {
      let phi = calc.atan2(p, q).rad() // Typst 的 atan2(x, y) 等价于数学 atan2(y, x)
      let d = calc.acos(calc.max(-1.0, calc.min(1.0, c / R))).rad()
      out.push(phi + d)
      out.push(phi - d)
    }
    out
  }
  let raw = solve(A * cm, -B * sm, contour-box.x0 - cx)
  raw = raw + solve(A * cm, -B * sm, contour-box.x1 - cx)
  raw = raw + solve(A * sm, B * cm, contour-box.y0 - cy)
  raw = raw + solve(A * sm, B * cm, contour-box.y1 - cy)
  // 归一化到 [0, 2π) 并排序、去重
  let two-pi = 2 * calc.pi
  let angs = raw.map(a => {
    let v = calc.rem(a, two-pi)
    if v < 0 { v += two-pi }
    v
  }).sorted()
  let uniq = ()
  for a in angs {
    if uniq.len() == 0 or a - uniq.last() > 1e-4 { uniq.push(a) }
  }
  uniq
}

// 绘制一条等高线（裁剪到绘图框）
#let draw-contour(k) = {
  let A = cont-a0 * k
  let B = A * cont-ratio
  let (cx, cy) = cont-c
  let cm = calc.cos(cont-ang)
  let sm = calc.sin(cont-ang)
  let col = contour-color(k)
  let st = stroke(paint: col, thickness: 0.6pt)
  // 椭圆参数方程
  let E(th) = (
    cx + A * cm * calc.cos(th) - B * sm * calc.sin(th),
    cy + A * sm * calc.cos(th) + B * cm * calc.sin(th),
  )
  let in-box(p) = {
    let (x, y) = p
    x > contour-box.x0 and x < contour-box.x1 and y > contour-box.y0 and y < contour-box.y1
  }
  let two-pi = 2 * calc.pi
  let angs = ellipse-angles(cx, cy, A, B, cont-ang)
  // 构造所有相邻角度区间（首尾闭合成整周）
  let all = ()
  if angs.len() == 0 {
    all.push((0.0, two-pi))
  } else {
    for i in range(0, angs.len()) {
      let a0 = angs.at(i)
      let a1 = if i + 1 < angs.len() { angs.at(i + 1) } else { angs.at(0) + two-pi }
      all.push((a0, a1))
    }
  }
  for (a0, a1) in all {
    let mid = (a0 + a1) / 2
    if in-box(E(mid)) {
      // 步数按弧长估计，保证弧线平滑（每段约 10 px）
      let seg = calc.max(4, calc.min(80, calc.ceil((a1 - a0) * (A + B) / 2 / 10)))
      let pts = ()
      for i in range(0, seg + 1) {
        let th = a0 + (a1 - a0) * i / seg
        let (x, y) = E(th)
        pts.push(P(x, y))
      }
      draw.line(..pts, stroke: st)
    }
  }
}

// 虚线折线（用于连接相邻工作点）
#let dashed-line(a, b, col: c-ink, dash: 7.0, gap: 6.0, lw: 1.0pt) = {
  let (ax, ay) = a
  let (bx, by) = b
  let dx = bx - ax
  let dy = by - ay
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let pos = 0.0
  while pos < L {
    let e = calc.min(L, pos + dash)
    draw.line(P(ax + ux * pos, ay + uy * pos), P(ax + ux * e, ay + uy * e), stroke: stroke(paint: col, thickness: lw))
    pos += dash + gap
  }
}

// 等高线图上的彩色圆点（半径 6.4 px）
#let cdot(x, y, col) = draw.circle(P(x, y), radius: 6.4 * u, fill: col, stroke: none)

// ---------------------------------------------------------------------
// 绘制入口
// ---------------------------------------------------------------------
#canvas({
  // 白色底：固定画布边界为整页
  draw.rect((0cm, 0cm), (18cm, -1436 * u * 1cm), fill: white, stroke: none)

  // ===================== 上半部分：四个三维曲面 =====================
  // 面板偏移（相对面板 a 的基准坐标）：b 右移 448、c 下移 381、d 右下
  let off-a = (0, 0)
  let off-b = (448, -1)
  let off-c = (-1.5, 381)
  let off-d = (447, 381)

  // 四张曲面的二次函数参数 (c1, c2, sp, sq, z0)：
  //   a: 谷在左前角 L，其余为高值平台；
  //   b: 左右两前沿角低、中央脊线高（左浅右深）；
  //   c: 右角陡降为深蓝，左侧保持高值；
  //   d: 与 c 类似但更平缓，右前角出现绿色过渡。
  let prm-a = (0.68, 0.32, 2.4, 0.95, 1.02)
  let prm-b = (0.42, 0.58, 2.4, 0.80, 1.00)
  let prm-c = (0.22, 0.78, 2.4, 1.00, 1.05)
  let prm-d = (0.30, 0.72, 2.4, 0.95, 1.00)

  // 峰值标记点（面板内原图像素坐标、颜色）
  let dot-a = (324.5, 166.5, rgb("#E13222"))
  let dot-b = (705 - 448, 186, rgb("#8D4282"))
  let dot-c = (261.5, 152, rgb("#0A0412"))
  let dot-d = (704.5 - 447, 131, rgb("#7CAE3B"))

  panel(off-a.at(0), off-a.at(1), prm-a, dot-a)
  panel(off-b.at(0), off-b.at(1), prm-b, dot-b)
  panel(off-c.at(0), off-c.at(1), prm-c, dot-c)
  panel(off-d.at(0), off-d.at(1), prm-d, dot-d)

  // 面板字母圆圈（位置取自原图）
  panel-letter(35.5, 63.5, "a")
  panel-letter(527.8, 62.2, "b")
  panel-letter(36.9, 466.6, "c")
  panel-letter(533.9, 463.2, "d")

  // 坐标轴文字（每幅面板：J、u2、u1）
  let j-pos = ((36, 215), (484, 214), (35, 596), (484, 596))
  let u2-pos = ((126, 360), (575, 358), (126, 740), (574, 740))
  let u1-pos = ((354, 372), (806, 373), (356, 755), (805, 755))
  for (x, y) in j-pos { axis-label-j(x, y) }
  for (x, y) in u2-pos { axis-label-u(x, y, "2") }
  for (x, y) in u1-pos { axis-label-u(x, y, "1") }

  // ===================== 图注 =====================
  let cap-style = (font: "Arial", size: 10.8pt, fill: c-ink)
  draw.content(
    P(21, 824),
    text(..cap-style, weight: "bold")[Figure 5.68: ] + text(..cap-style)[Illustration of the adaptation of the objective function of the nominal model by],
    anchor: "north-west",
  )
  draw.content(
    P(21, 857),
    text(..cap-style)[modifier adaptation scheme from (a) to (d).],
    anchor: "north-west",
  )

  // ===================== 下半部分：二维等高线图 =====================
  // 绘图框
  draw.rect(
    P(contour-box.x0, contour-box.y0),
    P(contour-box.x1, contour-box.y1),
    fill: white,
    stroke: stroke(paint: c-ink, thickness: 0.9pt),
  )
  // 等高线族（由内向外）
  for k in range(1, cont-kmax + 1) {
    draw-contour(k)
  }
  // 四边刻度（3 等分，向框内）
  let (bx0, by0, bx1, by1) = (contour-box.x0, contour-box.y0, contour-box.x1, contour-box.y1)
  for k in (1, 2) {
    let xt = bx0 + (bx1 - bx0) * k / 3
    draw.line(P(xt, by0), P(xt, by0 + 7), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    draw.line(P(xt, by1), P(xt, by1 - 7), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    let yt = by0 + (by1 - by0) * k / 3
    draw.line(P(bx0, yt), P(bx0 + 7, yt), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    draw.line(P(bx1, yt), P(bx1 - 7, yt), stroke: stroke(paint: c-ink, thickness: 0.8pt))
  }
  // 坐标轴名称：u2 在左（竖排），u1 在下（居中）
  draw.content(
    P(29, 1170),
    rotate(-90deg, text(font: "Times New Roman", style: "italic", size: 12pt, fill: c-ink)[u#sub[2]]),
    anchor: "center",
  )
  draw.content(
    P(342, 1416),
    text(font: "Times New Roman", style: "italic", size: 12pt, fill: c-ink)[u#sub[1]],
    anchor: "center",
  )
  // 四个工作点（颜色与原图一致）
  let pt-green = (395.5, 1095)
  let pt-black = (350.3, 1150)
  let pt-purple = (276.3, 1219)
  let pt-red = (392.4, 1264.2)
  // 工作点之间的修正路径（虚线）
  dashed-line(pt-green, pt-black)
  dashed-line(pt-black, pt-purple)
  dashed-line(pt-purple, pt-red)
  cdot(..pt-green, rgb("#89C763"))
  cdot(..pt-black, rgb("#231F20"))
  cdot(..pt-purple, rgb("#9E58A3"))
  cdot(..pt-red, rgb("#ED1C24"))
})
