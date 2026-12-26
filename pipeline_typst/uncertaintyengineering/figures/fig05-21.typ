// =====================================================================
// 图 5.21 —— 带前馈补偿与扰动的闭环制造过程控制框图
// 原图：figures/fig05-21.png（925×446）
// 说明：三个点线灰底区域分别为 前馈控制 / 生产过程 / 闭环控制；
//       白框为传递函数环节，三个圆圈为求和点；
//       坐标均按原图像素量取（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 925
#let H = 446
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), size: 9.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 9.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
// 带实心三角箭头的连线（箭头在终点）
#let arr(a, b, t: 0.7pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
  stroke: st(t, black),
  mark: (end: "triangle", fill: black, scale: 0.85),
)
#let ln(a, b, t: 0.7pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
// 灰色点线功能分区
#let dbox(x0, y0, x1, y1) = draw.rect(
  P(x0, y0), P(x1, y1),
  fill: rgb("#e2e2e2"),
  stroke: (paint: black, thickness: 0.5pt, dash: (1.2pt, 1.2pt)),
)
// 传递函数环节（白底黑框 + 居中公式）
#let blk(x0, y0, x1, y1, body, size: 11pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(0.7pt, black))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, fill: black, body), anchor: "center", padding: 0pt)
}
#let sum(cx, cy) = draw.circle(P(cx, cy), radius: 12 * u, fill: white, stroke: st(0.7pt, black))
#let dot(cx, cy) = draw.circle(P(cx, cy), radius: 3.6 * u, fill: black, stroke: none)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 三个点线灰底分区 ----------
  dbox(430, 9, 656, 127)
  dbox(430, 129, 748, 328)
  dbox(171, 192, 384, 328)
  txt(540, 33, [前馈控制], size: 10pt)
  txt(485.5, 159.5, [生产], size: 10pt)
  txt(479, 184.5, [过程], size: 10pt)
  txt(275.5, 217.5, [闭环控制], size: 10pt)

  // ---------- 传递函数环节 ----------
  blk(449, 54, 587, 124, [$G_s^(-1)(z) G_v (z)$], size: 9.5pt)
  blk(603, 148, 741, 217, [$G_v (z)$])
  blk(235, 242, 373, 311, [$G_c (z)$])
  blk(449, 241, 586, 310, [$G_s (z)$])

  // ---------- 求和点（r=12）----------
  sum(204, 276.5)
  sum(414.5, 276.5)
  sum(671.5, 276.5)
  txt(223, 291.5, [−], size: 9.5pt)

  // ---------- 主信号通路（自左向右）----------
  arr((22, 276.5), (191, 276.5))
  arr((217, 276.5), (234, 276.5))
  arr((374, 276.5), (401.5, 276.5))
  arr((427.5, 276.5), (448, 276.5))
  arr((587, 276.5), (658.5, 276.5))
  arr((684.5, 276.5), (887, 276.5))
  dot(827, 276.5)

  // ---------- 反馈回路 p(z)：分支点 → 下 → 左 → 上入求和点 1 ----------
  draw.line(
    P(827, 276.5), P(827, 435), P(203.5, 435), P(203.5, 290),
    stroke: st(0.7pt, black),
    mark: (end: "triangle", fill: black, scale: 0.85),
  )

  // ---------- 实测扰动 v(z) 与前馈补偿通道 ----------
  arr((672, 32), (672, 147))
  dot(672, 88.5)
  arr((672, 88.5), (588, 88.5))
  draw.line(
    P(449, 88.5), P(414.5, 88.5), P(414.5, 265),
    stroke: st(0.7pt, black),
    mark: (end: "triangle", fill: black, scale: 0.85),
  )

  // ---------- G_v 输出与未知扰动 ε(z) ----------
  arr((672, 217), (672, 263))
  arr((672, 403), (672, 289))

  // ---------- 文字标注 ----------
  // 左侧输入与期望特性
  txt(44.5, 236, [产品], size: 9.5pt)
  txt(130, 210, [期望], size: 9.5pt)
  txt(128, 235.5, [特性], size: 9.5pt)
  txt(132, 262, [$p_"期望" (z)$], size: 10.5pt)
  // 反馈 p(z)
  txt(231, 352, [$p(z)$], size: 10.5pt)
  // 扰动补偿 u_V(z)
  txt(352, 99.5, [扰动], size: 9.5pt)
  txt(346, 123, [补偿], size: 9.5pt)
  txt(365, 150, [$u_V (z)$], size: 10.5pt)
  // 实测扰动 v(z)
  txt(731, 48, [实测], size: 9.5pt)
  txt(730, 73.5, [扰动], size: 9.5pt)
  txt(709.5, 98.5, [$v(z)$], size: 10.5pt)
  // 实际产品 p(z) 与特性
  txt(787.5, 210, [实际], size: 9.5pt)
  txt(791, 239, [产品], size: 9.5pt)
  txt(784.5, 264, [$p(z)$], size: 10.5pt)
  txt(873.5, 235.5, [特性], size: 9.5pt)
  // 未知扰动 ε(z)
  txt(607, 350.5, [未知], size: 10pt)
  txt(606, 377.5, [扰动], size: 10pt)
  txt(634.5, 398, [$epsilon (z)$], size: 10.5pt)
})
