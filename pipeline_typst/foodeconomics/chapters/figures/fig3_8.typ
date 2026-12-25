// 图 3.8 没有贸易时，需求/供给移动如何改变均衡价格与数量
// 原图 1168×661；按像素坐标绘制左右两幅披萨市场图。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1168
#let H = 661
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 标题与说明 ----
  txt(25, 14, [均衡价格与数量会随市场条件变化], size: fs(24), anchor: "north-west")
  txt(58, 58, [在无贸易市场中，需求移动引起沿供给曲线移动， \ 供给移动引起沿需求曲线移动。], size: fs(22), fill: soft, anchor: "north-west")
  txt(155, 138, [威廉社区的热披萨市场], size: fs(24), weight: "bold", anchor: "north-west")

  // =============== 左：供给移动 ===============
  txt(225, 178, [供给移动], size: fs(22), fill: soft, anchor: "north-west")
  txt(75, 228, [价格 \ (\$/片)], size: fs(22), anchor: "north-west")
  ln((165, 245), (165, 520), col: ink, t: 2.8pt)
  ln((165, 520), (520, 520), col: ink, t: 2.8pt)
  ln((225, 260), (455, 455), col: ink, t: 3.0pt)                       // 需求 D
  ln((270, 485), (455, 275), col: soft, t: 3.0pt)                       // 供给 S
  ln((200, 470), (390, 330), col: soft, t: 3.0pt)                       // S'（更低 MC）
  ln((270, 400), (455, 235), col: soft, t: 3.0pt, dash: (8pt, 6pt))      // S''（更高 MC）
  ln((85, 305), (300, 305), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((85, 335), (320, 335), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((85, 368), (365, 368), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  for x in (300, 320, 365) { ln((x, 330), (x, 520), col: soft, t: 2.0pt, dash: (2pt, 4pt)) }
  for p in ((300, 305 + 42), (320, 335), (365, 300 + 35)) {
    circle(p.at(0), p.at(1), 12, fill: none, stroke: (paint: ink, thickness: 2pt))
  }
  txt(80, 296, [P''], size: fs(22))
  txt(80, 326, [P], size: fs(22))
  txt(80, 360, [P'], size: fs(22))
  txt(288, 536, [Q''], size: fs(22))
  txt(312, 536, [Q], size: fs(22))
  txt(356, 536, [Q'], size: fs(22))
  txt(405, 478, [S''（较高 MC）], size: fs(22), anchor: "north-west")
  txt(405, 500, [S], size: fs(22), anchor: "north-west")
  txt(405, 522, [S'（较低 MC）], size: fs(22), anchor: "north-west")

  // =============== 右：需求移动 ===============
  txt(785, 178, [需求移动], size: fs(22), fill: soft, anchor: "north-west")
  txt(610, 228, [价格 \ (\$/片)], size: fs(22), anchor: "north-west")
  ln((700, 245), (700, 520), col: ink, t: 2.8pt)
  ln((700, 520), (1000, 520), col: ink, t: 2.8pt)
  ln((750, 455), (900, 265), col: soft, t: 3.0pt)                       // 供给 S
  ln((765, 275), (970, 455), col: ink, t: 3.0pt)                        // 需求 D
  ln((690, 245), (900, 360), col: soft, t: 3.0pt, dash: (8pt, 6pt))      // D''（更高 WTP）
  ln((750, 390), (1000, 505), col: soft, t: 3.0pt, dash: (8pt, 6pt))     // D'（更低 WTP）
  ln((635, 300), (880, 300), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((635, 335), (850, 335), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  ln((635, 370), (820, 370), col: ink, t: 2.0pt, dash: (2pt, 4pt))
  for x in (820, 850, 880) { ln((x, 310), (x, 520), col: soft, t: 2.0pt, dash: (2pt, 4pt)) }
  for p in ((880, 300), (850, 335), (820, 370)) {
    circle(p.at(0), p.at(1), 12, fill: none, stroke: (paint: ink, thickness: 2pt))
  }
  txt(630, 291, [P''], size: fs(22))
  txt(630, 326, [P], size: fs(22))
  txt(630, 362, [P'], size: fs(22))
  txt(808, 536, [Q'], size: fs(22))
  txt(843, 536, [Q], size: fs(22))
  txt(872, 536, [Q''], size: fs(22))
  txt(925, 405, [D''（较高 WTP）], size: fs(22), anchor: "north-west")
  txt(925, 435, [D], size: fs(22), anchor: "north-west")
  txt(925, 465, [D'（较低 WTP）], size: fs(22), anchor: "north-west")
})
