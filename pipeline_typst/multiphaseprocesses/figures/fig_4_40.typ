// =====================================================================
// 图 4.40 —— 均相催化反应—液液分离—OSN—蒸馏 集成流程示意图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_40.png（727×641 px）
//
// 流程说明：
//   底物 / 溶剂(A、B) / 催化剂(C) → [hom. reaction (T↑)] → [LL 分离 (T↓)]
//   LL 分离顶部排出 B, P；下部物流 A, C, CP → [OSN]
//   OSN 侧线 A, C, (CP) 返回均相反应器；OSN 底部 A, CP → [蒸馏]
//   蒸馏顶部 A 返回均相反应器，底部排出 CP。
// 全部由圆角矩形节点、正交折线箭头与文字标签组成，坐标沿用原图像素。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let u = 14 / 727
#set page(width: 14cm, height: 641 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let lw(px) = px * u * 28.346 * 1pt
#let ink = rgb("#111111")
#let box-stroke = stroke(paint: ink, thickness: lw(3.0))
#let arr-stroke = stroke(paint: ink, thickness: lw(2.0))

// 圆角节点框 + 居中文字
#let node(x0, y0, x1, y1, body) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 10 * u, fill: white, stroke: box-stroke)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), body, anchor: "center")
}
// 直线箭头：给出起点、终点，自动在终点画开口 V 形箭头
#let arrow(x0, y0, x1, y1, hl: 11, hw: 6) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len
  let uy = dy / len
  // 垂直于方向的单位向量
  let px = -uy
  let py = ux
  draw.line(P(x0, y0), P(x1, y1), stroke: arr-stroke)
  draw.line(P(x1, y1), P(x1 - ux * hl + px * hw, y1 - uy * hl + py * hw), stroke: arr-stroke)
  draw.line(P(x1, y1), P(x1 - ux * hl - px * hw, y1 - uy * hl - py * hw), stroke: arr-stroke)
}

#canvas({
  draw.rect(P(0, 0), P(727, 641), fill: white, stroke: none)

  // ================= 左侧进料标注 =================
  draw.content(P(62, 140), text(size: 10pt)[底物], anchor: "center")
  draw.content(P(62, 165), text(size: 10pt)[溶剂 (A、B)-], anchor: "center")
  draw.content(P(62, 190), text(size: 10pt)[催化剂 (C)], anchor: "center")
  arrow(170, 157, 233, 157)

  // ================= 节点 =================
  node(234, 100, 432, 212, text(size: 10.5pt)[hom. reaction\ (T#sym.arrow.t)])
  node(505, 100, 705, 212, text(size: 10.5pt)[LL 分离\ (T#sym.arrow.b)])
  node(505, 268, 705, 380, text(size: 10.5pt)[OSN])
  node(505, 425, 705, 537, text(size: 11pt)[蒸馏])

  // ================= 主流程箭头 =================
  // 均相反应 → LL 分离
  arrow(432, 157, 504, 157)
  // LL 分离顶部排出 B, P
  arrow(605, 100, 605, 38)
  draw.content(P(605, 20), text(size: 10.5pt)[B, P], anchor: "center")
  // LL 分离 → OSN
  arrow(605, 212, 605, 267)
  draw.content(P(628, 242), text(size: 10.5pt)[A, C, CP], anchor: "west")
  // OSN → 蒸馏
  arrow(605, 380, 605, 424)
  draw.content(P(628, 404), text(size: 10.5pt)[A, CP], anchor: "west")
  // 蒸馏底部 → CP
  arrow(605, 537, 605, 590)
  draw.content(P(605, 610), text(size: 10.5pt)[CP], anchor: "center")

  // ================= 循环物流 =================
  // OSN 侧线 A, C, (CP) 向左进入竖直返回管（x=333）
  arrow(505, 330, 334, 330)
  draw.content(P(415, 301), text(size: 10.5pt)[A, C, (CP)], anchor: "center")
  // 蒸馏顶部 A 向左进入竖直返回管
  arrow(505, 478, 334, 478)
  draw.content(P(415, 463), text(size: 10.5pt)[A], anchor: "center")
  // 竖直返回管：自 y=478 上行至均相反应器底部 (y=212)
  arrow(333, 478, 333, 213)
})
