// =====================================================================
// 图 4.111 —— 颗粒质量分数对 Sauter 平均粒径的影响（曲线图 + SEM 对照）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_111.png（840×480 px）
//
// 绘制约定：
//   * 左侧为 MATLAB 风格的带误差棒散点 + 拟合曲线图；
//     绿色实心三角：无 SX 实验值；绿色实线/虚线：无 SX 的 1/w 拟合与
//     六方密堆积预测；蓝色圆点/实线：有 SX 实验值与 1/w 拟合；
//   * 右侧两幅 SEM 照片（上：without SX；下：with SX）用程序化生成的
//     灰度球体颗粒群示意（固定伪随机序列，逐颗粒带高光），并带 200 nm
//     比例尺，整体保持与原图一致的明暗分布；
//   * 所有坐标均取自原图像素，由 P(x, y) 换算到 cm（y 向上）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：15 cm 宽，按原图比例 840 : 480
#let W = 15
#let u = W / 840
#set page(width: W * 1cm, height: 480 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-ink   = rgb("#1A1A1A") // 文字、边框
#let c-green = rgb("#89C763") // 无 SX 数据与拟合曲线（绿）
#let c-blue  = rgb("#0EAEE5") // 有 SX 数据与拟合曲线（蓝）

// ---------------------------------------------------------------------
// 左侧绘图区几何（原图像素，逐项量取）
// ---------------------------------------------------------------------
#let fx0 = 95   // 左边框（w ≈ 0.349）
#let fx1 = 591  // 右边框（w ≈ 1.049）
#let fy-top = 24 // 上边框（d = 100 μm）
#let fy-bot = 389.5 // 下边框（d = 0 μm）
#let wx0 = 0.4 // 横轴第一个主刻度
#let px0 = 131 // 0.4 所在像素列
#let w-scale = 708.3 // 每 1 wt% 对应像素
#let fy-scale = 3.655 // 每 1 μm 对应像素

// 数据坐标 → 像素坐标
#let px(w) = px0 + (w - wx0) * w-scale
#let py(d) = fy-bot - d * fy-scale

// 文字样式
#let tick-text(body) = text(size: 9pt, fill: c-ink, body)
#let axis-text(body) = text(size: 11pt, fill: c-ink, body)
#let legend-text(body) = text(size: 8.8pt, fill: c-ink, body)
#let sem-title(body) = text(size: 13.5pt, fill: c-ink, body)

// 曲线与误差棒线宽
#let fit-stroke = stroke(paint: c-green, thickness: 0.95pt)
#let pred-stroke = stroke(paint: c-green, thickness: 0.85pt, dash: (3.2pt, 2pt))
#let blue-stroke = stroke(paint: c-blue, thickness: 0.95pt)

// ---------------------------------------------------------------------
// 实验数据（w / wt%, d / μm, 误差下界, 误差上界）—— 由原图量取
// ---------------------------------------------------------------------
#let data-green = (
  (0.40, 45.6, 28.9, 64.2),
  (0.60, 28.0, 20.5, 30.2),
  (0.80, 22.8, 16.0, 31.6),
  (1.00, 16.0, 10.0, 20.7),
)
#let data-blue = (
  (0.60, 21.75, 13.3, 29.4),
  (0.75, 17.5, 11.4, 24.2),
  (0.875, 13.5, 9.7, 17.1),
  (1.00, 12.4, 8.4, 15.0),
)

// ---------------------------------------------------------------------
// SEM 颗粒群示意：固定伪随机序列生成灰度球体
// ---------------------------------------------------------------------
// 线性同余哈希：把整数映射到 [0, 1) 的确定值
#let hash(i) = calc.rem(i * 1103515245 + 12345, 2147483648) / 2147483648

// 在一幅 SEM 面板内铺满带高光的球体
//   x0,y0,x1,y1：面板像素范围；dx,dy：颗粒网格步距；r：颗粒基准半径；
//   seed：随机种子；skip：空缺比例（模拟颗粒团聚间的空隙）
#let sem-panel(x0, y0, x1, y1, dx, dy, r, seed, skip) = {
  // 深灰背景（SEM 的暗部间隙）
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb(38, 40, 42), stroke: none)
  let nrow = int((y1 - y0) / dy) + 2
  let ncol = int((x1 - x0) / dx) + 2
  for row in range(0, nrow) {
    for col in range(0, ncol) {
      let h1 = hash(row * 997 + col * 37 + seed)
      let h2 = hash(row * 991 + col * 53 + seed + 733)
      let h3 = hash(row * 977 + col * 71 + seed + 1777)
      // 六方错排 + 小抖动
      let xoff = if calc.odd(row) { 0.5 } else { 0.0 }
      let cx = x0 + (col + xoff) * dx + (h1 - 0.5) * dx * 0.35
      let cy = y0 + 0.25 * dy + row * dy + (h2 - 0.5) * dy * 0.35
      // 空缺：形成 SEM2 中可见的暗色孔洞
      if skip > 0 and h1 < skip { continue }
      // 颗粒半径与灰度随机变化
      let rr = r * (0.82 + 0.32 * h3)
      let g = 78 + int(h2 * 55)
      // 球体底色（略偏冷灰）
      draw.circle(
        P(cx, cy),
        radius: rr * u,
        fill: rgb(g - 6, g - 2, g),
        stroke: stroke(paint: rgb(28, 30, 32), thickness: 0.35pt),
      )
      // 左上偏移的高光小圆，营造球面的立体感
      draw.circle(
        P(cx - rr * 0.24, cy - rr * 0.26),
        radius: rr * 0.48 * u,
        fill: rgb(g + 42, g + 46, g + 47),
        stroke: none,
      )
    }
  }
  // 用白色条带遮住溢出面板边界的颗粒
  draw.rect(P(x0 - 12, y0 - 12), P(x1 + 12, y0), fill: white, stroke: none)
  draw.rect(P(x0 - 12, y1), P(x1 + 12, y1 + 12), fill: white, stroke: none)
  draw.rect(P(x0 - 12, y0), P(x0, y1), fill: white, stroke: none)
  draw.rect(P(x1, y0), P(x1 + 12, y1), fill: white, stroke: none)
  // 面板边框（很细的浅灰线）
  draw.rect(P(x0, y0), P(x1, y1), stroke: stroke(paint: rgb(120, 120, 120), thickness: 0.4pt))
}

// 比例尺（白底小牌 + 黑色横条 + “200 nm”）
#let scale-bar(bx0, by0, bx1, by1, tx, ty) = {
  draw.rect(P(bx0, by0), P(bx1, by1), fill: white, stroke: none)
  // 黑色横条（宽约 64 px）
  draw.rect(P(bx0 + 7, by0 + 7), P(bx1 - 7, by0 + 11), fill: c-ink, stroke: none)
  draw.content(P(tx, ty), text(size: 10.5pt, fill: c-ink)[200 nm], anchor: "center")
}

#canvas({
  // 白色背景，固定画布边界
  draw.rect(P(0, 0), P(840, 480), fill: white, stroke: none)

  // =================================================================
  // 左侧：坐标图
  // =================================================================
  // ---------------- 坐标轴主/次刻度（四边均向内） ----------------
  // 横轴：主刻度 0.4 ~ 1.0（步长 0.1），次刻度 0.05
  let xlabels = ("0.4", "0.5", "0.6", "0.7", "0.8", "0.9", "1.0")
  for k in range(0, 7) {
    let w = 0.4 + k * 0.1
    let x = px(w)
    draw.line(P(x, fy-bot), P(x, fy-bot - 7), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.line(P(x, fy-top), P(x, fy-top + 7), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.content(P(x, 410), tick-text[#xlabels.at(k)], anchor: "center")
  }
  for k in range(0, 7) {
    let x = px(0.45 + k * 0.1)
    if x < fx1 {
      draw.line(P(x, fy-bot), P(x, fy-bot - 4), stroke: stroke(paint: c-ink, thickness: 0.8pt))
      draw.line(P(x, fy-top), P(x, fy-top + 4), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    }
  }
  // 纵轴：主刻度 0 ~ 100（步长 20），次刻度 10
  for k in range(0, 6) {
    let d = k * 20
    let y = py(d)
    draw.line(P(fx0, y), P(fx0 + 7, y), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.line(P(fx1, y), P(fx1 - 7, y), stroke: stroke(paint: c-ink, thickness: 1pt))
    draw.content(P(fx0 - 10, y), tick-text[#d], anchor: "east")
  }
  for k in range(0, 5) {
    let y = py(10 + k * 20)
    draw.line(P(fx0, y), P(fx0 + 4, y), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    draw.line(P(fx1, y), P(fx1 - 4, y), stroke: stroke(paint: c-ink, thickness: 0.8pt))
  }
  // 封闭边框
  draw.rect(P(fx0, fy-top), P(fx1, fy-bot), stroke: stroke(paint: c-ink, thickness: 1pt))

  // ---------------- 坐标轴标题 ----------------
  draw.content(
    P((fx0 + fx1) / 2, 449),
    axis-text[particle mass fraction w [wt%]],
    anchor: "center",
  )
  draw.content(
    P(20, (fy-top + fy-bot) / 2),
    rotate(-90deg, reflow: true, axis-text[Sauter mean diameter [μm]]),
    anchor: "center",
  )

  // ---------------- 拟合曲线与预测曲线 ----------------
  // 三条曲线均按 d = k / w 形式，在绘图区内逐点连线
  let wmin = 0.349
  let wmax = 1.049
  let n = 90
  // 无 SX 拟合：k = 17.25
  draw.line(
    ..range(0, n + 1).map(i => {
      let w = wmin + (wmax - wmin) * i / n
      P(px(w), py(17.25 / w))
    }),
    stroke: fit-stroke,
  )
  // 六方密堆积预测：k = 16.9（略低于实线）
  draw.line(
    ..range(0, n + 1).map(i => {
      let w = wmin + (wmax - wmin) * i / n
      P(px(w), py(16.9 / w))
    }),
    stroke: pred-stroke,
  )
  // 有 SX 拟合：k = 12.95
  draw.line(
    ..range(0, n + 1).map(i => {
      let w = wmin + (wmax - wmin) * i / n
      P(px(w), py(12.95 / w))
    }),
    stroke: blue-stroke,
  )

  // ---------------- 误差棒与数据点 ----------------
  // 绿色误差棒 + 实心三角（无 SX）
  for (w, d, lo, hi) in data-green {
    let x = px(w)
    draw.line(P(x, py(lo)), P(x, py(hi)), stroke: stroke(paint: c-green, thickness: 0.95pt))
    // 上下端帽
    draw.line(P(x - 5, py(lo)), P(x + 5, py(lo)), stroke: stroke(paint: c-green, thickness: 0.95pt))
    draw.line(P(x - 5, py(hi)), P(x + 5, py(hi)), stroke: stroke(paint: c-green, thickness: 0.95pt))
    // 实心三角：尖端朝上，边长约 15 px
    draw.line(
      P(x, py(d) - 7.5),
      P(x - 8, py(d) + 6.5),
      P(x + 8, py(d) + 6.5),
      close: true,
      fill: c-green,
      stroke: stroke(paint: c-green, thickness: 0.7pt),
    )
  }
  // 蓝色误差棒 + 实心圆（有 SX）
  for (w, d, lo, hi) in data-blue {
    let x = px(w)
    draw.line(P(x, py(lo)), P(x, py(hi)), stroke: stroke(paint: c-blue, thickness: 0.95pt))
    draw.line(P(x - 5, py(lo)), P(x + 5, py(lo)), stroke: stroke(paint: c-blue, thickness: 0.95pt))
    draw.line(P(x - 5, py(hi)), P(x + 5, py(hi)), stroke: stroke(paint: c-blue, thickness: 0.95pt))
    draw.circle(P(x, py(d)), radius: 5.2 * u, fill: c-blue, stroke: none)
  }

  // ---------------- 图例 ----------------
  // 圆角白底方框（上边与绘图区上框齐平，右边贴近右框）
  draw.rect(
    P(272, 24),
    P(591, 183),
    radius: 12 * u,
    fill: white,
    stroke: stroke(paint: c-ink, thickness: 1.15pt),
  )
  // 图例标题
  draw.content(P(280, 46), legend-text[100C18n+], anchor: "west")
  // 各行元素与文字（y 为行中心，原图像素）
  // 1) 绿色三角 + without SX
  draw.line(P(300, 57), P(292, 71), P(308, 71), close: true,
    fill: c-green, stroke: stroke(paint: c-green, thickness: 0.7pt))
  draw.content(P(327, 65), legend-text[without SX], anchor: "west")
  // 2) 绿色实线 + 拟合公式
  draw.line(P(282, 89), P(319, 89), stroke: fit-stroke)
  draw.content(P(327, 89), legend-text[fit: d#sub[PE]=const./c#sub[p] (without SX)], anchor: "west")
  // 3) 绿色虚线 + 六方密堆积预测
  draw.line(P(282, 113), P(319, 113), stroke: pred-stroke)
  draw.content(P(327, 113), legend-text[prediction hexagonal packing], anchor: "west")
  // 4) 蓝色圆点 + with SX
  draw.circle(P(300, 137), radius: 5.2 * u, fill: c-blue, stroke: none)
  draw.content(P(327, 137), legend-text[with SX], anchor: "west")
  // 5) 蓝色实线 + 拟合公式
  draw.line(P(282, 162), P(319, 162), stroke: blue-stroke)
  draw.content(P(327, 162), legend-text[fit: d#sub[PE]=const./c#sub[p] (with SX)], anchor: "west")

  // =================================================================
  // 右侧：两幅 SEM 照片示意
  // =================================================================
  // 上：without SX（标题上部被原图边缘裁掉，此处保留同样效果）
  draw.content(P(725, 0), sem-title[without SX], anchor: "center")
  sem-panel(623, 16, 827, 220, 15, 13, 7.0, 11, 0)
  scale-bar(749, 179, 827, 218, 788, 204)

  // 下：with SX（颗粒团聚、含明显空隙）
  draw.content(P(725, 244), sem-title[with SX], anchor: "center")
  sem-panel(623, 263, 827, 467, 17.5, 15.5, 7.6, 29, 0.16)
  scale-bar(751, 428, 827, 466, 789, 452)
})
