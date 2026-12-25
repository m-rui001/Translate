// =====================================================================
// 图 4.8 —— 切伦科夫辐射（Cerenkov light）的产生机理与探测
// a：带电粒子穿过介质产生极化与切伦科夫光子（蓝色波浪箭头）；
// b：Huygens 波前几何，θ 为切伦科夫角；
// c：放射性核素 β 衰变产生的切伦科夫光；d：介质中三维光锥示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 934
#set page(width: W * 1cm, height: 557 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb(205, 45, 45)
#let c-blue = rgb(45, 95, 165)
#let c-lblue = rgb(120, 170, 220)
#let c-wave = rgb(40, 80, 160)

// 蓝色波浪箭头（光子）
#let wavy(pts, col: c-wave, w: 1.4pt) = {
  let ps = ()
  let p0 = pts.at(0)
  for k in range(1, pts.len()) {
    let p1 = pts.at(k)
    let dx = p1.at(0) - p0.at(0)
    let dy = p1.at(1) - p0.at(1)
    let n = 6
    let nx = -dy
    let ny = dx
    let len = calc.sqrt(nx * nx + ny * ny)
    for i in range(n) {
      let t = i / n
      let off = 3 * calc.sin(t * 2 * calc.pi)
      ps.push(P(p0.at(0) + dx * t + nx / len * off, p0.at(1) + dy * t + ny / len * off))
    }
    p0 = p1
  }
  ps.push(P(p0.at(0), p0.at(1)))
  draw.line(..ps, stroke: w + col)
  // 箭头
  let p1 = pts.at(pts.len() - 1)
  let p2 = pts.at(pts.len() - 2)
  let ang = calc.atan2(p1.at(1) - p2.at(1), p1.at(0) - p2.at(0))
  draw.line(P(p1.at(0), p1.at(1)), P(p1.at(0) + 9 * calc.cos(ang + 150deg), p1.at(1) + 9 * calc.sin(ang + 150deg)), stroke: w + col)
  draw.line(P(p1.at(0), p1.at(1)), P(p1.at(0) + 9 * calc.cos(ang - 150deg), p1.at(1) + 9 * calc.sin(ang - 150deg)), stroke: w + col)
}
// 介质中的细胞网格（灰/蓝小椭圆背景）
#let medium(x0, y0, x1, y1, cols: 18) = {
  for r in range(int((y1 - y0) / 20)) {
    for c in range(cols) {
      let cx = x0 + 10 + c * (x1 - x0 - 20) / (cols - 1)
      let cy = y0 + 10 + r * 20
      let isb = calc.rem(r * 7 + c * 3, 5) == 0
      draw.circle(P(cx, cy), radius: 7 * u, fill: if isb { rgb(90, 125, 190) } else { rgb(200, 200, 200) }, stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(934, 557), fill: white, stroke: none)

  // ================= 面板 a =================
  draw.content(P(18, 14), text(size: 12pt, weight: "bold")[a], anchor: "center")
  draw.rect(P(10, 18), P(320, 185), fill: white, stroke: rgb(120, 120, 120) + 0.8pt)
  medium(10, 18, 320, 185)
  // 带电粒子径迹（红色波浪横线 + 红点）
  let track = ()
  for i in range(41) {
    track.push(P(30 + i * 6.5, 100 + 2 * calc.sin(i * 0.9)))
  }
  draw.line(..track, stroke: 2pt + c-red)
  draw.circle(P(295, 100), radius: 6 * u, fill: c-red, stroke: none)

  // 下方：介质中向四周发射的蓝色光子
  draw.rect(P(10, 215), P(320, 385), fill: white, stroke: rgb(120, 120, 120) + 0.8pt)
  medium(10, 215, 320, 385)
  for i in range(7) {
    let x = 50 + i * 36
    wavy(((x, 300), (x - 28, 228)), w: 1.3pt)
    wavy(((x, 300), (x + 20, 372)), w: 1.3pt)
    if calc.rem(i, 2) == 0 {
      wavy(((x, 300), (x - 30, 368)), w: 1.3pt)
      wavy(((x, 300), (x + 22, 232)), w: 1.3pt)
    }
  }
  let track2 = ()
  for i in range(41) {
    track2.push(P(30 + i * 6.5, 302 + 2 * calc.sin(i * 0.9)))
  }
  draw.line(..track2, stroke: 2pt + c-red)
  draw.circle(P(295, 302), radius: 6 * u, fill: c-red, stroke: none)

  // ================= 面板 b：波前几何 =================
  draw.content(P(355, 22), text(size: 12pt, weight: "bold")[b], anchor: "center")
  // 上：同心圆（粒子运动产生的球面波）
  let ccx = 455
  let ccy = 95
  for r in (18, 36, 54, 72, 90, 108) {
    draw.circle(P(ccx - r + 100, ccy), radius: r * u, fill: none, stroke: rgb(100, 100, 100) + 0.9pt)
  }
  draw.line(P(335, 95), P(575, 95), stroke: 1.6pt + c-red)
  draw.line(P(575, 95), P(564, 90), stroke: 1.6pt + c-red)
  draw.line(P(575, 95), P(564, 100), stroke: 1.6pt + c-red)
  for x in (500, 535, 558) {
    draw.circle(P(x, 95), radius: 5 * u, fill: c-red, stroke: none)
  }
  draw.content(P(632, 82), text(size: 9pt, fill: c-red)[带电], anchor: "center")
  draw.content(P(632, 98), text(size: 9pt, fill: c-red)[粒子], anchor: "center")

  // 下：波前（切线）+ 切伦科夫角 θ
  let cx2 = 455
  let cy2 = 300
  for r in (22, 46, 70, 94, 118) {
    draw.circle(P(cx2 - r + 112, cy2), radius: r * u, fill: none, stroke: rgb(100, 100, 100) + 0.9pt)
  }
  draw.line(P(335, cy2), P(575, cy2), stroke: 1.6pt + c-red)
  draw.line(P(575, cy2), P(564, cy2 - 5), stroke: 1.6pt + c-red)
  draw.line(P(575, cy2), P(564, cy2 + 5), stroke: 1.6pt + c-red)
  for x in (450, 490, 520, 548, 565) {
    draw.circle(P(x, cy2), radius: 5 * u, fill: c-red, stroke: none)
  }
  // 两条切线（波前）
  draw.line(P(528, 120), P(478, 388), stroke: 1.8pt + c-lblue)
  draw.line(P(540, 150), P(500, 375), stroke: 1.8pt + c-lblue)
  draw.content(P(500, 112), rotate(-38deg, reflow: true, text(size: 9pt)[波前]), anchor: "center")
  // 角度 θ
  draw.line(P(390, cy2), P(455, 205), stroke: 1.2pt + c-lblue)
  draw.line(P(390, cy2), P(455, 395), stroke: 1.2pt + c-lblue)
  draw.content(P(408, cy2 - 2), text(size: 10pt)[θ], anchor: "center")
  draw.content(P(632, 288), text(size: 9pt, fill: c-red)[带电], anchor: "center")
  draw.content(P(632, 304), text(size: 9pt, fill: c-red)[粒子], anchor: "center")

  // ================= 面板 c：核素 β 衰变切伦科夫光 =================
  draw.content(P(610, 14), text(size: 12pt, weight: "bold")[c], anchor: "center")
  // 原子轨道
  let ncx = 760
  let ncy = 88
  for (rx, ry, ang) in ((62, 24, 25deg), (62, 24, -25deg), (62, 24, 90deg), (60, 26, 140deg)) {
    draw.circle(P(ncx, ncy), radius: (rx * u, ry * u), fill: none, stroke: rgb(170, 130, 70) + 1.2pt, angle: ang)
  }
  // 原子核（橙色小球簇）
  for (dx, dy) in ((0, 0), (8, -6), (-8, 4), (4, 8), (-6, -8), (10, 6), (-10, 0), (0, -12), (12, -2)) {
    draw.circle(P(ncx + dx, ncy + dy), radius: 7 * u, fill: if calc.rem(dx + dy, 2) == 0 { rgb(230, 140, 40) } else { rgb(245, 180, 60) }, stroke: none)
  }
  // 电子轨道上的小黄点
  for (ex, ey) in ((700, 60), (820, 70), (770, 18), (735, 140), (800, 120)) {
    draw.circle(P(ex, ey), radius: 4 * u, fill: rgb(230, 180, 40), stroke: none)
  }
  draw.content(P(760, 168), text(size: 9.5pt, fill: rgb(170, 110, 50))[放射性核素], anchor: "center")
  draw.content(P(612, 50), text(size: 9pt, fill: rgb(170, 110, 50))[中微子/], anchor: "center")
  draw.content(P(612, 66), text(size: 9pt, fill: rgb(170, 110, 50))[反中微子], anchor: "center")
  // 中微子箭头（橙色）
  draw.line(P(690, 80), P(652, 66), stroke: 3pt + rgb(225, 150, 40))
  draw.line(P(652, 66), P(664, 64), stroke: 3pt + rgb(225, 150, 40))
  draw.line(P(652, 66), P(660, 74), stroke: 3pt + rgb(225, 150, 40))
  // 切伦科夫光锥（蓝色）与 β
  draw.line(P(790, 92), P(880, 110), P(880, 128), P(790, 108), fill: rgb(150, 190, 230, 70%), stroke: none, close: true)
  draw.line(P(880, 110), P(900, 118), stroke: 4pt + rgb(90, 145, 205))
  draw.line(P(880, 128), P(900, 122), stroke: 4pt + rgb(90, 145, 205))
  draw.circle(P(910, 136), radius: 16 * u, fill: rgb(120, 170, 220), stroke: none)
  draw.circle(P(910, 136), radius: 9 * u, fill: rgb(150, 195, 235), stroke: none)
  draw.content(P(890, 66), text(size: 9.5pt, fill: c-blue)[切伦科夫光], anchor: "center")
  draw.line(P(910, 80), P(910, 110), stroke: 1pt + c-blue)
  draw.line(P(910, 110), P(906, 102), stroke: 1pt + c-blue)
  draw.line(P(910, 110), P(914, 102), stroke: 1pt + c-blue)
  draw.content(P(926, 136), text(size: 11pt, fill: rgb(200, 40, 50))[β−], anchor: "center")

  // ================= 面板 d：三维介质中的光锥 =================
  draw.content(P(628, 185), text(size: 12pt, weight: "bold")[d], anchor: "center")
  // 3D 长方体
  draw.line(P(660, 215), P(880, 215), P(880, 360), P(660, 360), stroke: 1pt + rgb(120, 120, 120), close: true)
  draw.line(P(680, 232), P(910, 232), P(910, 335), P(680, 335), stroke: 1pt + rgb(120, 120, 120), close: true)
  draw.line(P(660, 215), P(680, 232), stroke: 1pt + rgb(120, 120, 120))
  draw.line(P(880, 215), P(910, 232), stroke: 1pt + rgb(120, 120, 120))
  draw.line(P(880, 360), P(910, 335), stroke: 1pt + rgb(120, 120, 120))
  draw.line(P(660, 360), P(680, 335), stroke: 1pt + rgb(120, 120, 120))
  // 光锥（蓝色透明扇形）
  draw.line(P(680, 300), P(790, 250), P(870, 300), fill: rgb(140, 180, 220, 55%), stroke: none, close: true)
  draw.line(P(680, 300), P(790, 270), P(870, 300), fill: rgb(140, 180, 220, 55%), stroke: none, close: true)
  draw.line(P(680, 300), P(790, 290), P(870, 300), fill: rgb(140, 180, 220, 55%), stroke: none, close: true)
  // 红色径迹与小点
  draw.line(P(660, 300), P(800, 285), stroke: 1.5pt + c-red)
  draw.circle(P(800, 285), radius: 5 * u, fill: c-red, stroke: none)
})
