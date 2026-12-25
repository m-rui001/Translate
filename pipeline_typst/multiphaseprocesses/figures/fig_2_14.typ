// =====================================================================
// 图 2.14 —— 间歇/连续运行下某组分的归一化剩余量随运行次数衰减（CeTZ 手绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_2_14.png（634×413 px）
//
// 画面构成：
//   * 直角坐标系（x 轴：运行批次/吨/运行；y 轴：n_{q,c,r}/n_{q,c,0}）；
//   * 顶部一条水平虚线，对应纵坐标约 1（初始值）；
//   * 一条自左上向右下快速衰减并趋平的曲线；
//   * 曲线与横轴之间若干竖直“柱条”（由两条竖线勾出边界），
//     柱条之间的间隙底部依次标注 0、1、2、黑点…、r，表示各批次编号；
//   * 三条带箭头的竖直标注线：L(t) 向上指到虚线，其余向下指到曲线/柱底。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布比例：634 × 413 px，宽 18 cm
#let u = 18 / 634
#set page(width: 18cm, height: 413 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.46pt, lang: "zh", region: "cn")

// 原图像素坐标（左上原点，y 向下）→ 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型
// ---------------------------------------------------------------------
#let c-ink = rgb("#221F20") // 文字、坐标轴、曲线
#let c-bar = rgb("#3A3A3A") // 柱条竖线（略浅于主曲线）

// 主轴线/曲线线宽（原图约 3 px）
#let axis-stroke = stroke(paint: c-ink, thickness: 1.6pt, join: "round")
// 曲线线宽（约 2 px）
#let curve-stroke = stroke(paint: c-ink, thickness: 1.25pt, join: "round")
// 细线：柱条、虚线、标注箭头
#let thin-stroke = stroke(paint: c-bar, thickness: 0.8pt)
#let arrow-stroke = stroke(paint: c-ink, thickness: 1.3pt, join: "round")

// ---------------------------------------------------------------------
// 几何常量（原图像素）
// ---------------------------------------------------------------------
#let ox = 68    // 纵轴 x
#let oy = 354   // 横轴 y
#let ytop = 13  // 纵轴箭头尖端 y
#let xend = 587 // 横轴箭头尖端 x
#let dash-y = 47 // 顶部水平虚线 y（归一化值 1）
#let dash-x0 = 69
#let dash-x1 = 615

// 衰减曲线采样点（逐列量取原图曲线像素得到，单位 px）
#let curve-pts = (
  (71, 82), (72, 108), (73, 141), (75, 170), (77, 188), (79, 201),
  (81, 212), (83, 221), (85, 228), (87, 235), (90, 243), (93, 249),
  (96, 254), (100, 259), (105, 264), (110, 267), (116, 271), (122, 273),
  (130, 276), (140, 280), (150, 284), (170, 288), (190, 292), (220, 295),
  (250, 297), (280, 298), (310, 299), (340, 300), (370, 301), (400, 302),
  (430, 303), (460, 304), (490, 305), (520, 305), (550, 306), (560, 306),
)

// 在曲线上按 x 线性插值求 y（用于把柱条顶端接到曲线上）
#let curve-y(x) = {
  let res = curve-pts.last().at(1)
  if x <= curve-pts.first().at(0) {
    res = curve-pts.first().at(1)
  } else {
    for i in range(0, curve-pts.len() - 1) {
      let (x0, y0) = curve-pts.at(i)
      let (x1, y1) = curve-pts.at(i + 1)
      if x >= x0 and x <= x1 {
        res = y0 + (y1 - y0) * (x - x0) / (x1 - x0)
        break
      }
    }
  }
  res
}

// 柱条：两条竖线 + 顶部由曲线自然封口（原图为每根柱条画左右两条边线）
//   xl/xr：柱条左右边界 x；顶部各自接到曲线上，底部到横轴 y=354
#let bar(xl, xr) = {
  draw.line(P(xl, curve-y(xl)), P(xl, oy), stroke: thin-stroke)
  draw.line(P(xr, curve-y(xr)), P(xr, oy), stroke: thin-stroke)
}

// 实心小圆点（表示中间重复批次）
#let dot(cx, cy, r: 3) = {
  draw.circle(P(cx, cy), radius: r * u, fill: c-ink, stroke: none)
}

// 居中文字
#let label(cx, cy, size, body) = {
  draw.content(P(cx, cy), text(size: size, fill: c-ink, body), anchor: "center")
}

// 向下箭头：从 y0 到 y1（y1 为箭头尖端），箭翼半宽 7.5 px、高 8 px
#let down-arrow(x, y0, y1) = {
  draw.line(P(x, y0), P(x, y1), stroke: arrow-stroke)
  draw.line(P(x - 7.5, y1 - 8), P(x, y1), P(x + 7.5, y1 - 8), stroke: arrow-stroke)
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界为整张原图范围
  draw.rect(P(0, 0), P(634, 413), fill: white, stroke: none)

  // ---------------- 坐标轴与箭头 ----------------
  draw.line(P(ox, oy), P(xend - 10, oy), stroke: axis-stroke)
  draw.line(P(xend - 10, oy - 8), P(xend, oy), P(xend - 10, oy + 9), stroke: axis-stroke)
  draw.line(P(ox, oy), P(ox, ytop + 10), stroke: axis-stroke)
  draw.line(P(ox - 9, ytop + 10), P(ox, ytop), P(ox + 9, ytop + 10), stroke: axis-stroke)

  // ---------------- 顶部水平虚线（归一化值 1） ----------------
  {
    let x = dash-x0
    while x < dash-x1 {
      let xe = calc.min(x + 13, dash-x1)
      draw.line(P(x, dash-y), P(xe, dash-y), stroke: stroke(paint: c-ink, thickness: 0.9pt))
      x += 20
    }
  }

  // ---------------- 衰减曲线 ----------------
  draw.line(..curve-pts.map(((x, y)) => P(x, y)), stroke: curve-stroke)

  // ---------------- 柱条（9 根）与间隙标记 ----------------
  // 柱条左右边界 x（原图量得；每根宽约 29 px，柱间间隙约 20 px）
  let bars = (
    (89, 118), (138, 167), (187, 216), (237, 264), (285, 314),
    (335, 363), (383, 411), (432, 460), (481, 510),
  )
  for (xl, xr) in bars {
    bar(xl, xr)
  }
  // 最右侧“r”列的右边界竖线（自曲线垂直到横轴）
  draw.line(P(530, curve-y(530)), P(530, oy), stroke: thin-stroke)

  // 间隙底部标记：前三个为批次序号 0、1、2；之后为 6 个黑点；最后为 r
  label(78, 340, 24pt, [0])
  label(128, 340, 24pt, [1])
  label(177.5, 340, 24pt, [2])
  for cx in (226.5, 274.5, 324.5, 373.5, 421.5, 470.5) {
    dot(cx, 343)
  }
  label(520.5, 338, 15pt, text(style: "italic")[r])

  // ---------------- 标注箭头 ----------------
  // 左：L(t) —— 从曲线向上指向虚线（箭头在上端）
  draw.line(P(322, 300), P(322, 52), stroke: arrow-stroke)
  draw.line(P(315, 59), P(322, 51), P(329, 59), stroke: arrow-stroke)
  label(267, 165.5, 21pt, [L(t)])

  // 中：连续批次回收跑 —— 向下箭头，尖端在柱条底部上方
  label(436, 122.5, 15pt, [连续批次])
  label(432.5, 153, 18pt, [回收跑])
  down-arrow(421.5, 193, 335)

  // 右：连续运行 —— 向下箭头，尖端指到曲线
  label(509.5, 234.5, 18pt, [连续运行])
  down-arrow(551.5, 255, 305)

  // ---------------- 轴标题 ----------------
  label(329, 390.5, 14.5pt, [吨/运行])
  // 纵轴标题旋转 90°（自下而上阅读）：n_{q,c,r}/n_{q,c,0}
  draw.content(
    P(26, 180),
    text(
      size: 9.39pt,
      fill: c-ink,
      rotate(-90deg, reflow: true, $n_(q,c,r) \/ n_(q,c,0)$),
    ),
    anchor: "center",
  )
  // 虚线上端对应的纵坐标刻度“1”
  label(48, 44, 18pt, [1])
})
