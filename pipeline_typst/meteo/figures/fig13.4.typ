// =====================================================================
// 图 13.4 —— C 网格上示踪物方程的水平与垂直通量（CeTZ 手工重绘）
// 原图：pipeline_typst/meteo/figures/fig13.4.png（955×657 px）
//
// 左：水平视图，中央单元 T_{i,j,k}，四周虚线单元为相邻示踪物；
//    蓝色箭头为示踪物通量 U_{i,j,k}，双向箭头标出 Δx、Δy。
// 右：垂直视图，中央单元 T_{i,j,k}，上下虚线单元为相邻层；
//    蓝色向上箭头为垂直通量 W_{i,j,k}，双向箭头标出 Δx、Δz。
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 955
#let H = 657
#let u = 12.4 / W
#set page(width: 12.4cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1a1a1a")
#let c-blue = rgb("#2f5597")

// 虚线矩形
#let dbox(x0, y0, x1, y1) = draw.rect(P(x0, y0), P(x1, y1),
  stroke: (paint: c-ink, thickness: 1.3pt, dash: (array: (4pt, 4pt))))

// 双向箭头
#let darrow(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: 2pt + c-ink,
  mark: (start: (symbol: ">", fill: c-ink, scale: 1.6), end: (symbol: ">", fill: c-ink, scale: 1.6)))

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：水平视图 =================
  // 相邻单元的虚线框
  dbox(200, 20, 375, 200)
  dbox(200, 395, 375, 560)
  dbox(25, 200, 200, 375)
  dbox(375, 200, 545, 375)
  // 中央单元（实线）
  draw.rect(P(200, 200), P(375, 375), stroke: 2pt + c-ink)
  draw.content(P(292, 110), text(size: 12pt)[$T_(i,j+1,k)$])
  draw.content(P(285, 475), text(size: 12pt)[$T_(i,j-1,k)$])
  draw.content(P(105, 295), text(size: 12pt)[$T_(i-1,j,k)$])
  draw.content(P(465, 295), text(size: 12pt)[$T_(i+1,j,k)$])
  draw.content(P(285, 295), text(size: 12pt)[$T_(i,j,k)$])
  draw.content(P(185, 295), text(size: 12pt)[$u_(i-1,j,k)$])
  draw.content(P(398, 295), text(size: 12pt)[$u_(i,j,k)$])
  draw.content(P(300, 200), text(size: 12pt)[$v_(i,j,k)$])
  draw.content(P(300, 375), text(size: 12pt)[$v_(i,j-1,k)$])
  // 蓝色水平通量箭头
  draw.line(P(295, 258), P(445, 258), stroke: 2.6pt + c-blue, mark: (end: (symbol: ">", fill: c-blue, scale: 1.7)))
  draw.content(P(368, 240), text(size: 14pt, fill: c-blue)[$U_(i,j,k)$])
  // Δx、Δy
  darrow(200, 602, 375, 602)
  draw.content(P(285, 632), text(size: 14pt)[$Delta x$])
  darrow(585, 200, 585, 375)
  draw.content(P(622, 290), text(size: 14pt)[$Delta y$])

  // ================= 右：垂直视图 =================
  dbox(680, 20, 850, 200)
  dbox(680, 395, 850, 560)
  draw.rect(P(680, 200), P(850, 375), stroke: 2pt + c-ink)
  draw.content(P(775, 110), text(size: 12pt)[$T_(i,j,k+1)$])
  draw.content(P(755, 475), text(size: 12pt)[$T_(i,j,k-1)$])
  draw.content(P(770, 295), text(size: 12pt)[$T_(i,j,k)$])
  draw.content(P(718, 200), text(size: 12pt)[$W_(i,j,k)$])
  draw.content(P(748, 375), text(size: 12pt)[$W_(i,j,k-1)$])
  // 蓝色垂直通量箭头
  draw.line(P(815, 345), P(815, 110), stroke: 2.6pt + c-blue, mark: (end: (symbol: ">", fill: c-blue, scale: 1.7)))
  draw.content(P(848, 195), text(size: 13pt, fill: c-blue)[$W_(i,j,k)$], anchor: "west")
  // Δx、Δz
  darrow(685, 602, 845, 602)
  draw.content(P(760, 632), text(size: 14pt)[$Delta x$])
  darrow(890, 200, 890, 375)
  draw.content(P(925, 290), text(size: 14pt)[$Delta z$])
})
