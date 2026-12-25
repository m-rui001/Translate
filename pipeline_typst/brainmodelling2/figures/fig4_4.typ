// 图 4.4  t = 0.18 s 时刻交互式图形截图：脑组织孔隙压力与 CSF 速度（矢量示意近似）
#set page(width: 10cm, height: 9.80cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 10
#let PXW = 609
#let PXH = 597
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 颜色插值：从原图色标取色近似（黑 → 紫 → 橙 → 黄）
#let mag(c) = {
  let cols = (rgb(10, 5, 25), rgb(45, 15, 85), rgb(140, 40, 110), rgb(225, 95, 40), rgb(250, 200, 70), rgb(252, 250, 200))
  let t = calc.max(0, calc.min(0.999, c))
  let i = int(t * 5)
  let f = t * 5 - i
  let c0 = cols.at(i)
  let c1 = cols.at(i + 1)
  rgb(
    c0.components().at(0) * (1 - f) + c1.components().at(0) * f,
    c0.components().at(1) * (1 - f) + c1.components().at(1) * f,
    c0.components().at(2) * (1 - f) + c1.components().at(2) * f,
  )
}

// 白色速度箭头
#let arrow(x0, y0, x1, y1, thick: 1.2pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: white, thickness: thick))
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let px = -uy
  let py = ux
  draw.line(P(x1, y1), P(x1 - ux * 8 + px * 4, y1 - uy * 8 + py * 4),
    P(x1 - ux * 8 - px * 4, y1 - uy * 8 - py * 4), close: true, fill: white, stroke: none)
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 后方蓝色外表面（柱体状球壳）
  draw.circle(P(285, 285), radius: (150 * u, 190 * u), fill: rgb(70, 130, 170).transparentize(15%), stroke: (paint: rgb(35, 80, 120), thickness: 0.8pt))
  draw.circle(P(300, 290), radius: (140 * u, 170 * u), fill: rgb(50, 110, 160).transparentize(20%), stroke: none)

  // 紫色三角网格球
  draw.circle(P(255, 225), radius: 122 * u, fill: rgb(115, 75, 165).transparentize(15%), stroke: (paint: rgb(50, 25, 95), thickness: 1.0pt))
  for k in range(26) {
    let a1 = k * 47deg
    let a2 = a1 + 105deg
    let r1 = (25 + calc.rem(k * 17, 80)) * u
    let r2 = (30 + calc.rem(k * 23, 75)) * u
    draw.line(P(255 + r1 * calc.cos(a1), 225 + r1 * calc.sin(a1)),
              P(255 + r2 * calc.cos(a2), 225 + r2 * calc.sin(a2)),
              stroke: (paint: rgb(50, 30, 95), thickness: 0.5pt))
  }

  // 颈/导水管（洋红-橙色）
  draw.line(P(235, 320), P(225, 430), P(275, 440), P(280, 330), close: true,
    fill: rgb(225, 60, 110), stroke: (paint: rgb(140, 20, 60), thickness: 0.8pt))
  draw.line(P(245, 330), P(238, 435), P(268, 438), P(272, 335), close: true,
    fill: rgb(245, 150, 50), stroke: none)

  // 中央紫色球与白色速度场箭头
  draw.circle(P(255, 225), radius: 42 * u, fill: rgb(120, 85, 170).transparentize(20%), stroke: (paint: rgb(55, 35, 100), thickness: 0.8pt))
  for k in range(12) {
    let a = k * 30deg
    arrow(255 + 22 * calc.cos(a), 225 + 22 * calc.sin(a),
          255 + 55 * calc.cos(a), 225 + 55 * calc.sin(a), thick: 1.0pt)
  }
  // 表面上的速度矢量
  for k in range(10) {
    let a = k * 36deg + 15deg
    arrow(255 + 75 * calc.cos(a), 225 + 75 * calc.sin(a),
          255 + 110 * calc.cos(a), 225 + 110 * calc.sin(a), thick: 1.4pt)
  }

  // 色标（压力）
  content(P(520, 240), text(size: fs(24))[pressure (Pa)])
  for i in range(60) {
    let t = i / 59
    let y0 = 295 + t * 175
    draw.rect(P(530, y0), P(552, y0 + 3.1), fill: mag(1 - t), stroke: none)
  }
  draw.rect(P(530, 295), P(552, 470), fill: none, stroke: (paint: rgb(150, 150, 150), thickness: 0.6pt))
  for (frac, lab) in ((0.0, "10"), (0.25, "5"), (0.5, "0"), (0.75, "-5"), (1.0, "-10")) {
    let y = 295 + frac * 175
    draw.line(P(552, y), P(558, y), stroke: (paint: black, thickness: 0.6pt))
    content(P(564, y), anchor: "west", text(size: fs(22))[#lab])
  }
})
