// 图 8.17 判别函数分析：(a) 花鼠属两个物种在判别函数平面上的分布与置信椭圆
#set page(width: 12.5cm, height: 8.88cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 832
#let H = 591
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(220)
#let cmin = rgb("#2a9a2a")
#let camo = rgb("#c94a2a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴范围：x -4..6, y -4..6，绘图区 x 90..560, y 40..390
  let x0 = 90
  let x1 = 560
  let y0 = 40
  let y1 = 390
  let fx(v) = x0 + (v + 4) / 10 * (x1 - x0)
  let fy(v) = y1 - (v + 4) / 10 * (y1 - y0)
  for v in (-4, -2, 0, 2, 4, 6) {
    draw.line(P(fx(v), y0), P(fx(v), y1), stroke: 0.35pt + gl)
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.35pt + gl)
    draw.content(P(fx(v), y1 + 20), anchor: "center", text(size: 12pt, fill: ink)[#v])
    draw.content(P(x0 - 12, fy(v)), anchor: "east", text(size: 12pt, fill: ink)[#v])
  }
  draw.line(P(fx(0), y0), P(fx(0), y1), stroke: 0.9pt + ink)
  draw.line(P(x0, fy(0)), P(x1, fy(0)), stroke: 0.9pt + ink)
  draw.content(P((x0 + x1) / 2, y1 + 48), anchor: "center", text(size: 14pt, fill: ink)[判别函数 1])
  draw.content(P(28, (y0 + y1) / 2), anchor: "center", text(size: 14pt, fill: ink, rotate(-90deg, reflow: true)[判别函数 2]))

  // 散点：绿色物种（左下）、红色物种（右上）
  for i in range(0, 80) {
    let a = calc.abs(calc.sin(i * 12.9898) * 437)
    let b = calc.abs(calc.sin(i * 78.233 + 0.4) * 437)
    let px = -1.6 + (a - 0.5) * 2.4
    let py = -1.4 + (b - 0.5) * 2.0 + 0.25 * px
    draw.circle(P(fx(calc.max(-3.8, calc.min(5.8, px))), fy(calc.max(-3.8, calc.min(5.8, py)))), radius: 3.2 * u, fill: cmin.transparentize(25%), stroke: none)
  }
  for i in range(0, 85) {
    let a = calc.abs(calc.sin(i * 12.9898 + 2.1) * 437)
    let b = calc.abs(calc.sin(i * 78.233 + 3.4) * 437)
    let px = 1.8 + (a - 0.5) * 2.6
    let py = 1.6 + (b - 0.5) * 2.2 + 0.22 * px
    draw.circle(P(fx(calc.max(-3.8, calc.min(5.8, px))), fy(calc.max(-3.8, calc.min(5.8, py)))), radius: 3.2 * u, fill: camo.transparentize(25%), stroke: none)
  }
  // 置信椭圆
  let ell(cx, cy, rx, ry, ang, col, dash) = {
    let pts = ()
    for i in range(49) {
      let a = i * 7.5deg
      let xx = calc.cos(a) * rx
      let yy = calc.sin(a) * ry
      let xr = cx + xx * calc.cos(ang) - yy * calc.sin(ang)
      let yr = cy + xx * calc.sin(ang) + yy * calc.cos(ang)
      pts.push(P(fx(xr), fy(yr)))
    }
    draw.line(..pts, stroke: (paint: col, thickness: 1.8pt, dash: dash))
  }
  ell(-1.2, -0.8, 2.0, 0.9, 18deg, cmin, none)
  ell(2.3, 2.0, 2.0, 0.95, 15deg, camo, (8pt, 5pt))

  // 图例
  draw.rect(P(92, 404), P(420, 470), fill: white, stroke: 0.8pt + ink)
  draw.line(P(104, 426), P(150, 426), stroke: (paint: cmin, thickness: 1.8pt, dash: none))
  draw.content(P(158, 426), anchor: "west", text(size: 12pt, fill: ink)[Tamias minimus])
  draw.line(P(104, 454), P(150, 454), stroke: (paint: camo, thickness: 1.8pt, dash: (8pt, 5pt)))
  draw.content(P(158, 454), anchor: "west", text(size: 12pt, fill: ink)[Tamias amoenus])
  // 底部公式
  draw.content(P((x0 + x1) / 2, 520), anchor: "center", text(size: 13pt, fill: ink)[判别函数：$D = 0.81 "MYCI" + 0.42 "MYCA" - 0.17 "FC"$])
  draw.content(P((x0 + x1) / 2, 556), anchor: "center", text(size: 12pt, fill: ink)[（椭圆表示 95% 置信区间）])
})
