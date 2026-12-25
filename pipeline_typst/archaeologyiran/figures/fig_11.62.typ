// =====================================================================
// 图 11.62 —— Baba Jilan：带有阿胡拉·马自达（Ahura Mazda）图像的青铜戒指
//            （Hasanpur 等人，2015：第 6 页）
// 原图：figures/fig_11.62.jpg（295×382）
// 说明：上左为印章面线描（椭圆形印面：带翼的阿胡拉·马自达立像，持环）；
//       上右为印面照片（灰绿青铜，矢量示意）；
//       下左为指环线描轮廓（侧面观，附 0–0.5–1 Cm 比例尺）；
//       下右为指环照片（灰绿青铜指环，附 1 cm 比例尺）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 295
#let H = 382
#let u = 8.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 8.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let pat = rgb("#8a9a80")
#let patd = rgb("#56604c")
#let patl = rgb("#aeb8a2")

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
#let ell(x, y, rx, ry, th: 0.7pt, fill: white, col: ink) = {
  draw.circle(P(x, y), radius: (rx * L, ry * L), fill: fill, stroke: (paint: col, thickness: th))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 上左：印面线描（椭圆印面 + 带翼立像） ====================
  // 印面椭圆（略倾斜）
  draw.circle(P(78, 96), radius: (62 * L, 80 * L), fill: white, stroke: (paint: ink, thickness: 1.0pt))
  draw.circle(P(78, 96), radius: (56 * L, 74 * L), fill: none, stroke: (paint: ink, thickness: 0.5pt))
  // 带翼的阿胡拉·马自达（中央立像：冠、躯干、双翼、裙、腿）
  // 冠（双角/羽冠）
  pl(((70, 52), (62, 30), (72, 22), (78, 34), (84, 22), (94, 30), (86, 52)), th: 0.8pt, close: true, fill: white)
  // 头
  ell(78, 62, 8, 10)
  // 须
  pl(((80, 64), (88, 66), (88, 76), (80, 76)), th: 0.6pt, close: true, fill: ink)
  // 躯干
  pl(((68, 74), (88, 74), (92, 118), (64, 118)), th: 0.8pt, close: true, fill: white)
  // 双翼（左右展开，羽纹）
  for side in (-1, 1) {
    pl(((78 + side * 8, 78), (78 + side * 44, 58), (78 + side * 52, 78), (78 + side * 44, 100), (78 + side * 12, 96)), th: 0.8pt, close: true, fill: white)
    for i in range(4) {
      draw.line(P(78 + side * (14 + i * 9), 76 + i * 4), P(78 + side * (20 + i * 9), 94 + i * 2), stroke: (paint: ink, thickness: 0.5pt))
    }
  }
  // 持环的手臂（左侧平举持环）
  draw.line(P(66, 84), P(42, 76), stroke: (paint: ink, thickness: 1.1pt))
  draw.circle(P(36, 72), radius: 7 * L, stroke: (paint: ink, thickness: 0.9pt))
  // 腰带
  draw.line(P(66, 100), P(90, 100), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(66, 104), P(90, 104), stroke: (paint: ink, thickness: 0.8pt))
  // 裙（长条纹）
  pl(((64, 118), (92, 118), (104, 164), (56, 164)), th: 0.8pt, close: true, fill: white)
  for i in range(5) { draw.line(P(68 + i * 6, 122), P(64 + i * 8, 162), stroke: (paint: ink, thickness: 0.5pt)) }
  // 双腿（向两侧迈开）
  pl(((58, 164), (44, 172), (40, 164), (52, 158)), th: 0.8pt, close: true, fill: white)
  pl(((98, 164), (116, 172), (120, 164), (106, 158)), th: 0.8pt, close: true, fill: white)

  // ==================== 上右：印面照片（灰绿青铜） ====================
  draw.rect(P(150, 14), P(280, 186), fill: rgb("#e6e6de"), stroke: (paint: rgb("#b8b8aa"), thickness: 0.6pt))
  draw.circle(P(216, 100), radius: (54 * L, 70 * L), fill: pat, stroke: (paint: patd, thickness: 1.0pt))
  // 浮雕（浅色）：翼 + 立像
  for side in (-1, 1) {
    poly(((216 + side * 6, 86), (216 + side * 38, 68), (216 + side * 46, 86), (216 + side * 36, 106), (216 + side * 10, 102)), patl, patd, 0.6pt)
  }
  ell(216, 82, 8, 10, th: 0.6pt, fill: patl)
  poly(((208, 96), (224, 96), (236, 148), (200, 148)), patl, patd, 0.6pt)
  poly(((204, 148), (232, 148), (240, 164), (198, 164)), patl, patd, 0.6pt)
  // 高光/暗斑
  draw.circle(P(190, 60), radius: 10 * L, fill: patd, stroke: none)
  draw.circle(P(246, 140), radius: 8 * L, fill: patd, stroke: none)

  // ==================== 下左：指环线描轮廓 ====================
  // 指环（侧面：圆环 + 上方椭圆形戒面）
  draw.circle(P(80, 292), radius: 42 * L, stroke: (paint: ink, thickness: 1.6pt))
  draw.circle(P(80, 292), radius: 34 * L, stroke: (paint: ink, thickness: 0.8pt))
  // 戒面（上方椭圆，与戒环相接）
  ell(80, 236, 20, 14, th: 1.2pt)
  ell(80, 236, 14, 9, th: 0.7pt)
  // 戒面内简化纹（翼形）
  for side in (-1, 1) {
    pl(((80 + side * 3, 236), (80 + side * 12, 230), (80 + side * 14, 238), (80 + side * 4, 241)), th: 0.6pt, close: true)
  }
  // 比例尺 0–0.5–1 Cm
  draw.line(P(24, 352), P(124, 352), stroke: (paint: ink, thickness: 1.0pt))
  for i in range(3) { draw.line(P(24 + i * 50, 348), P(24 + i * 50, 356), stroke: (paint: ink, thickness: 0.8pt)) }
  draw.content(P(24, 342), text(size: 6pt)[0], anchor: "center")
  draw.content(P(74, 342), text(size: 6pt)[0.5], anchor: "center")
  draw.content(P(124, 342), text(size: 6pt)[1 Cm], anchor: "center")

  // ==================== 下右：指环照片（青铜指环，1 cm 比例尺） ====================
  draw.rect(P(160, 210), P(284, 346), fill: rgb("#e6e6de"), stroke: (paint: rgb("#b8b8aa"), thickness: 0.6pt))
  // 指环（椭圆环，斜置）
  draw.circle(P(222, 280), radius: (34 * L, 40 * L), stroke: (paint: patd, thickness: 7pt), fill: none)
  draw.circle(P(222, 280), radius: (34 * L, 40 * L), stroke: (paint: pat, thickness: 4pt), fill: none)
  // 戒面（上方）
  ell(222, 236, 18, 12, th: 1.0pt, fill: pat)
  ell(222, 236, 12, 7, th: 0.7pt, fill: patl)
  // 高光
  draw.line(P(196, 268), P(200, 252), stroke: (paint: patl, thickness: 2pt))
  // 1 cm 比例尺（黑色短条）
  draw.rect(P(230, 328), P(276, 334), fill: ink, stroke: none)
  draw.content(P(218, 331), text(size: 5.6pt)[1cm], anchor: "east")
})
