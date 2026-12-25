// =====================================================================
// 图 4.39 —— 不确定性属性值表示、不确定关系与 COPE 协作式本体工程框架
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-39.png（994×896 px）
// 左上：不确定属性值（随机性不确定性/实现/模糊 的表示与展现方式）；
// 右上：不确定关系（确定性、歧义、区间、无知）；
// 中央：COPE 环（开发、评估、使用）；左右：属性/过程分类、信息与规则推理；
// 左下：过程模型（扰动 I、着陆起落架等）；右下：产品模型集成。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 994
#set page(width: 14cm, height: 896 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#9a9a9a")
#let c-light = rgb("#c8c8c8")

// 圆角框
#let rbox(x0, y0, x1, y1, r: 22, fill: white) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: fill, stroke: 1.0pt + c-ink)
}

// 箭头头部
#let head(x, y, dir, s: 1.0) = {
  if dir == "r" {
    draw.line(P(x, y), P(x - 9 * s, y - 4.5 * s), P(x - 9 * s, y + 4.5 * s), close: true, fill: c-ink, stroke: none)
  } else if dir == "l" {
    draw.line(P(x, y), P(x + 9 * s, y - 4.5 * s), P(x + 9 * s, y + 4.5 * s), close: true, fill: c-ink, stroke: none)
  } else if dir == "u" {
    draw.line(P(x, y), P(x - 4.5 * s, y + 9 * s), P(x + 4.5 * s, y + 9 * s), close: true, fill: c-ink, stroke: none)
  } else {
    draw.line(P(x, y), P(x - 4.5 * s, y - 9 * s), P(x + 4.5 * s, y - 9 * s), close: true, fill: c-ink, stroke: none)
  }
}

// 小图表框：座标轴 + 曲线/柱/梯形
#let mini-axes(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.9pt + c-ink)
  draw.line(P(x0 + 14, y1 - 8), P(x0 + 14, y0 + 8), stroke: 1.0pt + c-ink)
  draw.line(P(x0 + 14, y1 - 8), P(x1 - 10, y1 - 8), stroke: 1.0pt + c-ink)
  head(x0 + 14, y0 + 8, "u", s: 0.7)
  head(x1 - 10, y1 - 8, "r", s: 0.7)
}

#canvas({
  draw.rect(P(0, 0), P(994, 896), fill: white, stroke: none)

  // ===================== 左上：不确定属性值 =====================
  rbox(4, 4, 490, 340)
  draw.content(P(28, 36), text(size: 12pt)[不确定属性值], anchor: "west")
  let cx0 = 22
  let cx1 = 112
  let cx2 = 255
  let cx3 = 480
  let hy0 = 68
  let hy1 = 104
  // 表头
  draw.rect(P(cx0, hy0), P(cx2, hy1), fill: white, stroke: 0.9pt + c-ink)
  draw.rect(P(cx2, hy0), P(cx3, hy1), fill: white, stroke: 0.9pt + c-ink)
  draw.content(P((cx0 + cx2) / 2, (hy0 + hy1) / 2), text(size: 11pt)[不确定性表示], anchor: "center")
  draw.content(P((cx2 + cx3) / 2, (hy0 + hy1) / 2), text(size: 11pt)[展现], anchor: "center")
  // 三行
  let rows = ((104, 175), (175, 245), (245, 328))
  for (r0, r1) in rows {
    draw.rect(P(cx0, r0), P(cx1, r1), fill: white, stroke: 0.9pt + c-ink)
    draw.rect(P(cx1, r0), P(cx2, r1), fill: white, stroke: 0.9pt + c-ink)
    draw.rect(P(cx2, r0), P(cx3, r1), fill: white, stroke: 0.9pt + c-ink)
  }
  // 行 1
  draw.content(P((cx0 + cx1) / 2, 130), text(size: 9pt)[随机性], anchor: "center")
  draw.content(P((cx0 + cx1) / 2, 150), text(size: 9pt)[不确定性], anchor: "center")
  draw.content(P(116, 122), text(size: 7.5pt)[期望、方差], anchor: "west")
  draw.content(P(116, 140), text(size: 7.5pt)[偏度], anchor: "west")
  draw.content(P(116, 158), text(size: 7.5pt)[峰度、四分位数], anchor: "west")
  draw.content(P(116, 176), text(size: 7.5pt)[高斯(μ, σ)], anchor: "west")
  draw.content(P((cx2 + cx3) / 2, 142), text(size: 10pt)[分布图], anchor: "center")
  // 行 2
  draw.content(P((cx0 + cx1) / 2, 198), text(size: 10pt)[实现], anchor: "center")
  draw.content(P(120, 196), text(size: 9.5pt)[ID 与值], anchor: "west")
  draw.content(P((cx2 + cx3) / 2, 190), text(size: 10pt)[直方图], anchor: "center")
  draw.content(P((cx2 + cx3) / 2, 212), text(size: 10pt)[箱线图], anchor: "center")
  draw.content(P((cx2 + cx3) / 2, 234), text(size: 10pt)[散点图], anchor: "center")
  // 行 3
  draw.content(P((cx0 + cx1) / 2, 276), text(size: 10pt)[模糊], anchor: "center")
  draw.content(P(120, 268), text(size: 9.5pt)[拐点], anchor: "west")
  draw.content(P(120, 292), text(size: 9.5pt)[标识], anchor: "west")
  draw.content(P((cx2 + cx3) / 2, 286), text(size: 10pt)[模糊图], anchor: "center")

  // ===================== 右上：不确定关系 =====================
  rbox(510, 4, 990, 325)
  draw.content(P(530, 36), text(size: 12pt)[不确定关系], anchor: "west")
  let qx0 = 528
  let qx1 = 660
  let qx2 = 978
  let qy = ((54, 102), (102, 152), (152, 218), (218, 315))
  for (r0, r1) in qy {
    draw.rect(P(qx0, r0), P(qx1, r1), fill: white, stroke: 0.9pt + c-ink)
    draw.rect(P(qx1, r0), P(qx2, r1), fill: white, stroke: 0.9pt + c-ink)
  }
  draw.content(P((qx0 + qx1) / 2, 78), text(size: 11pt)[确定性], anchor: "center")
  draw.content(P((qx1 + qx2) / 2, 78), text(size: 11pt)[$y = f(x)$], anchor: "center")
  draw.content(P((qx0 + qx1) / 2, 126), text(size: 11pt)[歧义], anchor: "center")
  draw.content(P(qx1 + 14, 120), text(size: 10pt)[$y = f(x) quad forall x < 5$], anchor: "west")
  draw.content(P(qx1 + 14, 142), text(size: 10pt)[$y = g(x) quad forall x >= 5$], anchor: "west")
  draw.content(P((qx0 + qx1) / 2, 185), text(size: 11pt)[区间], anchor: "center")
  // 区间小图：小方块 → 3 条扇形箭头 → 楔形
  draw.rect(P(qx1 + 20, 168), P(qx1 + 62, 202), fill: white, stroke: 0.9pt + c-ink)
  for (yy, dy) in ((176, -14), (185, 0), (194, 14)) {
    draw.line(P(qx1 + 62, yy), P(qx1 + 120, 185 + dy), stroke: 0.8pt + c-ink)
    head(qx1 + 120, 185 + dy, if dy < 0 { "u" } else if dy > 0 { "d" } else { "r" }, s: 0.8)
  }
  draw.line(..((qx1 + 125, 170), (qx1 + 165, 155), (qx1 + 165, 215), (qx1 + 125, 200)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 0.9pt + c-ink)
  draw.content(P(qx1 + 190, 172), text(size: 9.5pt)[$Delta x \/ Delta y = 0$], anchor: "west")
  // 小人图标（位于区间行右侧、楔形下方）
  draw.circle(P(qx1 + 176, 168), radius: 5.5 * u, fill: white, stroke: 0.9pt + c-ink)
  draw.line(P(qx1 + 176, 173.5), P(qx1 + 176, 190), stroke: 0.9pt + c-ink)
  draw.line(P(qx1 + 176, 178), P(qx1 + 166, 186), stroke: 0.9pt + c-ink)
  draw.line(P(qx1 + 176, 178), P(qx1 + 186, 186), stroke: 0.9pt + c-ink)
  draw.line(P(qx1 + 176, 190), P(qx1 + 168, 204), stroke: 0.9pt + c-ink)
  draw.line(P(qx1 + 176, 190), P(qx1 + 184, 204), stroke: 0.9pt + c-ink)
  draw.content(P((qx0 + qx1) / 2, 266), text(size: 11pt)[无知], anchor: "center")

  // ===================== 中央：COPE 环 =====================
  // 环（上灰、右/下黑、左浅灰）
  let rc = 120
  // 弧的 position 为起点，圆心需由起点反推；顶部浅灰 20°→160°，右/下黑 -80°→20°，左下灰 160°→280°
  draw.arc(P(505 + rc * calc.cos(20deg), 505 - rc * calc.sin(20deg)), start: 20deg, stop: 160deg, radius: rc * u, stroke: (paint: c-light, thickness: 34 * u))
  draw.arc(P(505 + rc * calc.cos(-80deg), 505 - rc * calc.sin(-80deg)), start: -80deg, stop: 20deg, radius: rc * u, stroke: (paint: c-ink, thickness: 34 * u))
  draw.arc(P(505 + rc * calc.cos(160deg), 505 - rc * calc.sin(160deg)), start: 160deg, stop: 280deg, radius: rc * u, stroke: (paint: c-gray, thickness: 34 * u))
  // 环上文字
  draw.content(P(505, 352), text(size: 13pt)[开发], anchor: "center")
  draw.content(P(662, 532), text(size: 13pt, rotate(90deg, reflow: true)[使用]), anchor: "center")
  draw.content(P(405, 586), text(size: 13pt, rotate(-55deg, reflow: true)[评估]), anchor: "center")
  // 环内文字
  draw.content(P(505, 446), text(size: 14pt, weight: "bold")[COPE], anchor: "center")
  let lines = ("协作式", "基于本体的", "属性", "工程", "系统")
  for (i, s) in lines.enumerate() {
    draw.content(P(505, 476 + i * 28), text(size: 10.5pt)[#s], anchor: "center")
  }

  // ===================== 左右中部框 =====================
  rbox(58, 482, 342, 528, r: 12)
  draw.content(P(200, 505), text(size: 11pt)[属性分类], anchor: "center")
  rbox(58, 548, 342, 594, r: 12)
  draw.content(P(200, 571), text(size: 11pt)[过程分类], anchor: "center")
  draw.line(P(342, 505), P(368, 505), stroke: 1.0pt + c-ink)
  head(372, 505, "r")
  draw.line(P(342, 571), P(368, 571), stroke: 1.0pt + c-ink)
  head(372, 571, "r")

  rbox(700, 468, 872, 512, r: 12)
  draw.content(P(786, 490), text(size: 11pt)[信息], anchor: "center")
  rbox(700, 540, 930, 586, r: 12)
  draw.content(P(815, 563), text(size: 11pt)[规则与推理], anchor: "center")
  draw.line(P(642, 490), P(694, 490), stroke: 1.0pt + c-ink)
  head(698, 490, "r")
  draw.line(P(642, 563), P(694, 563), stroke: 1.0pt + c-ink)
  head(698, 563, "r")

  // ===================== 左下：过程模型 =====================
  rbox(4, 640, 490, 886)
  draw.content(P(28, 668), text(size: 12pt)[过程模型], anchor: "west")
  // 扰动 I
  draw.rect(P(150, 690), P(232, 724), fill: white, stroke: 1.0pt + c-ink)
  draw.content(P(191, 707), text(size: 10pt)[扰动 I], anchor: "center")
  // 输入参数滑块
  for (k, (nm, lab)) in (("V max", 772), ("F_ax", 793), ("F_rad", 814)).enumerate() {
    draw.rect(P(130, lab - 12), P(163, lab + 6), fill: white, stroke: 0.9pt + c-ink)
    draw.content(P(146, lab - 3), text(size: 8pt)[~], anchor: "center")
    let ty = 789 + k * 11
    let tx = 164 - (ty - 789) * 0.47
    draw.line(P(163, lab - 3), P(tx, ty), stroke: 0.8pt + c-ink)
    head(tx, ty, "r", s: 0.8)
  }
  draw.content(P(108, 772), text(size: 7pt)[V max], anchor: "east")
  draw.content(P(108, 793), text(size: 7pt)[$F_("ax")$], anchor: "east")
  draw.content(P(108, 814), text(size: 7pt)[$F_("rad")$], anchor: "east")
  // 着陆起落架（梯形）
  draw.line(..((168, 780), (318, 780), (336, 818), (150, 818)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.1pt + c-ink)
  draw.content(P(243, 798), text(size: 9pt)[着陆起落架], anchor: "center")
  // 扰动 → 起落架
  draw.line(P(191, 724), P(191, 775), stroke: 1.0pt + c-ink)
  head(191, 778, "d")
  // 资源与用户向上箭头
  draw.line(P(230, 866), P(230, 824), stroke: 1.0pt + c-ink)
  head(230, 820, "u")
  draw.content(P(210, 850), text(size: 9pt)[资源], anchor: "east")
  draw.line(P(312, 866), P(312, 824), stroke: 1.0pt + c-ink)
  head(312, 820, "u")
  draw.content(P(330, 850), text(size: 9pt)[用户], anchor: "west")
  // 信息双向箭头
  draw.line(P(352, 730), P(352, 790), stroke: 0.9pt + c-ink)
  head(352, 726, "u")
  head(352, 794, "d")
  draw.content(P(360, 745), text(size: 9pt)[信息], anchor: "west")
  // 右侧小标注
  draw.content(P(360, 705), text(size: 8.5pt)[$sigma_"max" = 75%$], anchor: "west")
  draw.content(P(360, 780), text(size: 8.5pt)[$d_x$], anchor: "west")
  draw.content(P(390, 780), text(size: 8.5pt)[$d_y$], anchor: "west")
  draw.content(P(420, 780), text(size: 8.5pt)[$dots$], anchor: "west")

  // ===================== 右下：产品模型集成 =====================
  rbox(510, 640, 990, 886)
  draw.content(P(534, 668), text(size: 12pt)[产品模型集成], anchor: "west")
  // 左侧灰阶 CAD 机械臂/机构示意
  draw.rect(P(530, 700), P(705, 875), fill: rgb("#f0f0f0"), stroke: 0.8pt + c-light)
  draw.rect(P(550, 715), P(610, 760), fill: rgb("#c8c8c8"), stroke: 1.0pt + rgb("#8a8a8a"))
  draw.line(P(580, 760), P(600, 810), stroke: 7pt + rgb("#b0b0b0"))
  draw.circle(P(600, 810), radius: 14 * u, fill: rgb("#d8d8d8"), stroke: 1.0pt + rgb("#8a8a8a"))
  draw.line(P(600, 810), P(670, 790), stroke: 7pt + rgb("#b0b0b0"))
  draw.rect(P(655, 770), P(695, 820), fill: rgb("#c8c8c8"), stroke: 1.0pt + rgb("#8a8a8a"))
  draw.rect(P(545, 825), P(690, 860), fill: rgb("#b8b8b8"), stroke: 1.0pt + rgb("#8a8a8a"))
  // 右侧本体/规则小网络
  let nbox(x0, y0, x1, y1, lab) = {
    draw.rect(P(x0, y0), P(x1, y1), radius: 4 * u, fill: white, stroke: 0.8pt + c-ink)
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 4.8pt)[#lab], anchor: "center")
  }
  nbox(780, 690, 860, 712, "owl:Thing")
  nbox(730, 725, 790, 748, "Start")
  nbox(800, 740, 885, 764, "Ontology_List")
  nbox(700, 770, 840, 794, "mq_of_length_measure")
  nbox(846, 775, 944, 800, "onto_Rivet...")
  nbox(800, 810, 920, 834, "Rivet_Count...")
  draw.line(P(820, 712), P(760, 725), stroke: 0.7pt + c-ink)
  draw.line(P(820, 712), P(842, 740), stroke: 0.7pt + c-ink)
  draw.line(P(790, 736), P(740, 770), stroke: 0.7pt + c-ink)
  draw.line(P(785, 748), P(820, 740), stroke: 0.7pt + c-ink)
  draw.line(P(842, 764), P(785, 770), stroke: 0.7pt + c-ink)
  draw.line(P(830, 782), P(845, 787), stroke: 0.7pt + c-ink)
  draw.line(P(885, 752), P(845, 787), stroke: 0.7pt + c-ink)
  draw.line(P(880, 800), P(842, 810), stroke: 0.7pt + c-ink)
  draw.line(P(820, 794), P(842, 810), stroke: 0.7pt + c-ink)
})
