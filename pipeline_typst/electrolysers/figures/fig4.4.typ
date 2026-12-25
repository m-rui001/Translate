// 图 4.4：放电过程中离子电势 φ 与电子电势 Φ 的分布。
// 左侧浅蓝为已放电区，橙色窄带为反应区，右侧白色为已充电区；
// Δφ 为已放电区欧姆电阻引起的电压降，反应区中活化过电位 η 强烈下降。原图 1143 × 628 px
#set page(width: 14cm, height: 14 * 628 / 1143 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 19pt, lang: "zh", region: "cn")
#set math.equation(numbering: none)
#show math.equation: set text(font: "Times New Roman")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1143
#let H = 628
#let CW = 14
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-lblue = rgb("#bcd6ed")
#let c-orange = rgb("#f4b68b")
#let c-dblue = rgb("#1b5d8e")

// 双向实心箭头（竖直）
#let _dv-arrow(x, y0, y1, thickness: 1.6pt, scale: 1.15) = {
  draw.line(P(x, y0), P(x, y1), stroke: thickness + c-ink,
    mark: (start: (symbol: "stealth", fill: c-ink, scale: scale),
           end: (symbol: "stealth", fill: c-ink, scale: scale)))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 电极区域背景 ============
  // 已放电区（浅蓝）
  draw.rect(P(59, 6), P(335, 468), fill: c-lblue, stroke: none)
  // 反应区（橙色窄带）
  draw.rect(P(337, 6), P(389, 468), fill: c-orange, stroke: none)
  // 外框
  draw.rect(P(57.5, 4.5), P(1084.5, 470.5), fill: none, stroke: 1.1pt + c-ink)
  // 两条竖直虚线：已放电区边界与反应区右边界
  draw.line(P(335.5, 5), P(335.5, 469), stroke: (paint: c-ink, thickness: 1.0pt, dash: (8pt, 9pt)))
  draw.line(P(389.5, 5), P(389.5, 469), stroke: (paint: c-ink, thickness: 1.0pt, dash: (8pt, 9pt)))

  // ============ 离子电势 φ 曲线（上方深蓝粗线） ============
  let phi-pts = ((59, 15), (200, 55), (335, 95),
    (338, 97.5), (341, 103.5), (344, 111.5), (347, 122.5), (350, 138.5),
    (353, 159), (356, 179), (359, 203.5), (362, 225), (365, 254),
    (368, 261.5), (371, 269), (374, 281), (377, 287.5), (380, 291.5),
    (383, 300), (386, 302), (389, 303), (391, 305), (395, 307.5),
    (400, 309.5), (410, 313), (430, 318), (460, 323.5), (500, 328),
    (600, 333), (800, 334), (1080, 334))
  draw.line(..phi-pts.map(((x, y)) => P(x, y)), stroke: 2.6pt + c-dblue)

  // ============ 电子电势 Φ 曲线（下方深蓝粗线） ============
  let Phi-pts = ((59, 445), (330, 445), (338, 446), (344, 446.5), (350, 448),
    (356, 449), (362, 450), (368, 451.5), (374, 453), (380, 454),
    (386, 455.5), (392, 456), (410, 456), (430, 457), (460, 457.5),
    (500, 458.5), (600, 460), (800, 465), (1000, 469), (1082, 470))
  draw.line(..Phi-pts.map(((x, y)) => P(x, y)), stroke: 2.6pt + c-dblue)

  // ============ 区域文字 ============
  draw.content(P(198, 225), text(size: 19pt)[已放电], anchor: "center")
  draw.content(P(423, 225), text(size: 19pt)[反应], anchor: "center")
  draw.content(P(392, 288), text(size: 19pt)[区], anchor: "center")
  draw.content(P(645, 225), text(size: 19pt)[已充电], anchor: "center")

  // ============ 公式与电势/过电位标注 ============
  // 顶部 Δφ 电压降：反应区上的双向箭头（贯穿已放电区与反应区之间的电势差）
  draw.content(P(630, 52), text(size: 21pt)[$Delta phi.alt = j x_d \/ kappa_d$], anchor: "center")
  _dv-arrow(413, 9, 100, thickness: 1.5pt, scale: 1.1)
  // η：反应区右侧两条曲线之间的过电位
  _dv-arrow(463, 332, 451, thickness: 1.8pt, scale: 1.15)
  draw.content(P(511, 394), text(size: 20pt)[$eta$], anchor: "center")
  // 曲线名称
  draw.content(P(820, 292), text(size: 20pt)[$phi.alt$], anchor: "center")
  draw.content(P(805, 431), text(size: 20pt)[$Phi$], anchor: "center")

  // ============ 横轴位置标注 ============
  draw.content(P(52, 514), text(size: 20pt)[$0$], anchor: "center")
  draw.content(P(1084, 514), text(size: 20pt)[$L$], anchor: "center")
  draw.content(P(552, 514), text(size: 20pt)[$x$], anchor: "center")
  // 0 处向右箭头
  draw.line(P(98, 507), P(212, 507), stroke: 1.5pt + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: 1.0)))
  // x_d 刻度线与标签
  draw.line(P(362, 490), P(362, 536), stroke: 1.5pt + c-ink)
  draw.content(P(362, 578), text(size: 20pt)[$x_d$], anchor: "center")
})
