// =====================================================================
// 图 11.34 —— Kani Koter：坟墓中的青铜腰带（Amelirad 与 Azizi 2021：图 13）
// 原图：figures/fig_11.34.jpg（554×389）
// 说明：上排为腰带残片照片（灰绿青铜片，表面饰线圈与奔马）；中间长条为
//       腰带展开线描：两列奔马（朝右）与圆形花饰牌交替排列；下方为花饰牌
//       与单匹奔马细部图。照片为简化矢量示意，纹饰以线描重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 554
#let H = 389
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let pat = rgb("#7f8a6e")
#let patd = rgb("#55604a")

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
// 奔马（侧面朝右）：cx, cy 为躯干中心，s 尺度（尾巴上扬、四腿伸展）
#let horse(cx, cy, s: 1, face: 1) = {
  ell(cx, cy, 34 * s, 13 * s, th: 0.8pt)
  // 颈与头（右上）
  pl(((cx + face * 26 * s, cy - 6 * s), (cx + face * 44 * s, cy - 34 * s), (cx + face * 58 * s, cy - 30 * s), (cx + face * 62 * s, cy - 20 * s), (cx + face * 48 * s, cy - 18 * s), (cx + face * 38 * s, cy - 2 * s)), th: 0.8pt, close: true, fill: white)
  // 鬃毛（短斜线）
  for i in range(4) { draw.line(P(cx + face * (28 + i * 5) * s, cy - 8 * s - i * 5 * s), P(cx + face * (22 + i * 5) * s, cy - 15 * s - i * 5 * s), stroke: (paint: ink, thickness: 0.7pt)) }
  // 四腿（奔跃：前后伸展）
  draw.line(P(cx - face * 24 * s, cy + 8 * s), P(cx - face * 48 * s, cy + 20 * s), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(cx - face * 20 * s, cy + 8 * s), P(cx - face * 38 * s, cy + 34 * s), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(cx + face * 20 * s, cy + 8 * s), P(cx + face * 46 * s, cy + 16 * s), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(cx + face * 16 * s, cy + 8 * s), P(cx + face * 30 * s, cy + 34 * s), stroke: (paint: ink, thickness: 1.4pt))
  // 尾（上扬）
  pl(((cx - face * 32 * s, cy - 4 * s), (cx - face * 46 * s, cy - 22 * s), (cx - face * 40 * s, cy - 30 * s)), th: 1.0pt)
  // 鞍/胸带
  draw.line(P(cx - face * 4 * s, cy - 12 * s), P(cx - face * 4 * s, cy + 12 * s), stroke: (paint: ink, thickness: 0.8pt))
}
// 花饰牌（圆形，放射花瓣 + 中心圆）
#let rosette(cx, cy, r: 16, n: 10) = {
  draw.circle(P(cx, cy), radius: r * L, stroke: (paint: ink, thickness: 0.9pt))
  draw.circle(P(cx, cy), radius: (r * 0.62) * L, stroke: (paint: ink, thickness: 0.6pt))
  draw.circle(P(cx, cy), radius: (r * 0.24) * L, stroke: (paint: ink, thickness: 0.7pt))
  for i in range(n) {
    let a = 2 * calc.pi * i / n
    draw.line(P(cx + r * 0.24 * calc.cos(a), cy + r * 0.24 * calc.sin(a)), P(cx + r * 0.98 * calc.cos(a), cy + r * 0.98 * calc.sin(a)), stroke: (paint: ink, thickness: 0.5pt))
  }
}
// 残片照片（灰绿底 + 线纹）
#let piece(x0, y0, x1, y1, n: 4) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: pat, stroke: (paint: patd, thickness: 0.7pt))
  for i in range(n) {
    let cx = x0 + (x1 - x0) * (i + 0.5) / n
    draw.circle(P(cx, (y0 + y1) / 2), radius: 9 * L, stroke: (paint: patd, thickness: 0.8pt))
    for j in range(6) { draw.line(P(cx, (y0 + y1) / 2), P(cx + 8 * calc.cos(j * 1.05), (y0 + y1) / 2 + 8 * calc.sin(j * 1.05)), stroke: (paint: patd, thickness: 0.6pt)) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 上排：残片照片（6 件） ====================
  piece(6, 8, 120, 62, n: 3)
  piece(130, 8, 250, 62, n: 3)
  piece(260, 8, 390, 62, n: 3)
  piece(400, 8, 548, 62, n: 4)
  piece(6, 70, 130, 122, n: 3)
  piece(140, 70, 260, 122, n: 3)
  piece(270, 70, 400, 122, n: 3)
  piece(410, 70, 548, 122, n: 4)

  // ==================== 中：腰带展开线描 ====================
  // 上下边框线
  draw.line(P(6, 150), P(548, 150), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(6, 260), P(548, 260), stroke: (paint: ink, thickness: 1.0pt))
  // 两列奔马与花饰牌交替（上列朝右，下列朝左）
  for i in range(6) {
    let x = 40 + i * 88
    horse(x, 190, s: 0.9, face: 1)
    rosette(x + 44, 190, r: 13, n: 10)
  }
  for i in range(6) {
    let x = 40 + i * 88
    horse(x + 44, 232, s: 0.9, face: -1)
    rosette(x, 232, r: 13, n: 10)
  }

  // ==================== 下：细部（花饰牌与单匹奔马） ====================
  // 左：花饰牌
  rosette(50, 316, r: 30, n: 12)
  // 中：单匹奔马（朝右）
  horse(160, 316, s: 1.3, face: 1)
  // 右：单匹奔马（朝左）与花饰
  horse(360, 316, s: 1.3, face: -1)
  rosette(456, 316, r: 26, n: 12)
  // 额外小件：马首/尾残片
  pl(((500, 290), (526, 280), (538, 300), (524, 330), (500, 326)), th: 0.8pt)
  // 比例尺（5 cm）
  draw.line(P(60, 368), P(160, 368), stroke: (paint: ink, thickness: 1.0pt))
  for i in range(6) { draw.line(P(60 + i * 20, 364), P(60 + i * 20, 372), stroke: (paint: ink, thickness: 0.6pt)) }
  draw.content(P(60, 358), text(size: 5.6pt)[0], anchor: "center")
  draw.content(P(176, 358), text(size: 5.6pt)[5 cm], anchor: "center")
})
