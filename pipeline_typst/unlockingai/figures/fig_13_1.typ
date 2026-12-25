// =====================================================================
// 图 13.1  真实世界（世界模型 M_world）与机器人模型 M_robot 的交互
// 原图：fig_13_1.png（768×275 px）。两侧灰底面板内分别为世界地图与机器人
// 示意（原图为位图，按矢量剪影近似）；中间为目标 Objective 与观测/动作箭头。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.5
#let u = W / 768
#let H = 275
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")

#canvas({
  draw.rect(P(0, 0), P(768, 275), fill: white, stroke: none)
  // 左面板：世界地图（近似矢量）
  draw.rect(P(14, 26), P(282, 236), fill: rgb("#8ea6bf"), stroke: 0.8pt + luma(120))
  for k in range(1, 8) { draw.line(P(14 + k * 33.5, 26), P(14 + k * 33.5, 236), stroke: 0.5pt + rgb("#dde7f0")) }
  for k in range(1, 6) { draw.line(P(14, 26 + k * 35), P(282, 26 + k * 35), stroke: 0.5pt + rgb("#dde7f0")) }
  let land(x, y, w, h) = draw.rect(P(x, y), P(x + w, y + h), fill: rgb("#5c7a52"), stroke: none, radius: 8pt)
  land(42, 48, 64, 52); land(70, 108, 38, 60); land(118, 40, 46, 38)
  land(124, 100, 36, 68); land(168, 56, 74, 60); land(196, 126, 44, 70); land(226, 44, 34, 52)
  draw.content(P(148, 14), text(size: 9pt)[World $M_("world")$], anchor: "center")
  // 右面板：机器人（矢量剪影）
  draw.rect(P(456, 26), P(752, 236), fill: rgb("#c9d1d9"), stroke: 0.8pt + luma(120))
  // 身体
  draw.rect(P(548, 106), P(660, 190), fill: rgb("#3a3f46"), stroke: none, radius: 6pt)
  draw.rect(P(576, 78), P(632, 112), fill: rgb("#3a3f46"), stroke: none, radius: 5pt)
  draw.circle(P(596, 96), radius: 8 * u, fill: rgb("#9fc4e8"), stroke: none)
  // 轮子
  draw.circle(P(566, 190), radius: 16 * u, fill: rgb("#25282c"), stroke: none)
  draw.circle(P(640, 190), radius: 16 * u, fill: rgb("#25282c"), stroke: none)
  // 手臂
  draw.line(P(548, 130), P(522, 168), stroke: 8pt + rgb("#3a3f46"))
  draw.line(P(660, 130), P(686, 168), stroke: 8pt + rgb("#3a3f46"))
  draw.content(P(604, 14), text(size: 9pt)[Robot $M_("robot")$], anchor: "center")
  // 中间目标与箭头
  draw.rect(P(322, 40), P(406, 92), fill: white, stroke: 1pt + black, radius: 3pt)
  draw.content(P(364, 58), text(size: 9pt)[目标], anchor: "center")
  draw.content(P(364, 74), text(size: 9pt)[$J(M_("robot"), M_("world"))$], anchor: "center")
  // 上部箭头：S（sensors）
  let arr(x1, y1, x2, y2, col, dash: none) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: 1.1pt, dash: dash), mark: (end: ">", fill: col, scale: 0.5))
  arr(456, 120, 290, 120, rgb("#2f6699"))
  draw.content(P(372, 108), text(size: 9pt, fill: rgb("#2f6699"))[$S$], anchor: "center")
  // 下部箭头：U（actuators）
  arr(290, 190, 456, 190, rgb("#2f6699"))
  draw.content(P(372, 202), text(size: 9pt, fill: rgb("#2f6699"))[$U$], anchor: "center")
  // 泄漏箭头 L
  arr(456, 84, 290, 84, rgb("#b04a4a"), dash: "dashed")
  draw.content(P(372, 70), text(size: 9pt, fill: rgb("#b04a4a"))[$L$], anchor: "center")
  // 输出 Y
  arr(364, 236, 364, 268, black)
  draw.content(P(378, 256), text(size: 9pt)[$Y$], anchor: "west")
  draw.content(P(760, 150), text(size: 8pt, rotate(90deg)[执行器/传感器]), anchor: "center")
})
