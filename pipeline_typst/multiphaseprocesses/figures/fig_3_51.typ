// =====================================================================
// 图 3.51 —— Rh/BiPhePhos 催化的 1-癸烯氢甲酰化完整催化循环
//   * 中心为催化剂活化（1* → 1）与两条平行的产物路径：
//     左侧绿色 = 直链氢甲酰化（Linear Hydroformylation）经 7n→6n→5n→4n→3n；
//     右侧灰色 = 支链氢甲酰化（Branched Hydroformylation）经 7b→6b→5b→4b→3b；
//   * 中部红色 = 异构化（1-decene coord. / 1-decene ins. / β-H 消除 / 再插入）
//     与区域选择性（Regioselectivity）决定步骤；
//   * 黄色 = 氢化（Hydrogenation）支路与 H2 氧化加成（ox. add.）；
//   * 右下角图例给出双膦配体 BiPhePhos 的结构及“P^P”简写。
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_51.png（1061×1053 px）
//
// 绘制约定：
//   * 坐标沿用原图像素值（左上为原点、y 向下），用 P(x, y) 换算到画布；
//   * 所有 Rh 配合物用 comp() 统一绘制（P^P 螯合配体 + Rh + 可选配体）；
//   * 大循环箭头用多段折线 + 开口箭头模拟原图的弧形箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz
// 画布尺寸按原图比例 1061 : 1053，宽 18 cm
#let u = 18 / 1061
#let P(x, y) = (x * u, -y * u)
// 有机结构一律用 typed-smiles 由 SMILES 排版：
//   直链酰基/醛 = {Rh}C(=O)C{R} / O=CC{R}（CH2-R 缩写，R=C8H17）
//   支链酰基/醛 = {Rh}C(=O)C(C){R} / O=CC(C){R}
//   直链烷基 = {Rh}CC{R}；支链烷基 = {Rh}C(C){R} 或 {Rh}CC(C){R}
//   1-癸烯 = C=CC{R}（CH2=CH-CH2-R）
//   图例 BiPhePhos 用完整 SMILES（见文件末尾）
#let mol(s, x, y, rot: 0deg, sc: 0.33) = smiles-cetz(s, origin: P(x, y),
  color: false, scale: sc, font-size: 8.5pt, rotation: rot)
// P^P 螯合配体的 CeTZ 锚点（P、P 与连接弧）—— 无机配体，允许用线条
//   P 上下排列于 Rh 左侧，左缘小弧连接两个 P（原图为“P̑P”螯合简写）；
//   上方 P→Rh 为虚线楔形键，下方 P→Rh 为实心楔形键。
#let pp-anchor(rh) = {
  let pt(x, y) = (rel: (x, y), to: rh)
  let ink0 = stroke(paint: rgb("#231F20"), thickness: 1.0pt)
  // 左缘连接弧（在 P 字左侧向外鼓出）
  draw.bezier(pt(-0.92, 0.68), pt(-1.9, 0.62), pt(-1.9, -0.62), pt(-0.92, -0.68), stroke: ink0)
  draw.content(pt(-1.15, 0.58), text(size: 9.5pt)[P], anchor: "center")
  draw.content(pt(-1.15, -0.58), text(size: 9.5pt)[P], anchor: "center")
  // 上 P → Rh：三根短线表示虚楔形键
  draw.line(pt(-0.92, 0.44), pt(-0.64, 0.26), stroke: ink0)
  draw.line(pt(-0.86, 0.30), pt(-0.56, 0.16), stroke: ink0)
  draw.line(pt(-0.78, 0.17), pt(-0.50, 0.08), stroke: ink0)
  // 下 P → Rh：实心楔形键
  draw.line(pt(-0.95, -0.44), pt(-0.70, -0.46), pt(-0.46, -0.08), close: true, fill: rgb("#231F20"), stroke: none)
}
#let lig(rh, x0, y0, x1, y1, body, tx, ty) = {
  draw.line((rel: (x0, y0), to: rh), (rel: (x1, y1), to: rh), stroke: stroke(paint: rgb("#231F20"), thickness: 1.0pt))
  draw.content((rel: (tx, ty), to: rh), text(size: 9.5pt)[#body], anchor: "center")
}
// 完整 Rh 配合物：以 {Rh}（atom-0）为锚点，按 3.49 的定位方式缩放绘制
// 默认把骨架转 +60°（键链朝右上），使 Rh 右侧的 H/CO 配体不与烷基/酰基链重叠
#let cplx(s, x, y, nm, rot: 60deg, sc: 0.33, right: none, top: none, left: true, h2: false) = {
  let o = P(x, y)
  draw.scale(sc, origin: o)
  smiles-cetz(s, name: nm, origin: o, color: false, font-size: 9.5pt, bond-stroke: 1.1pt, rotation: rot)
  let rh = nm + ".atom-0"
  if left { pp-anchor(rh) }
  lig(rh, 0, -0.45, 0, -0.75, [CO], 0, -1.18)
  if right != none { lig(rh, 0.62, 0.05, 1.15, 0.12, right, 1.62, 0.18) }
  if top != none { lig(rh, 0, 0.45, 0, 0.75, top, 0, 1.18) }
  if h2 {
    draw.line((rel: (0.55, 0.25), to: rh), (rel: (1.45, 0.35), to: rh), stroke: stroke(paint: rgb("#231F20"), thickness: 0.8pt, dash: (3pt, 3pt)))
    draw.line((rel: (1.75, 0.15), to: rh), (rel: (1.75, 0.8), to: rh), stroke: stroke(paint: rgb("#231F20"), thickness: 1.0pt))
    draw.content((rel: (1.95, 1.05), to: rh), text(size: 9.5pt)[H], anchor: "center")
    draw.content((rel: (1.95, -0.15), to: rh), text(size: 9.5pt)[H], anchor: "center")
  }
  draw.scale(1 / sc, origin: o)
}
#let mol(s, x, y, rot: 0deg, sc: 0.33, ab: none) = {
  let o = P(x, y)
  draw.scale(sc, origin: o)
  smiles-cetz(s, origin: o, color: false, font-size: 9.5pt, bond-stroke: 1.1pt, rotation: rot, abbreviate: ab)
  draw.scale(1 / sc, origin: o)
}

#set page(width: 18cm, height: 1053 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "en", region: "us")

// ---------------------------------------------------------------------
// 配色（取自原图）
// ---------------------------------------------------------------------
#let c-ink   = rgb("#231F20")
#let c-green = rgb("#89C763")
#let c-gray  = rgb("#939598")
#let c-yellow = rgb("#FDBD29")
#let c-red   = rgb("#ED1C24")
#let c-ophil = rgb("#89C763") // 绿色产物方框

// 线型
#let bond-st = stroke(paint: c-ink, thickness: 1.2pt)
#let thin-st = stroke(paint: c-ink, thickness: 0.9pt)

// ---------------------------------------------------------------------
// 文字辅助
// ---------------------------------------------------------------------
// 标签（居中）
#let lab(x, y, body, fill: c-ink, size: 9pt) = {
  draw.content(P(x, y), anchor: "center", text(size: size, fill: fill, body))
}
// 位置辅助：mol/cplx/pp-anchor 已在上方定义
// 带框化学编号（红色粗斜体）
#let rnum(x, y, body) = {
  draw.content(P(x, y), anchor: "center", text(size: 10.5pt, style: "italic", weight: "bold", fill: c-red, body))
}

// ---------------------------------------------------------------------
// 通用 Rh 配合物（P^P 螯合 + Rh + 可选上/下/右配体）
//   cx, cy：Rh 中心；top/bottom/right：配体文字（none 表示不画）
// ---------------------------------------------------------------------
#let comp(cx, cy, top: none, bottom: none, right: none) = {
  // 左侧两个 P 与连接弧（双齿膦配体简写）
  draw.content(P(cx - 22, cy - 11), anchor: "center", text(size: 9.5pt, fill: c-ink)[P])
  draw.content(P(cx - 22, cy + 13), anchor: "center", text(size: 9.5pt, fill: c-ink)[P])
  draw.arc(P(cx - 30, cy - 19), start: 90deg, stop: 270deg,
    radius: (8 * u, 19 * u), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  // P→Rh 的虚楔形键（三条短斜线）与实楔形键
  draw.line(P(cx - 16, cy - 7), P(cx - 8, cy - 4), stroke: stroke(paint: c-ink, thickness: 0.7pt))
  draw.line(P(cx - 14, cy - 3), P(cx - 7, cy - 1), stroke: stroke(paint: c-ink, thickness: 0.7pt))
  draw.line(P(cx - 16, cy + 12), P(cx - 8, cy + 7), P(cx - 10, cy + 3), close: true,
    fill: c-ink, stroke: none)
  // Rh 中心
  draw.content(P(cx, cy), anchor: "center", text(size: 10.5pt, fill: c-ink)[Rh])
  // 上方配体
  if top != none {
    draw.line(P(cx, cy - 8), P(cx, cy - 18), stroke: bond-st)
    draw.content(P(cx, cy - 27), anchor: "center", text(size: 9.5pt, fill: c-ink, [#top]))
  }
  // 下方配体（通常为 CO）
  if bottom != none {
    draw.line(P(cx, cy + 8), P(cx, cy + 18), stroke: bond-st)
    draw.content(P(cx, cy + 27), anchor: "center", text(size: 9.5pt, fill: c-ink, [#bottom]))
  }
  // 右侧配体（H、CO 等）
  if right != none {
    draw.line(P(cx + 11, cy), P(cx + 22, cy), stroke: bond-st)
    draw.content(P(cx + 36, cy), anchor: "center", text(size: 9.5pt, fill: c-ink, [#right]))
  }
}

// 烷基链（折线 + 末端 R）
#let rchain(pts, r-pos: none, r-dx: 10) = {
  for i in range(1, pts.len()) {
    draw.line(P(..pts.at(i - 1)), P(..pts.at(i)), stroke: bond-st)
  }
  if r-pos != none {
    draw.content(P(r-pos.at(0) + r-dx, r-pos.at(1)), anchor: "center",
      text(size: 9.5pt, fill: c-ink)[R])
  }
}

// 曲线箭头（黄色/绿色/灰色/红色/黑色）：`pts` 为像素点列，箭头画在末端
#let curve-arrow(pts, col, thickness: 1.8pt, head: 11) = {
  let st = stroke(paint: col, thickness: thickness)
  for i in range(1, pts.len()) {
    draw.line(P(..pts.at(i - 1)), P(..pts.at(i)), stroke: st)
  }
  // 末端方向向量
  let a = pts.at(pts.len() - 2)
  let b = pts.at(pts.len() - 1)
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  // 两翼：绕末端反向旋转 ±28°
  let ang = 28deg
  let hx = -ux * calc.cos(ang) - uy * calc.sin(ang)
  let hy = -uy * calc.cos(ang) + ux * calc.sin(ang)
  let gx = -ux * calc.cos(ang) + uy * calc.sin(ang)
  let gy = -uy * calc.cos(ang) - ux * calc.sin(ang)
  draw.line(P(b.at(0), b.at(1)), P(b.at(0) + head * hx, b.at(1) + head * hy), stroke: st)
  draw.line(P(b.at(0), b.at(1)), P(b.at(0) + head * gx, b.at(1) + head * gy), stroke: st)
}

// 直线箭头（可指定方向，仅用于短箭头）
#let straight-arrow(x0, y0, x1, y1, col, thickness: 1.4pt, head: 9) = {
  curve-arrow(((x0, y0), (x1, y1)), col, thickness: thickness, head: head)
}

// =====================================================================
// 开始绘制
// =====================================================================
#context canvas({
  // 白色底板：铺满整页，固定画布边界
  draw.rect(P(0, 0), P(1061, 1053), fill: white, stroke: none)

  // ===================================================================
  // 一、大循环箭头（先画，置于配合物下层）
  // ===================================================================
  // 1. 中心催化剂活化：1* → 1 的竖直长箭头
  draw.line(P(544, 118), P(544, 316), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(544, 316), P(538, 302), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(544, 316), P(550, 302), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  //   顶部 CO 解离小箭头
  lab(511, 152, [CO], size: 9pt)
  curve-arrow(((524, 160), (536, 172), (546, 186)), c-ink, thickness: 1.0pt, head: 7)

  // 2. 绿色大弧：直链路径回流至 1（内侧）
  curve-arrow(((336, 192), (396, 164), (456, 162), (506, 190), (534, 240), (544, 292)),
    c-green, thickness: 2.2pt, head: 12)
  // 3. 灰色大弧：支链路径回流至 1（内侧）
  curve-arrow(((752, 192), (690, 164), (632, 162), (582, 190), (554, 240), (544, 292)),
    c-gray, thickness: 2.2pt, head: 12)
  // 4. 绿色产物框引出小箭头（Red. eli.，指向左下方 7n）
  curve-arrow(((354, 160), (340, 176), (326, 196)), c-green, thickness: 1.2pt, head: 8)
  // 5. 灰色产物框引出小箭头（指向右下方 7b）
  curve-arrow(((728, 160), (744, 176), (760, 196)), c-gray, thickness: 1.2pt, head: 8)

  // 6. 黄色大弧（左侧氢化支路）：4n → 1
  curve-arrow(((196, 648), (330, 618), (438, 560), (500, 482), (522, 420), (524, 384)),
    c-yellow, thickness: 2.2pt, head: 12)
  // 7. 黄色大弧（右侧氢化支路）：4b → 1
  curve-arrow(((872, 648), (738, 618), (630, 560), (570, 482), (552, 420), (552, 384)),
    c-yellow, thickness: 2.2pt, head: 12)
  // 8. 黄色小弧：4n-hg ↔ 4n 之间 / 5n-hg → 4n-hg 方向
  curve-arrow(((290, 660), (306, 638), (314, 616)), c-yellow, thickness: 1.8pt, head: 10)
  // 9. 黄色小弧：4b-hg 一侧
  curve-arrow(((758, 660), (790, 634), (806, 600)), c-yellow, thickness: 1.8pt, head: 10)
  // 10. 黄色竖直双箭头：5n-hg 与 5n 之间、5b-hg 与 5b 之间
  curve-arrow(((260, 502), (258, 478), (259, 458)), c-yellow, thickness: 1.8pt, head: 9)
  straight-arrow(264, 458, 263, 500, c-yellow, thickness: 1.8pt, head: 9)
  curve-arrow(((808, 502), (808, 478), (809, 458)), c-yellow, thickness: 1.8pt, head: 9)
  straight-arrow(813, 458, 812, 500, c-yellow, thickness: 1.8pt, head: 9)
  // 10b. 底部的 H2 / CO 交换平衡双箭头（4n ↔ 3n、4b ↔ 3b）与标签 H2、CO
  let eq = c-gray
  curve-arrow(((212, 672), (262, 656), (312, 656), (352, 668)), eq, thickness: 1.0pt, head: 8)
  curve-arrow(((358, 700), (310, 712), (270, 716), (232, 712)), eq, thickness: 1.0pt, head: 8)
  curve-arrow(((300, 700), (288, 715), (276, 727), (264, 734)), eq, thickness: 0.9pt, head: 7)
  lab(252, 660, [H#sub[2]], size: 9pt)
  lab(226, 738, [CO], size: 9pt)
  curve-arrow(((752, 688), (792, 668), (840, 662), (882, 676)), eq, thickness: 1.0pt, head: 8)
  curve-arrow(((884, 704), (840, 714), (800, 716), (760, 710)), eq, thickness: 1.0pt, head: 8)
  curve-arrow(((818, 700), (826, 712), (832, 722), (834, 730)), eq, thickness: 0.9pt, head: 7)
  lab(794, 654, [H#sub[2]], size: 9pt)
  lab(830, 734, [CO], size: 9pt)

  // 11. 左侧 H2 氧化加成小弧（5n-hg 上方）
  curve-arrow(((42, 498), (58, 474), (74, 448)), c-yellow, thickness: 1.8pt, head: 10)
  // 12. 右侧 H2 氧化加成小弧（5b-hg 上方）
  curve-arrow(((948, 448), (938, 470), (926, 490)), c-yellow, thickness: 1.8pt, head: 10)

  // 13. 红色异构化相关箭头
  //   由红色方框（1-decene 配位区）指向 2iso 的两条弯箭头
  curve-arrow(((630, 366), (612, 384), (590, 400)), c-red, thickness: 1.6pt, head: 9)
  curve-arrow(((606, 366), (590, 382), (572, 396)), c-red, thickness: 1.6pt, head: 9)
  //   2iso 与 3iso 之间的可逆双箭头
  curve-arrow(((686, 482), (676, 520), (666, 556)), c-red, thickness: 1.6pt, head: 10)
  straight-arrow(676, 556, 686, 482, c-red, thickness: 1.6pt, head: 10)
  //   3iso 向下到 3b 的红色回折箭头
  curve-arrow(((694, 606), (698, 650), (708, 682)), c-red, thickness: 1.6pt, head: 10)

  // 14. 黑色 1-decene 配位/插入相关箭头
  //   1-decene coord.：烯烃 → 方框 2（两条弯箭头）
  curve-arrow(((500, 448), (516, 476), (532, 512)), c-ink, thickness: 1.3pt, head: 9)
  straight-arrow(540, 512, 522, 448, c-ink, thickness: 1.3pt, head: 9)
  //   1-decene ins.：3n 与方框 2 之间的两条弯箭头
  curve-arrow(((452, 640), (478, 620), (508, 608)), c-ink, thickness: 1.3pt, head: 9)
  curve-arrow(((566, 614), (592, 636), (612, 662)), c-ink, thickness: 1.3pt, head: 9)
  //   3b 一侧的插入箭头
  curve-arrow(((742, 662), (766, 638), (786, 612)), c-ink, thickness: 1.3pt, head: 9)

  // 15. 右侧 6b/5b-hg 附近的灰色小箭头（H2 氧化加成）
  curve-arrow(((946, 300), (930, 330), (922, 352)), c-gray, thickness: 1.4pt, head: 9)
  curve-arrow(((880, 310), (890, 336), (902, 352)), c-gray, thickness: 1.4pt, head: 9)

  // ===================================================================
  // 二、顶部两个产物方框与 1* 配合物
  // ===================================================================
  // 绿色方框（直链醛）+ 绿色小方块：O=CH-CH2-R
  draw.rect(P(340, 88), P(432, 153), radius: 7 * u, fill: white,
    stroke: stroke(paint: c-green, thickness: 2pt))
  draw.rect(P(445, 121), P(459, 135), radius: 2 * u, fill: c-green, stroke: none)
  mol("[H]C(=O)C{R}", 362, 124, sc: 0.30)
  // 灰色方框（支链醛）+ 灰色菱形：OHC-CH(CH3)-R
  draw.rect(P(650, 88), P(742, 153), radius: 7 * u, fill: white,
    stroke: stroke(paint: c-gray, thickness: 2pt))
  draw.line(P(626, 120), P(633, 113), P(640, 120), P(633, 127), close: true,
    fill: c-gray, stroke: none)
  mol("[H]C(=O)C(C){R}", 668, 124, sc: 0.30)

  // 1* 配合物：Rh 上 H、右 CO、下 CO
  cplx("{Rh}", 546, 54, "c1", top: [H], right: [CO])

  // ============ 三、左侧直链循环 ============
  // 7n：酰基配合物 Rh(H)(CO)(P^P)(C(=O)CH2R)
  cplx("{Rh}C(=O)C{R}", 283, 226, "c2", h2: true)
  // 6n：酰基二氢配合物 Rh(H2)(CO)(P^P)(C(=O)CH2R)
  cplx("{Rh}C(=O)C{R}", 103, 371, "c3", h2: true)
  // 5n-hg：烷基配合物 Rh(H)(CO)(P^P)(CH(CH3)R)
  cplx("{Rh}CC{R}", 283, 386, "c4", h2: true)
  // 5n：烷基配合物 Rh(CO)(P^P)(CH2CH2R)
  cplx("{Rh}C(=O)C{R}", 77, 547, "c5")
  // 4n-hg：烷基配合物 Rh(H)(CO)(P^P)(CH2CH2R)
  cplx("{Rh}CC{R}", 283, 540, "c6", h2: true)
  // 4n：烷基二羰基配合物 Rh(CO)2(P^P)(CH2CH2R)
  cplx("{Rh}CC{R}", 157, 674, "c7", right: [CO])
  // 3n：烷基配合物 Rh(CO)(P^P)(CH2CH2R)
  cplx("{Rh}CC{R}", 372, 706, "c8")

  // ============ 四、右侧支链循环 ============
  // 7b：支链酰基配合物 Rh(H)(CO)(P^P)(C(=O)CH(CH3)R)
  cplx("{Rh}C(=O)C(C){R}", 835, 227, "c9", h2: true)
  // 6b：支链酰基二氢配合物
  cplx("{Rh}C(=O)C(C){R}", 975, 355, "c10", h2: true)
  // 5b-hg：支链烷基配合物 Rh(H)(CO)(P^P)(CH(CH3)R)
  cplx("{Rh}C(C){R}", 800, 384, "c11", h2: true)
  // 5b：支链烷基配合物 Rh(H)(CO)(P^P)(CH(CH3)R)
  cplx("{Rh}C(=O)C(C){R}", 995, 540, "c12")
  // 4b-hg：支链烷基配合物 Rh(H)(CO)(P^P)(CH(CH3)R)
  cplx("{Rh}C(C){R}", 844, 562, "c13", h2: true)
  // 4b：支链烷基 Rh(CO)2(P^P)(CH(CH3)R)
  cplx("{Rh}C(C){R}", 912, 686, "c14", right: [CO])
  // 3b：支链烷基 Rh(CO)(P^P)(CH2CH(CH3)R)
  cplx("{Rh}C(C){R}", 726, 706, "c15")

  // ============ 五、中心配合物 ============
  cplx("{Rh}", 544, 362, "c16", top: [H])
  // 方框 2：Rh(H)(CO)(P^P)(η²-1-decene)
  draw.rect(P(481, 534), P(605, 616), radius: 8 * u, fill: none,
    stroke: stroke(paint: c-red, thickness: 1.4pt, dash: (5pt, 3pt)))
  cplx("{Rh}", 537, 553, "c17", top: [H])
  mol("C=CC{R}", 562, 574, sc: 0.25)
  draw.line(P(548, 553), P(564, 564), stroke: stroke(paint: c-ink, thickness: 0.7pt, dash: (2pt, 2pt)))
  // 2iso：Rh(H)(CO)(P^P)(η²-1-decene)
  cplx("{Rh}", 673, 419, "c18", top: [H])
  mol("C=CC{R}", 700, 432, sc: 0.25)
  draw.line(P(684, 419), P(700, 426), stroke: stroke(paint: c-ink, thickness: 0.7pt, dash: (2pt, 2pt)))
  // 3iso：β-H 抓氢的支链烷基配合物 Rh(CO)(P^P)(CH(CH3)CH2R)···H
  cplx("{Rh}C(C)C{R}", 689, 546, "c19", rot: 0deg)
  draw.content(P(700, 508), anchor: "center", text(size: 9pt)[H])
  draw.line(P(695, 514), P(692, 528), stroke: stroke(paint: c-ink, thickness: 0.7pt, dash: (2pt, 2pt)))
  draw.line(P(706, 514), P(724, 530), stroke: stroke(paint: c-ink, thickness: 0.7pt, dash: (2pt, 2pt)))

  // ============ 六、烯烃（1-decene = C=CC{R}） ============
  mol("C=CC{R}", 462, 444, sc: 0.27)
  // 红色方框（区域选择性烯烃）
  draw.rect(P(626, 339), P(701, 368), radius: 5 * u, fill: white,
    stroke: stroke(paint: c-red, thickness: 1.6pt))
  mol("C=CC{R}", 638, 354, sc: 0.23)
  draw.line(P(716, 351), P(723, 365), P(709, 365), close: true, fill: c-red, stroke: none)
  // 黄色方框（直链/支链烯烃）
  draw.rect(P(366, 248), P(430, 277), radius: 5 * u, fill: white,
    stroke: stroke(paint: c-yellow, thickness: 1.6pt))
  mol("C=CC{R}", 376, 263, sc: 0.23)
  draw.rect(P(692, 258), P(756, 287), radius: 5 * u, fill: white,
    stroke: stroke(paint: c-yellow, thickness: 1.6pt))
  mol("C=CC{R}", 702, 273, sc: 0.23)
  draw.line(P(775, 262), P(783, 258), P(791, 262), P(791, 272), P(783, 276), P(775, 272), close: true,
    fill: none, stroke: stroke(paint: c-yellow, thickness: 1.6pt))

  // ===================================================================
  // 七、所有文字标注
  // ===================================================================
  // 顶部路径 / 条件说明
  lab(604, 160, [Cat.], size: 9pt)
  lab(606, 176, [activation], size: 9pt)
  lab(120, 160, [Linear], fill: c-green, size: 9.5pt)
  lab(120, 176, [Hydroformylation], fill: c-green, size: 9.5pt)
  lab(940, 160, [Branched], fill: c-gray, size: 9.5pt)
  lab(940, 176, [Hydroformylation], fill: c-gray, size: 9.5pt)
  lab(392, 181, [Red. eli.], fill: c-green, size: 9pt)
  lab(690, 181, [Red. eli.], fill: c-gray, size: 9pt)
  // 左侧/右侧氧化加成、氢化、CO 插入
  lab(158, 246, [H#sub[2] ox. add.], size: 9pt)
  lab(962, 246, [H#sub[2] ox. add.], size: 9pt)
  lab(164, 330, [ox. add.], size: 9pt)
  lab(882, 330, [ox. add.], size: 9pt)
  lab(190, 431, [Hydrogenation], fill: c-yellow, size: 10pt)
  lab(904, 430, [Hydrogenation], fill: c-yellow, size: 10pt)
  lab(48, 420, [H#sub[2]], size: 9pt)
  lab(958, 420, [H#sub[2]], size: 9pt)
  lab(100, 634, [CO ins.], size: 9pt)
  lab(1004, 622, [CO ins.], size: 9pt)
  // 中部异构化 / 区域选择性说明
  lab(588, 306, [Red. eli.], fill: c-red, size: 9pt)
  lab(598, 500, [Isomerization], fill: c-red, size: 11pt)
  lab(394, 540, [Regioselectivity], fill: c-red, size: 9.5pt)
  lab(394, 556, [determination], fill: c-red, size: 9.5pt)
  lab(710, 484, [β H eli.], size: 9pt)
  lab(470, 480, [1-decene], size: 9pt)
  lab(470, 496, [coord.], size: 9pt)
  lab(490, 648, [1-decene], size: 9pt)
  lab(490, 664, [ins.], size: 9pt)
  lab(592, 648, [1-decene], size: 9pt)
  lab(592, 664, [ins.], size: 9pt)

  // 红色编号
  rnum(551, 107, [1#super[\*]])
  rnum(252, 285, [7n])
  rnum(830, 286, [7b])
  rnum(98, 425, [6n])
  rnum(292, 448, [5n-hg])
  rnum(813, 441, [5b-hg])
  rnum(987, 405, [6b])
  rnum(63, 600, [5n])
  rnum(295, 593, [4n-hg])
  rnum(677, 602, [3iso])
  rnum(650, 474, [2iso])
  rnum(1001, 594, [5b])
  rnum(847, 618, [4b-hg])
  rnum(536, 605, [2])
  rnum(143, 733, [4n])
  rnum(371, 762, [3n])
  rnum(726, 761, [3b])
  rnum(914, 732, [4b])
  rnum(541, 415, [1])

  // ===================================================================
  // 八、右下角配体图例（BiPhePhos）
  // ===================================================================
  // 圆角方框
  draw.rect(P(812, 818), P(1045, 1032), radius: 12 * u, fill: white,
    stroke: stroke(paint: c-gray, thickness: 1.8pt))

  // 点顶六边形的 6 个顶点（像素坐标，纯函数：不绘制、只返回数组，避免代码块拼接副作用）
  let hexpts(cx, cy, r: 13) = range(0, 6).map(i => {
    let a = (90 + i * 60) * 1deg
    (cx + r * calc.cos(a), cy - r * calc.sin(a))
  })
  let seg(p1, p2) = draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)),
    stroke: stroke(paint: c-ink, thickness: 1.1pt))
  // 画苯环：外框 + 三条交替内双键
  let ring(vs, cx, cy) = {
    let cvs = vs
    draw.line(..cvs.map(v => P(v.at(0), v.at(1))), close: true,
      stroke: stroke(paint: c-ink, thickness: 1.1pt))
    for i in (0, 2, 4) {
      let a = cvs.at(i)
      let b = cvs.at(calc.rem(i + 1, 6))
      let mx = (a.at(0) + b.at(0)) / 2
      let my = (a.at(1) + b.at(1)) / 2
      let off(x, y) = (x + (cx - x) * 0.32, y + (cy - y) * 0.32)
      let pa = off(mx + (a.at(0) - mx) * 0.56, my + (a.at(1) - my) * 0.56)
      let pb = off(mx + (b.at(0) - mx) * 0.56, my + (b.at(1) - my) * 0.56)
      draw.line(P(pa.at(0), pa.at(1)), P(pb.at(0), pb.at(1)),
        stroke: stroke(paint: c-ink, thickness: 0.9pt))
    }
  }
  let lbl(x, y, body, anchor: "center", size: 9.5pt) = {
    draw.content(P(x, y), anchor: anchor, text(size: size, fill: c-ink, body))
  }

  // “P^P =”简写说明（左侧）：两个 P 上下排列，左缘小弧相连
  lbl(842, 897, [P])
  lbl(840, 923, [P])
  draw.arc(P(833, 910), start: 90deg, stop: 270deg, radius: (5 * u, 13 * u),
    stroke: stroke(paint: c-ink, thickness: 1.4pt))
  draw.content(P(854, 910), anchor: "center", text(size: 15pt, fill: c-ink)[=])

  // 顶部联苯核：两个苯环 + 连接键 + 2×OMe + 2×tBu
  let r1 = hexpts(922, 879, r: 13.5)
  ring(r1, 922, 879)
  let r2 = hexpts(964, 879, r: 13.5)
  ring(r2, 964, 879)
  seg(r1.at(4), r2.at(2))
  // OMe（顶部）
  seg(r1.at(0), (922, 853)); seg(r2.at(0), (964, 853))
  lbl(919, 843, [OMe], size: 7pt); lbl(967, 843, [OMe], size: 7pt)
  // tBu（左右两侧）
  seg(r1.at(2), (896, 886)); seg(r2.at(4), (990, 886))
  lbl(895, 886, [#super[t]Bu], anchor: "east", size: 8.5pt)
  lbl(991, 886, [#super[t]Bu], anchor: "west", size: 8.5pt)

  // 核心苯氧基 O（连接联苯核与 P）
  seg(r1.at(3), (922, 904)); seg(r2.at(3), (964, 904))
  lbl(922, 911, [O]); lbl(964, 911, [O])

  // 左侧亚磷酸酯：O(top)–P(–O_left)(–O_bottom)
  seg((922, 917), (910, 929))
  lbl(905, 936, [P])
  seg((897, 936), (887, 936))
  lbl(882, 936, [O])
  seg((910, 943), (917, 947))
  lbl(923, 950, [O])
  // 右侧亚磷酸酯（镜像）
  seg((964, 917), (976, 929))
  lbl(981, 936, [P])
  seg((989, 936), (999, 936))
  lbl(1005, 936, [O])
  seg((976, 943), (969, 947))
  lbl(963, 950, [O])

  // 左侧二苯并二氧杂磷杂环庚：两苯环 + O 连接
  let a1 = hexpts(872, 954, r: 13)
  ring(a1, 872, 954)
  let a2 = hexpts(902, 972, r: 13)
  ring(a2, 902, 972)
  seg(a1.at(4), a2.at(1))
  seg((883, 941), a1.at(5))
  seg((919, 951), a2.at(5))
  // 右侧（镜像）
  let b1 = hexpts(1014, 954, r: 13)
  ring(b1, 1014, 954)
  let b2 = hexpts(984, 972, r: 13)
  ring(b2, 984, 972)
  seg(b1.at(2), b2.at(5))
  seg((1003, 941), b1.at(1))
  seg((967, 951), b2.at(1))

  // 图例名称
  lab(945, 1020, [BiPhePhos], fill: c-red, size: 12pt)
})
