// 图 2.2 一个人的无差异曲线只有在改变主意时才可能相交
// 原图 1168×643；按像素坐标重绘曲线族、观测点与图例。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1168
#let H = 643
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let bluegray = rgb("#4b5d6b")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题 ----
  txt(22, 20, [个人的无差异曲线只有在 \ 改变偏好后才可能相交], size: fs(24), weight: "bold", anchor: "north-west")

  // ---- 坐标轴 ----
  ln((97, 160), (97, 570), col: ink, t: 1.8pt)
  ln((97, 570), (533, 570), col: ink, t: 1.8pt)
  txt(18, 103, [所有其他物品 \ 的数量], size: fs(19), anchor: "north-west")
  txt(368, 590, [X 的数量], size: fs(19))

  // ---- 灰色无差异曲线族 ----
  for c in (
    ((190, 185), (250, 255), (330, 330), (430, 390), (560, 420)),
    ((160, 180), (225, 265), (335, 365), (450, 425), (560, 450)),
    ((138, 195), (205, 285), (320, 390), (440, 460), (560, 482)),
    ((120, 215), (185, 310), (300, 415), (430, 485), (560, 510)),
    ((105, 250), (165, 340), (280, 435), (420, 510), (560, 532)),
  ) {
    curve(c, col: rgb("#d3d3d3"), t: 2.0pt)
  }

  // ---- 黑色实际选择的曲线与虚线片段 ----
  curve(((165, 185), (188, 235), (232, 275), (280, 305), (360, 385), (450, 425), (530, 437)), col: ink, t: 2.2pt)
  curve(((160, 180), (178, 210), (198, 245), (230, 275)), col: ink, t: 2.2pt, dash: (5pt, 4pt))
  curve(((340, 358), (400, 390), (470, 410), (540, 418)), col: ink, t: 2.2pt, dash: (5pt, 4pt))

  // ---- 观测点与图例标记 ----
  dot(280, 305, r: 9, fill: bluegray)
  for p in ((190, 200), (205, 250), (360, 385), (450, 425)) {
    circle(p.at(0), p.at(1), 8.5, fill: white, stroke: (paint: bluegray, thickness: 2.5pt))
  }
  // 空心方块（更高福祉）与空心三角（更低福祉）
  rect(443, 377, 459, 393, stroke: (paint: soft, thickness: 2pt))
  pl(((188, 268), (196, 250), (204, 268)), stroke: (paint: soft, thickness: 2pt), close: true)

  // ---- 曲线族说明 ----
  txt(283, 160, [个人偏好形成一族 \ 不同福利水平的无差异曲线], size: fs(19), fill: soft, anchor: "north-west")

  // ---- 右侧图例 ----
  txt(600, 290, [所示点：], size: fs(19), fill: soft, anchor: "north-west")
  dot(615, 325, r: 9, fill: bluegray)
  txt(640, 312, [观测到的选择], size: fs(19), fill: soft, anchor: "north-west")
  circle(615, 360, 9, fill: white, stroke: (paint: bluegray, thickness: 2.8pt))
  txt(640, 346, [与观测选择福利水平相同的 \ 其他 X 水平], size: fs(19), fill: soft, anchor: "north-west")
  rect(607, 443, 623, 459, stroke: (paint: soft, thickness: 2pt))
  txt(632, 437, [X 更多、其他更少、福利更高\*], size: fs(19), fill: soft, anchor: "north-west")
  pl(((607, 487), (615, 470), (623, 487)), stroke: (paint: soft, thickness: 2pt), close: true)
  txt(632, 463, [X 更少、其他更多、福利更低\*], size: fs(19), fill: soft, anchor: "north-west")

  // ---- 星号脚注 ----
  txt(690, 520, [\* 除非此人改变了想法，例如得知 X 实际上 \ 比原先认为的更好。], size: fs(19), fill: soft, anchor: "north-west")
})
