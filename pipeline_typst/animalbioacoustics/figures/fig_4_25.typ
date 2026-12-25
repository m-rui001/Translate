// 图 4.25 双曲线时差定位：(a) 三维双曲面网格 (b) 二维双曲线与测点 R1/R2/A
#set page(width: 13cm, height: 8.70cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 953
#let H = 638
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)
#let red = rgb("#d02020")
#let purple = rgb("#9a2a9a")
#let blue = rgb("#6a9ad0")
#let gl = luma(215)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(40, 24), anchor: "west", text(size: 12pt, fill: ink)[a)])
  draw.content(P(540, 24), anchor: "west", text(size: 12pt, fill: ink)[b)])

  // ===== (a) 三维双曲面 =====
  // 3D 坐标框（左上 60..470，y 40..600）
  let ox = 80
  let oy = 80
  // 投影：三维 (X,Y,Z) → 屏幕 (ox + X*62 - Y*22, oy + 330 - Z*62 + X*16 + Y*22)
  let proj(X, Y, Z) = P(ox + X * 62 - Y * 20 + 60, oy + 280 - Z * 62 + X * 14 + Y * 18)
  // 背景网格墙（x=-2 平面 / y=-5 平面 / z=-5 平面）
  // 坐标轴
  draw.line(proj(-2, -5, -5), proj(-2, -5, 5), stroke: 0.7pt + ink)
  draw.line(proj(-2, -5, -5), proj(5, -5, -5), stroke: 0.7pt + ink)
  draw.line(proj(-2, -5, -5), proj(-2, 5, -5), stroke: 0.7pt + ink)
  // 淡网格线
  for i in range(-2, 6) {
    draw.line(proj(i, -5, -5), proj(i, 5, -5), stroke: 0.35pt + gl)
    draw.line(proj(i, -5, -5), proj(i, -5, 5), stroke: 0.35pt + gl)
  }
  for z in range(6).map(i => -5 + i * 2) {
    draw.line(proj(-2, -5, z), proj(5, -5, z), stroke: 0.35pt + gl)
    draw.line(proj(-2, -5, z), proj(-2, 5, z), stroke: 0.35pt + gl)
  }
  // 轴标注
  draw.content(proj(5.3, -5, -5), anchor: "west", text(size: 14pt, fill: ink)[x])
  draw.content(proj(-2, 5.6, -5), anchor: "west", text(size: 14pt, fill: ink)[y])
  draw.content(proj(-2.8, -5, 5.3), anchor: "east", text(size: 14pt, fill: ink)[z])
  for (v, X) in ((-2, -2), (0, 0), (2, 2), (4, 4)) {
    draw.content(proj(X, -5, -5.5), anchor: "north", text(size: 11pt, fill: ink)[#v])
  }
  for (v, z) in ((-5, -5), (0, 0), (5, 5)) {
    draw.content(proj(-2.8, -5, z), anchor: "east", text(size: 11pt, fill: ink)[#v])
  }
  for (v, Y) in ((-5, 5), (0, 0), (5, -5)) {
    draw.content(proj(-2.4, Y, -5.5), anchor: "north", text(size: 11pt, fill: ink)[#v])
  }
  // 双曲面网格：|r2| - |r1| = d，取 R1=(-1.2,0,0)，R2=(1.2,0,0) 的旋转双曲面（简化成单叶双曲面的右半叶）
  // 参数化：X = a cosh(u) cos(v), Y = b sinh(u) sin(v)? 简化为抛物面状网格：
  let nv = 14
  let nu = 10
  // 用椭圆家族画横向环，竖向母线连接
  let rings = ()
  for iu in range(0, nu + 1) {
    let t = iu / nu
    let Z = -4.8 + t * 9.0
    let rad = 0.35 + 2.0 * calc.pow(calc.abs(Z) / 4.8, 0.85)
    // 椭圆中心随 Z 右移
    let cx = 1.2 + 0.35 * rad
    let ring = ()
    for iv in range(0, 25) {
      let a = iv / 24 * 360deg
      let X = cx + rad * 0.75 * calc.cos(a)
      let Y = rad * 0.72 * calc.sin(a) * (if calc.sin(a) > 0 { 1 } else { 1 })
      ring.push(proj(X, Y, Z))
    }
    rings.push(ring)
  }
  // 先填色（按高度渐变：底部深蓝、中部青绿、顶部黄）
  for iu in range(0, nu) {
    let t = (iu + 0.5) / nu
    let col = (rgb("#2a2a9a"), rgb("#2a5a9a"), rgb("#2a8a9a"), rgb("#2a9a6a"), rgb("#5a9a3a"), rgb("#8aa82a"), rgb("#b8b02a"), rgb("#d8c02a")).at(calc.min(7, calc.floor(t * 8)))
    let r0 = rings.at(iu)
    let r1 = rings.at(iu + 1)
    for iv in range(0, 24) {
      let quad = (r0.at(iv), r0.at(iv + 1), r1.at(iv + 1), r1.at(iv))
      draw.line(..quad, close: true, fill: col, stroke: none)
    }
  }
  // 网格线
  for ring in rings {
    draw.line(..ring, stroke: 0.35pt + luma(60))
  }
  for iv in range(13).map(i => i * 2) {
    let col = ()
    for iu in range(0, nu + 1) { col.push(rings.at(iu).at(iv)) }
    draw.line(..col, stroke: 0.35pt + luma(60))
  }
  // 测点 R1 / A 及红色连线
  let R1 = proj(-1.2, 0, 0)
  let R2 = proj(1.2, 0, 0)
  let A = proj(2.6, 0.2, 4.0)
  // R2 到 A 的红线（沿曲面）
  draw.line(R1, A, stroke: 2.0pt + red)
  draw.line(R2, A, stroke: 2.0pt + red)
  draw.circle(R1, radius: 7 * u, fill: white, stroke: 1.8pt + ink)
  draw.content(P(ox + 115, oy + 368), anchor: "west", text(size: 14pt, fill: ink)[R1])
  // A 用紫色星号/叉
  draw.line(P(A.at(0) / u - 8, -A.at(1) / u - 8), P(A.at(0) / u + 8, -A.at(1) / u + 8), stroke: 2pt + purple)
  draw.line(P(A.at(0) / u - 8, -A.at(1) / u + 8), P(A.at(0) / u + 8, -A.at(1) / u - 8), stroke: 2pt + purple)
  draw.content(P(A.at(0) / u + 10, -A.at(1) / u - 22), anchor: "west", text(size: 14pt, fill: purple)[A])

  // ===== (b) 二维双曲线 =====
  let bx0 = 545
  let bx1 = 930
  let by0 = 40
  let by1 = 590
  draw.rect(P(bx0, by0), P(bx1, by1), fill: white, stroke: 0.8pt + ink)
  // 坐标映射：x -3..6，y -5..5
  let fx(v) = bx0 + (v + 3) / 9 * (bx1 - bx0)
  let fy(v) = by1 - (v + 5) / 10 * (by1 - by0)
  // 网格
  for v in (-2, 0, 2, 4) {
    draw.line(P(fx(v), by0), P(fx(v), by1), stroke: 0.4pt + gl)
    draw.content(P(fx(v), by1 + 16), anchor: "center", text(size: 11pt, fill: ink)[#v])
  }
  for v in (-4, -3, -2, -1, 1, 2, 3, 4) {
    draw.line(P(bx0, fy(v)), P(bx1, fy(v)), stroke: 0.4pt + gl)
    draw.content(P(bx0 - 10, fy(v)), anchor: "east", text(size: 11pt, fill: ink)[#v])
  }
  // 双曲线：焦点 R1(-2,0), R2(2,0)，过 A(3,2.8)：x^2/a^2 - y^2/b^2=1
  let a = 2.0
  let b = 2.2
  let pts-left = ()
  let pts-right = ()
  for i in range(0, 121) {
    let y = -4.9 + i * 9.8 / 120
    let xv = a * calc.sqrt(1 + calc.pow(y / b, 2))
    pts-right.push(P(fx(xv), fy(y)))
    pts-left.push(P(fx(-xv), fy(y)))
  }
  draw.line(..pts-right, stroke: 1.2pt + blue)
  draw.line(..pts-left, stroke: 1.2pt + blue)
  // 轴
  draw.line(P(bx0, fy(0)), P(bx1, fy(0)), stroke: 0.7pt + ink)
  draw.line(P(fx(0), by0), P(fx(0), by1), stroke: 0.7pt + ink)
  // 测点与连线
  let R1p = P(fx(-2), fy(0))
  let R2p = P(fx(2), fy(0))
  let Ap = P(fx(3.0), fy(2.8))
  draw.line(R1p, Ap, stroke: 2.0pt + red)
  draw.line(R2p, Ap, stroke: 2.0pt + red)
  draw.line(R1p, R2p, stroke: 1.0pt + red)
  draw.circle(R1p, radius: 7 * u, fill: white, stroke: 1.8pt + ink)
  draw.circle(R2p, radius: 7 * u, fill: white, stroke: 1.8pt + ink)
  draw.content(P(fx(-2), fy(0) + 26), anchor: "center", text(size: 14pt, fill: ink)[R1])
  draw.content(P(fx(2), fy(0) + 26), anchor: "center", text(size: 14pt, fill: ink)[R2])
  // A 紫色星号
  draw.line(P(fx(3) - 8, fy(2.8) - 8), P(fx(3) + 8, fy(2.8) + 8), stroke: 2pt + purple)
  draw.line(P(fx(3) - 8, fy(2.8) + 8), P(fx(3) + 8, fy(2.8) - 8), stroke: 2pt + purple)
  draw.line(P(fx(3) - 8, fy(2.8)), P(fx(3) + 8, fy(2.8)), stroke: 2pt + purple)
  draw.line(P(fx(3), fy(2.8) - 8), P(fx(3), fy(2.8) + 8), stroke: 2pt + purple)
  draw.content(P(fx(3) + 12, fy(2.8) + 18), anchor: "west", text(size: 14pt, fill: purple)[A])
})
