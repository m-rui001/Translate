// =====================================================================
// 图 3.48 —— 非竞争性抑制的催化循环与速率方程推导（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_48.png（1061×666 px）
//
// 布局：
//   * 左侧上半 (a)：催化剂循环 S — X_j，箭头表示周转；旁附速率方程 r_p；
//   * 中间竖线分隔；
//   * 右侧上半 (b)：Cat 与 Lig 的缔合平衡（双向弯箭头）及 Cat 进入循环（竖箭头），
//     下方为循环圈 X_0；右侧为 5 行推导公式（K_cat、质量守恒、分配系数、结论）；
//   * 左下 (c)：非竞争性抑制循环 X_0 ↔ X_j，X_j 与底物 S 之间的可逆反应，
//     Inh 的抑制弯箭头，下方标注 “noncompetitive inhibition”，右侧为速率方程。
//
// 坐标换算：像素坐标（左上原点，y 向下）→ P(x, y)（cm，y 向上）。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1061×666，宽 18 cm
#let u = 18 / 1061
#set page(width: 18cm, height: 666 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板与线型（原图为黑白线条图）
// ---------------------------------------------------------------------
#let c-ink  = rgb("#222222")
#let lw = 1.1pt
#let line-st = stroke(paint: c-ink, thickness: lw)

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 直线（像素坐标）
#let ln(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y1), stroke: line-st)

// 折线
#let poly(pts) = {
  let q = ()
  for (x, y) in pts { q.push(P(x, y)) }
  draw.line(..q, stroke: line-st)
}

// 圆/椭圆弧：按屏幕角（数学角，y 向上）采样成折线
//   cx, cy：中心；rx, ry：半径；a0→a1（度，逆时针为正）
#let arc-pts(cx, cy, rx, ry, a0, a1, n: 60) = {
  let pts = ()
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + rx * calc.cos(a), cy - ry * calc.sin(a)))
  }
  pts
}

// 在开放折线末端 p 沿方向 (dx, dy) 加开放 V 形箭头（两翼各一条斜线，长 hl、半张 hw）
#let arrow-head(px, py, dx, dy, hl: 14, hw: 7) = {
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  let bx = px - ux * hl
  let by = py - uy * hl
  ln(px, py, bx + uy * hw, by - ux * hw)
  ln(px, py, bx - uy * hw, by + ux * hw)
}

// 带箭头的圆弧：沿圆弧从 a0 顺时针画到 a1（度），末端点加箭头
//   a1 为终点角度（数学角）；箭头方向取圆弧终点的顺时针切线方向
#let arc-arrow(cx, cy, rx, ry, a0, a1, hl: 16, hw: 8) = {
  let pts = arc-pts(cx, cy, rx, ry, a0, a1)
  poly(pts)
  let n = pts.len()
  let (ex, ey) = pts.at(n - 1)
  let (qx, qy) = pts.at(n - 3)
  arrow-head(ex, ey, ex - qx, ey - qy, hl: hl, hw: hw)
}

// 圈号字母（a / b / c）：细圆圈 + 粗斜体字母
#let panel-letter(cx, cy, body) = {
  draw.circle(P(cx, cy), radius: 18 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.4pt))
  draw.content(P(cx, cy), text(weight: "bold", style: "italic", size: 13pt, fill: c-ink, body), anchor: "center")
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布为原图范围 (0,0)~(1061,666)
  draw.rect(P(0, 0), P(1061, 666), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 0. 左右分栏竖线
  // -------------------------------------------------------------------
  ln(458.5, 13, 458.5, 384)

  // ===================================================================
  // (a) 上方左侧：催化剂循环 S → X_j
  // ===================================================================
  panel-letter(28, 34, [a])
  // 底物 S、竖直键、中间体 X_j
  draw.content(P(138, 106), text(size: 11pt, fill: c-ink)[S], anchor: "center")
  ln(139.5, 118, 139.5, 160)
  draw.content(P(147, 188), text(size: 11pt, fill: c-ink)[$X_j$], anchor: "center")
  // 循环弧（中心 (145,268)，半径 88.5）：自右上（71°）顺时针绕行至左上（终点 122°），
  // 缺口留给 S—X_j；箭头指向上左方的 X_j
  arc-arrow(145, 268, 88.5, 88.5, 71, -238, hl: 17, hw: 9)
  // 速率方程：r_p = ((λ⁺−λ⁻) c_cat,𝒱) / (c 𝒮)
  draw.content(
    P(330, 138),
    text(size: 11.7pt, fill: c-ink)[$r_p = ((lambda^+ - lambda^-) c_("cat",cal(V)))/(c cal(S))$],
    anchor: "center",
  )

  // ===================================================================
  // (b) 上方右侧：Cat/Lig 平衡 + 循环圈 X_0
  // ===================================================================
  panel-letter(491, 34, [b])
  // ---- 文字标签 ----
  draw.content(P(608, 76), text(size: 10pt, fill: c-ink)[Cat], anchor: "center")
  draw.content(P(548, 142), text(size: 10pt, fill: c-ink)[Lig], anchor: "center")
  draw.content(P(612, 205), text(size: 11pt, fill: c-ink)[$X_0$], anchor: "center")
  // ---- Cat → X_0 的竖直双线箭头 ----
  ln(608.5, 98, 608.5, 173)
  ln(616.5, 98, 616.5, 180)
  // 底部箭头（V 形，尖端向下）
  ln(616.5, 181, 607, 172)
  ln(616.5, 181, 627, 170)
  // ---- Lig ↔ Cat 的双支弯箭头（缔合平衡）----
  // 上支：Lig → Cat，向上弯，箭头在 Cat 下方
  poly(((574, 147), (586, 141), (596, 131), (602, 118), (604, 104)))
  ln(604, 99, 592, 111)
  ln(604, 99, 615, 108)
  // 下支：Cat → Lig，向左下弯，箭头在 Lig 右侧
  poly(((608, 130), (601, 141), (590, 149), (578, 153), (568, 152)))
  ln(565, 153, 575, 144)
  ln(565, 153, 577, 161)
  // ---- 循环弧（椭圆 rx=94, ry=87.5，中心 (617.5,296)）----
  // 自右上（55°）顺时针绕行至左上，箭头指向 X_0
  arc-arrow(617.5, 296, 94, 87.5, 55, -245, hl: 18, hw: 9)

  // ---- 右侧 5 行推导方程 ----
  let eq(body) = text(size: 10.5pt, fill: c-ink, body)
  // (1) K_cat 定义与变形
  draw.content(P(868, 50), eq[$K_("cat") = (c_0 c_("lig"))/c_("cat") ⇔ c_("cat") = (c_0 c_("lig"))/K_("cat")$], anchor: "center")
  // (2) 催化剂总浓度守恒
  draw.content(P(885, 108), eq[$c_("cat","tot") = c_("cat",cal(V)) + c_("cat") = c_("cat",cal(V)) + (c_0 c_("lig"))/K_("cat")$], anchor: "center")
  // (3) 分配系数与 c_0 的关系
  draw.content(P(873, 165), eq[$(c_0)/c_("cat",cal(V)) = (D_00)/(c cal(S)) ⇔ c_0 = (D_00)/(c cal(S)) c_("cat",cal(V))$], anchor: "center")
  // (4) c_cat,𝒱 的表达式
  draw.content(P(837, 232), eq[$c_("cat",cal(V)) = c_("cat","tot") / ((1 + (c_("lig"))/K_("cat") (D_00)/(c cal(S))))$], anchor: "center")
  // (5) 代入速率方程
  draw.content(P(838, 317), eq[$arrow.r.double r_p = ((lambda^+ - lambda^-) c_("cat","tot"))/(c cal(S) + (D_00 c_("lig"))/K_("cat"))$], anchor: "center")

  // ===================================================================
  // (c) 左下：非竞争性抑制循环
  // ===================================================================
  panel-letter(30, 403, [c])
  // ---- 循环弧 ----
  // 圆心 (140.5, 515.5)，半径 86.5
  // 右上弧：X_0 → X_j（顺时针 75° → -66°），箭头指向 X_j 上方
  arc-arrow(140.5, 515.5, 86.5, 86.5, 75, -67, hl: 17, hw: 9)
  // 下左弧：X_j → X_0（顺时针 -15° → -253°），箭头指向 X_0
  arc-arrow(140.5, 515.5, 86.5, 86.5, -15, -253, hl: 17, hw: 9)
  // ---- 标签 ----
  draw.content(P(124, 428), text(size: 11pt, fill: c-ink)[$X_0$], anchor: "center")
  draw.content(P(252, 525), text(size: 11pt, fill: c-ink)[$X_j$], anchor: "center")
  draw.content(P(368, 531), text(size: 11pt, fill: c-ink)[S], anchor: "center")
  draw.content(P(293, 489), text(size: 11pt, fill: c-ink)[Inh], anchor: "center")
  // ---- X_j ⇌ S 的可逆反应双线（单向鱼叉箭头）----
  // 上行线：自 X_j 右侧向右，右端带上翘的单翼箭头
  ln(264, 528, 339, 528)
  ln(339, 528, 328, 519)
  // 下行线：向右，左端带下斜的单翼箭头
  ln(264, 534.5, 340, 534.5)
  ln(264, 534.5, 275, 544)
  // ---- Inh 的抑制弯箭头（两条弧线汇入反应箭头）----
  // 指向 Inh 的弧线（箭头在 Inh 下方）
  poly(((340, 533), (329, 532), (319, 529), (311, 523), (305, 515), (301, 506)))
  ln(300, 503, 295, 515)
  ln(300, 503, 312, 508)
  // 自 Inh 向下汇入反应线的弧线（末端直接并入上方鱼叉箭头尖端，不另加箭头）
  poly(((311, 505), (314, 514), (321, 522), (331, 526), (340, 528)))
  // ---- 说明文字与速率方程 ----
  draw.content(P(187, 642), text(size: 10.5pt, fill: c-ink)[noncompetitive inhibition], anchor: "center")
  draw.content(
    P(493, 520),
    text(size: 11.7pt, fill: c-ink)[$r_p = ((lambda^+ - lambda^-) c_("cat","tot"))/(c cal(S) + D_(j j) c_("inh") K_("inh"))$],
    anchor: "center",
  )
})
