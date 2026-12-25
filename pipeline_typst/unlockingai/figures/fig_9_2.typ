// =====================================================================
// 图 9.2  锚框（Anchor box）回归与分类头输出示意
// 原图：fig_9_2.png（1141×664 px）。
// 左：网格、真值框（绿）、锚框（蓝）、含目标网格（灰）、偏移量 Δx/Δy/Δw/Δh；
// 右：网络输出向量（8 个高斯参数）、目标性得分 p_obj、Dirichlet 分类参数 α，
// 以及对应的高斯曲线与单纯形概率密度三角图（密度用色带圆近似）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1141
#let H = 664
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(1141, 664), fill: white, stroke: none)
  // ---------- 左：网格与方框 ----------
  let gx0 = 40; let gy0 = 100; let cell = 44
  for i in range(9) {
    draw.line(P(gx0 + i * cell, gy0), P(gx0 + i * cell, gy0 + 8 * cell), stroke: 0.4pt + luma(160))
  }
  for j in range(9) {
    draw.line(P(gx0, gy0 + j * cell), P(gx0 + 8 * cell, gy0 + j * cell), stroke: 0.4pt + luma(160))
  }
  // 含目标网格（灰）
  draw.rect(P(185, 215), P(300, 330), fill: rgb("#c9c9c9"), stroke: 0.8pt + black)
  // 真值框（绿）
  draw.rect(P(118, 214), P(350, 440), fill: none, stroke: 2pt + rgb("#22a000"))
  // 锚框（蓝）
  draw.rect(P(150, 230), P(300, 378), fill: none, stroke: 2pt + rgb("#1a48ff"))
  // 锚框中心点与箭头
  draw.circle(P(220, 322), radius: 4 * u, fill: black, stroke: none)
  draw.line(P(224, 322), P(418, 322), stroke: 1.6pt + black, mark: (end: ">", fill: black, scale: 0.6))
  // 尺寸标注
  let dim(x1, y1, x2, y2) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.8pt + black, mark: (both: "|", fill: black, scale: 0.4))
  draw.line(P(gx0, 76), P(185, 76), stroke: 0.8pt + black, mark: (both: "|", fill: black, scale: 0.4))
  draw.line(P(14, gy0), P(14, 214), stroke: 0.8pt + black, mark: (both: "|", fill: black, scale: 0.4))
  draw.content(P(112, 68), text(size: 10pt)[$c_x$], anchor: "center")
  draw.content(P(30, 160), text(size: 10pt)[$c_y$], anchor: "west")
  // Δw / Δh 虚线标注
  draw.line(P(150, 230), P(150, 174), stroke: 0.7pt + luma(90), mark: (both: "|", fill: luma(90), scale: 0.35))
  draw.line(P(150, 174), P(118, 174), stroke: 0.7pt + luma(90), mark: (both: ">", fill: luma(90), scale: 0.35))
  draw.content(P(150, 156), text(size: 10pt)[$Delta w$], anchor: "center")
  draw.line(P(118, 214), P(28, 214), stroke: 0.7pt + luma(90), mark: (both: "|", fill: luma(90), scale: 0.35))
  draw.line(P(28, 214), P(28, 230), stroke: 0.7pt + luma(90), mark: (both: ">", fill: luma(90), scale: 0.35))
  draw.content(P(66, 204), text(size: 10pt)[$Delta h$], anchor: "center")
  // 框内 Δx, Δy, 宽高标注
  draw.line(P(220, 322), P(220, 266), stroke: 0.7pt + luma(90))
  draw.line(P(220, 322), P(160, 322), stroke: 0.7pt + luma(90))
  draw.content(P(232, 292), text(size: 10pt)[$Delta y$], anchor: "center")
  draw.content(P(178, 306), text(size: 10pt)[$Delta x$], anchor: "center")
  draw.line(P(296, 230), P(296, 378), stroke: (paint: rgb("#22a000"), thickness: 0.8pt, dash: "dashed"), mark: (both: "|", fill: rgb("#22a000"), scale: 0.4))
  draw.content(P(318, 280), text(size: 9pt, fill: rgb("#22a000"), rotate(90deg)[$h_(gt)$]), anchor: "center")
  draw.line(P(118, 432), P(350, 432), stroke: (paint: rgb("#22a000"), thickness: 0.8pt, dash: "dashed"), mark: (both: "|", fill: rgb("#22a000"), scale: 0.4))
  draw.content(P(248, 420), text(size: 9pt, fill: rgb("#22a000"))[$w_(gt)$], anchor: "center")
  draw.line(P(194, 378), P(300, 378), stroke: (paint: rgb("#1a48ff"), thickness: 0.8pt, dash: "dashed"), mark: (both: "|", fill: rgb("#1a48ff"), scale: 0.4))
  draw.content(P(248, 392), text(size: 9pt, fill: rgb("#1a48ff"))[$w_a$], anchor: "center")
  draw.line(P(150, 300), P(150, 378), stroke: (paint: rgb("#1a48ff"), thickness: 0.8pt, dash: "dashed"), mark: (both: "|", fill: rgb("#1a48ff"), scale: 0.4))
  draw.content(P(136, 348), text(size: 9pt, fill: rgb("#1a48ff"))[$h_a$], anchor: "center")
  // 顶部三组引线标签
  draw.content(P(237, 18), text(size: 10pt, fill: rgb("#1a48ff"))[锚框], anchor: "center")
  draw.content(P(432, 18), text(size: 10pt, fill: rgb("#22a000"))[真值框], anchor: "center")
  draw.content(P(432, 44), text(size: 10pt)[含目标网格], anchor: "center")
  draw.line(P(267, 24), P(300, 222), stroke: 1pt + rgb("#1a48ff"))
  draw.line(P(455, 28), P(352, 222), stroke: 1pt + rgb("#22a000"))
  draw.line(P(432, 52), P(336, 268), stroke: 1pt + black)
  // 左下公式
  let formula(x, y, t) = draw.content(P(x, y), text(size: 10pt)[#t], anchor: "west")
  formula(68, 478, [$Delta x = sigma(t_x)$])
  formula(68, 512, [$Delta y = sigma(t_y)$])
  formula(68, 548, [$b_x = c_x + Delta x$])
  formula(68, 580, [$b_y = c_y + Delta y$])
  formula(68, 612, [$b_w = w_a e^(t_w)$])
  formula(68, 644, [$b_h = h_a e^(t_h)$])
  // ---------- 右：网络输出 ----------
  draw.content(P(760, 219), text(size: 13pt)[网络输出], anchor: "center")
  draw.line(P(425, 238), P(1085, 238), stroke: 1.2pt + black)
  draw.line(P(425, 230), P(425, 246), stroke: 1.2pt + black)
  draw.line(P(1085, 230), P(1085, 246), stroke: 1.2pt + black)
  // 8 个高斯参数单元
  let cells8 = ($mu_(t_x)$, $mu_(t_y)$, $mu_(t_w)$, $mu_(t_h)$, $Sigma_(t_x)$, $Sigma_(t_y)$, $Sigma_(t_w)$, $Sigma_(t_h)$)
  for (i, lab) in cells8.enumerate() {
    let x0 = 432 + i * 38
    draw.rect(P(x0, 282), P(x0 + 38, 320), fill: white, stroke: 0.9pt + black)
    draw.content(P(x0 + 19, 301), text(size: 8.5pt, fill: rgb("#1f4e9c"), lab), anchor: "center")
  }
  draw.line(P(432, 336), P(736, 336), stroke: 1pt + black)
  draw.line(P(432, 329), P(432, 343), stroke: 1pt + black)
  draw.line(P(736, 329), P(736, 343), stroke: 1pt + black)
  draw.content(P(584, 361), text(size: 10pt)[边界框的高斯分布参数], anchor: "center")
  // 高斯曲线
  draw.line(P(452, 376), P(452, 546), stroke: 1.2pt + luma(60))
  draw.line(P(452, 536), P(736, 536), stroke: 1.2pt + luma(60))
  let gpts = ()
  for i in range(41) {
    let x = 462 + i * 6
    let y = 536 - 138 * calc.exp(-0.5 * ((x - 585) / 32) * ((x - 585) / 32))
    gpts.push(P(x, y))
  }
  draw.line(..gpts, stroke: 1.2pt + black)
  draw.line(P(605, 400), P(605, 536), stroke: (paint: luma(80), thickness: 0.7pt, dash: "dashed"))
  draw.content(P(608, 478), text(size: 12pt)[$Sigma_(t_i)$], anchor: "west")
  draw.content(P(580, 562), text(size: 12pt)[$mu_(t_i)$], anchor: "center")
  draw.content(P(726, 568), text(size: 12pt)[$i$], anchor: "center")
  // p_obj 单元
  draw.rect(P(818, 282), P(858, 320), fill: white, stroke: 0.9pt + black)
  draw.content(P(838, 301), text(size: 10pt, fill: luma(60))[$p_("obj")$], anchor: "center")
  draw.content(P(838, 361), text(size: 10pt)[目标性得分], anchor: "center")
  draw.content(P(838, 406), text(size: 10pt)[$[0, ... ,1]$], anchor: "center")
  // Dirichlet 单元
  let alphas = ($alpha_0$, $alpha_1$, $alpha_...$, $alpha_n$)
  for (i, lab) in alphas.enumerate() {
    let x0 = 908 + i * 45
    draw.rect(P(x0, 282), P(x0 + 45, 320), fill: white, stroke: 0.9pt + black)
    draw.content(P(x0 + 22.5, 301), text(size: 8.5pt, fill: luma(60), lab), anchor: "center")
  }
  draw.content(P(1008, 342), text(size: 10pt)[分类的], anchor: "center")
  draw.content(P(1008, 368), text(size: 10pt)[狄利克雷参数], anchor: "center")
  // 三角图（单纯形）：顶点与原图一致，底部 y=555，尖顶 (990,420)
  let a = (908, 555); let b = (1063, 555); let c = (978, 420)
  // 彩色密度：由外到内叠加同心相似三角形（蓝→青→绿→黄→红），色带不越出三角形边界
  let gcx = (a.at(0) + b.at(0) + c.at(0)) / 3
  let gcy = (a.at(1) + b.at(1) + c.at(1)) / 3
  let bands = (
    (1.00, rgb("#4b3cff")), (0.86, rgb("#3a6bff")), (0.72, rgb("#1fa8f0")),
    (0.60, rgb("#2fd0c0")), (0.49, rgb("#6cdc78")), (0.39, rgb("#c8e040")),
    (0.30, rgb("#f6c220")), (0.22, rgb("#f08a20")), (0.15, rgb("#ee4a18")),
    (0.09, rgb("#d81414")),
  )
  for (k, col) in bands {
    let q(x, y) = P(gcx + k * (x - gcx), gcy + k * (y - gcy))
    draw.line(q(a.at(0), a.at(1)), q(b.at(0), b.at(1)), q(c.at(0), c.at(1)), close: true, fill: col, stroke: none)
  }
  // 三角形轮廓
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), close: true, stroke: 1.2pt + rgb("#3a3a3a"))
  draw.content(P(978, 403), text(size: 10pt)[类别 b], anchor: "center")
  draw.content(P(888, 560), text(size: 10pt)[类别 a], anchor: "east")
  draw.content(P(1071, 565), text(size: 10pt)[类别 c], anchor: "west")
  draw.line(P(963, 490), P(878, 604), stroke: 0.9pt + black)
  draw.content(P(915, 622), text(size: 10pt)[概率密度], anchor: "center")
})
