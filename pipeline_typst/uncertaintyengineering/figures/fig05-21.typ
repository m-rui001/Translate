// =====================================================================
// 图 5.21 —— 带前馈补偿与扰动的闭环制造过程控制框图
// 原图：figures/fig05-21.png（925×446）
// 说明：虚线框为前馈控制/生产过程/闭环控制；白框为传递函数环节；
//       求和点、分支点与反馈回路按原图连接。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 925
#let H = 446
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 6.8pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let arr(a, b, t: 0.8pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.42),
)
#let blk(x0, y0, x1, y1, body, size: 8.5pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(0.8pt, black))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: size, lang: "zh", region: "cn", body), anchor: "center", padding: 0pt)
}
#let sum(cx, cy) = draw.circle(P(cx, cy), radius: 12 * u, fill: white, stroke: st(0.8pt, black))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 虚线功能分区 ----------
  draw.rect(P(416, 12), P(766, 150), fill: none, stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  txt(550, 36, [前馈控制], size: 9pt)
  draw.rect(P(416, 160), P(766, 360), fill: none, stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  txt(455, 188, [生产], size: 9pt)
  txt(455, 212, [过程], size: 9pt)
  draw.rect(P(160, 184), P(390, 336), fill: none, stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  txt(268, 210, [闭环控制], size: 9pt)

  // ---------- 环节 ----------
  blk(446, 60, 606, 122, [$G_s^(-1)(z) G_v(z)$])
  blk(600, 152, 732, 218, [$G_v(z)$])
  blk(260, 224, 366, 306, [G_c(z)])
  blk(450, 262, 580, 330, [G_s(z)])

  // 求和点
  sum(204, 262)
  sum(410, 260)
  sum(680, 262)
  txt(196, 278, [-], size: 9pt)

  // ---------- 输入与期望特性 ----------
  arr((14, 262), (192, 262))
  txt(36, 252, [产品], size: 9pt)
  txt(110, 200, [期望], size: 8pt)
  txt(110, 224, [特性], size: 8pt)
  txt(118, 250, [$p_"期望"(z)$], size: 8.5pt)
  arr((110, 240), (196, 254))

  // 闭环：求和点1 → G_c → 求和点2 → G_s → 求和点3 → 输出
  arr((216, 262), (260, 262))
  arr((366, 262), (398, 260))
  arr((422, 260), (450, 260))
  arr((580, 292), (680, 292))
  // G_s 输出右侧折向求和点
  draw.line(P(580, 292), P(660, 292), stroke: st(0.8pt, black))
  // 求和点3 位于 (680,292)? 原图中求和点在 G_v 下方 (680,262)。重画：G_s → 求和点3
  // 清除式连接：改为 G_s 右端 → (680,292) 求和点3
  draw.circle(P(680, 292), radius: 12 * u, fill: white, stroke: st(0.8pt, black))

  // 实际输出
  arr((692, 292), (900, 292))
  txt(752, 252, [实际], size: 8pt)
  txt(752, 276, [产品], size: 8pt)
  txt(762, 306, [$p(z)$], size: 8.5pt)
  txt(860, 282, [特性], size: 9pt)
  draw.circle(P(838, 292), radius: 4 * u, fill: black, stroke: none)

  // 反馈回路
  draw.line(P(838, 292), P(838, 430), P(204, 430), P(204, 274), stroke: st(0.8pt, black))
  draw.line(P(204, 430), P(204, 274), stroke: st(0.8pt, black), mark: (end: "stealth", fill: black, scale: 0.42))
  txt(236, 408, [$p(z)$], size: 8.5pt)

  // ---------- 前馈与扰动通道 ----------
  // 实测扰动 v(z) 分支
  txt(810, 42, [实测], size: 8.5pt)
  txt(810, 66, [扰动], size: 8.5pt)
  txt(772, 102, [$v(z)$], size: 8.5pt)
  arr((780, 90), (700, 90))
  draw.line(P(660, 90), P(660, 60), stroke: st(0.8pt, black))
  arr((660, 60), (660, 30))
  draw.circle(P(660, 90), radius: 4 * u, fill: black, stroke: none)
  arr((700, 90), (606, 90))
  // 前馈环节输出：左折向下 → 求和点2
  draw.line(P(446, 90), P(410, 90), P(410, 246), stroke: st(0.8pt, black))
  arr((410, 246), (410, 248))
  txt(352, 92, [扰动], size: 8.5pt)
  txt(352, 118, [补偿], size: 8.5pt)
  txt(340, 148, [$u_v(z)$], size: 8.5pt)

  // v(z) 下行到 G_v 顶部
  draw.line(P(660, 90), P(660, 152), stroke: st(0.8pt, black), mark: (end: "stealth", fill: black, scale: 0.42))

  // G_v 输出 → 求和点3
  arr((680, 218), (680, 280))

  // 未知扰动 ε(z)
  arr((700, 400), (686, 304))
  txt(720, 376, [未知], size: 8.5pt)
  txt(720, 400, [扰动], size: 8.5pt)
  txt(725, 426, [$epsilon(z)$], size: 8.5pt)
})
