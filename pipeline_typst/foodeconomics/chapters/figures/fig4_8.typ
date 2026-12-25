// 图 4.8 补偿变差与等价变差：替代效应与收入效应
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1168
#let H = 640
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let g8 = rgb("#8f8f8f")
#let gr = rgb("#b0b0b0")

// 下方效应分解文字与箭头（左右图共用）
#let effects(x0, yTop, yQ, ySub, yBlack, yObs) = {
  txt(x0 - 250, yQ, [从 Q’ 到 Q’’ 的替代效应], size: fs(18), fill: soft, anchor: "north-west")
  txt(x0 - 30, yQ, [从 Q 到 Q’ 的收入效应], size: fs(18), fill: soft, anchor: "north-west")
  arr((x0 - 165, ySub), (x0 - 235, ySub), col: soft, t: 2.2pt, scale: 0.4)
  arr((x0 - 30, ySub), (x0 - 105, ySub), col: soft, t: 2.2pt, scale: 0.4)
  txt(x0 - 235, yObs, [从 Q 到 Q’’ 的观测效应], size: fs(19), weight: "bold", anchor: "north-west")
  arr((x0 - 155, yBlack), (x0 - 250, yBlack), col: ink, t: 2.6pt, scale: 0.45)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：补偿变差 =================
  txt(25, 50, [价格变化后 \ 体验到的 \ 补偿变差], size: fs(21), fill: soft, anchor: "north-west")
  arr((175, 36), (175, 155), col: soft, t: 3.0pt, scale: 0.45, both: true)
  txt(215, 36, [补偿变差是在新价格下使个人 \ 回到原无差异曲线所需的收入变化], size: fs(21), fill: soft, anchor: "north-west")
  ln((165, 55), (165, 480), col: ink, t: 3pt)
  ln((165, 480), (525, 480), col: ink, t: 3pt)
  // 预算线：原（黑实）、新（黑点）、补偿（灰虚）
  ln((165, 185), (490, 430), col: ink, t: 3.0pt)
  ln((165, 240), (460, 480), col: ink, t: 2.8pt, dash: (3pt, 4pt))
  ln((175, 60), (475, 420), col: soft, t: 2.8pt, dash: (10pt, 7pt))
  // 无差异曲线
  curve(((270, 70), (290, 150), (335, 185), (400, 215), (500, 225)), col: ink, t: 3.2pt)
  curve(((220, 160), (250, 240), (270, 270), (330, 330), (420, 370), (480, 410)), col: g8, t: 3.2pt)
  dot(335, 185, r: 11, fill: ink)
  circle(290, 150, 10, fill: white, stroke: (paint: ink, thickness: 2.8pt))
  dot(270, 270, r: 11, fill: g8)
  // 价格上升弯箭头
  txt(430, 360, [X 价格 \ 上涨], size: fs(20), anchor: "north-west")
  arr((480, 355), (425, 408), col: g8, t: 2.8pt, scale: 0.45)
  // Q 投影与标签
  for (x, y) in ((270, 270), (295, 150), (335, 185)) { ln((x, y), (x, 480), col: soft, t: 2.6pt) }
  txt(262, 486, [$Q''$], size: fs(19))
  txt(288, 486, [$Q'$], size: fs(19))
  txt(328, 486, [Q], size: fs(19))
  effects(280, 185, 512, 530, 548, 548)

  // ================= 右：等价变差 =================
  txt(640, 95, [价格变化前 \ 预期的 \ 等价变差], size: fs(21), fill: soft, anchor: "north-west")
  arr((745, 74), (745, 172), col: soft, t: 3.0pt, scale: 0.45, both: true)
  txt(720, 36, [等价变差是在旧价格下使个人 \ 达到新无差异曲线所需的收入变化], size: fs(21), fill: soft, anchor: "north-west")
  ln((755, 55), (755, 480), col: ink, t: 3pt)
  ln((755, 480), (1100, 480), col: ink, t: 3pt)
  ln((755, 90), (1085, 455), col: ink, t: 3.0pt)
  ln((755, 205), (1025, 480), col: ink, t: 2.8pt, dash: (3pt, 4pt))
  ln((750, 170), (1000, 450), col: soft, t: 2.8pt, dash: (10pt, 7pt))
  curve(((820, 90), (840, 160), (850, 190), (940, 235), (1070, 250)), col: ink, t: 3.2pt)
  curve(((800, 180), (830, 270), (850, 300), (950, 360), (1020, 420)), col: g8, t: 3.2pt)
  dot(850, 190, r: 11, fill: ink)
  dot(820, 232, r: 10, fill: ink)
  circle(885, 268, 10, fill: white, stroke: (paint: ink, thickness: 2.8pt))
  arr((995, 440), (945, 392), col: g8, t: 2.8pt, scale: 0.45)
  txt(1000, 402, [X 价格 \ 上涨], size: fs(20), anchor: "north-west")
  for (x, y) in ((820, 232), (858, 165), (885, 268)) { ln((x, y), (x, 480), col: soft, t: 2.6pt) }
  txt(812, 486, [$Q''$], size: fs(19))
  txt(845, 486, [$Q'$], size: fs(19))
  txt(882, 486, [Q], size: fs(19))
  effects(870, 190, 512, 530, 548, 548)
})
