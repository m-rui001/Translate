// =====================================================================
// 图 11.57 —— Tepe Golestan：带有印章印记的陶片，描绘耕作场景
//            （Alibaigi 与 Khosravi 2014：图 4-5）
// 原图：figures/fig_11.57.jpg（795×382）
// 说明：左为陶片照片（灰褐陶片，表面有印章滚压痕，灰阶矢量示意）；
//       右为印记线描：两头有峰/短角的牛（轭连）牵引犁具，后方一人播种
//       （手持种粒，前方成行的种点与小植株），上缘有弧形边线与小圈纹；
//       左下 0–5 cm 比例尺。线描为示意重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 795
#let H = 382
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let clay = rgb("#a89478")
#let clayd = rgb("#6e5e48")
#let clayl = rgb("#c2b096")

#let pl(pts, th: 0.7pt, col: ink, close: false, fill: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: close, ..arr, stroke: (paint: col, thickness: th), fill: fill)
}
#let poly(pts, fill, ..rest) = {
  // 支持 poly(pts, fill) / poly(pts, fill, col) / poly(pts, fill, col, th)
  let col = if rest.pos().len() > 0 { rest.pos().at(0) } else { none }
  let th = if rest.pos().len() > 1 { rest.pos().at(1) } else { 0.7pt }
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if col == none { draw.line(close: true, ..arr, fill: fill, stroke: none) }
  else { draw.line(close: true, ..arr, fill: fill, stroke: (paint: col, thickness: th)) }
}
#let ell(x, y, rx, ry, th: 0.7pt, fill: white) = {
  draw.circle(P(x, y), radius: (rx * L, ry * L), fill: fill, stroke: (paint: ink, thickness: th))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左：陶片照片（灰褐，示意） ====================
  draw.rect(P(8, 8), P(330, 340), fill: rgb("#d9d4c8"), stroke: (paint: rgb("#b0aa9a"), thickness: 0.6pt))
  // 陶片外形（不规则四边形，边缘破口）
  poly(((34, 46), (120, 24), (246, 30), (300, 76), (292, 250), (260, 318), (150, 330), (56, 300), (30, 190)), clay, clayd, 1.0pt)
  // 破口（白）
  poly(((34, 46), (64, 40), (54, 78), (36, 88)), rgb("#d9d4c8"), none)
  poly(((150, 330), (176, 306), (196, 330)), rgb("#d9d4c8"), none)
  // 陶片上的印痕（斜向凹槽，示意）
  for i in range(5) {
    pl(((76 + i * 12, 120 + i * 8), (240 + i * 4, 86 + i * 12)), th: 2.2pt, col: clayd)
  }
  for i in range(6) {
    pl(((80 + i * 22, 200 + calc.rem(i * 7, 20)), (112 + i * 22, 170 + calc.rem(i * 5, 16))), th: 1.8pt, col: clayd)
  }
  // 表面高光与暗斑
  ell(110, 100, 36, 22, th: 0, fill: clayl)
  ell(240, 250, 30, 26, th: 0, fill: clayd)
  // 比例尺（黑条 5 cm）
  draw.rect(P(40, 352), P(120, 358), fill: ink, stroke: none)
  draw.content(P(126, 355), text(size: 6pt)[5 cm], anchor: "west")
  draw.content(P(40, 346), text(size: 6pt)[0], anchor: "center")

  // ==================== 右：印记线描（耕作场景） ====================
  // 上缘弧形边线（卷轴边）
  pl(((352, 46), (430, 26), (540, 18), (650, 26), (740, 46)), th: 1.2pt)
  pl(((360, 58), (440, 40), (540, 32), (646, 40), (734, 58)), th: 0.7pt)
  // 边线内的小圈纹
  for i in range(9) {
    draw.circle(P(420 + i * 38, 44 - calc.rem(i, 2) * 2), radius: 7 * L, stroke: (paint: ink, thickness: 0.8pt))
  }
  // 地面线
  draw.line(P(352, 300), P(760, 300), stroke: (paint: ink, thickness: 1.0pt))

  // 两头牛（朝左），并排（一前一后）
  // 牛 1（左前）
  ell(452, 220, 46, 22, th: 0.9pt)
  // 牛 2（右后）
  ell(556, 214, 46, 22, th: 0.9pt)
  // 牛 1 头颈（朝左）
  pl(((410, 208), (384, 180), (362, 186), (352, 200), (372, 206), (396, 226)), th: 0.9pt, close: true, fill: white)
  // 牛 1 角（短，上弯）
  draw.line(P(378, 180), P(366, 158), stroke: (paint: ink, thickness: 1.3pt))
  draw.line(P(386, 182), P(384, 160), stroke: (paint: ink, thickness: 1.3pt))
  // 牛 1 峰（背部隆起）
  pl(((440, 200), (454, 180), (470, 200)), th: 0.9pt)
  // 牛 1 腿
  for i in range(4) { draw.line(P(424 + i * 20, 238), P(422 + i * 20, 298), stroke: (paint: ink, thickness: 1.4pt)) }
  // 牛 1 尾
  draw.line(P(496, 208), P(510, 240), stroke: (paint: ink, thickness: 1.1pt))
  // 牛 2 头颈（朝左，略低）
  pl(((514, 202), (488, 174), (466, 180), (456, 194), (476, 200), (500, 220)), th: 0.9pt, close: true, fill: white)
  draw.line(P(482, 174), P(470, 152), stroke: (paint: ink, thickness: 1.3pt))
  draw.line(P(490, 176), P(488, 154), stroke: (paint: ink, thickness: 1.3pt))
  pl(((544, 194), (558, 174), (574, 194)), th: 0.9pt)
  for i in range(4) { draw.line(P(528 + i * 20, 232), P(526 + i * 20, 292), stroke: (paint: ink, thickness: 1.4pt)) }
  draw.line(P(600, 202), P(614, 234), stroke: (paint: ink, thickness: 1.1pt))
  // 牛轭（横杆连接两牛）
  draw.line(P(440, 190), P(560, 184), stroke: (paint: ink, thickness: 2.0pt))
  draw.line(P(452, 176), P(452, 206), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(548, 172), P(548, 202), stroke: (paint: ink, thickness: 1.2pt))
  // 犁具（自轭向后（右）延伸，末端犁铧入土）
  draw.line(P(560, 190), P(640, 250), P(676, 286), stroke: (paint: ink, thickness: 1.8pt))
  pl(((660, 278), (690, 290), (682, 304), (662, 292)), th: 0.9pt, close: true, fill: white)
  // 犁把（扶犁者手握）
  draw.line(P(630, 242), P(664, 230), stroke: (paint: ink, thickness: 1.5pt))

  // 扶犁/播种者（右侧，弯腰，戴圆帽）
  ell(700, 176, 13, 15, th: 0.9pt)
  // 帽
  pl(((688, 168), (700, 152), (712, 168)), th: 0.9pt, close: true, fill: white)
  // 躯干（弯腰）
  pl(((690, 190), (712, 190), (730, 248), (700, 252)), th: 0.9pt, close: true, fill: white)
  // 裙
  pl(((696, 248), (716, 248), (728, 288), (690, 290)), th: 0.9pt, close: true, fill: white)
  // 手臂（前伸扶犁）
  draw.line(P(694, 206), P(664, 232), stroke: (paint: ink, thickness: 1.2pt))
  // 另一臂（播种：向下撒种）
  draw.line(P(712, 200), P(746, 232), stroke: (paint: ink, thickness: 1.2pt))
  // 腿
  draw.line(P(702, 288), P(700, 300), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(718, 288), P(722, 300), stroke: (paint: ink, thickness: 1.4pt))

  // 种粒（小点，成行）与幼苗（小植株）
  for i in range(14) {
    draw.circle(P(660 + i * 7, 262 + calc.rem(i * 5, 12)), radius: 2.2 * L, fill: ink, stroke: none)
  }
  draw.circle(P(750, 250), radius: 2.6 * L, fill: ink, stroke: none)
  draw.circle(P(758, 266), radius: 2.6 * L, fill: ink, stroke: none)
  draw.circle(P(752, 282), radius: 2.6 * L, fill: ink, stroke: none)
  // 幼苗（左侧地面上的小植株）
  for (cx, cy) in ((382, 284), (404, 280), (426, 286), (448, 282)) {
    draw.line(P(cx, cy + 14), P(cx, cy - 4), stroke: (paint: ink, thickness: 1.0pt))
    draw.line(P(cx, cy + 2), P(cx - 8, cy - 4), stroke: (paint: ink, thickness: 0.9pt))
    draw.line(P(cx, cy), P(cx + 8, cy - 6), stroke: (paint: ink, thickness: 0.9pt))
  }
  // 比例尺 0–5 cm（右下）
  draw.line(P(640, 344), P(740, 344), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(640, 340), P(640, 348), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(740, 340), P(740, 348), stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(640, 356), text(size: 6pt)[0], anchor: "center")
  draw.content(P(740, 356), text(size: 6pt)[5 cm], anchor: "center")
})
