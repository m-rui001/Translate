// =====================================================================
// 图 1.2 —— 五种分散/微乳液反应体系的示意图（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_1_2.png（1007×429 px）
//
// 绘制约定：
//   * 所有图形都由 CeTZ 代码显式绘制，语义、配色、文字与原图一致；
//   * 坐标直接沿用原图像素值（左上角为原点，y 向下），
//     由 `P(x, y)` 统一换算到画布坐标（单位 cm，y 向上），
//     便于逐项逐点对照原图核对；
//   * 图例：U 非极性相、P 极性相、K 催化剂、A 添加剂。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布尺寸按原图比例：1007 : 429，宽 24 cm
#let u = 24 / 1007
#set page(width: 24cm, height: 429 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（逐项取自原图）
// ---------------------------------------------------------------------
#let c-yellow = rgb("#FDBD29") // U 相（非极性相）的黄色
#let c-blue   = rgb("#0EAEE5") // P 相（极性相）的蓝色
#let c-green  = rgb("#89C763") // 热变形溶剂体系的绿色
#let c-gray   = rgb("#BBBDC0") // 纯溶剂体系的灰色
#let c-dot    = rgb("#939597") // Pickering 乳剂中纳米粒子的灰点
#let c-red    = rgb("#ED1C24") // 红箭头（更易分离和回收）
#let c-ink    = rgb("#222222") // 文字与轮廓线

// ---------------------------------------------------------------------
// 杯体几何常量（原图像素）
// ---------------------------------------------------------------------
#let rim-y     = 89  // 杯口横线
#let wall-end  = 209 // 直壁下端（底部弧线的起点）
#let half-w    = 59  // 杯体半宽（140.5 ~ 259.5 px）
#let bottom-ry = 16  // 底部弧线的垂直半径 → 杯底顶点 y = 225
#let surf-y    = 112 // 液面高度（左端）
#let surf-dy   = 3   // 液面自左向右下降 3 px（原图液面略带倾斜）

// 轮廓线样式：黑线 1.1 pt（原图约 2 px）
#let outline-stroke = stroke(paint: c-ink, thickness: 1.1pt)

// 文字样式
#let label-text(body) = text(weight: "bold", size: 10.5pt, fill: c-ink, body)
#let head-text(body) = text(size: 11.5pt, fill: c-ink, body)
#let caption-text(body) = text(weight: "bold", size: 13pt, fill: c-ink, body)

// ---------------------------------------------------------------------
// 基础图形：烧杯
// ---------------------------------------------------------------------

// 杯底半椭圆填充（下半部分，左端点 → 右端点，经过杯底顶点）
#let bottom-fill(xc, fill-color) = draw.arc(
  P(xc - half-w, wall-end),
  start: 180deg,
  stop: 360deg,
  radius: (half-w * u, bottom-ry * u),
  fill: fill-color,
  stroke: none,
)

// 液层列表：`layers` 为 (颜色, 上边界 y, 下边界 y) 的数组，自上而下排列；
// 最底层自动补上杯底半椭圆，使液体贴合杯形。
#let draw-liquid(xc, layers) = {
  for (col, y0, y1) in layers {
    draw.rect(
      P(xc - half-w, y0),
      P(xc + half-w, y1),
      fill: col,
      stroke: none,
    )
  }
  // 最底层的液体延续到杯底弧线
  bottom-fill(xc, layers.last().at(0))
}

// 液面斜线：自左向右略降，用比液体稍深的颜色画一条细线，还原原图的倾斜液面
#let surface-line(xc, col) = {
  draw.line(
    P(xc - half-w, surf-y),
    P(xc + half-w, surf-y + surf-dy),
    stroke: stroke(paint: col, thickness: 0.8pt),
  )
}

// 烧杯轮廓：杯口横线 + 两侧直壁 + 底部弧线，画在液体之上
#let beaker-outline(xc) = {
  draw.line(P(xc - half-w, rim-y), P(xc + half-w, rim-y), stroke: outline-stroke)
  draw.line(P(xc - half-w, rim-y), P(xc - half-w, wall-end), stroke: outline-stroke)
  draw.line(P(xc + half-w, rim-y), P(xc + half-w, wall-end), stroke: outline-stroke)
  draw.arc(
    P(xc - half-w, wall-end),
    start: 180deg,
    stop: 360deg,
    radius: (half-w * u, bottom-ry * u),
    stroke: outline-stroke,
  )
}

// 液面高度标记（原图每个烧杯右上角的小倒三角 + 液面短横线）
#let level-mark(xc) = {
  let cx = xc + 33 // 标记中心距杯心 33 px
  // 倒三角（只描边）
  draw.line(
    P(cx - 5.5, 91),
    P(cx + 5.5, 91),
    P(cx, 101.5),
    close: true,
    stroke: stroke(paint: c-ink, thickness: 0.7pt),
  )
  // 液面高度的短横线（右侧液面已下降 surf-dy）
  let ys = surf-y + surf-dy - 1
  draw.line(P(cx - 13, ys), P(cx + 13, ys), stroke: stroke(paint: c-ink, thickness: 1pt))
}

// ---------------------------------------------------------------------
// 基础图形：搅拌器
// ---------------------------------------------------------------------

// 搅拌桨单片叶片：尖点在轴心 (xc, cy)，向 sign 方向（-1 左 / +1 右）张开；
// 外缘由一段半椭圆弧构成，形状与原图的“蝴蝶”桨一致。
#let blade(xc, yc, sign) = {
  let inner = 18   // 叶片外缘到轴心的水平距离
  let rx = 2.5     // 外缘向外鼓出的幅度（外缘近似竖直、微凸）
  let ry = 10      // 叶片外缘的垂直半高
  let cx = xc + sign * inner
  // 外缘：从顶部 (θ = -90°) 经最外点 (θ = 0°) 到底部 (θ = +90°)，只鼓出 rx
  let pts = ()
  for i in range(0, 13) {
    let th = (-90 + i * 15) * 1deg
    pts.push(P(cx + sign * rx * calc.cos(th), yc + ry * calc.sin(th)))
  }
  // 轴心尖点 + 外缘，闭合成单片叶片（白底黑边，与原图的“蝴蝶”桨一致）
  draw.line(
    P(xc, yc),
    ..pts,
    close: true,
    fill: rgb("#F8F8F8"),
    stroke: stroke(paint: c-ink, thickness: 1pt),
  )
}

// 搅拌器：竖轴（自旋转箭头中心到桨叶根部）+ 对称的两片叶片 + 顶部旋转箭头
//   yc：桨叶中心的高度（烧杯一/二为 207.5，烧杯三因液层较浅上移到 195.5）
#let stirrer(xc, yc: 207.5) = {
  // 竖直搅拌轴
  draw.line(P(xc, 66), P(xc, yc), stroke: stroke(paint: c-ink, thickness: 1pt))
  // 左右两片桨叶
  blade(xc, yc, -1)
  blade(xc, yc, 1)
  // 旋转方向示意：围绕轴的椭圆环（右侧留出开口，供箭头穿过）
  // 椭圆中心 (xc, 66)，水平半径 17 px、垂直半径 7 px；弧从 20° 逆时针到 340°
  let a0 = 20deg
  let a1 = 340deg
  draw.arc(
    P(xc + 17 * calc.cos(a0), 66 - 7 * calc.sin(a0)),
    start: a0,
    stop: a1,
    radius: (17 * u, 7 * u),
    stroke: stroke(paint: c-ink, thickness: 1pt),
  )
  // “>”形旋转箭头：尖端在椭圆右侧，两翼分别指向左上和左下
  draw.line(P(xc - 12, 48), P(xc + 14, 63), P(xc - 15, 80),
    stroke: stroke(paint: c-ink, thickness: 1pt))
}

// ---------------------------------------------------------------------
// 基础图形：六角交错点阵（纳米粒子 / 微乳液滴）
// ---------------------------------------------------------------------

// 在 y0..y1 范围内画交错圆点；最下一行若越过直壁末端，则按杯底椭圆收窄。
//   dx, dy：点距（px）；r：圆点半径（px）；col：点颜色
#let dot-grid(xc, y0, y1, dx, dy, r, col) = {
  let row = 0
  let y = y0
  while y <= y1 {
    // 奇数行水平错开半个点距，形成六角密排
    let xoff = if calc.odd(row) { dx / 2 } else { 0 }
    // 每行可排布的水平半宽
    let hw = if y <= wall-end {
      half-w - 3
    } else {
      // 位于杯底弧线内：半宽按椭圆方程收缩
      let t = (y - wall-end) / bottom-ry
      half-w * calc.sqrt(calc.max(0, 1 - t * t)) - 3
    }
    let x = xc - hw + xoff
    while x <= xc + hw {
      draw.circle(P(x, y), radius: r * u, fill: col, stroke: none)
      x += dx
    }
    y += dy
    row += 1
  }
}

// ---------------------------------------------------------------------
// 底板文字：顶部名称、左侧图例、烧杯说明、底部反应箭头
// ---------------------------------------------------------------------

// 顶部名称（各烧杯上方居中）
#let top-labels() = {
  // 原图顶部名称中心 y≈30（比原稿 y=41 高 11 px，贴近页顶）
  draw.content(P(37, 30), head-text[添加剂], anchor: "center")
  draw.content(P(191, 30), head-text[无], anchor: "center")
  draw.content(P(359, 30), head-text[纳米粒子], anchor: "center")
  draw.content(P(538, 30), head-text[清洁剂], anchor: "center")
  draw.content(P(715, 30), head-text[溶剂], anchor: "center")
  draw.content(P(905, 30), head-text[溶剂], anchor: "center")
}
// 左侧图例（U/P/K/A 的含义）
#let legend() = {
  let entries = (
    ("U", "非极性"),
    ("P", "极性"),
    ("K", "催化剂"),
    ("A", "添加剂"),
  )
  for (i, (k, v)) in entries.enumerate() {
    draw.content(
      P(12, 141 + i * 25),
      text(size: 10pt, fill: c-ink)[#k：#v],
      anchor: "west",
    )
  }
}

// 烧杯下方两行说明文字（`cx`、`cy` 为块中心）
#let caption(cx, cy, line1, line2) = {
  draw.content(P(cx, cy - 11), caption-text(line1), anchor: "center")
  draw.content(P(cx, cy + 11), caption-text(line2), anchor: "center")
}

// 底部反应方向箭头：`dir` 为 1（向右，绿色）或 -1（向左，红色）；
//   tx：说明文字的水平中心（原图两行文字并非严格居中于箭头）
#let reaction-arrow(y, col, dir, tx, text-body) = {
  let x0 = 202
  let x1 = 930
  let (start, end) = if dir > 0 { (x0, x1) } else { (x1, x0) }
  // 箭头主体（粗线）
  draw.line(
    P(start, y),
    P(end, y),
    stroke: stroke(paint: col, thickness: 2.2pt),
  )
  // 箭头头部：两条等腰斜线
  let back = 17
  let spread = 9
  draw.line(
    P(end, y),
    P(end - dir * back, y - spread),
    stroke: stroke(paint: col, thickness: 2.2pt),
  )
  draw.line(
    P(end, y),
    P(end - dir * back, y + spread),
    stroke: stroke(paint: col, thickness: 2.2pt),
  )
  // 箭头上方的说明文字
  draw.content(P(tx, y - 15), text(size: 12pt, fill: c-ink, text-body), anchor: "center")
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：铺满整张原图范围，既作背景也把画布边界固定在 (0,0)~(1007,429)，
  // 避免 CeTZ 按内容包围盒自动裁切造成坐标漂移
  draw.rect(P(0, 0), P(1007, 429), fill: white, stroke: none)

  // --- 顶部名称与左侧图例 ---
  top-labels()
  legend()

  // --- 烧杯一：纯机械的分散（U 在上，P+K 在下） ---
  {
    let xc = 200.5
    draw-liquid(xc, (
      (c-yellow, surf-y, 167),
      (c-blue, 167, wall-end),
    ))
    surface-line(xc, rgb("#E4A622"))
    level-mark(xc)
    beaker-outline(xc)
    stirrer(xc)
    // 相标注（左对齐）
    draw.content(P(150, 133), label-text[U], anchor: "west")
    draw.content(P(158, 185), label-text[P+K], anchor: "west")
    caption(169, 267, [纯机械的], [分散])
  }

  // --- 烧杯二：Pickering 乳剂（U+P+A+K，黄色相中分散灰色纳米粒子） ---
  {
    let xc = 389.5
    draw-liquid(xc, (
      (c-yellow, surf-y, wall-end),
    ))
    // 纳米粒子点阵（六角交错，点径 2.7 px）
    dot-grid(xc, 121, 220, 15.5, 9, 2.7, c-dot)
    surface-line(xc, rgb("#E4A622"))
    level-mark(xc)
    beaker-outline(xc)
    stirrer(xc)
    draw.content(P(xc, 150), label-text[U+P+A+K], anchor: "center")
    caption(374, 267, [皮克林], [乳剂])
  }

  // --- 烧杯三：微乳液系统（U+A / 微乳液带 / P+A+K 三层） ---
  {
    let xc = 561.5
    draw-liquid(xc, (
      (c-yellow, surf-y, 153),
      (c-blue, 153, wall-end), // 微乳液带与下层均为蓝色连续相
    ))
    // 微乳液带：蓝色底上密排黄色液滴点阵（原图中蓝底黄点）
    dot-grid(xc, 156, 193, 7.2, 4.2, 1.7, c-yellow)
    // 三条分界线：液面、黄/乳带、乳带/蓝
    surface-line(xc, rgb("#E4A622"))
    draw.line(P(xc - half-w, 153), P(xc + half-w, 153),
      stroke: stroke(paint: rgb("#6FA9A8"), thickness: 0.7pt))
    draw.line(P(xc - half-w, 196), P(xc + half-w, 196),
      stroke: stroke(paint: rgb("#5A9FB5"), thickness: 0.7pt))
    level-mark(xc)
    beaker-outline(xc)
    stirrer(xc, yc: 195.5)
    draw.content(P(512, 131), label-text[U+A], anchor: "west")
    draw.content(P(xc, 176), label-text[U+P+A+K], anchor: "center")
    draw.content(P(xc, 214), label-text[P+A+K], anchor: "center")
    caption(532, 267, [微乳液], [系统])
  }

  // --- 烧杯四：热变形溶剂系统（均匀绿色相 U+P+A+K） ---
  {
    let xc = 740
    draw-liquid(xc, (
      (c-green, surf-y, wall-end),
    ))
    surface-line(xc, rgb("#79B357"))
    level-mark(xc)
    beaker-outline(xc)
    draw.content(P(xc, 152), label-text[U+P+A+K], anchor: "center")
    caption(698, 267, [热变形], [溶剂系统])
  }

  // --- 烧杯五：溶剂纯净反应物（均匀灰色相 U+A+K，无搅拌） ---
  {
    let xc = 928
    draw-liquid(xc, (
      (c-gray, surf-y, wall-end),
    ))
    surface-line(xc, rgb("#A7A9AC"))
    level-mark(xc)
    beaker-outline(xc)
    draw.content(P(xc, 152), label-text[U+A+K], anchor: "center")
    caption(903, 267, [溶剂], [纯净反应物])
  }

  // --- 底部两条相反方向的反应路径 ---
  // 绿色向右箭头：进入反应 → 更高效的反应步骤
  reaction-arrow(348, c-green, 1, 512, [更高效的反应步骤])
  // 红色向左箭头：产物回流 → 更易于催化剂分离和回收
  reaction-arrow(406, c-red, -1, 489, [更易于催化剂分离和回收])
})
