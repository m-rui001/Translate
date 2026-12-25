// 图 4.29 鱼体三维坐标系、两个水听器与到达方向/椭圆不确定域的几何示意
#set page(width: 9.5cm, height: 9.65cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 451
#let H = 458
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let red = rgb("#d02020")
#let purple = rgb("#6a2a8a")
#let blue = rgb("#1f3fa8")

// 三维投影：origin (ox,oy)，x 向右下、y 向右上、z 向上
#let proj(ox, oy, X, Y, Z) = P(ox + X * 52 + Y * 22, oy - Z * 52 + X * 12 - Y * 20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ox = 190
  let oy = 330
  // 三维坐标轴
  draw.line(proj(ox, oy, 0, 0, 0), proj(ox, oy, 0, 0, 3.6), stroke: 1.0pt + ink)
  draw.line(proj(ox, oy, 0, 0, 0), proj(ox, oy, 3.4, 0, 0), stroke: 1.0pt + ink)
  draw.line(proj(ox, oy, 0, 0, 0), proj(ox, oy, 0, 2.6, 0), stroke: 1.0pt + ink)
  draw.content(proj(ox, oy, 0, 0, 3.8), anchor: "south", text(size: 12pt, fill: ink)[z])
  draw.content(proj(ox, oy, 3.6, 0, 0), anchor: "west", text(size: 12pt, fill: ink)[x])
  draw.content(proj(ox, oy, 0, 2.9, 0), anchor: "north", text(size: 12pt, fill: ink)[y])

  // 鱼体（在坐标平面附近，稍上方）
  let fc = proj(ox, oy, 1.35, 0.75, 0.60)
  let ell = ()
  for i in range(36) {
    let a = i * 10deg
    ell.push((fc.at(0) / u + calc.cos(a) * 56, -fc.at(1) / u + calc.sin(a) * 19))
  }
  draw.line(..ell.map(((x, y)) => P(x - 22, y + 6)), close: true, fill: luma(200), stroke: 1.0pt + ink)
  // 眼与尾鳍
  draw.circle(P(fc.at(0) / u - 22 + 36, -fc.at(1) / u + 6), radius: 3.2 * u, fill: ink, stroke: none)
  draw.line(..(P(fc.at(0) / u - 22 - 52, -fc.at(1) / u + 6), P(fc.at(0) / u - 22 - 80, -fc.at(1) / u - 12), P(fc.at(0) / u - 22 - 72, -fc.at(1) / u + 6), P(fc.at(0) / u - 22 - 80, -fc.at(1) / u + 24)), close: true, fill: luma(185), stroke: 0.8pt + ink)
  // 背鳍
  draw.line(..(P(fc.at(0) / u - 22 - 14, -fc.at(1) / u + 6 - 18), P(fc.at(0) / u - 22 + 2, -fc.at(1) / u + 6 - 32), P(fc.at(0) / u - 22 + 16, -fc.at(1) / u + 6 - 17)), close: true, fill: luma(185), stroke: 0.8pt + ink)

  // 两个水听器 h1, h2（在鱼体左下/右下）
  let h1 = (86, 314)
  let h2 = (352, 352)
  draw.circle(P(h1.at(0), h1.at(1)), radius: 10 * u, fill: ink, stroke: none)
  draw.circle(P(h2.at(0), h2.at(1)), radius: 10 * u, fill: ink, stroke: none)
  draw.content(P(h1.at(0) - 8, h1.at(1) + 22), anchor: "center", text(size: 12pt, fill: ink)[h1])
  draw.content(P(h2.at(0) + 10, h2.at(1) + 22), anchor: "center", text(size: 12pt, fill: ink)[h2])

  // 虚线椭圆（不确定域）
  let elp = ()
  for i in range(49) {
    let a = i * 7.5deg
    elp.push(P(248 + calc.cos(a) * 126, 268 + calc.sin(a) * 50))
  }
  draw.line(..elp, stroke: (paint: ink, thickness: 1.0pt, dash: (4pt, 4pt)))

  // 红色方向箭头：h1→鱼 与 h2→鱼
  let target = (245, 248)
  let arrow(x0, y0, x1, y1, col, thick: 1.8pt) = {
    draw.line(P(x0, y0), P(x1, y1), stroke: thick + col)
    let dx = x1 - x0
    let dy = y1 - y0
    let l = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / l
    let uy = dy / l
    draw.line(..(P(x1, y1), P(x1 - ux * 12 - uy * 5, y1 - uy * 12 + ux * 5), P(x1 - ux * 12 + uy * 5, y1 - uy * 12 - ux * 5)), close: true, fill: col, stroke: none)
  }
  arrow(h1.at(0) + 16, h1.at(1) - 10, 205, 282, red)
  arrow(h2.at(0) - 16, h2.at(1) - 10, 268, 285, red)
  // 紫色到达方向线（h1,h2 到椭圆中心）
  draw.line(P(h1.at(0) + 14, h1.at(1) - 8), P(207, 280), stroke: 1.2pt + purple)
  draw.line(P(h2.at(0) - 14, h2.at(1) - 8), P(272, 286), stroke: 1.2pt + purple)
  // 紫色叉号标记鱼体中心
  draw.line(P(target.at(0) - 7, target.at(1) - 7), P(target.at(0) + 7, target.at(1) + 7), stroke: 2.2pt + purple)
  draw.line(P(target.at(0) - 7, target.at(1) + 7), P(target.at(0) + 7, target.at(1) - 7), stroke: 2.2pt + purple)
})
