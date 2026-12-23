// =====================================================================
// 图 5.83 —— 连续操作中转化率 X 与收率 Y 随时间变化（含误差棒、模拟照片）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_83.png（814×532 px）
//
// 结构：
//   * 主图：横轴 Time/h（0–70），纵轴 Conversion X, Yield Y / -（0.0–0.5）；
//     黑色实心方块 = X，红色菱形 = Y，两系列各带同色竖直误差棒；
//     数据点位置/误差棒长度均由原图像素逐点实测（见下方 PX-X / PX-Y 表）。
//   * 两条竖虚线把过程分为 Start Up / Full Recycle / Continuous Operation 三区，
//     顶部用圆角框标注区名；左上方为图例（■ X、◆ Y）。
//   * 图中两幅小照片（静置分层的样品瓶）用色带 + 高光的矢量块做定性近似，
//     其位置/尺寸与原图一致，并各有一条灰色引线指向横轴上的取样时刻。
//   * 水平实线为收率参考线（Yield Reference，约 Y = 0.38）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：原图 814×532，宽 16 cm，保持原图宽高比
#let W = 16
#let u = W / 814
#set page(width: W * 1cm, height: 532 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", region: "us")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 样式常量（颜色均自原图取样）
#let c-ink = rgb("#221F20")
#let c-red = rgb("#ED1C24")
#let c-grid = rgb("#D1D2D4")
#let c-gray = rgb("#8C8C8C")
#let c-bg = rgb("#F2F2F2")

// 绘图区边框像素位置
#let x-l = 101
#let x-r = 786
#let y-t = 83
#let y-b = 442

// 数据坐标 → 像素坐标（按实测刻度拟合）
#let px-of-t(t) = x-l + (x-r - x-l) * t / 70
#let px-of-y(v) = y-b - 716 * v

// 黑色方块 X 系列：(x_px, y_px, 误差半长_px)，自原图逐点实测
#let px-x = (
  (214.5, 441.5, 0.0),
  (302.5, 397.0, 4.0), (322.5, 357.5, 4.5), (341.5, 326.5, 5.5),
  (361.5, 291.0, 7.0), (380.5, 269.0, 8.0), (400.5, 251.0, 9.0),
  (420.0, 239.5, 9.5), (439.5, 216.5, 10.5), (459.0, 198.0, 11.0),
  (488.5, 185.0, 8.0), (518.0, 164.5, 12.5), (547.5, 172.5, 12.5),
  (576.5, 194.0, 11.0), (606.0, 204.5, 11.5), (635.5, 204.0, 11.0),
  (664.5, 196.5, 11.5), (694.0, 204.0, 11.0), (723.5, 200.0, 11.0),
  (752.5, 194.0, 11.0), (782.0, 178.0, 12.0),
)
// 红色菱形 Y 系列：(x_px, y_px, 误差半长_px)
#let px-y = (
  (214.5, 442.0, 0.0),
  (302.5, 405.0, 4.0), (322.5, 364.0, 5.0), (341.5, 333.5, 6.5),
  (361.5, 297.5, 7.5), (380.5, 277.5, 8.5), (400.5, 260.0, 10.0),
  (420.0, 247.5, 10.5), (439.5, 225.5, 11.5), (459.0, 207.0, 12.0),
  (488.5, 193.0, 13.0), (518.0, 176.5, 13.5), (547.5, 185.0, 13.0),
  (576.5, 205.0, 12.0), (606.0, 209.0, 12.0), (635.5, 216.0, 12.0),
  (664.5, 208.5, 12.5), (694.0, 217.0, 12.0), (723.5, 212.0, 12.0),
  (752.5, 205.5, 12.5), (782.0, 191.0, 13.0),
)

// 误差棒：竖线 + 上下水平端帽（端帽半宽 7 px）
#let errbar(x, y, e, color) = {
  if e > 0 {
    let s = stroke(paint: color, thickness: 0.7pt)
    draw.line(P(x, y - e), P(x, y + e), stroke: s)
    draw.line(P(x - 7, y - e), P(x + 7, y - e), stroke: s)
    draw.line(P(x - 7, y + e), P(x + 7, y + e), stroke: s)
  }
}

// 样品瓶照片的矢量示意近似：按 10 条水平色带铺色，叠加玻璃高光与液面反光
#let vial-photo(x0, y0, x1, y1, bands, hi-fill, liq-y) = {
  let h = y1 - y0
  let n = bands.len()
  for i in range(n) {
    draw.rect(
      P(x0, y0 + h * i / n),
      P(x1, y0 + h * (i + 1) / n),
      fill: bands.at(i),
      stroke: none,
    )
  }
  // 中部玻璃反光带（浅色椭圆，半透明以保留瓶壁层次）
  draw.circle(
    P((x0 + x1) / 2 + 4, y0 + 0.27 * h),
    radius: ((x1 - x0) * 0.34 * u, 9 * u),
    fill: hi-fill.transparentize(25%),
    stroke: none,
  )
  // 左侧纵向高光条
  draw.rect(P(x0 + 6, y0 + 6), P(x0 + 13, y1 - 6), fill: white.transparentize(78%), stroke: none)
  // 液面附近亮线
  draw.line(P(x0 + 4, liq-y), P(x1 - 4, liq-y), stroke: stroke(paint: white.transparentize(55%), thickness: 0.8pt))
}

#context canvas({
  // 白色满幅底板，固定画布范围
  draw.rect(P(0, 0), P(814, 532), fill: white, stroke: none)

  // ---------------- 一、主图边框与网格 ----------------
  // 网格线（只画内部 0.1–0.4 与 10–60 的浅灰实线）
  for k in range(1, 5) {
    let y = px-of-y(k / 10)
    draw.line(P(x-l + 1, y), P(x-r - 1, y), stroke: stroke(paint: c-grid, thickness: 0.6pt))
  }
  for k in range(1, 7) {
    let x = px-of-t(k * 10)
    draw.line(P(x, y-t + 1), P(x, y-b - 1), stroke: stroke(paint: c-grid, thickness: 0.6pt))
  }

  // 两条区界竖虚线（x = 289 与 522.5）：虚线长 14 px、间隔 8 px
  for xd in (289, 522.5) {
    let yy = y-t
    while yy < y-b {
      draw.line(P(xd, yy), P(xd, calc.min(yy + 14, y-b)), stroke: stroke(paint: c-ink, thickness: 0.9pt))
      yy += 22
    }
  }

  // 收率参考水平线（y = 170，自左区界延伸至右边框）
  draw.line(P(289, 170), P(x-r, 170), stroke: stroke(paint: c-ink, thickness: 0.9pt))

  // 四边边框
  let frame = stroke(paint: c-ink, thickness: 0.9pt)
  draw.line(P(x-l, y-t), P(x-r, y-t), stroke: frame)
  draw.line(P(x-l, y-b), P(x-r, y-b), stroke: frame)
  draw.line(P(x-l, y-t), P(x-l, y-b), stroke: frame)
  draw.line(P(x-r, y-t), P(x-r, y-b), stroke: frame)

  // 左/右纵轴刻度线（朝外，长 8 px）
  for k in range(0, 6) {
    let y = px-of-y(k / 10)
    draw.line(P(x-l - 8, y), P(x-l, y), stroke: frame)
    draw.line(P(x-r, y), P(x-r + 8, y), stroke: frame)
  }
  // 底部横轴刻度线（朝下，长 7 px）
  for k in range(0, 8) {
    let x = px-of-t(k * 10)
    draw.line(P(x, y-b), P(x, y-b + 7), stroke: frame)
  }

  // 刻度数字（纵轴 0.0–0.5，右对齐于 x = 84）
  let ylabs = ("0.0", "0.1", "0.2", "0.3", "0.4", "0.5")
  for k in range(0, 6) {
    let y = px-of-y(k / 10)
    draw.content(P(84, y + 1), anchor: "east", text(size: 12pt, fill: c-ink, ylabs.at(k)))
  }
  for k in range(0, 8) {
    draw.content(P(px-of-t(k * 10), 477), anchor: "center", text(size: 12pt, fill: c-ink, str(k * 10)))
  }

  // 坐标轴标题
  draw.content(P(444, 507), anchor: "center", text(size: 12pt, fill: c-ink)[Time/h])
  draw.content(
    P(25, 267),
    anchor: "center",
    box(inset: 0pt, rotate(-90deg, reflow: true, text(size: 12pt, fill: c-ink)[Conversion X, Yield Y / -])),
  )

  // ---------------- 二、区域名称圆角框 ----------------
  let tag(txt, x0, x1) = {
    draw.rect(P(x0, 92), P(x1, 116), radius: 5 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 0.8pt))
    draw.content(P((x0 + x1) / 2, 104), anchor: "center", text(size: 10.3pt, fill: c-ink, txt))
  }
  tag([Start Up], 155, 250)
  tag([Full Recycle], 331, 469)
  tag([Continuous Operation], 542, 777)

  // ---------------- 三、顶部“Start Reaction”与图例 ----------------
  draw.content(P(285.5, 35.5), anchor: "center", text(size: 12.5pt, fill: c-ink)[Start])
  draw.content(P(285.5, 60), anchor: "center", text(size: 12.5pt, fill: c-ink)[Reaction])

  // 图例圆角框
  draw.rect(P(339, 12), P(570, 49), radius: 6 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 0.8pt))
  // 图例项：黑方块 + 斜体 X
  draw.rect(P(392, 25), P(401, 34), fill: c-ink, stroke: none)
  draw.content(P(420, 30.5), anchor: "center", text(font: "Times New Roman", style: "italic", size: 13pt, fill: c-ink)[X])
  // 图例项：红菱形 + 斜体 Y
  draw.line(
    P(489, 23), P(496, 30), P(489, 37), P(482, 30),
    close: true, fill: c-red, stroke: none,
  )
  draw.content(P(509, 30.5), anchor: "center", text(font: "Times New Roman", style: "italic", size: 13pt, fill: c-ink)[Y])

  // ---------------- 四、收率参考标注 ----------------
  draw.content(P(199, 153), anchor: "center", text(size: 12pt, fill: c-ink)[Yield])
  draw.content(P(200, 185), anchor: "center", text(size: 12pt, fill: c-ink)[Reference])
  // 指向右边界的水平箭头（线 + 两翼）
  let ar = stroke(paint: c-ink, thickness: 1.0pt)
  draw.line(P(234, 169), P(288, 169), stroke: ar)
  draw.line(P(289, 169), P(270, 161), stroke: ar)
  draw.line(P(289, 169), P(270, 177), stroke: ar)

  // ---------------- 五、照片示意图与引线 ----------------
  // 左侧样品瓶（x 439–523, y 253–411）
  vial-photo(
    439, 253, 523, 411,
    (
      rgb("#25343a"), rgb("#404f56"), rgb("#a8bfc1"), rgb("#515f5f"), rgb("#28363b"),
      rgb("#2d3a3b"), rgb("#969a4e"), rgb("#a5a33b"), rgb("#6f6529"), rgb("#5f5d3b"),
    ),
    rgb("#E8EFEE"), 348,
  )
  // 右侧样品瓶（x 699–783, y 251–409）
  vial-photo(
    699, 251, 783, 409,
    (
      rgb("#30343a"), rgb("#4b5150"), rgb("#98a49d"), rgb("#5a605d"), rgb("#2f3334"),
      rgb("#2b2e2f"), rgb("#87823b"), rgb("#b5a22f"), rgb("#886d24"), rgb("#73633a"),
    ),
    rgb("#E4E9E5"), 347,
  )
  // 灰色引线：照片底边 → 横轴取样点（端点为小圆点）
  let lead = stroke(paint: c-gray, thickness: 0.8pt)
  draw.line(P(471.5, 411), P(305.5, 441), stroke: lead)
  draw.circle(P(305.5, 441), radius: 2.2 * u, fill: c-gray, stroke: none)
  draw.line(P(732, 409), P(591.5, 441), stroke: lead)
  draw.circle(P(591.5, 441), radius: 2.2 * u, fill: c-gray, stroke: none)

  // ---------------- 六、数据系列：误差棒 + 标记 ----------------
  // 先画全部误差棒，再画标记，避免标记被误差线穿过
  for (x, y, e) in px-y {
    errbar(x, y, e, c-red)
  }
  for (x, y, e) in px-x {
    errbar(x, y, e, c-ink)
  }
  // 红色菱形（半径 7 px）
  for (x, y, e) in px-y {
    draw.line(
      P(x, y - 7), P(x + 7, y), P(x, y + 7), P(x - 7, y),
      close: true, fill: c-red, stroke: none,
    )
  }
  // 黑色实心方块（8×8 px）
  for (x, y, e) in px-x {
    draw.rect(P(x - 4, y - 4), P(x + 4, y + 4), fill: c-ink, stroke: none)
  }
})
