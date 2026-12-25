// =====================================================================
// 图 2.2 —— 数据/模型/结构不确定性 × 随机/不精确/无知 的二维分类矩阵
// 原图：pipeline_typst/uncertaintyengineering/figures/fig02-02.png（928×817 px）
// 画面：3×3 表格。
//   列：(a) 数据不确定性 θ=θ̄+δθ；(b) 模型不确定性 f(u,y,z,m,…)+δf=0；
//       (c) 结构不确定性 S1,…,SN；
//   行：(i) 随机不确定性；(ii) 不精确性；(iii) 无知。
// 左上角给出 系统设计/数据→不确定性 及“效应”竖框与置信度递降箭头；
// 右上角给出“N 种不同系统均实现相同功能 S”的网络示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 928
#set page(width: 14cm, height: 817 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gray = rgb("#d8d8d8")

// 高斯曲线采样
#let bell(cx, yb, w, h) = {
  let pts = ()
  for i in range(0, 25) {
    let t = i / 24
    let xx = cx - w / 2 + w * t
    let yy = yb - h * calc.exp(-((t - 0.5) * 4.5) * ((t - 0.5) * 4.5))
    pts.push(P(xx, yy))
  }
  pts
}

#canvas({
  draw.rect(P(0, 0), P(928, 817), fill: white, stroke: none)

  // ===== 左上角：系统设计/数据/效应 =====
  draw.rect(P(80, 20), P(250, 55), stroke: 1.0pt + ink)
  draw.content(P(165, 38), text(size: 9pt)[系统设计], anchor: "center")
  draw.rect(P(80, 70), P(250, 105), stroke: 1.0pt + ink)
  draw.content(P(165, 88), text(size: 9pt)[数据], anchor: "center")
  draw.line(P(165, 55), P(165, 70), stroke: 1.0pt + ink)
  draw.line(P(250, 88), P(310, 88), stroke: 1.0pt + ink)
  // 不确定性平行四边形
  draw.line(P(320, 65), P(460, 65), P(445, 115), P(305, 115), close: true, stroke: 1.0pt + ink)
  draw.content(P(382, 90), text(size: 10pt)[不确定性], anchor: "center")
  // 效应竖框
  draw.rect(P(500, 20), P(545, 130), stroke: 1.0pt + ink)
  for (i, ch) in ("效", "应").enumerate() {
    draw.content(P(522, 52 + i * 36), text(size: 10pt)[#ch], anchor: "center")
  }
  // 左侧“已知”及递降箭头
  draw.content(P(330, 155), text(size: 9pt, style: "italic")[已知], anchor: "center")
  draw.content(P(100, 190), text(size: 10.5pt)[递减的置信度], anchor: "center")
  draw.content(P(100, 235), text(size: 9pt)[更多], anchor: "center")
  draw.content(P(100, 265), text(size: 9pt)[量化程度更低], anchor: "center")
  draw.line(P(100, 290), P(100, 420), stroke: 1.1pt + ink)
  draw.line(P(100, 420), P(94, 405), P(106, 405), close: true, fill: ink, stroke: none)
  // 左列纵向标签
  draw.content(P(30, 470), text(size: 9.5pt, rotate(-90deg, reflow: true)[效应]), anchor: "center")
  draw.content(P(58, 520), text(size: 9.5pt, rotate(-90deg, reflow: true)[未知]), anchor: "center")

  // ===== 右侧顶部：N 种系统网络 =====
  draw.content(P(835, 185), text(size: 9.5pt)[$N$ 种不同系统], anchor: "center")
  draw.content(P(835, 212), text(size: 9.5pt)[均实现相同功能 $S$], anchor: "center")
  // 网络节点
  let nodes = ((750, 265, "s"), (820, 240, "a"), (870, 290, "p1"), (880, 340, "p2"), (800, 330, "t"))
  for (x, y, l) in nodes {
    draw.circle(P(x, y), radius: 10 * u, fill: white, stroke: 1.0pt + ink)
    draw.content(P(x, y), text(size: 8pt)[#l], anchor: "center")
  }
  draw.line(P(758, 262), P(812, 243), stroke: 0.9pt + ink)
  draw.line(P(828, 245), P(863, 285), stroke: 0.9pt + ink)
  draw.line(P(873, 300), P(878, 330), stroke: 0.9pt + ink)
  draw.line(P(870, 340), P(810, 332), stroke: 0.9pt + ink)
  draw.line(P(795, 322), P(760, 272), stroke: 0.9pt + ink)

  // ===== 3×3 矩阵 =====
  // 列标题
  draw.content(P(360, 150), text(size: 9.5pt)[(a) 数据不确定性], anchor: "center")
  draw.content(P(360, 185), text(size: 9pt)[$theta = overline(theta) + delta theta$], anchor: "center")
  draw.content(P(620, 150), text(size: 9.5pt)[(b) 模型不确定性], anchor: "center")
  draw.content(P(620, 185), text(size: 8.5pt)[$f(u,y,z,m,...) + delta f = 0$], anchor: "center")
  draw.content(P(825, 150), text(size: 9.5pt)[(c) 结构不确定性], anchor: "center")
  draw.content(P(825, 185), text(size: 9pt)[$S_1, ..., S_N$], anchor: "center")

  // 行标签
  draw.content(P(195, 300), text(size: 9.5pt)[(i) 随机不确定性], anchor: "center")
  draw.content(P(195, 480), text(size: 9.5pt)[(ii) 不精确性], anchor: "center")
  draw.content(P(195, 670), text(size: 9.5pt)[(iii) 无知], anchor: "center")

  // 网格线
  for y in (225, 390, 570, 765) {
    draw.line(P(60, y), P(920, y), stroke: 1.0pt + ink)
  }
  for x in (200, 470, 690, 920) {
    draw.line(P(x, 225), P(x, 765), stroke: 1.0pt + ink)
  }
  // 行底色（表头行淡灰）
  draw.rect(P(60, 225), P(920, 390), fill: rgb("#f7f7f7"), stroke: none)
  // 重画网格线（底色之后）
  for y in (225, 390, 570, 765) {
    draw.line(P(60, y), P(920, y), stroke: 1.0pt + ink)
  }
  for x in (200, 470, 690, 920) {
    draw.line(P(x, 225), P(x, 765), stroke: 1.0pt + ink)
  }

  // ---- 单元格 (a,i)：已知分布 ----
  draw.line(P(235, 340), P(445, 340), stroke: 0.9pt + ink)
  draw.line(..bell(340, 340, 180, 85), stroke: 1.1pt + ink)
  draw.content(P(340, 365), text(size: 8.5pt)[分布 $p(theta)$], anchor: "center")

  // ---- 单元格 (a,ii)：已知区间 ----
  draw.line(P(250, 485), P(440, 485), stroke: 1.0pt + ink)
  draw.line(P(280, 473), P(280, 497), stroke: 1.0pt + ink)
  draw.line(P(410, 473), P(410, 497), stroke: 1.0pt + ink)
  draw.rect(P(280, 478), P(410, 492), fill: gray, stroke: none)
  draw.content(P(345, 515), text(size: 8.5pt)[$theta in [theta_min, theta_max]$], anchor: "center")
  draw.content(P(345, 545), text(size: 8.5pt)[已知区间], anchor: "center")

  // ---- 单元格 (a,iii)：被忽略的数据不确定性 ----
  draw.circle(P(300, 660), radius: 22 * u, stroke: 1.0pt + ink)
  draw.line(P(300, 660), P(315, 648), stroke: 1.0pt + ink)
  draw.line(P(350, 660), P(420, 660), stroke: 1.0pt + ink)
  draw.line(P(420, 660), P(410, 654), P(410, 666), close: true, fill: ink, stroke: none)
  draw.content(P(345, 700), text(size: 8.5pt)[被忽略的数据], anchor: "center")
  draw.content(P(345, 725), text(size: 8.5pt)[不确定性], anchor: "center")
  draw.content(P(345, 750), text(size: 8.5pt)[例如：效应未知], anchor: "center")

  // ---- 单元格 (b,i)：δf 曲线 ----
  draw.line(P(500, 340), P(680, 340), stroke: 0.9pt + ink)
  draw.line(P(510, 250), P(510, 350), stroke: 0.9pt + ink)
  draw.line(P(520, 338), P(590, 300), P(660, 255), stroke: 1.1pt + ink)
  draw.line(P(520, 330), P(580, 300), P(650, 270), stroke: 0.9pt + ink)
  draw.content(P(590, 275), text(size: 8.5pt)[$delta f$], anchor: "center")
  draw.content(P(610, 365), text(size: 8.5pt)[已知置信], anchor: "center")
  draw.content(P(610, 388), text(size: 8.5pt)[预测分布], anchor: "center")

  // ---- 单元格 (b,ii)：未知分布（误差棒） ----
  for i in range(5) {
    let x = 520 + i * 34
    draw.line(P(x, 470), P(x, 540), stroke: 1.0pt + ink)
    draw.line(P(x - 6, 490), P(x + 6, 490), stroke: 1.0pt + ink)
  }
  draw.line(P(500, 530), P(680, 530), stroke: 0.9pt + ink)
  draw.content(P(590, 505), text(size: 8.5pt)[未知], anchor: "center")
  draw.content(P(590, 560), text(size: 8.5pt)[分布], anchor: "center")

  // ---- 单元格 (b,iii)：被忽略的模型置信区间 ----
  draw.content(P(590, 625), text(size: 8.5pt)[$f(u,y,z,m,...) = 0$], anchor: "center")
  draw.rect(P(500, 670), P(680, 730), stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  draw.line(P(520, 700), P(570, 680), P(630, 690), P(660, 715), stroke: 1.1pt + ink)
  draw.content(P(590, 755), text(size: 8.5pt)[被忽略的模型置信区间], anchor: "center")

  // ---- 列 (c)：未涵盖 ----
  draw.content(P(805, 330), text(size: 9.5pt)[至今尚未涵盖], anchor: "center")
  draw.content(P(805, 365), text(size: 8.5pt)[$S != S_("opt") = ?$], anchor: "center")
  // 未探索的设计空间（虚线象限）
  draw.rect(P(710, 570), P(900, 745), stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  draw.content(P(805, 645), text(size: 9pt)[未探索的], anchor: "center")
  draw.content(P(805, 678), text(size: 9pt)[设计空间], anchor: "center")
})
