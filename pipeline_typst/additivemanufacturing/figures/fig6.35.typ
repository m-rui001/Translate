// =====================================================================
// 图 6.35 —— 不同截面的随形冷却水道类型（Type 1–Type 5）
// 原图：figures/fig6.35.jpg（778×480）
// 结构：五列并排，每列上方为蓝色水道剖面（灰色模具外形），下方为
//       红（进）/蓝（出）箭头与要点列表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 480
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#6a7fc0")
#let blue2 = rgb("#4a5fa0")
#let grey = rgb("#d8d8d8")
#let 箭头-red = rgb("#d85a3a")
#let 箭头-blue = rgb("#3a7ac0")

// 模具外形（灰色倒 U 型）
#let housing(cx) = {
  pl(((cx - 54, 563 - 410), (cx - 40, 148), (cx - 22, 112), (cx, 98), (cx + 22, 112), (cx + 40, 148), (cx + 54, 154), (cx + 54, 300), (cx - 54, 300)), close: true, fill: grey, stroke: 0.7pt + rgb("#999999"))
  // 底部两侧开口柱
  draw.rect(P(cx - 64, 270), P(cx - 44, 332), fill: grey, stroke: 0.7pt + rgb("#999999"))
  draw.rect(P(cx + 44, 270), P(cx + 64, 332), fill: grey, stroke: 0.7pt + rgb("#999999"))
}

// 要点列表
#let bullets(cx, y0, items) = {
  for (i, s) in items.enumerate() {
    let y = y0 + i * 17
    circle(cx - 62, y, 2.0, fill: black, stroke: none)
    draw.content(P(cx - 54, y), anchor: "west", text(size: 7.6pt, fill: black, s))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = (78, 244, 412, 578, 740)

  // ============ 标题 ============
  txt(78, 22, [类型 1：], size: 11pt, weight: "bold")
  txt(78, 40, [窄 U 型], size: 10pt)
  txt(244, 22, [类型 2：], size: 11pt, weight: "bold")
  txt(244, 40, [厚 U 型], size: 10pt)
  txt(244, 56, [带湍流肋], size: 10pt)
  txt(412, 22, [类型 3：], size: 11pt, weight: "bold")
  txt(412, 40, [细长螺旋], size: 10pt)
  txt(412, 56, [轮廓], size: 10pt)
  txt(578, 22, [类型 4：], size: 11pt, weight: "bold")
  txt(578, 40, [粗壮螺旋], size: 10pt)
  txt(578, 56, [轮廓], size: 10pt)
  txt(712, 22, [类型 5：], size: 11pt, weight: "bold")
  txt(712, 40, [喷泉型], size: 10pt)

  // ============ 外形与水道 ============
  // Type 1：窄 U 形
  housing(78)
  pl(((52, 262), (52, 170), (60, 122), (78, 108), (96, 122), (104, 170), (104, 262), (88, 262), (88, 170), (80, 136), (78, 134), (76, 136), (68, 170), (68, 262)), close: true, fill: blue, stroke: 0.5pt + blue2)

  // Type 2：厚 U 形 + 扰流肋
  housing(244)
  pl(((212, 262), (212, 172), (222, 128), (244, 114), (266, 128), (276, 172), (276, 262), (252, 262), (252, 172), (244, 146), (236, 172), (236, 262)), close: true, fill: blue, stroke: 0.5pt + blue2)
  // 肋（左侧壁内的几个小圆）
  for k in range(5) {
    circle(222, 146 + k * 20, 5, fill: blue2, stroke: none)
  }

  // Type 3：细螺旋（多圈水平短管 + 两条竖管）
  housing(412)
  for k in range(5) {
    let y = 128 + k * 20
    draw.rect(P(380, y), P(448, y + 9), fill: blue, stroke: 0.5pt + blue2)
    circle(446, y + 4.5, 6, fill: blue2, stroke: none)
  }
  draw.rect(P(386, 240), P(402, 280), fill: blue, stroke: 0.5pt + blue2)
  draw.rect(P(434, 240), P(450, 280), fill: blue, stroke: 0.5pt + blue2)

  // Type 4：粗螺旋（更粗的管）
  housing(578)
  for k in range(5) {
    let y = 122 + k * 20
    draw.rect(P(542, y), P(614, y + 12), fill: blue, stroke: 0.5pt + blue2)
    circle(612, y + 6, 8, fill: blue2, stroke: none)
  }
  draw.rect(P(548, 236), P(570, 280), fill: blue, stroke: 0.5pt + blue2)
  draw.rect(P(588, 236), P(610, 280), fill: blue, stroke: 0.5pt + blue2)

  // Type 5：喷泉形（中央粗柱 + 顶部伞状）
  housing(712)
  pl(((684, 262), (684, 150), (696, 116), (712, 102), (728, 116), (740, 150), (740, 262), (722, 262), (722, 160), (712, 140), (702, 160), (702, 262)), close: true, fill: blue, stroke: 0.5pt + blue2)
  draw.rect(P(700, 140), P(724, 200), fill: blue2, stroke: none)

  // ============ 进出箭头（红进、蓝出）============
  for (x, xr) in ((62, 94), (226, 262), (394, 430), (556, 600), (688, 734)) {
    // 红色向下箭头
    pl(((x - 6, 310), (x + 6, 310), (x + 6, 332), (x + 12, 332), (x, 346), (x - 12, 332), (x - 6, 332)), close: true, fill: 箭头-red, stroke: none)
    // 蓝色向上箭头
    pl(((xr - 6, 340), (xr + 6, 340), (xr + 6, 318), (xr + 12, 318), (xr, 304), (xr - 12, 318), (xr - 6, 318)), close: true, fill: 箭头-blue, stroke: none)
  }

  // ============ 要点列表 ============
  bullets(78, 362, ([可达性更好], [朝向末端], [更小截面], [截面积], [水流], [完全靠近], [端面]))
  bullets(244, 362, ([大肋片以], [增强湍流], [更大], [截面积], [更多], [水流量]))
  bullets(412, 362, ([更小间距], [更小截面], [截面积], [更密轮廓], [经典设计]))
  bullets(578, 362, ([更大间距], [更大], [截面积], [较疏轮廓], [更多水容量], [流量], [经典设计]))
  bullets(740, 362, ([最大且], [最], [对称且], [连贯轮廓], [非常实验性], [设计]))
})
