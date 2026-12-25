// =====================================================================
// 图 11.61 —— Luristan：精选出土青铜器（Overlaet 2013：图 1）
// 原图：figures/fig_11.61.jpg（542×382）
// 说明：编号 1–7 的青铜器线描：1 兽首/管銎斧（或饰件）、2 锛/斧、
//       3 弓形器/牌饰、4 短剑（带柄）、5–7 长针/饰杆与末端饰（双螺旋、
//       圆盘、鸟首）；左下 0–5–10 cm 比例尺与 "1"–"7" 标号。
//       器物为简化轮廓示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 542
#let H = 382
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let grey = rgb("#c9c9c9")

#let pl(pts, th: 0.9pt, col: ink, close: false, fill: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: close, ..arr, stroke: (paint: col, thickness: th), fill: fill)
}
#let poly(pts, fill, ..rest) = {
  let col = if rest.pos().len() > 0 { rest.pos().at(0) } else { none }
  let th = if rest.pos().len() > 1 { rest.pos().at(1) } else { 0.7pt }
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if col == none { draw.line(close: true, ..arr, fill: fill, stroke: none) }
  else { draw.line(close: true, ..arr, fill: fill, stroke: (paint: col, thickness: th)) }
}
#let ell(x, y, rx, ry, th: 0.9pt, fill: white) = {
  draw.circle(P(x, y), radius: (rx * L, ry * L), fill: fill, stroke: (paint: ink, thickness: th))
}
#let num(x, y, s) = { draw.content(P(x, y), text(size: 9pt, weight: "bold")[#s], anchor: "center") }
// 斜线排线（器物表面阴影）
#let hatch(x0, y0, x1, y1, step: 4) = {
  let n = int(((x1 - x0) + (y1 - y0)) / step)
  for i in range(n) {
    let t = i * step
    let xa = x0 + calc.max(0, t - (y1 - y0))
    let xb = x0 + calc.min(t, x1 - x0)
    let ya = y0 + calc.max(0, t - (x1 - x0))
    let yb = y0 + calc.min(t, y1 - y0)
    draw.line(P(xa, yb), P(xb, ya), stroke: (paint: ink, thickness: 0.5pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 1：管銎饰件/斧（斜置，两端兽首） ====================
  // 管身（斜向长管，中央有孔）
  poly(((48, 150), (72, 132), (190, 70), (206, 84), (82, 148), (62, 166)), white, ink, 1.0pt)
  // 管口
  ell(60, 152, 12, 9)
  ell(196, 78, 12, 9)
  // 管身纹饰（横带 + 斜线）
  for i in range(4) {
    draw.line(P(74 + i * 30, 132 - i * 16), P(84 + i * 30, 148 - i * 16), stroke: (paint: ink, thickness: 0.8pt))
  }
  hatch(90, 110, 170, 144, step: 5)
  // 两端伸出的尖/饰
  poly(((30, 128), (56, 128), (50, 142), (34, 146)), white, ink, 0.9pt)
  poly(((206, 50), (232, 54), (220, 70), (206, 84)), white, ink, 0.9pt)
  num(22, 168, "1")

  // ==================== 2：锛/斧（侧视，带柄孔） ====================
  // 斧身（梯形，刃向下）
  poly(((256, 76), (330, 70), (338, 92), (336, 110), (262, 112)), white, ink, 1.0pt)
  // 柄孔（椭圆）
  ell(316, 94, 10, 8)
  // 刃部延长（斜）
  poly(((256, 76), (252, 110), (262, 112)), white, ink, 0.9pt)
  // 表面纹（横带）
  draw.line(P(262, 90), P(310, 86), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(262, 100), P(310, 96), stroke: (paint: ink, thickness: 0.8pt))
  num(248, 124, "2")

  // ==================== 3：弓形牌饰（弧形，两端卷） ====================
  // 弧形带
  for i in range(2) {
    let pts = ()
    for k in range(21) {
      let t = k / 20
      let a = calc.pi * (0.12 + t * 0.76)
      pts.push((392 + 76 * calc.cos(a), 28 + 88 * calc.sin(a) + i * 7))
    }
    pl(pts, th: 1.0pt)
  }
  // 两端卷曲
  draw.circle(P(410, 110), radius: 11 * L, stroke: (paint: ink, thickness: 0.9pt))
  draw.circle(P(462, 116), radius: 11 * L, stroke: (paint: ink, thickness: 0.9pt))
  draw.circle(P(410, 110), radius: 4 * L, stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(462, 116), radius: 4 * L, stroke: (paint: ink, thickness: 0.7pt))
  // 带面纹饰（斜线）
  hatch(400, 70, 470, 110, step: 5)
  num(392, 126, "3")

  // ==================== 4：短剑（带柄，斜置） ====================
  // 剑身（左端为尖，右端接柄）
  poly(((20, 220), (130, 206), (134, 222), (28, 240)), white, ink, 1.0pt)
  // 血槽线
  draw.line(P(36, 228), P(122, 214), stroke: (paint: ink, thickness: 0.7pt))
  // 护手（八字形）
  poly(((130, 194), (146, 190), (152, 210), (154, 234), (140, 236), (136, 214)), white, ink, 1.0pt)
  // 柄（带卷曲首）
  poly(((150, 200), (196, 196), (198, 218), (152, 222)), white, ink, 1.0pt)
  // 柄纹（斜线）
  for i in range(4) { draw.line(P(156 + i * 10, 200), P(160 + i * 10, 220), stroke: (paint: ink, thickness: 0.7pt)) }
  // 柄首（卷曲成双环）
  draw.circle(P(206, 198), radius: 9 * L, stroke: (paint: ink, thickness: 1.0pt))
  draw.circle(P(206, 218), radius: 9 * L, stroke: (paint: ink, thickness: 1.0pt))
  draw.circle(P(206, 198), radius: 3.5 * L, stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(206, 218), radius: 3.5 * L, stroke: (paint: ink, thickness: 0.7pt))
  num(20, 254, "4")

  // ==================== 5–7：长针/饰杆（竖立，带末端饰） ====================
  // 5：长针（双螺旋首）
  draw.line(P(260, 160), P(266, 330), stroke: (paint: ink, thickness: 1.6pt))
  // 双螺旋
  for k in range(2) {
    let pts = ()
    for i in range(36) {
      let a = i * 0.45
      let r = 3 + i * 0.35
      pts.push((254 + k * 8 + r * calc.cos(a), 140 - i * 0.9 + r * calc.sin(a)))
    }
    pl(pts, th: 1.0pt)
  }
  // 针尾小圆球
  draw.circle(P(267, 334), radius: 5 * L, stroke: (paint: ink, thickness: 1.0pt))
  num(244, 352, "5")
  // 6：饰杆（圆盘首）
  draw.line(P(330, 140), P(334, 330), stroke: (paint: ink, thickness: 1.6pt))
  draw.circle(P(330, 128), radius: 14 * L, stroke: (paint: ink, thickness: 1.2pt))
  draw.circle(P(330, 128), radius: 5 * L, stroke: (paint: ink, thickness: 0.9pt))
  // 盘下小环
  draw.circle(P(330, 152), radius: 6 * L, stroke: (paint: ink, thickness: 0.9pt))
  num(314, 352, "6")
  // 7：饰杆（鸟首/兽首形）
  poly(((382, 130), (396, 122), (410, 132), (414, 148), (404, 156), (392, 152), (388, 142)), white, ink, 1.0pt)
  // 喙
  poly(((410, 132), (438, 128), (422, 140)), white, ink, 0.9pt)
  // 眼
  draw.circle(P(398, 138), radius: 2.6 * L, fill: ink, stroke: none)
  draw.line(P(396, 156), P(396, 330), stroke: (paint: ink, thickness: 1.6pt))
  draw.circle(P(396, 334), radius: 5 * L, stroke: (paint: ink, thickness: 1.0pt))
  num(374, 352, "7")

  // ==================== 比例尺 0–5–10 cm ====================
  let sx = 60
  let sy = 352
  draw.line(P(sx, sy), P(sx + 200, sy), stroke: (paint: ink, thickness: 1.2pt))
  for i in range(5) {
    draw.line(P(sx + i * 50, sy - 5), P(sx + i * 50, sy + 5), stroke: (paint: ink, thickness: 0.9pt))
  }
  draw.content(P(sx, sy - 12), text(size: 7pt)[0], anchor: "center")
  draw.content(P(sx + 100, sy - 12), text(size: 7pt)[5], anchor: "center")
  draw.content(P(sx + 200, sy - 12), text(size: 7pt)[10 cm], anchor: "center")
})
