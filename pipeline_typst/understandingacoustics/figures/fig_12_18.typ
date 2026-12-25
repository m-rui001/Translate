// 图 12.18 八瓣指向性：左为 r = |sin 4θ| 极坐标图，右为三维双杯状指向性曲面示意
#set page(width: 14cm, height: 6.79cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1103
#let H = 535
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：r = |sin 4θ| =====
  let cx = 250
  let cy = 268
  let R = 225
  draw.rect(P(cx - R, cy - R), P(cx + R, cy + R), stroke: 0.9pt + ink)
  for k in (-1, -0.5, 0, 0.5, 1) {
    if k != 0 {
      draw.content(P(cx + k * R, cy + R + 14), anchor: "center", text(size: 7.5pt)[#k])
      draw.content(P(cx - R - 12, cy - k * R), anchor: "east", text(size: 7.5pt)[#k])
    }
    draw.line(P(cx + k * R, cy - R), P(cx + k * R, cy - R + 7), stroke: 0.7pt + ink)
    draw.line(P(cx - R, cy - k * R), P(cx - R + 7, cy - k * R), stroke: 0.7pt + ink)
  }
  let pts = ()
  for i in range(721) {
    let th = i * 0.5deg
    let r = calc.abs(calc.sin(4 * th))
    pts.push(P(cx + R * r * calc.cos(th), cy - R * r * calc.sin(th)))
  }
  draw.line(..pts, stroke: 1.3pt + ink)
  // ===== 右：三维双杯/双叶曲面示意 =====
  // 立方体透视框
  draw.line(..(P(600, 40), P(1060, 95), P(1090, 495), P(625, 505), P(600, 40)), stroke: 0.5pt + luma(150))
  draw.line(..(P(600, 40), P(790, 130), P(1060, 95)), stroke: 0.4pt + luma(170))
  draw.line(..(P(790, 130), P(810, 485)), stroke: 0.4pt + luma(170))
  // 左大叶（渐变椭圆+网格）
  let lx = 755
  let ly = 290
  let rx = 135
  let ry = 165
  let n = 20
  for k in range(n) {
    let t = k / (n - 1)
    let col = rgb(int(calc.round(75 + 170*t)), int(calc.round(90 + 60*t)), int(calc.round(185 + -65*t)))
    let xx = lx - rx + 2 * rx * t
    let hh = ry * calc.sqrt(calc.max(0, 1 - ((xx - lx) / rx) * ((xx - lx) / rx)))
    draw.line(P(xx, ly - hh), P(xx, ly + hh), stroke: (2 * rx / n) * u * 1cm + col)
  }
  // 右杯形（倾斜椭圆环+渐变内部）
  let ex = 945
  let ey = 255
  for k in range(n) {
    let t = k / (n - 1)
    let col = rgb(int(calc.round(80 + 165*t)), int(calc.round(110 + 65*t)), int(calc.round(200 + -70*t)))
    let off = (-85 + 170 * t)
    draw.line(P(ex + off * 0.55 - 38, ey - 108 + off * 0.12), P(ex + off * 0.55 + 38, ey + 108 + off * 0.12), stroke: (20) * u * 1cm + col)
  }
  // 杯口椭圆环
  let ring = ()
  for k in range(41) {
    let a = k * 9deg
    ring.push(P(ex + 78 * calc.cos(a), ey + 118 * calc.sin(a)))
  }
  draw.line(..ring, close: true, stroke: 1pt + ink)
  // 左叶网格
  for k in range(1, 8) {
    let t = k / 8
    let xx = lx - rx + 2 * rx * t
    let hh = ry * calc.sqrt(calc.max(0, 1 - ((xx - lx) / rx) * ((xx - lx) / rx)))
    draw.line(P(xx, ly - hh), P(xx, ly + hh), stroke: 0.5pt + ink)
  }
  for k in range(1, 5) {
    let t = k / 5
    let yy = ly - ry + 2 * ry * t
    let hw = rx * calc.sqrt(calc.max(0, 1 - ((yy - ly) / ry) * ((yy - ly) / ry)))
    draw.line(P(lx - hw, yy), P(lx + hw, yy), stroke: 0.5pt + ink)
  }
  // 刻度文字
  for (s, x, y) in (("0.5", 650, 160), ("0.0", 640, 460), ("−0.5", 1060, 200), ("1.0", 1050, 470)) {
    draw.content(P(x, y), anchor: "center", text(size: 7pt)[#s])
  }
})
