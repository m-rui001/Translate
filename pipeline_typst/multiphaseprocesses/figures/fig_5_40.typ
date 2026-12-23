// =====================================================================
// 图 5.40 —— 离子液体(IL)中 1-辛烯氢甲酰化的最优反应器单元技术近似
//             (含 EPF 方法说明文字与下方反应网络图)
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_40.png（966×740 px）
//
// 内容自上而下：
//  1) 三段式水平鼓泡/多室反应器示意(上/下蓝色气体分配通道、内部挡板与交叉流道、
//     四个角部循环小箭头、顶部/底部气体出入箭头)；
//  2) 右侧气-液分离罐(gas / organic / IL 三层)与溶剂-醛分离单元；
//  3) 进料、合成气/烯烃进料、IL 循环、烯烃与溶剂循环管线；
//  4) 图题文字 "Figure 5.39: …"；
//  5) 下方 1-C8en → n-C9al → n-C9ol 与异构支路 i-C8en → i-C9al → i-C9ol 的
//     反应网络(r1~r5，箭头上下标注 CO、H2 与反应编号)。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 966
#let H = 265
#let u = 18 / W
#set page(width: 18cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.6pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, if y < 475 { -(10000 + 475 - y) * u } else { -(y - 475) * u })

#let c-blue = rgb("#00A0E0")   // 反应器气体通道与管口蓝色
#let c-ink = rgb("#111111")
#let c-gray = rgb("#C9C9C9")   // IL 层灰色

#let line-st = stroke(paint: c-ink, thickness: 1.0pt)

// 实心箭头(折线 + 三角箭头)
#let arrow(x1, y1, x2, y2, color: c-ink, thick: 1.0pt, head: 8) = {
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / l, dy / l)
  let (px, py) = (-uy, ux)
  draw.line(
    P(x1, y1), P(x2 - ux * head, y2 - uy * head),
    stroke: stroke(paint: color, thickness: thick),
  )
  draw.line(
    P(x2, y2),
    P(x2 - ux * head + px * head * 0.45, y2 - uy * head + py * head * 0.45),
    P(x2 - ux * head - px * head * 0.45, y2 - uy * head - py * head * 0.45),
    close: true, fill: color, stroke: none,
  )
}

// 反应网络中的大箭头(长线 + 两翼斜线箭头)
#let rxn-arrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: line-st)
  let sx = 26
  let sy = 11
  draw.line(P(x2 - sx, y2 - sy), P(x2, y2), P(x2 - sx, y2 + sy), stroke: line-st)
}

// 弯曲的小循环箭头(反应器四角)：用三段贝塞尔近似 S 形并加小箭头
#let curl-arrow(cx, cy, flip-x: 1, flip-y: 1, kind: "top") = {
  // 以 (cx,cy) 为起点的小 S 曲线，控制点相对位移
  let p0 = (cx, cy)
  let p1 = (cx - 16 * flip-x, cy + 2 * flip-y)
  let p2 = (cx - 8 * flip-x, cy + 16 * flip-y)
  let p3 = (cx - 4 * flip-x, cy + 22 * flip-y)
  let pts = (
    p0,
    (cx - 10 * flip-x, cy + 1 * flip-y),
    (cx - 16 * flip-x, cy + 6 * flip-y),
    (cx - 14 * flip-x, cy + 14 * flip-y),
    (cx - 8 * flip-x, cy + 19 * flip-y),
    p3,
  )
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-ink, thickness: 1.0pt))
  // 末端小箭头
  let (ex, ey) = p3
  draw.line(P(ex - 4, ey - 4), P(ex, ey), P(ex + 5, ey + 1), stroke: stroke(paint: c-ink, thickness: 1.0pt))
}

// 挡板(带斜线剖面填充的窄竖条)：x0..x1，y0..y1
#let baffle(x0, x1, y0, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: stroke(paint: c-ink, thickness: 0.9pt))
  let step = 8
  let yy = y0 + 4
  while yy < y1 - 8 {
    // 每小段内画两条短斜线模拟剖面线(材料以虚线短段表示)
    draw.line(P(x0 + 3, yy + 4), P(x1 - 3, yy), stroke: stroke(paint: c-ink, thickness: 0.8pt))
    yy += step
  }
}

// 反应器内一个腔室的大 X 交叉流道
#let cross-cell(x0, x1, y0, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(x0, y1), P(x1, y0), stroke: stroke(paint: c-ink, thickness: 0.9pt))
}

// =====================================================================
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ------------------------------------------------------------------
  // 1) 顶部分段括号与标签
  // ------------------------------------------------------------------
  let segs = (
    (158, 267, 212, [segment 1]),
    (270, 468, 369, [segment 2]),
    (476, 620, 548, [segment 3]),
  )
  for (x0, x1, xm, lab) in segs {
    draw.line(
      P(x0, 88), P(x0, 68), P(xm - 16, 68), P(xm, 44), P(xm + 16, 68), P(x1, 68), P(x1, 88),
      stroke: line-st,
    )
    draw.content(P(xm, 22), text(size: 9.6pt)[#lab], anchor: "center")
  }

  // ------------------------------------------------------------------
  // 2) 外部循环/进料管线
  // ------------------------------------------------------------------
  // 最外层：顶线 y=93（烯烃与溶剂循环）从 x=42 到 891，右端下折进入溶剂-醛分离
  draw.line(P(42, 93), P(891, 93), stroke: line-st)
  draw.line(P(891, 93), P(891, 136), stroke: line-st)
  draw.line(P(885, 124), P(891, 138), P(897, 124), stroke: line-st, fill: none)
  // 左侧 x=42 竖直向下到进料线 y=182
  draw.line(P(42, 93), P(42, 182), stroke: line-st)
  draw.line(P(36, 148), P(42, 162), P(48, 148), stroke: line-st)
  // 内层：y=105 从 x=68 到 722（IL/有机相循环旁路）
  draw.line(P(68, 105), P(722, 105), stroke: line-st)
  draw.line(P(68, 105), P(68, 182), stroke: line-st)
  draw.line(P(722, 105), P(722, 146), stroke: line-st)
  // 底部 IL 循环：x=68..722, y=293，右端在 x=722 上连到分离器底
  draw.line(P(68, 293), P(722, 293), stroke: line-st)
  draw.line(P(722, 229), P(722, 293), stroke: line-st)
  draw.line(P(68, 182), P(68, 293), stroke: line-st)
  // 主进料线 y=182：x=14..159，箭头进入反应器
  draw.line(P(14, 182), P(147, 182), stroke: line-st)
  draw.line(P(147, 176), P(160, 182), P(147, 188), stroke: line-st)
  draw.content(P(30, 172), text(size: 9.6pt)[feed], anchor: "center")
  // 顶部标签
  draw.content(P(760, 81), text(size: 9.6pt)[alkene and solvent recycle], anchor: "center")
  // 底部标签
  draw.content(P(142, 252), text(size: 9.6pt)[syngas], anchor: "center")
  draw.content(P(142, 270), text(size: 9.6pt)[alkene], anchor: "center")

  // ------------------------------------------------------------------
  // 3) 主反应器(水平多室，上下蓝色气体通道)
  // ------------------------------------------------------------------
  let rx0 = 159
  let rx1 = 616
  let ry0 = 140
  let ry1 = 229
  // 白色内腔（先铺白底）
  draw.rect(P(rx0, ry0), P(rx1, ry1), fill: white, stroke: none)

  // 内腔中六个腔室的交叉流道(绘制在挡板之前)
  let cells = (
    (159, 205), (230, 276), (301, 354), (380, 435), (461, 526), (552, 616),
  )
  for (a, b) in cells {
    cross-cell(a, b, 147, 221)
  }
  // 五块带剖面线的竖挡板
  let baffles = (
    (205, 230), (276, 301), (354, 380), (435, 461), (526, 552),
  )
  for (a, b) in baffles {
    baffle(a, b, 147, 221)
  }
  // 上/下蓝色气体通道
  draw.rect(P(rx0, 140), P(rx1, 147), fill: c-blue, stroke: none)
  draw.rect(P(rx0, 221), P(rx1, 229), fill: c-blue, stroke: none)
  // 反应器外框
  draw.rect(P(rx0, ry0), P(rx1, ry1), fill: none, stroke: stroke(paint: c-ink, thickness: 1.3pt))

  // 顶部两个管口(左：向上出气；右：向下进气)
  draw.rect(P(257, 132), P(278, 140), fill: c-blue, stroke: none)
  arrow(262, 132, 262, 120, thick: 0.9pt, head: 6)
  arrow(273, 132, 273, 120, thick: 0.9pt, head: 6)
  draw.rect(P(462, 132), P(482, 140), fill: c-blue, stroke: none)
  arrow(467, 120, 467, 132, thick: 0.9pt, head: 6)
  arrow(478, 120, 478, 132, thick: 0.9pt, head: 6)

  // 底部两个管口(左：向下出气；右：向上进气)
  draw.rect(P(257, 229), P(278, 239), fill: c-blue, stroke: none)
  arrow(262, 239, 262, 252, thick: 0.9pt, head: 6)
  arrow(273, 239, 273, 252, thick: 0.9pt, head: 6)
  draw.rect(P(462, 229), P(482, 239), fill: c-blue, stroke: none)
  arrow(467, 253, 467, 239, thick: 0.9pt, head: 6)
  arrow(478, 253, 478, 239, thick: 0.9pt, head: 6)

  // 四角弯曲循环小箭头
  curl-arrow(150, 147, flip-x: 1, flip-y: 1)
  curl-arrow(626, 147, flip-x: -1, flip-y: 1)
  curl-arrow(150, 223, flip-x: 1, flip-y: -1)
  curl-arrow(626, 223, flip-x: -1, flip-y: -1)

  // 底部挡板支腿与合成气/烯烃分配管线
  // 横线：y=254 (158~536)、y=259 (158~543)、y=271 (158~446)、y=276 (158~452)
  draw.line(P(158, 254), P(536, 254), stroke: line-st)
  draw.line(P(158, 259), P(543, 259), stroke: line-st)
  draw.line(P(158, 271), P(446, 271), stroke: line-st)
  draw.line(P(158, 276), P(452, 276), stroke: line-st)
  // 竖直支腿（挡板向下延伸段）
  for (x, yb) in ((215, 254), (222, 254), (365, 254), (371, 254), (536, 254), (543, 259), (286, 271), (292, 271), (446, 276), (452, 276)) {
    draw.line(P(x, 229), P(x, yb), stroke: line-st)
  }

  // 反应器出口箭头到气液分离罐
  draw.line(P(616, 182), P(650, 182), stroke: line-st)
  draw.line(P(650, 176), P(663, 182), P(650, 188), stroke: line-st)

  // ------------------------------------------------------------------
  // 4) 气-液(有机/IL)分离罐
  // ------------------------------------------------------------------
  let bx0 = 663
  let bx1 = 784
  let by0 = 146
  let by1 = 229
  // IL 底层灰
  draw.rect(P(bx0, 197), P(bx1, by1), fill: c-gray, stroke: none)
  // 分界线
  draw.line(P(bx0, 169), P(bx1, 169), stroke: line-st)
  draw.line(P(bx0, 197), P(bx1, 197), stroke: line-st)
  // 外框圆角
  draw.rect(P(bx0, by0), P(bx1, by1), fill: none, stroke: line-st, radius: 8 * u)
  draw.content(P(723, 160), text(size: 9.6pt)[gas], anchor: "center")
  draw.content(P(723, 187), text(size: 9.6pt)[organic], anchor: "center")
  draw.content(P(723, 216), text(size: 9.6pt)[IL], anchor: "center")

  // 分离罐 -> 溶剂-醛分离单元箭头
  draw.line(P(784, 182), P(816, 182), stroke: line-st)
  draw.line(P(816, 176), P(829, 182), P(816, 188), stroke: line-st)

  // ------------------------------------------------------------------
  // 5) 溶剂-醛分离单元(圆角框)
  // ------------------------------------------------------------------
  let sx0 = 830
  let sx1 = 952
  let sy0 = 138
  let sy1 = 214
  draw.rect(P(sx0, sy0), P(sx1, sy1), fill: white, stroke: line-st, radius: 10 * u)
  draw.content(P(891, 159), text(size: 9.6pt)[solvent-], anchor: "center")
  draw.content(P(891, 181), text(size: 9.6pt)[aldehyde], anchor: "center")
  draw.content(P(891, 203), text(size: 9.6pt)[separation], anchor: "center")
  // 底部出口箭头与产物标签
  draw.line(P(891, sy1), P(891, 238), stroke: line-st)
  draw.line(P(885, 234), P(891, 248), P(897, 234), stroke: line-st)
  draw.content(P(891, 278), text(size: 9.6pt)[aldehydes], anchor: "center")
  draw.content(P(891, 300), text(size: 9.6pt)[#("+ alcohols")], anchor: "center")
  // IL 循环标签
  draw.content(P(672, 278), text(size: 9.6pt)[IL recycle], anchor: "center")

  // ------------------------------------------------------------------
  // 6) 图题(Figure 5.39: 加粗，后接正文两行)
  // ------------------------------------------------------------------
  draw.content(
    P(10, 365),
    {
      text(font: "Times New Roman", size: 13.5pt, weight: "bold")[Figure 5.39:]
      h(0.35em)
      text(font: "Times New Roman", size: 13.5pt)[Technical approximation of the optimal reactor unit for the hydroformylation of]
    },
    anchor: "west",
  )
  draw.content(
    P(10, 398),
    text(font: "Times New Roman", size: 13.5pt)[1-octene in an IL. based on the EPF methodology (taken with permission from [175]).],
    anchor: "west",
  )

  // ------------------------------------------------------------------
  // 7) 下方反应网络(1-辛烯 / 异辛烯两条平行支路)
  // ------------------------------------------------------------------
  // ---- 第一行：1-C8en -> n-C9al -> n-C9ol ----
  draw.content(P(13, 519), text(size: 11.5pt)[1-C8en], anchor: "west")
  rxn-arrow(109, 517, 190, 517)
  draw.content(P(148, 498), text(size: 11.5pt)[#text(font: "Times New Roman", style: "italic")[r#sub[1]]], anchor: "center")
  draw.content(P(148, 535), text(size: 11.5pt)[+CO], anchor: "center")
  draw.content(P(148, 566), text(size: 11.5pt)[+H#sub[2]], anchor: "center")

  draw.content(P(223, 519), text(size: 11.5pt)[n-C9al], anchor: "west")
  rxn-arrow(317, 517, 398, 517)
  draw.content(P(355, 498), text(size: 11.5pt)[#text(font: "Times New Roman", style: "italic")[r#sub[4]]], anchor: "center")
  draw.content(P(356, 538), text(size: 11.5pt)[+H#sub[2]], anchor: "center")
  draw.content(P(423, 519), text(size: 11.5pt)[n-C9ol], anchor: "west")

  // ---- 竖直异构化支路：1-C8en -> i-C8en ----
  draw.line(P(43, 545), P(43, 630), stroke: line-st)
  draw.line(P(32, 604), P(43, 630), P(54, 604), stroke: line-st)
  draw.content(P(57, 592), text(size: 11.5pt)[#text(font: "Times New Roman", style: "italic")[r#sub[2]]], anchor: "west")

  // ---- 第二行：i-C8en -> i-C9al -> i-C9ol ----
  draw.content(P(13, 652), text(size: 11.5pt)[i-C8en], anchor: "west")
  rxn-arrow(109, 669, 190, 669)
  draw.content(P(148, 626), text(size: 11.5pt)[#text(font: "Times New Roman", style: "italic")[r#sub[3]]], anchor: "center")
  draw.content(P(148, 687), text(size: 11.5pt)[+CO], anchor: "center")
  draw.content(P(148, 717), text(size: 11.5pt)[+H#sub[2]], anchor: "center")
  draw.content(P(223, 652), text(size: 11.5pt)[i-C9al], anchor: "west")
  rxn-arrow(317, 669, 398, 669)
  draw.content(P(355, 626), text(size: 11.5pt)[#text(font: "Times New Roman", style: "italic")[r#sub[5]]], anchor: "center")
  draw.content(P(356, 687), text(size: 11.5pt)[+H#sub[2]], anchor: "center")
  draw.content(P(423, 652), text(size: 11.5pt)[i-C9ol], anchor: "west")
})
