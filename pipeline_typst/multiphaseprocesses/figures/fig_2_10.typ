// =====================================================================
// 图 2.10 —— 离子表面活性剂/水/油三元体系相图与三种温度下的试管相态
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_2_10.png（1054×489 px）
//
// 约定：
//   * 坐标沿用原图像素值（左上原点、y 向下），由 P(x, y) 统一换算到画布；
//   * 左侧 (a) 为三元相图（等边三角形 + 三相区 + 两相区扇形结线），
//     右侧 (b) 为三支试管在不同温度下分层（黄色油相 / 灰色微乳液 / 蓝色水相）；
//   * 全部为 CeTZ 纯矢量绘制。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

// 画布：原图 1054 : 489，宽 18 cm
#let u = 18 / 1054
#set page(width: 18cm, height: 489 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（逐项取自原图）
// ---------------------------------------------------------------------
#let c-yellow = rgb("#FDBD29") // 油相（黄色）
#let c-gray   = rgb("#BBBDC0") // 微乳液相（灰色）
#let c-blue   = rgb("#18AEE4") // 水相（蓝色）
#let c-gray3  = rgb("#BDBDBD") // 相图中三相区（灰色）
#let c-ink    = rgb("#222222") // 文字与轮廓线

// 细线 / 粗线 / 虚线样式
#let thin   = stroke(paint: c-ink, thickness: 0.5pt)
#let normal = stroke(paint: c-ink, thickness: 1pt)
#let bold   = stroke(paint: c-ink, thickness: 1.6pt)
#let dashed = stroke(paint: c-ink, thickness: 0.9pt, dash: (4pt, 3pt))

// 文本快捷样式
#let lbl(body, size: 9pt) = text(size: size, fill: c-ink, body)
#let cn(body, size: 8.4pt) = text(size: size, fill: c-ink, body)
#let small(body) = text(size: 6.5pt, fill: c-ink, body)

// ---------------------------------------------------------------------
// 几何常量：三元相图（原图像素）
// ---------------------------------------------------------------------
#let tri-top  = (297, 103) // 三角形顶点 C（表面活性剂）
#let tri-left = (100, 443) // 左下顶点 A（水）
#let tri-right = (494, 443) // 右下顶点 B（油）
#let aex = (122, 430) // 三相区左端点 Aex
#let bex = (472, 430) // 三相区右端点 Bex
#let me  = (297, 331)  // 微乳液顶点 ME
#let sp1 = (297, 374)  // 三相区内的 SP1 点
#let fan-apex = (297, 319) // 两相区扇形弧在 ME 上方的汇合点

// ---------------------------------------------------------------------
// 基础图形
// ---------------------------------------------------------------------

// 空心圆点（Aex、Bex）：黑色圆环、白色填充
#let point-ring(p, r) = draw.circle(
  P(p.at(0), p.at(1)),
  radius: r * u,
  fill: white,
  stroke: stroke(paint: c-ink, thickness: 1.3pt),
)

// ⊗ 点（ME、SP1）：圆环内加一个叉
#let point-otimes(p, r) = {
  let (x, y) = p
  draw.circle(
    P(x, y),
    radius: r * u,
    fill: white,
    stroke: stroke(paint: c-ink, thickness: 1.2pt),
  )
  let d = r * 0.62
  draw.line(P(x - d, y - d), P(x + d, y + d), stroke: stroke(paint: c-ink, thickness: 0.9pt))
  draw.line(P(x - d, y + d), P(x + d, y - d), stroke: stroke(paint: c-ink, thickness: 0.9pt))
}

// 二次贝塞尔曲线：p0 起点、c 控制点、p3 终点（CeTZ 直接支持单控制点）
#let qbezier(p0, c, p3, st) = draw.bezier(
  P(p0.at(0), p0.at(1)),
  P(p3.at(0), p3.at(1)),
  P(c.at(0), c.at(1)),
  stroke: st,
)

// 两相区（左侧）：外边界弧 + 若干条扇形结线，从 Aex 汇聚到 ME。
//   strength：结线向外鼓出的程度（0 = 直线，1 = 最外侧弧线）
#let fan-left(strength) = {
  // 控制点：外弧控制点 (170,319)，弦 Aex–ME 的中点为 (209.5,384)
  let cx = 170 * strength + 209.5 * (1 - strength)
  let cy = 319 * strength + 384 * (1 - strength)
  qbezier(aex, (cx, cy), fan-apex, if strength == 1 { normal } else { thin })
}

// 两相区（右侧）：与左侧镜像（关于 x = 297 对称）
#let fan-right(strength) = {
  let cx = 424 * strength + 384.5 * (1 - strength)
  let cy = 319 * strength + 384 * (1 - strength)
  qbezier(bex, (cx, cy), fan-apex, if strength == 1 { normal } else { thin })
}

// 相图 (a)
#let phase-diagram() = {
  // --- 三相区：灰色三角形 Aex–ME–Bex ---
  draw.line(
    P(aex.at(0), aex.at(1)),
    P(me.at(0), me.at(1)),
    P(bex.at(0), bex.at(1)),
    close: true,
    fill: c-gray3,
    stroke: bold,
  )
  // 三相区内部的两条虚线（SP1 与 Aex、Bex 相连）
  draw.line(P(aex.at(0), aex.at(1)), P(sp1.at(0), sp1.at(1)), stroke: dashed)
  draw.line(P(sp1.at(0), sp1.at(1)), P(bex.at(0), bex.at(1)), stroke: dashed)
  // --- 两相区扇形曲线（左右各 1 条外边界 + 3 条内部结线） ---
  for s in (0.32, 0.55, 0.78, 1) {
    fan-left(s)
    fan-right(s)
  }

  // --- 主三角形轮廓 ---
  draw.line(P(tri-left.at(0), tri-left.at(1)), P(tri-top.at(0), tri-top.at(1)), stroke: normal)
  draw.line(P(tri-right.at(0), tri-right.at(1)), P(tri-top.at(0), tri-top.at(1)), stroke: normal)
}

// 主三角形底边与底部的两相区结线（四条平行细线）
#let tri-bottom() = {
  draw.line(P(tri-left.at(0), tri-left.at(1)), P(tri-right.at(0), tri-right.at(1)), stroke: normal)
}

// ---------------------------------------------------------------------
// 相图标注与引线
// ---------------------------------------------------------------------
#let diagram-labels() = {
  // 顶角名称与水/油端点
  draw.content(P(274, 23), cn[离子], anchor: "center")
  draw.content(P(292, 49), cn[表面活性剂], anchor: "center")
  draw.content(P(297, 81), lbl[(C)], anchor: "center")
  draw.content(P(55, 448), lbl[H#sub[2]O (A)], anchor: "center")
  draw.content(P(298, 465), lbl[2], anchor: "center")
  draw.line(P(297, 444), P(297, 453), stroke: thin)

  // 温度、压力条件
  draw.content(P(190, 127), text(size: 10.5pt, fill: c-ink)[T=T̃,], anchor: "center")
  draw.content(P(182, 160), text(size: 9.5pt, fill: c-ink)[p=常数], anchor: "center")

  // 区域编号 1 / 2̄ / 2 / 3
  draw.content(P(295, 212), lbl[1], anchor: "center")
  // 2̄：大号数字 + 上方横线
  draw.content(P(194, 314), text(size: 12pt, fill: c-ink)[2], anchor: "center")
  draw.content(P(401, 314), text(size: 12pt, fill: c-ink)[2], anchor: "center")
  draw.line(P(185, 297), P(203, 297), stroke: thin)
  draw.line(P(392, 297), P(410, 297), stroke: thin)
  draw.content(P(299, 408), lbl[3], anchor: "center")

  // 2̄ 指向两相区外弧的斜刻度线
  draw.line(P(199, 328), P(209, 338), stroke: thin)
  draw.line(P(395, 328), P(385, 338), stroke: thin)

  // ME / SP1 标注
  draw.content(P(296, 291), lbl[ME], anchor: "center")
  draw.content(P(310, 365), lbl[SP1], anchor: "west")
  // ME 标签下方的箭头（指向 ME 圆点）
  draw.line(P(295, 310), P(296, 322), stroke: thin)
  draw.line(P(291, 317), P(296, 322), stroke: thin)
  draw.line(P(301, 317), P(296, 322), stroke: thin)

  // 阶段状态过渡（右侧文字 + 斜引线指向 ME 右侧结线）
  draw.content(P(454, 238), cn[阶段状态], anchor: "center")
  draw.content(P(438, 262), cn[过渡], anchor: "center")
  draw.line(P(434, 274), P(338, 345), stroke: thin)

  // 原图右下方的一行极小字注记
  draw.content(P(482, 287), text(size: 3.4pt, fill: c-ink)[都出生在皮肤缝地区], anchor: "center")

  // cmc 引线标注
  draw.content(P(68, 401), lbl[cmc(A)], anchor: "center")
  draw.line(P(89, 405), P(103, 424), stroke: thin)
  draw.content(P(534, 401), lbl[cmc(B)], anchor: "center")
  draw.line(P(500, 405), P(489, 424), stroke: thin)

  // Aex / Bex 及其引线
  draw.content(P(142, 459), text(size: 9pt, fill: c-ink)[A#h(0.5pt)#text(size: 7pt)[ex]], anchor: "center")
  draw.line(P(124, 444), P(123, 455), stroke: thin)
  draw.content(P(476, 460), cn[贝克斯], anchor: "center")
  draw.line(P(472, 444), P(472, 455), stroke: thin)

  // 子图编号与油相标注
  draw.content(P(30, 46), text(size: 15pt, style: "italic", weight: "bold", fill: c-ink)[a], anchor: "center")
  draw.content(P(505, 461), cn[(b) 石油], anchor: "west")
  draw.circle(P(30, 46), radius: 18 * u, stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.content(P(603, 46), text(size: 15pt, style: "italic", weight: "bold", fill: c-ink)[b], anchor: "center")
  draw.circle(P(603, 46), radius: 18 * u, stroke: stroke(paint: c-ink, thickness: 1.2pt))
}

// ---------------------------------------------------------------------
// 右侧 (b)：三支试管
// ---------------------------------------------------------------------

// 试管几何：三支试管等宽（92 px），顶部两角为小圆角，底部为半圆
//   x0：左边界；levels：自上而下各层的分界 y 值
#let tube(x0, levels) = {
  let w = 92 // 管宽
  let r = w / 2 // 底部圆弧半径
  let rc = 10 // 顶部圆角半径
  let ytop = 142 // 管口高度
  let ybot = 407 // 管底最低点
  let yarc = ybot - r // 底部半圆的圆心高度

  // 顶层颜色（顶部圆角区域）
  let col0 = levels.first().at(0)
  draw.rect(P(x0 + rc, ytop), P(x0 + w - rc, ytop + rc), fill: col0, stroke: none)
  draw.arc(P(x0 + rc, ytop), start: 90deg, stop: 180deg, radius: (rc * u, rc * u), fill: col0, stroke: none, mode: "PIE")
  draw.arc(P(x0 + w, ytop + rc), start: 0deg, stop: 90deg, radius: (rc * u, rc * u), fill: col0, stroke: none, mode: "PIE")

  // 分层填充：顶层从圆角下方开始，其余按分界 y 填充
  for (i, (col, y0, y1)) in levels.enumerate() {
    let yy = if i == 0 { ytop + rc } else { y0 }
    let yy1 = calc.min(y1, yarc) // 末层止于底部圆弧圆心高度
    draw.rect(P(x0, yy), P(x0 + w, yy1), fill: col, stroke: none)
  }
  draw.arc(
    P(x0, yarc),
    start: 180deg,
    stop: 360deg,
    radius: (r * u, r * u),
    fill: levels.last().at(0),
    stroke: none,
  )
  // 外轮廓：顶部横线 + 两个圆角 + 两竖边 + 底部半圆弧
  draw.line(P(x0 + rc, ytop), P(x0 + w - rc, ytop), stroke: normal)
  draw.line(P(x0, ytop + rc), P(x0, yarc), stroke: normal)
  draw.line(P(x0 + w, ytop + rc), P(x0 + w, yarc), stroke: normal)
  draw.arc(P(x0 + rc, ytop), start: 90deg, stop: 180deg, radius: (rc * u, rc * u), stroke: normal)
  draw.arc(P(x0 + w, ytop + rc), start: 0deg, stop: 90deg, radius: (rc * u, rc * u), stroke: normal)
  draw.arc(P(x0, yarc), start: 180deg, stop: 360deg, radius: (r * u, r * u), stroke: normal)
}

// 相符号标注：Φ 带下标（相名）与上标 ex / 无上标
#let phi(sub, sup: none, y) = {
  if sup == none {
    draw.content(P(0, y), text(size: 9pt)[$Phi_"#sub"$], anchor: "center")
  } else {
    draw.content(P(0, y), text(size: 9pt)[$Phi_"#sub"^"#sup"$], anchor: "center")
  }
}

// 在指定试管中心 x 处放置三个相的符号
#let tube-labels(xc, yB, yME, yA) = {
  draw.content(P(xc, yB), text(size: 9pt)[$Phi_B^"ex"$], anchor: "center")
  draw.content(P(xc, yME), text(size: 9pt)[$Phi_"ME"$], anchor: "center")
  draw.content(P(xc, yA), text(size: 9pt)[$Phi_A^"ex"$], anchor: "center")
}

// =====================================================================
// 开始绘制
// =====================================================================
#canvas({
  // 白色底板：固定画布边界至整张原图范围
  draw.rect(P(0, 0), P(1054, 489), fill: white, stroke: none)

  // ---- (a) 三元相图 ----
  phase-diagram()
  tri-bottom()
  // 灰色三相区底边与三角形底边之间的三条结线
  draw.line(P(105, 434), P(490, 434), stroke: thin)
  draw.line(P(103, 437), P(491, 437), stroke: thin)
  draw.line(P(101, 440), P(493, 440), stroke: thin)
  point-ring(aex, 7)
  point-ring(bex, 7)
  point-otimes(me, 7)
  point-otimes(sp1, 8)
  diagram-labels()

  // ---- (b) 三支试管 ----
  // 试管 1：T_l < T < T̃，上层油相、中层微乳液、下层水相
  tube(666, (
    (c-yellow, 142, 276),
    (c-gray,   276, 350),
    (c-blue,   350, 435),
  ))
  tube-labels(711, 214, 312, 376)
  draw.content(P(708, 118), text(size: 9.5pt)[$T_l < T < tilde(T)$], anchor: "center")

  // 试管 2：T = T̃，微乳液层增厚
  tube(812, (
    (c-yellow, 142, 243),
    (c-gray,   243, 318),
    (c-blue,   318, 435),
  ))
  tube-labels(857, 196, 282, 363)
  draw.content(P(860, 117), text(size: 10pt)[$tilde(T)$], anchor: "center")

  // 试管 3：T̃ < T < T_u，微乳液层变薄
  tube(951, (
    (c-yellow, 142, 197),
    (c-gray,   197, 271),
    (c-blue,   271, 435),
  ))
  tube-labels(996, 173, 233, 336)
  draw.content(P(998, 117), text(size: 9.5pt)[$tilde(T) quad T < T_u$], anchor: "center")
})
