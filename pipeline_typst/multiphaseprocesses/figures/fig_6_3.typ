// =====================================================================
// 图 6.3 —— 多起点迭代的 CAMD 设计循环流程（示意图）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_6_3.png（1062×395 px）
//
// 全部用 CeTZ 按原图像素坐标手绘：背景三层灰框、橙色圆角流程面板、
// 蓝色圆/圆角方框、判断圈（假）、图标（烧瓶、三角形分离谱、绿植、
// 工厂、试管、人物）与箭头。坐标左上原点、y 向下，经 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 1062×395，宽 19 cm
#let W = 19
#let u = W / 1062
#let H = 395
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 像素长度 → cm
#let L(v) = v * u

// 颜色（取自原图像素）
#let c-ink = rgb("#221f20")
#let c-orange = rgb("#fdbd29")
#let c-cyan = rgb("#0eaee5")
#let c-gray = rgb("#bfc1c4")
#let c-factory = rgb("#bbbdc0")
#let c-tube-liq = rgb("#6d6e70")
#let c-green = rgb("#89c763")
#let c-red = rgb("#ed1c24")

// 开口“>”形箭头头部：尖端 (x, y)，方向向量 (dx, dy)（屏幕坐标，y 向下）
#let open-head(x, y, dx, dy, len: 9, half: 9) = {
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  for sgn in (-1, 1) {
    let wx = x - ux * len - sgn * uy * half
    let wy = y - uy * len + sgn * ux * half
    draw.line(P(x, y), P(wx, wy), stroke: 1.1pt + c-ink)
  }
}

// 直线箭头（带开口头部）
#let arr(x0, y0, x1, y1, len: 9, half: 9) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.1pt + c-ink)
  open-head(x1, y1, x1 - x0, y1 - y0, len: len, half: half)
}

// 折角式箭头头部（原图“斜向/转折箭头”的直角双翼：一翼水平、一翼竖直）
#let corner-head(x, y, wx, wy, l: 12) = {
  draw.line(P(x, y), P(x + wx * l, y), stroke: 1.1pt + c-ink)
  draw.line(P(x, y), P(x, y + wy * l), stroke: 1.1pt + c-ink)
}

// 蓝色圆角方框：青色标题栏 + 白色主体（标题位置/字号按原图逐框量取）
#let panel-box(x0, y0, x1, y1, title, tx, ty, ts) = {
  let yh = 199.5 // 标题栏下沿（原图）
  // 白色主体圆角背景
  draw.rect(P(x0, y0), P(x1, y1), radius: L(9), fill: white, stroke: 1.2pt + c-cyan)
  // 青色标题栏（上圆角用叠放矩形近似）
  draw.rect(P(x0 + 1, y0 + 1), P(x1 - 1, yh), radius: L(8), fill: c-cyan, stroke: none)
  draw.rect(P(x0 + 1, yh - 9), P(x1 - 1, yh), fill: c-cyan, stroke: none)
  // 标题文字
  draw.content(P(tx, ty), anchor: "west", text(size: ts, fill: c-ink, title))
}

// 椭圆顶点采样（用于烧瓶口的翻边椭圆）
#let ellipse-pts(cx, cy, rx, ry, n: 24) = {
  let out = ()
  for i in range(n) {
    let a = 2 * calc.pi * i / n
    out.push(P(cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  out
}

// Catmull–Rom 闭合样条采样（用于叶片、瓶体等平滑轮廓）
#let smooth-closed(points, segs: 6) = {
  let n = points.len()
  let out = ()
  for i in range(n) {
    let p0 = points.at(calc.rem(i - 1 + n, n))
    let p1 = points.at(i)
    let p2 = points.at(calc.rem(i + 1, n))
    let p3 = points.at(calc.rem(i + 2, n))
    for j in range(segs) {
      let t = j / segs
      let t2 = t * t
      let t3 = t2 * t
      let fx(v0, v1, v2, v3) = 0.5 * (2 * v1 + (-v0 + v2) * t + (2 * v0 - 5 * v1 + 4 * v2 - v3) * t2 + (-v0 + 3 * v1 - 3 * v2 + v3) * t3)
      out.push((fx(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), fx(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out
}

// 像素点列表 → 画布点列表
#let to-canvas(pts) = {
  let out = ()
  for (x, y) in pts { out.push(P(x, y)) }
  out
}

// 锥形瓶（带椭圆瓶口、圆肩圆底、表面高低起伏的液体）
// neck-x 为瓶颈中心，rim-y 为瓶口中心 y，base-y 为瓶底，base-half 为瓶底半宽，
// liq 为液体像素多边形（原图逐点量取），col 为轮廓/液体颜色
#let flask(cx, rim-y, base-y, base-half, body-pts, liq-pts, col, liq-col) = {
  // 瓶身轮廓：从左颈底 → 左肩 → 底 → 右肩 → 右颈底（先白底遮挡后方物体）
  let body = ((cx - 8, rim-y + 2),)
  for p in body-pts { body.push(p) }
  body.push((cx + 8, rim-y + 2))
  draw.line(..to-canvas(body), close: true, fill: white, stroke: none)
  // 瓶内液体（表面高低起伏，原图逐点量取）
  draw.line(..to-canvas(liq-pts), close: true, fill: liq-col, stroke: none)
  // 瓶身轮廓描边
  draw.line(..to-canvas(body), stroke: 1.3pt + col, fill: none, join: "round")
  // 瓶口椭圆翻边（白底覆盖瓶颈顶端）
  draw.line(..ellipse-pts(cx, rim-y, 8.6, 3.0), close: true, fill: white, stroke: 1.4pt + col, join: "round")
}

// 试管图标：cx 为中心，管口 y0（原图 y≈263.5），底部 y≈290；带灰色液体与 2 个气泡
#let test-tube(cx, y0) = {
  let w = 4.5
  // 管体（白色、圆底）
  draw.rect(P(cx - w, y0), P(cx + w, y0 + 26.5), radius: L(w), fill: white, stroke: 1.2pt + c-ink)
  // 灰色液体：上表面左高右低（原图斜液面），下随圆底
  let liq = (
    (cx - w + 0.2, y0 + 9.0), (cx + w - 0.2, y0 + 10.5), (cx + w - 0.2, y0 + 22.2),
    (cx + w - 1.6, y0 + 25.0), (cx, y0 + 26.0), (cx - w + 1.6, y0 + 25.0),
    (cx - w + 0.2, y0 + 22.4),
  )
  draw.line(..to-canvas(liq), close: true, fill: c-tube-liq, stroke: none)
  // 管口翻边
  draw.line(P(cx - w - 1.5, y0), P(cx + w + 1.5, y0), stroke: 1.3pt + c-ink)
  // 气泡（原图 2 个，位于管口上方偏右）
  draw.circle(P(cx + 1.0, y0 - 4.0), radius: L(1.5), fill: c-ink, stroke: none)
  draw.circle(P(cx - 1.5, y0 - 8.0), radius: L(1.4), fill: c-ink, stroke: none)
}

// 人物图标：cx 为头部中心 x，head-y 为头部中心 y（原图 head-y=281）
#let person(cx, head-y) = {
  // 头部
  draw.circle(P(cx, head-y), radius: L(9.0), fill: white, stroke: 1.2pt + c-ink)
  // 肩/身（圆肩、平底，底 y=head-y+27）
  let body-pts = (
    (cx - 14, head-y + 27), (cx - 14, head-y + 21), (cx - 12.5, head-y + 16.5),
    (cx - 8.5, head-y + 12.5), (cx - 3.5, head-y + 11), (cx + 4.5, head-y + 11),
    (cx + 9.5, head-y + 12.5), (cx + 13.5, head-y + 16.5), (cx + 14, head-y + 21),
    (cx + 14, head-y + 27),
  )
  draw.line(..to-canvas(smooth-closed(body-pts, segs: 4)), close: true, fill: white, stroke: 1.4pt + c-ink, join: "round")
}

// 判断圈“假”：白色圆 + 字（原图“假”字相对圆心偏左约 12px、偏下约 2.5px）
#let jia(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: L(r), fill: white, stroke: 1.2pt + c-ink)
  draw.content(P(cx - 12, cy + 2.5), anchor: "center", text(size: 7.5pt, fill: c-ink)[假])
}

#context canvas({
  // 白色满幅底板，固定画布范围
  draw.rect(P(0, 0), P(1062, H), fill: white, stroke: none)

  // -----------------------------------------------------------------
  // 一、背景：三层错位叠放的灰色圆角“窗口”边框（每层 963×253，偏移 (30,30)）
  // -----------------------------------------------------------------
  for (x0, y0) in ((81, 14), (51, 45), (21, 75)) {
    draw.rect(P(x0, y0), P(x0 + 963, y0 + 253), radius: L(12), fill: white, stroke: 1.3pt + c-gray)
  }

  // -----------------------------------------------------------------
  // 二、橙色圆角流程面板
  // -----------------------------------------------------------------
  draw.rect(P(13, 77), P(980.5, 328), radius: L(14), fill: c-orange, stroke: 1.5pt + c-ink)

  // -----------------------------------------------------------------
  // 三、顶部回路横线（“假”分支回到 ++1）及各判断圈
  // -----------------------------------------------------------------
  draw.line(P(174, 134), P(850, 134), stroke: 1.1pt + c-ink)
  open-head(174, 134, -1, 0, len: 9, half: 8)
  for (cx, cy, r) in ((367, 133.5, 26.5), (537, 133.5, 26.5), (705.5, 133.5, 26.5), (874, 133.5, 23)) {
    jia(cx, cy, r)
  }

  // -----------------------------------------------------------------
  // 四、左侧：启动 / ++1 / DoF 与数据率柱
  // -----------------------------------------------------------------
  // 启动 圆（青色，r≈31）
  draw.circle(P(64, 134), radius: L(31), fill: c-cyan, stroke: 1.2pt + c-ink)
  draw.content(P(57.5, 138.5), anchor: "center", text(size: 8.6pt, fill: c-ink)[启动])
  // ++1 圆（白色，r≈24.5）
  draw.circle(P(144.5, 133.5), radius: L(24.5), fill: white, stroke: 1.2pt + c-ink)
  draw.content(P(146, 135.5), anchor: "center", text(size: 9.2pt, fill: c-ink)[++1])

  // 启动 → DoF：先竖直向下，再沿 45° 斜向右下，末端为直角双翼箭头（原图样式）
  draw.line(P(61, 166), P(61, 180), P(73, 194), stroke: 1.1pt + c-ink)
  corner-head(73, 194, -1, -1, l: 12)
  // ++1 → DoF：先竖直向下，再沿 45° 斜向左下，末端为直角双翼箭头
  draw.line(P(145, 163), P(145, 181), P(133, 194), stroke: 1.1pt + c-ink)
  corner-head(133, 194, 1, -1, l: 12)

  // DoF 圆（青色，r≈34，圆心 y≈228）
  draw.circle(P(102.5, 228), radius: L(34), fill: c-cyan, stroke: 1.2pt + c-ink)
  draw.content(P(102.5, 214), anchor: "center", text(size: 8.2pt, fill: c-ink)[DoF])
  draw.content(P(96.5, 239), anchor: "center", text(size: 8.2pt, fill: c-ink)[念气])

  // 数据率白色圆角柱（带黑色细描边，原图有轮廓线）
  draw.rect(P(167.5, 157), P(193.5, 301), radius: L(13), fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(189, 235.5), anchor: "center", text(size: 4.2pt, tracking: 0.12em, fill: c-ink)[数据率: %])

  // DoF → 数据率柱 → 反应（水平箭头，y≈221.5）
  arr(140, 221.5, 165, 221.5, len: 11.5, half: 8.5)
  arr(194, 221.5, 220, 221.5, len: 9, half: 8.5)

  // -----------------------------------------------------------------
  // 五、四个功能方框
  // -----------------------------------------------------------------
  // 1) 反应（两只锥形瓶：左黑瓶在前、右红瓶在后）
  panel-box(223, 157.5, 338, 303, [反应], 239.5, 181.2, 8.1pt)
  // 红瓶（后方）：口径 (301,214)，底 y≈273.5
  flask(
    299.5, 214, 273.5, 21.5,
    (
      (290, 232), (288, 236), (285, 242), (282.5, 249), (280.5, 255), (279, 260),
      (279.5, 264), (281, 268), (284, 271), (288, 272.5), (299, 273.5), (310, 273),
      (316, 271.5), (319, 270), (321, 266), (323, 262), (322.5, 257), (321, 252),
      (318, 246), (315, 240), (312, 235), (308, 231),
    ),
    (
      (284, 258), (285, 253), (288, 249.5), (292, 248.5), (295, 250.5), (298, 252.5),
      (301, 252), (304, 249.5), (307, 248.5), (310, 250), (313, 254), (315, 258),
      (316, 262), (316, 265), (314, 267), (310, 268), (300, 268.5), (290, 268),
      (286, 266), (284, 262),
    ),
    c-red, c-red,
  )
  // 黑瓶（前方）：口径 (261,225)，底 y≈289.5
  flask(
    261, 225, 289.5, 25.5,
    (
      (252, 245), (248.5, 251), (245, 256), (242.5, 261), (240, 267), (238, 273),
      (236.5, 278), (236.5, 283), (238.5, 286.5), (243, 288.5), (250, 289.5), (261, 289.8),
      (272, 289.5), (279, 288.5), (283.5, 286.5), (285.5, 283), (285.5, 278), (284, 273),
      (282, 267), (280, 261), (277, 255.5), (274, 250.5), (270, 245),
    ),
    (
      (246.5, 274), (249.5, 269), (253.5, 265), (258, 262.3), (261, 262.8), (264, 267),
      (267, 269.3), (270, 264), (273, 262.5), (276, 264), (279, 269), (280.3, 274),
      (280.3, 278), (279, 281), (274, 282), (262, 282.5), (252, 282), (247, 280),
      (245, 277),
    ),
    c-ink, c-ink,
  )

  // 2) 分离（三角形外框 + 灰色扇形谱带 + 6 条带端点黑点的谱线）
  panel-box(392, 157.5, 507, 303, [分离], 398.5, 183.7, 9.8pt)
  //   三角形外框（顶点 (450.5,213)，底边 (397,288.5)-(504,288.5)）
  draw.line(..to-canvas(((450.5, 214), (504, 289.2), (397, 289.2))), close: true, stroke: 1.0pt + c-ink, fill: white, join: "round")
  //   灰色扇形区域（原图灰色填充的扇形）
  let fan-pts = (
    (438, 258), (456, 257), (470, 260.5), (480, 265.5), (489, 273.5), (497, 282.5), (501, 288.8),
    (398, 288.8), (400, 284.5), (406, 281.5), (410, 276.5), (415, 272.5), (421, 269.5), (427, 265.5), (433, 261.5),
  )
  draw.line(..to-canvas(fan-pts), close: true, fill: c-gray, stroke: none)
  //   6 条谱线（原图逐条量取端点），两端各一黑点
  let spec = (
    ((427, 264), (441, 259)), ((421, 269), (454, 258)), ((417, 273), (468, 261.5)),
    ((406, 278.5), (478, 266.5)), ((408, 282.5), (487, 274.5)), ((405, 285.5), (495, 282)),
  )
  for (a, b) in spec {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.0pt + c-ink)
    draw.circle(P(a.at(0), a.at(1)), radius: L(2.4), fill: c-ink, stroke: none)
    draw.circle(P(b.at(0), b.at(1)), radius: L(2.4), fill: c-ink, stroke: none)
  }

  // 3) Green Chem.（绿植：地面线、茎、两片大叶与叶脉）
  panel-box(562, 157.5, 678, 303, [Green Chem.], 565.5, 178.7, 9.85pt)
  //   地面线
  draw.line(P(604, 279), P(642, 279), stroke: 1.3pt + c-ink)
  //   茎与叶柄
  draw.line(P(626, 279), P(626, 266), stroke: 1.4pt + c-ink)
  draw.line(P(626, 266), P(617, 260), P(611, 255), stroke: 1.2pt + c-ink)
  draw.line(P(626, 266), P(628, 259), stroke: 1.2pt + c-ink)
  //   右叶（大叶，尖端指向右上）
  let leaf-r = (
    (631, 261), (641, 259.5), (648, 256.5), (652.5, 251), (654.5, 244), (655.5, 235),
    (657, 228), (652, 225.5), (645, 225), (637, 226.5), (629, 231), (622.5, 238.5),
    (619.5, 246), (621, 253), (625, 257.5), (628.5, 260.5),
  )
  draw.line(..to-canvas(smooth-closed(leaf-r, segs: 4)), close: true, fill: c-green, stroke: 1.1pt + c-ink, join: "round")
  //   右叶脉
  draw.line(P(628, 259), P(633, 250), P(640, 238), stroke: 1.0pt + c-ink)
  //   左叶（尖端指向左上）
  let leaf-l = (
    (582, 239), (588, 237.5), (595, 237), (601, 237.5), (607, 240), (610.5, 244),
    (612.5, 248), (613, 252), (611, 256), (608, 259.5), (604, 261), (599, 261),
    (594, 259), (590, 255), (587, 250), (584, 245), (582, 241),
  )
  draw.line(..to-canvas(smooth-closed(leaf-l, segs: 4)), close: true, fill: c-green, stroke: 1.1pt + c-ink, join: "round")
  //   左叶脉
  draw.line(P(610, 256), P(601, 250.5), P(595, 247), stroke: 1.0pt + c-ink)

  // 4) Economy（厂房：锯齿轮屋顶 + 烟囱 + 5×2 窗）
  panel-box(733, 157.5, 848, 303, [Economy], 750.5, 180.7, 9.9pt)
  //   屋顶（含锯齿与右侧烟囱，灰色填充）
  let roof = (
    (747, 244), (747, 241.5), (774, 222), (775, 238), (797, 222), (798, 238),
    (820, 222), (825, 211.5), (834, 211.5), (834, 244),
  )
  draw.line(..to-canvas(roof), close: true, fill: c-factory, stroke: 1.0pt + c-ink, join: "miter")
  //   厂房主体
  draw.rect(P(747, 244), P(834, 291), fill: c-factory, stroke: 1.0pt + c-ink)
  //   两排 5×2 白色窗口
  for row in range(2) {
    for col in range(5) {
      let wx = 758 + col * 14
      let wy = 254 + row * 18
      draw.rect(P(wx, wy), P(wx + 10.5, wy + 10.5), fill: white, stroke: 0.9pt + c-ink)
    }
  }

  // -----------------------------------------------------------------
  // 六、方框之间的连接：竖直双向箭头 + 水平箭头 + 试管/人物图标
  // -----------------------------------------------------------------
  for (gx, ax0, ax1) in ((366, 345, 385), (537, 516, 556), (705, 685, 725), (874, 853, 899)) {
    // 竖直双向箭头（y 161..256，两端开口头 len/half=8）
    draw.line(P(gx, 161), P(gx, 256), stroke: 1.1pt + c-ink)
    open-head(gx, 160, 0, -1, len: 8, half: 8)
    open-head(gx, 256, 0, 1, len: 8, half: 8)
    // 水平箭头（从左框指向右框，位于 y = 221.5）
    arr(ax0, 221.5, ax1, 221.5, len: 9, half: 9)
    // 底部图标：试管（左）+ 人物（右）
    test-tube(gx - 14.5, 263.5)
    person(gx + 4, 281)
  }

  // -----------------------------------------------------------------
  // 七、右侧：结束本轮 圆 + 多起点标注
  // -----------------------------------------------------------------
  draw.circle(P(932, 222), radius: L(32), fill: c-cyan, stroke: 1.2pt + c-ink)
  draw.content(P(934, 224), anchor: "center", text(size: 5.2pt, fill: c-ink)[结束本轮])

  // 多起点：左下→右上的斜向双箭头（带直角双翼头）+ 文字
  draw.line(P(994, 344), P(1048, 290), stroke: 1.1pt + c-ink)
  corner-head(994, 344, 1, -1, l: 12)
  corner-head(1048, 290, -1, 1, l: 12)
  draw.content(P(974, 375.5), anchor: "center", text(size: 8.8pt, fill: c-ink)[多起点])
})
