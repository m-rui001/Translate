// =====================================================================
// 图 5.27 —— (a) 管件旋转成形/模具结构；(b) 模具径向运动波形；
//             (c) 压电环组件实物（灰度示意近似）
// 原图：figures/fig05-27.png（889×454）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 889
#let H = 454
#let wcm = 13.5
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7pt, anchor: "center", fill: black, rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let arrow2(a, b, t: 1.4pt, paint: black) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint),
  mark: (start: "stealth", end: "stealth", fill: paint, scale: 0.48),
)
#let arr(a, b, t: 1.4pt, paint: black) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint),
  mark: (end: "stealth", fill: paint, scale: 0.45),
)
#let ln(a, b, t: 0.7pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 三维结构示意 ============
  // 上模：顶面（浅灰）与前面（深灰）
  draw.line(P(118, 46), P(310, 22), P(370, 120), P(178, 146), close: true, fill: rgb("#f2f2f2"), stroke: st(0.9pt, black))
  draw.line(P(118, 46), P(178, 146), P(178, 232), P(118, 132), close: true, fill: rgb("#b0b0b0"), stroke: st(0.9pt, black))
  draw.line(P(178, 146), P(370, 120), P(370, 206), P(178, 232), close: true, fill: rgb("#7d7d7d"), stroke: st(0.9pt, black))
  // 下模：顶面（浅灰）、前面（中灰）、左面（深灰）
  draw.line(P(120, 258), P(310, 240), P(390, 380), P(190, 398), close: true, fill: rgb("#f2f2f2"), stroke: st(0.9pt, black))
  draw.line(P(120, 258), P(190, 398), P(190, 432), P(120, 292), close: true, fill: rgb("#7d7d7d"), stroke: st(0.9pt, black))
  draw.line(P(190, 398), P(390, 380), P(390, 414), P(190, 432), close: true, fill: rgb("#9a9a9a"), stroke: st(0.9pt, black))

  // 金属管（圆柱，带椭圆端面）
  draw.line(P(160, 196), P(395, 178), P(412, 190), P(412, 268), P(395, 280), P(160, 290), close: true,
    fill: rgb("#eeeeee"), stroke: st(0.9pt, black))
  draw.circle(P(160, 243), radius: (14 * u, 48 * u), fill: rgb("#dcdcdc"), stroke: st(0.9pt, black))
  draw.circle(P(160, 243), radius: (9 * u, 34 * u), fill: rgb("#eeeeee"), stroke: st(0.6pt, black))
  // 管上的压电环与端盖（多个环带）
  for (rx, rw) in ((245, 14), (268, 8), (292, 8), (330, 10), (352, 10)) {
    draw.line(P(rx, 190), P(rx + rw, 189), P(rx + rw, 280), P(rx, 281), close: true,
      fill: rgb("#b8b8b8"), stroke: st(0.6pt, rgb("#444444")))
  }
  draw.line(P(240, 190), P(255, 190), P(255, 281), P(240, 281), close: true, fill: rgb("#e8e8e8"), stroke: st(0.7pt, black))
  draw.line(P(340, 188), P(372, 186), P(372, 276), P(340, 278), close: true, fill: rgb("#cfcfcf"), stroke: st(0.7pt, black))

  // 运动箭头
  arrow2((148, 105), (148, 168), t: 5pt)
  arrow2((140, 230), (172, 219), t: 4pt)
  arrow2((155, 300), (155, 362), t: 5pt)
  // 旋转弯箭头
  draw.line(P(384, 180), P(394, 198), P(398, 224), P(394, 250), stroke: st(1.6pt, black))
  draw.line(P(394, 250), P(382, 260), stroke: st(1.6pt, black), mark: (end: "stealth", fill: black, scale: 0.5))

  // 引线标注
  ln((92, 66), (150, 120), t: 0.7pt)
  txt(72, 58, [模具], size: 10pt)
  ln((468, 108), (400, 196), t: 0.7pt)
  txt(492, 98, [金属管], size: 10pt)
  ln((466, 322), (350, 270), t: 0.7pt)
  txt(486, 330, [压电环], size: 10pt)
  ln((380, 412), (300, 300), t: 0.7pt)
  txt(405, 420, [端盖], size: 10pt)
  ln((350, 242), (398, 268), t: 0.6pt)
  txt(392, 268, [……方向], size: 10pt, anchor: "west")
  txt(402, 296, [工件旋转], size: 10pt, anchor: "west")
  ln((112, 404), (130, 372), t: 0.7pt)
  txt(54, 412, [……方向], size: 10pt, anchor: "west")
  txt(54, 438, [模具运动], size: 10pt, anchor: "west")
  txt(205, 444, [(a)], size: 11pt)

  // ============ (b) 径向运动波形 ============
  // 坐标轴
  ln((642, 190), (812, 190), t: 1.1pt)
  ln((642, 190), (642, 12), t: 1.1pt)
  draw.line(P(806, 190), P(812, 190), stroke: st(1.6pt, black), mark: (end: "stealth", fill: black, scale: 0.55))
  draw.line(P(642, 16), P(642, 10), stroke: st(1.6pt, black), mark: (end: "stealth", fill: black, scale: 0.55))
  txt(635, 96, [模具径向运动], size: 10.5pt, rot: 270deg)
  txt(742, 218, [时间], size: 10.5pt)
  // 衰减振荡波形（自左向右）
  let pts = ()
  for i in range(0, 150) {
    let x = 650 + i * 1.0
    let ph = i / 11.0
    let decay = calc.exp(-i / 105.0)
    let y = 108 - (calc.abs(40 * decay * calc.sin(ph * 2 * calc.pi)) + 8 * decay)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: st(0.8pt, black))
  txt(683, 252, [(b)], size: 11pt)

  // ============ (c) 压电环组件照片（灰度示意）============
  draw.rect(P(680, 292), P(842, 420), fill: rgb("#9a9a9a"), stroke: none)
  // 金属带（左、中、右三段）
  draw.rect(P(680, 300), P(710, 412), fill: rgb("#c8c8c8"), stroke: none)
  draw.rect(P(759, 296), P(806, 416), fill: rgb("#e0e0e0"), stroke: st(0.6pt, rgb("#555555")))
  draw.rect(P(806, 300), P(842, 412), fill: rgb("#b0b0b0"), stroke: none)
  // 阴影过渡
  for i in range(10) {
    let x = 712 + i * 4
    draw.rect(P(x, 300), P(x + 4, 412), fill: rgb(int(150 + i * 6), int(150 + i * 6), int(150 + i * 6)), stroke: none)
  }
  for i in range(8) {
    let x = 810 + i * 4
    draw.rect(P(x, 300), P(x + 4, 412), fill: rgb(int(180 - i * 8), int(180 - i * 8), int(180 - i * 8)), stroke: none)
  }
  // 比例尺
  draw.line(P(682, 424), P(712, 424), stroke: st(1pt, black))
  draw.line(P(682, 419), P(682, 429), stroke: st(1pt, black))
  draw.line(P(712, 419), P(712, 429), stroke: st(1pt, black))
  txt(712, 444, [10 mm], size: 10.5pt)
  txt(680, 448, [(c)], size: 11pt)
})
