// =====================================================================
// 图 3.6  分层强化学习中的技能 / 低层策略选择机制
// 原图：fig_3_6.png（726×342 px）。observation 分两路：一路选择低层策略
// π1–π3，一路送入策略选择机制；选择机制控制开关，输出 action。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let u = W / 726
#let H = 342
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(726, 342), fill: white, stroke: none)
  let rbox(x1, y1, x2, y2, r: 7pt, dash: none, sw: 0.9pt) = draw.rect(
    P(x1, y1), P(x2, y2), fill: white, stroke: (paint: black, thickness: sw, dash: dash), radius: r,
  )
  let arr(x1, y1, x2, y2, dash: none) = draw.line(
    P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 0.9pt, dash: dash),
    mark: (end: ">", fill: black, scale: 0.5),
  )
  // observation 顶框
  rbox(0, 0, 232, 44)
  draw.content(P(112, 22), text(size: 11pt)[观测], anchor: "center")
  // 策略选择机制
  rbox(8, 180, 240, 252)
  draw.content(P(124, 208), text(size: 11pt)[Policy selection], anchor: "center")
  draw.content(P(124, 228), text(size: 11pt)[mechanism], anchor: "center")
  // 虚线框：skills / low-level policies
  rbox(144, 76, 718, 140, r: 3pt, dash: "dashed", sw: 1pt)
  draw.content(P(256, 108), text(size: 11pt)[技能/低层策略], anchor: "center")
  // π1 π2 π3
  let pis = (468, 552, 676)
  for (i, x) in pis.enumerate() {
    rbox(x - 36, 90, x + 36, 128, r: 6pt)
    draw.content(P(x, 109), text(size: 11pt)[$pi_#(i + 1)$], anchor: "center")
    // 从 observation 顶线进入
    arr(x - 10, 46, x - 10, 86)
  }
  // observation→策略选择机制
  arr(120, 46, 120, 176)
  // 开关盒
  rbox(418, 188, 712, 258)
  let sws = (476, 566, 672)
  for x in sws {
    arr(x, 132, x, 190)
    draw.circle(P(x, 212), radius: 8 * u, fill: white, stroke: 1.2pt + black)
  }
  // 开关到 action
  for (i, x) in sws.enumerate() {
    let dash = if i == 1 { none } else { "dashed" }
    draw.line(P(x, 220), P(572, 292), stroke: (paint: black, thickness: 0.9pt, dash: dash), mark: (end: ">", fill: black, scale: 0.5))
  }
  draw.line(P(568, 250), P(568, 292), stroke: 0.9pt + black)
  // 策略选择机制控制线
  draw.line(P(240, 218), P(414, 218), stroke: 0.9pt + black)
  // action 框
  rbox(486, 298, 660, 336, r: 5pt)
  draw.content(P(572, 316), text(size: 11pt)[动作], anchor: "center")
})
