// =====================================================================
// 图 4.101 —— 停止搅拌后特征直径 d_i 随时间的变化（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_101.png（865×606 px）
// 内容：
//   - 主图：三组特征直径（d_v,10 菱形、d_3,2 圆形、d_v,90 方形）随
//     停止搅拌后时间 t 的衰减曲线（虚线连接 + 实心/空心标记）；
//   - 左上角圆角图例框；
//   - 右上角实验装置照片（灰色/橄榄色矢量示意）与红色框选的
//     显微放大插图（含 100 µm 标尺），红色引线把取景框与插图相连。
// 坐标：沿用原图像素坐标（左上原点，y 向下），P(x, y) 换算到画布 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 16 / 865
#set page(width: 16cm, height: 606 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.42pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板 -------------------------
#let c-bg    = rgb("#FFFFFF")
#let c-ink   = rgb("#111111")
#let c-grid  = rgb("#9FA1A3")
#let c-dia   = rgb("#6D6E70")      // 菱形/圆形填充灰
#let c-red   = rgb("#EE1C25")      // 插图红框与引线

// ------------------------- 绘图区坐标 -------------------------
#let px0 = 148
#let px1 = 851
#let py0 = 13
#let py1 = 499
// 数据点直接采用原图像素坐标 (x, y)，三组各 6 个点
#let sq-pts = ((157, 309), (172, 76), (276, 164), (309, 258), (406, 303), (795, 365))
#let ci-pts = ((157, 404), (172, 350), (276, 382), (309, 388), (406, 413), (795, 411))
#let di-pts = ((158, 438), (173, 420), (278, 435), (310, 430), (408, 443), (797, 442))

// 虚线折线连接
#let dashed-series(pts) = {
  for i in range(1, pts.len()) {
    let (x0, y0) = pts.at(i - 1)
    let (x1, y1) = pts.at(i)
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: c-ink, thickness: 1.4pt, dash: (7pt, 4pt)))
  }
}

// 标记：菱形 / 圆形 / 方形
#let diamond(cx, cy, r: 9, fill: c-dia) = {
  draw.line(P(cx, cy - r), P(cx + r, cy), P(cx, cy + r), P(cx - r, cy), close: true,
    fill: fill, stroke: (paint: c-ink, thickness: 1.3pt))
}
#let circle-mark(cx, cy, r: 9, fill: c-dia) = {
  draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: (paint: c-ink, thickness: 1.3pt))
}
#let square-mark(cx, cy, r: 9, fill: c-bg) = {
  draw.rect(P(cx - r, cy - r), P(cx + r, cy + r), fill: fill, stroke: (paint: c-ink, thickness: 1.4pt))
}

#canvas({
  // 固定画布边界
  draw.rect(P(0, 0), P(865, 606), fill: c-bg, stroke: none)

  // ===================================================================
  // 1) 坐标轴、网格与刻度
  // ===================================================================
  draw.rect(P(px0, py0), P(px1, py1), fill: c-bg, stroke: none)
  // 网格线：竖直 t = 24,48,72,96,120；水平 d = 200,400,600,800
  for x in (289, 430, 570, 711) {
    draw.line(P(x, py0), P(x, py1), stroke: (paint: c-grid, thickness: 1.0pt))
  }
  for y in (391, 283, 175, 67) {
    draw.line(P(px0, y), P(px1, y), stroke: (paint: c-grid, thickness: 1.0pt))
  }
  // 外框（上、下、左、右粗黑线）
  draw.rect(P(px0, py0), P(px1, py1), fill: none, stroke: (paint: c-ink, thickness: 1.6pt))

  // 下轴与上轴刻度：主刻度每 24 h，次刻度每 6 h（向图内）
  for t in range(0, 121, step: 6) {
    let x = px0 + t / 120 * (px1 - px0)
    let major = calc.rem(t, 24) == 0
    let len = if major { 10 } else { 5 }
    draw.line(P(x, py1), P(x, py1 - len), stroke: (paint: c-ink, thickness: 1.3pt))
    draw.line(P(x, py0), P(x, py0 + len), stroke: (paint: c-ink, thickness: 1.3pt))
  }
  // 下轴数字
  for (t, x) in ((0, 155), (24, 289), (48, 430), (72, 570), (96, 711), (120, 838)) {
    draw.content(P(x, 525), anchor: "center", text(size: 8.35pt, fill: c-ink, str(t)))
  }
  // 左右轴刻度：主刻度每 200 µm，次刻度每 50 µm
  for d in range(0, 901, step: 50) {
    let y = py1 - d / 900 * (py1 - py0)
    let major = calc.rem(d, 200) == 0
    let len = if major { 10 } else { 5 }
    draw.line(P(px0, y), P(px0 + len, y), stroke: (paint: c-ink, thickness: 1.3pt))
    draw.line(P(px1, y), P(px1 - len, y), stroke: (paint: c-ink, thickness: 1.3pt))
  }
  // 左轴数字（0, 200, …, 800）
  for (d, y) in ((0, 499), (200, 391), (400, 283), (600, 175), (800, 67)) {
    draw.content(P(128, y), anchor: "east", text(size: 8.35pt, fill: c-ink, str(d)))
  }
  // 轴标题
  draw.content(P(24, 256), anchor: "center", {
    set text(size: 8.99pt, fill: c-ink)
    rotate(-90deg, reflow: true)[Characteristic diameter d#sub[i] [µm]]
  })
  draw.content(P(500, 568), anchor: "center",
    text(size: 8.99pt, fill: c-ink)[Time after agitation stop t [h]])

  // ===================================================================
  // 2) 实验装置照片（矢量示意，位于图右上角）
  // ===================================================================
  let phx0 = 430
  let phy0 = 13
  let phx1 = 687
  let phy1 = 296
  // 黑色外框
  draw.rect(P(phx0, phy0), P(phx1, phy1), fill: rgb("#1A1A18"), stroke: (paint: c-ink, thickness: 1.5pt))
  // 内景：自下而上灰度/橄榄色层带（示意反应器透明筒体及液位）
  draw.rect(P(436, 20), P(681, 62), fill: rgb("#3A3B33"), stroke: none)
  draw.rect(P(436, 62), P(556, 112), fill: rgb("#C7C8BC"), stroke: none)      // 左侧亮液面
  draw.rect(P(574, 62), P(681, 112), fill: rgb("#D2D3C7"), stroke: none)      // 右侧亮液面
  draw.rect(P(436, 112), P(556, 236), fill: rgb("#62645A"), stroke: none)     // 左侧深色液体
  draw.rect(P(574, 112), P(681, 236), fill: rgb("#5A5C55"), stroke: none)     // 右侧深色液体
  draw.rect(P(436, 236), P(681, 290), fill: rgb("#2F302C"), stroke: none)     // 底部暗区
  // 液面明暗过渡与侧壁反光
  draw.rect(P(436, 62), P(681, 70), fill: rgb("#E4E5DA").transparentize(35%), stroke: none)
  draw.line(P(436, 112), P(681, 112), stroke: (paint: rgb("#4A4B42"), thickness: 1.2pt))
  draw.line(P(436, 236), P(681, 236), stroke: (paint: rgb("#22231F"), thickness: 1.5pt))
  // 筒壁竖直高光
  draw.line(P(446, 70), P(446, 230), stroke: (paint: rgb("#9FA196").transparentize(40%), thickness: 2.0pt))
  draw.line(P(448, 70), P(448, 230), stroke: (paint: rgb("#6D6F65").transparentize(50%), thickness: 2.0pt))
  // 中间竖直标尺（带刻度）
  draw.rect(P(556, 20), P(574, 290), fill: rgb("#B5B2A4"), stroke: (paint: rgb("#4A4B44"), thickness: 1.0pt))
  for i in range(0, 45) {
    let y = 24 + i * 5.9
    let long = calc.rem(i, 5) == 0
    draw.line(P(556, y), P(if long { 570 } else { 564 }, y),
      stroke: (paint: rgb("#3A3B35"), thickness: 0.6pt))
  }
  // 底部少量反光/杂物（淡灰绿块）
  draw.rect(P(440, 240), P(466, 262), fill: rgb("#8B8E7A").transparentize(35%), stroke: none)
  draw.rect(P(600, 250), P(650, 262), fill: rgb("#4B4D45").transparentize(25%), stroke: none)

  // ===================================================================
  // 3) 红色取景框与显微放大插图
  // ===================================================================
  // 照片上的红色小取景框
  draw.rect(P(594, 95), P(618, 119), fill: none, stroke: (paint: c-red, thickness: 2.0pt))
  // 红色斜引线：取景框右侧 → 插图左上角
  draw.line(P(618, 106), P(659, 112), stroke: (paint: c-red, thickness: 2.0pt))
  // 放大插图：浅灰底 + 红色粗边框
  let mx0 = 659
  let my0 = 101
  let mx1 = 847
  let my1 = 278
  draw.rect(P(mx0, my0), P(mx1, my1), fill: rgb("#E4E6E2"), stroke: none)
  // 插图中的气泡/液滴轮廓（浅灰圆环，示意显微照片中的乳状液滴）
  let bubbles = (
    (676, 128, 16), (700, 154, 20), (739, 138, 15), (764, 160, 22),
    (795, 148, 18), (822, 170, 24), (790, 196, 18), (752, 200, 24),
    (715, 196, 16), (684, 178, 12), (730, 232, 20), (775, 238, 16),
    (812, 226, 20), (833, 206, 14), (696, 248, 14), (760, 180, 12),
    (702, 128, 10), (828, 140, 12),
  )
  for b in bubbles {
    let (cx, cy, r) = b
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#DEDFDB").transparentize(50%),
      stroke: (paint: rgb("#B0B2AD").transparentize(45%), thickness: 1.0pt))
  }
  // 气泡内部高光/暗边（少量弧线示意折射）
  for b in bubbles.slice(0, 10) {
    let (cx, cy, r) = b
    draw.arc(P(cx, cy), start: 200deg, stop: 320deg, radius: (r * 0.82 * u, r * 0.82 * u),
      stroke: (paint: rgb("#C9CBC6").transparentize(55%), thickness: 0.8pt))
  }
  // 黑色比例尺条与文字 "100 µm"
  draw.rect(P(797, 246), P(838, 252), fill: c-ink, stroke: none)
  // 比例尺文字须完全落在红框内：右对齐到 x=843，避免压住/越出红边
  draw.content(P(843, 266), anchor: "east", text(size: 7.07pt, fill: c-ink)[100 µm])
  // 红色粗边框（画在内容之上）
  draw.rect(P(mx0, my0), P(mx1, my1), fill: none, stroke: (paint: c-red, thickness: 3.0pt))

  // ===================================================================
  // 4) 三条衰减曲线（虚线）与实验点标记
  // ===================================================================
  dashed-series(sq-pts)
  dashed-series(ci-pts)
  dashed-series(di-pts)
  for (x, y) in sq-pts { square-mark(x, y, r: 9, fill: c-bg) }
  for (x, y) in ci-pts { circle-mark(x, y, r: 9, fill: rgb("#949698")) }
  for (x, y) in di-pts { diamond(x, y, r: 10, fill: c-dia) }

  // ===================================================================
  // 5) 左上角圆角图例框
  // ===================================================================
  let lx0 = 255
  let ly0 = 13
  let lx1 = 430
  let ly1 = 148
  draw.rect(P(lx0, ly0), P(lx1, ly1), radius: 12 * u, fill: c-bg,
    stroke: (paint: c-ink, thickness: 1.8pt))
  let lx-a = 270
  let lx-b = 338
  let lcx = 304
  // 三行：菱形 / 圆形 / 方形，均配两段水平虚线示例
  let rows = ((40, "dia"), (82, "cir"), (124, "sq"))
  for (yc, kind) in rows {
    // 行首、行尾短横线（实线，示意连接线）
    draw.line(P(lx-a, yc), P(lcx - 13, yc), stroke: (paint: c-ink, thickness: 1.4pt))
    draw.line(P(lcx + 13, yc), P(330, yc), stroke: (paint: c-ink, thickness: 1.4pt))
    draw.line(P(330, yc), P(lx-b, yc), stroke: (paint: c-ink, thickness: 1.4pt, dash: (5pt, 4pt)))
    if kind == "dia" { diamond(lcx, yc, r: 9, fill: c-dia) }
    if kind == "cir" { circle-mark(lcx, yc, r: 9, fill: rgb("#949698")) }
    if kind == "sq" { square-mark(lcx, yc, r: 9, fill: c-bg) }
    // 文字：斜体 d + 下标
    let sub-txt = if kind == "dia" { "v,10" } else if kind == "cir" { "3,2" } else { "v,90" }
    draw.content(P(352, yc), anchor: "west", {
      text(size: 9.63pt, style: "italic", fill: c-ink)[d]
      text(size: 6.74pt, fill: c-ink)[#sub[#sub-txt]]
    })
  }
})
