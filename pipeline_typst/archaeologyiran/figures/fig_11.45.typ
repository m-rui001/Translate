// =====================================================================
// 图 11.45 —— Gohar Tappe：马雕像（Piller 与 Mahfroozi 2009：图 25）
// 原图：figures/fig_11.45.jpg（735×381）
// 说明：左侧为马雕像的线描图（侧视、正视、后视及局部：头、颈、腿、尾），
//       右侧为陶马（红褐色陶）照片（灰褐色矢量示意），附 0–5 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 735
#let H = 381
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let clay = rgb("#b08a6a")
#let clayd = rgb("#7a5a40")
#let clayl = rgb("#caa888")

#let pl(pts, th: 0.8pt, col: ink, close: false, fill: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: close, ..arr, stroke: (paint: col, thickness: th), fill: fill)
}
#let poly(pts, fill, col: none, th: 0.8pt) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if col == none { draw.line(close: true, ..arr, fill: fill, stroke: none) }
  else { draw.line(close: true, ..arr, fill: fill, stroke: (paint: col, thickness: th)) }
}
#let ell(x, y, rx, ry, th: 0.8pt, fill: white, col: ink) = {
  draw.circle(P(x, y), radius: (rx * L, ry * L), fill: fill, stroke: (paint: col, thickness: th))
}
// 线描陶马（侧视，朝右）
#let horse(x, y, s: 1, thick: 0.8pt, fill: white) = {
  // 躯干
  ell(x, y, 52 * s, 24 * s, th: thick, fill: fill)
  // 颈与头（右上）
  pl(((x + 38 * s, y - 10 * s), (x + 62 * s, y - 66 * s), (x + 88 * s, y - 62 * s), (x + 96 * s, y - 46 * s), (x + 74 * s, y - 40 * s), (x + 58 * s, y - 2 * s)), th: thick, close: true, fill: fill)
  // 耳
  pl(((x + 66 * s, y - 64 * s), (x + 62 * s, y - 84 * s), (x + 74 * s, y - 70 * s)), th: thick, close: true, fill: fill)
  // 鬃毛（齿状）
  for i in range(5) {
    pl(((x + 44 * s + i * 4 * s, y - 18 * s - i * 9 * s), (x + 36 * s + i * 4 * s, y - 26 * s - i * 9 * s), (x + 46 * s + i * 4 * s, y - 26 * s - i * 9 * s)), th: 0.6pt, close: true, fill: ink)
  }
  // 眼
  draw.circle(P(x + 82 * s, y - 56 * s), radius: 2.2 * s * L, fill: ink, stroke: none)
  // 四腿（柱状，略张）
  pl(((x - 38 * s, y + 12 * s), (x - 34 * s, y + 76 * s), (x - 22 * s, y + 80 * s), (x - 18 * s, y + 18 * s)), th: thick, close: true, fill: fill)
  pl(((x - 14 * s, y + 20 * s), (x - 10 * s, y + 82 * s), (x + 2 * s, y + 82 * s), (x + 4 * s, y + 18 * s)), th: thick, close: true, fill: fill)
  pl(((x + 18 * s, y + 16 * s), (x + 22 * s, y + 78 * s), (x + 34 * s, y + 78 * s), (x + 36 * s, y + 12 * s)), th: thick, close: true, fill: fill)
  pl(((x + 40 * s, y + 8 * s), (x + 46 * s, y + 70 * s), (x + 58 * s, y + 70 * s), (x + 56 * s, y + 4 * s)), th: thick, close: true, fill: fill)
  // 尾（下垂）
  pl(((x - 52 * s, y - 6 * s), (x - 74 * s, y + 4 * s), (x - 78 * s, y + 40 * s), (x - 68 * s, y + 58 * s), (x - 62 * s, y + 30 * s), (x - 56 * s, y + 8 * s)), th: thick, close: true, fill: fill)
  // 胸带/鞍纹
  draw.line(P(x - 6 * s, y - 20 * s), P(x - 6 * s, y + 22 * s), stroke: (paint: ink, thickness: 0.6pt))
  draw.line(P(x + 8 * s, y - 20 * s), P(x + 8 * s, y + 22 * s), stroke: (paint: ink, thickness: 0.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左侧：线描（4 幅） ====================
  // 1) 侧视
  horse(96, 176, s: 1.0)
  // 2) 正视（头、胸、双腿）
  ell(214, 214, 26, 34, th: 0.8pt)
  pl(((190, 196), (194, 150), (204, 140), (224, 140), (234, 150), (238, 196)), th: 0.8pt, close: true, fill: white)
  ell(214, 128, 20, 22, th: 0.8pt)
  // 耳
  pl(((198, 112), (194, 86), (206, 102)), th: 0.8pt, close: true, fill: white)
  pl(((230, 112), (234, 86), (222, 102)), th: 0.8pt, close: true, fill: white)
  // 眼与口
  draw.circle(P(206, 126), radius: 2.2 * L, fill: ink, stroke: none)
  draw.circle(P(222, 126), radius: 2.2 * L, fill: ink, stroke: none)
  draw.line(P(208, 138), P(220, 138), stroke: (paint: ink, thickness: 0.7pt))
  // 双腿
  pl(((194, 246), (192, 330), (204, 332), (208, 246)), th: 0.8pt, close: true, fill: white)
  pl(((220, 246), (222, 332), (234, 330), (232, 246)), th: 0.8pt, close: true, fill: white)
  // 3) 后视（臀、尾、双腿）
  ell(318, 200, 28, 32, th: 0.8pt)
  pl(((306, 184), (304, 238), (310, 300), (324, 300), (330, 238), (328, 184)), th: 0.8pt, close: true, fill: white)
  pl(((292, 224), (288, 330), (300, 332), (306, 230)), th: 0.8pt, close: true, fill: white)
  pl(((334, 226), (338, 332), (348, 330), (342, 226)), th: 0.8pt, close: true, fill: white)
  // 4) 局部：马头侧视
  ell(410, 150, 30, 20, th: 0.8pt)
  pl(((388, 138), (378, 92), (386, 84), (402, 120), (420, 132)), th: 0.8pt, close: true, fill: white)
  // 局部：腿
  pl(((384, 220), (380, 330), (396, 332), (402, 220)), th: 0.8pt, close: true, fill: white)
  // 局部：尾
  pl(((450, 200), (446, 250), (454, 300), (468, 298), (460, 250), (464, 204)), th: 0.8pt, close: true, fill: white)

  // ==================== 右侧：陶马照片（灰褐矢量示意） ====================
  draw.rect(P(500, 10), P(730, 360), fill: rgb("#e9e2d6"), stroke: (paint: rgb("#b8b0a0"), thickness: 0.6pt))
  // 陶马（填色 body）
  horse(590, 200, s: 1.25, thick: 1.0pt, fill: clay)
  // 高光与暗部
  ell(590, 208, 34, 12, th: 0.6pt, fill: clayl, col: clay)
  poly(((596, 160), (618, 190), (610, 222), (590, 230)), clayd)
  // 眼部/口鼻暗色
  draw.circle(P(664, 130), radius: 3 * L, fill: clayd, stroke: none)
  // 鬃毛暗色
  for i in range(5) {
    pl(((588 - i * 2, 150 - i * 8), (600 - i * 2, 140 - i * 8), (604 - i * 2, 152 - i * 8)), th: 0.8pt, close: true, fill: clayd)
  }
  // 比例尺 0–5 cm
  draw.line(P(540, 340), P(620, 340), stroke: (paint: ink, thickness: 1.0pt))
  for i in range(6) { draw.line(P(540 + i * 16, 336), P(540 + i * 16, 344), stroke: (paint: ink, thickness: 0.6pt)) }
  draw.content(P(540, 330), text(size: 6pt)[0], anchor: "center")
  draw.content(P(636, 330), text(size: 6pt)[5 cm], anchor: "center")
})
