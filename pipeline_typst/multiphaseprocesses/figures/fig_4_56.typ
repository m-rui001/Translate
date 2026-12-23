// =====================================================================
// 图 4.56 —— 体积传质系数 k_L a 随温度变化及三相区（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_56.png（1061×556 px）
//
// 画面结构：左右两个并排散点图
//   * 左图：1-十二烯/水/C4E2/氢气体系（α=0.5），橙圆=γ0.20、灰方=γ0.34；
//   * 右图：十二烷/水/Marlophen NP8/氢气体系（α=0.5，γ=0.075）；
//   * 两图均有灰色“3-ph. region”三相区底色、竖直虚线（phase inversion 相转变线）、
//     双向箭头与区域文字；坐标轴为温度 T [°C] 与体积传质系数 k_L a [s⁻¹]；
//   * 图内附白色圆角说明框；图角有若干装饰性“液滴”图标（彩色圆角方块 + 白色圆）。
// 数据点坐标、坐标框与文字位置均按原图像素测量。
//
// 绘制约定：
//   * 坐标直接沿用原图像素值（左上原点，y 向下），由 P(x, y) 换算为画布坐标；
//   * 全部为 CeTZ 矢量代码，不引用位图。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1061×556，宽 18 cm
#let u = 18 / 1061
#set page(width: 18cm, height: 556 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-ink   = rgb("#221F20")
#let c-gray  = rgb("#BBBDC0") // 三相区底色、网格
#let c-grid  = rgb("#939597") // 网格线
#let c-orange = rgb("#FDBD29")
#let c-cyan   = rgb("#0EAEE5")
#let c-white  = white

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------
#let circle-dot(cx, cy, r) = draw.circle(P(cx, cy), radius: r * u, fill: c-orange, stroke: none)
#let square-dot(cx, cy, h: 5.5) = draw.rect(P(cx - h, cy - h), P(cx + h, cy + h), fill: c-grid, stroke: none)

// 数据图标（装饰性液滴示意）：彩色圆角方块 + 白色大圆 + 小色点
#let drop-icon(x0, y0, x1, y1, base, r: 10, circles: (), dots: ()) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: base, stroke: none)
  for (cx, cy, rr) in circles {
    draw.circle(P(cx, cy), radius: rr * u, fill: c-white, stroke: none)
  }
  for (cx, cy, rr, col) in dots {
    draw.circle(P(cx, cy), radius: rr * u, fill: col, stroke: none)
  }
}

// 双箭头（开口 V），两端收尖
#let dbl-arrow(xa, xb, y) = {
  draw.line(P(xa + 12, y), P(xb - 12, y), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(xa + 13, y - 6), P(xa, y), P(xa + 13, y + 6), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(xb - 13, y - 6), P(xb, y), P(xb - 13, y + 6), stroke: stroke(paint: c-ink, thickness: 0.9pt))
}

// 单箭头（向右，开口 V）
#let r-arrow(xa, xb, y) = {
  draw.line(P(xa, y), P(xb, y), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(xb - 9, y - 5), P(xb, y), P(xb - 9, y + 5), stroke: stroke(paint: c-ink, thickness: 0.9pt))
}

// 散点图坐标框 + 刻度 + 网格 + 轴标题
#let plot-frame(xl, xr, tmin, tmax) = {
  let xu = (xr - xl) / (tmax - tmin) // 每摄氏度像素
  let yt = 104
  let yb = 484
  // 底色与网格
  draw.rect(P(xl, yt), P(xr, yb), fill: c-white, stroke: none)
  // 横向网格（k = 0.0 … 0.5，每 0.1 一条）
  for i in range(6) {
    let y = yb - i * 76
    draw.line(P(xl, y), P(xr, y), stroke: stroke(paint: c-grid, thickness: 0.5pt))
    draw.content(P(xl - 14, y), text(fill: c-ink, size: 8.5pt, str(i / 10)), anchor: "east")
    // 次刻度（每 0.05）
    draw.line(P(xl, y - 38), P(xl + 8, y - 38), stroke: stroke(paint: c-ink, thickness: 0.6pt))
  }
  // 纵向网格与 x 刻度（每 1 °C 次刻度、每 2 °C 标注）
  let t = tmin
  while t <= tmax {
    let x = xl + (t - tmin) * xu
    draw.line(P(x, yt), P(x, yb), stroke: stroke(paint: c-grid, thickness: 0.5pt))
    if calc.rem(t, 2) == 0 {
      draw.content(P(x, yb + 17), text(fill: c-ink, size: 8.5pt, str(t)), anchor: "center")
    }
    draw.line(P(x, yb), P(x, yb - 8), stroke: stroke(paint: c-ink, thickness: 0.7pt))
    t += 1
  }
  // 外框
  draw.rect(P(xl, yt), P(xr, yb), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  // x 轴标题
  draw.content(P((xl + xr) / 2, 520), text(fill: c-ink, size: 10.5pt)[Temperature T [°C]], anchor: "center")
  // y 轴标题（旋转 90°）
  draw.content(
    P(xl - 52, 294),
    rotate(-90deg, reflow: true, text(fill: c-ink, size: 10.5pt)[Vol. mass transfer coefficient k#sub[L] a [s⁻¹]]),
    anchor: "center",
  )
}

// ---------------------------------------------------------------------
// 绘制
// ---------------------------------------------------------------------
#canvas({
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(1061, 556), fill: c-white, stroke: none)

  // ================= 左图 =================
  plot-frame(90, 510, 76, 90)

  // 三相区（灰色，阶梯形区域：x≥240 全高；x≥181 仅 y≥333）
  draw.rect(P(240, 104), P(510, 484), fill: c-gray, stroke: none)
  draw.rect(P(181, 333), P(240, 484), fill: c-gray, stroke: none)

  // 竖直虚线：相转变线（x=242 上段；x=181 下段）
  let ds = stroke(paint: c-ink, thickness: 0.9pt, dash: (5pt, 3pt))
  draw.line(P(242, 104), P(242, 333), stroke: ds)
  draw.line(P(181, 333), P(181, 484), stroke: ds)

  // 双向箭头与“3-ph. region”
  dbl-arrow(181, 510, 333)
  draw.rect(P(288, 306), P(406, 328), fill: c-white, stroke: none)
  draw.content(P(347, 317), text(fill: c-ink, size: 10pt)[3-ph. region], anchor: "center")

  // 相转变文字（竖排）
  draw.content(
    P(207, 185),
    rotate(-90deg, reflow: true, text(fill: c-ink, size: 10pt)[phase inversion]),
    anchor: "center",
  )

  // 数据点
  for (cx, cy) in ((148, 350), (213, 463), (270, 456), (328, 413), (361, 407), (378, 408), (439, 408)) {
    circle-dot(cx, cy, 6)
  }
  for (cx, cy) in ((140, 272), (192, 240), (289, 290), (256, 362), (326, 366), (357, 362), (389, 394), (447, 385)) {
    square-dot(cx, cy)
  }

  // 左图说明框
  draw.rect(P(271, 118), P(400, 305), radius: 7 * u, fill: c-white, stroke: stroke(paint: c-ink, thickness: 1.1pt))
  let lines-l = ("1-dodecene", "water", "C4E2", "hydrogen", "α = 0.5")
  for (i, t) in lines-l.enumerate() {
    draw.content(P(285, 136 + i * 21), text(fill: c-ink, size: 10pt, t), anchor: "west")
  }
  circle-dot(293, 240, 6)
  draw.content(P(306, 240), text(fill: c-ink, size: 10pt)[γ = 0.20], anchor: "west")
  square-dot(293, 263)
  draw.content(P(306, 263), text(fill: c-ink, size: 10pt)[γ = 0.34], anchor: "west")

  // 左图装饰性液滴图标
  // 左上角图标：青底黄斜条纹（与原图一致），上覆两白圆 + 两黄点
  {
    let (ix0, iy0, ix1, iy1) = (132, 104, 197, 162)
    draw.rect(P(ix0, iy0), P(ix1, iy1), radius: 8 * u, fill: c-cyan, stroke: none)
    // 斜条纹（y - x = c），逐条裁剪到图标矩形内
    for k in range(0, 11) {
      let c = -60 + k * 13
      let xa = calc.max(ix0, iy0 - c)
      let xb = calc.min(ix1, iy1 - c)
      if xb > xa {
        draw.line(P(xa, xa + c), P(xb, xb + c), stroke: stroke(paint: rgb("#F7E24A"), thickness: 2.6pt))
      }
    }
    for (cx, cy, rr) in ((155, 128, 13), (176, 144, 9)) {
      draw.circle(P(cx, cy), radius: rr * u, fill: c-white, stroke: none)
    }
    for (cx, cy, rr) in ((160, 141, 5.5), (186, 122, 3)) {
      draw.circle(P(cx, cy), radius: rr * u, fill: c-orange, stroke: none)
    }
  }
  drop-icon(466, 244, 520, 305, c-gray, r: 8,
    circles: ((482, 266, 12), (506, 286, 11)),
    dots: ((497, 257, 5, c-cyan), (482, 292, 5.5, c-orange), (508, 263, 3, c-cyan)))
  drop-icon(466, 398, 520, 462, c-orange, r: 8,
    circles: ((486, 422, 12), (507, 443, 11)),
    dots: ((500, 411, 5, c-cyan), (481, 450, 4, c-gray), (476, 412, 3, c-gray)))

  // ================= 右图 =================
  plot-frame(621, 1040, 76, 94)

  // 三相区（灰色，x≥646 全高）
  draw.rect(P(646, 104), P(1040, 484), fill: c-gray, stroke: none)

  // 相转变虚线（x=877）
  draw.line(P(877, 104), P(877, 484), stroke: ds)

  // 双向箭头与“3-ph. region”
  dbl-arrow(646, 1040, 256)
  draw.rect(P(690, 228), P(836, 252), fill: c-gray, stroke: none)
  draw.content(P(763, 240), text(fill: c-ink, size: 10pt)[3-ph. region], anchor: "center")

  // 相转变文字（竖排）
  draw.content(
    P(891, 368),
    rotate(-90deg, reflow: true, text(fill: c-ink, size: 10pt)[phase inversion]),
    anchor: "center",
  )

  // 数据点（灰方块）
  square-dot(789, 141)
  square-dot(974, 371)

  // 右图说明框
  draw.rect(P(621, 299), P(812, 461), radius: 8 * u, fill: c-white, stroke: stroke(paint: c-ink, thickness: 1.1pt))
  let lines-r = ("dodecane", "water", "Marlophen NP8", "hydrogen", "α = 0.5", "γ = 0.075")
  for (i, t) in lines-r.enumerate() {
    draw.content(P(635, 318 + i * 22), text(fill: c-ink, size: 10pt, t), anchor: "west")
  }

  // 右图顶部装饰性液滴图标
  drop-icon(688, 104, 760, 150, c-cyan, r: 8,
    circles: ((706, 128, 12), (740, 126, 12)),
    dots: ((728, 118, 3.5, c-gray), (712, 140, 5, c-orange), (748, 141, 4, c-white)))
  drop-icon(915, 104, 978, 165, c-orange, r: 8,
    circles: ((938, 128, 13), (961, 146, 12)),
    dots: ((949, 116, 4, c-cyan), (968, 162, 5, c-cyan), (928, 152, 4, c-gray)))
})
