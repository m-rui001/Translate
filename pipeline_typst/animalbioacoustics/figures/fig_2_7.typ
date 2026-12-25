// 图 2.7 两传声器立体声录音的指向性组合：左 两支心形传声器向外张开（如 ORTF/XY 变体）；右 单支心形 + 8 字形（M/S 组合）
#set page(width: 14cm, height: 6.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1140
#let H = 540
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let red = rgb("#c03020")
#let blue = rgb("#2a4fa8")

// 极坐标网格
#let pgrid(cx, cy, R) = {
  for r in (R * 0.25, R * 0.5, R * 0.75, R) {
    draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: 0.35pt + luma(180))
  }
  for ang in (0, 30, 60, 90, 120, 150) {
    let a = ang * 1deg
    draw.line(P(cx - calc.sin(a) * R, cy - calc.cos(a) * R), P(cx + calc.sin(a) * R, cy + calc.cos(a) * R), stroke: 0.3pt + luma(190))
    draw.line(P(cx - calc.cos(a) * R, cy - calc.sin(a) * R), P(cx + calc.cos(a) * R, cy + calc.sin(a) * R), stroke: 0.3pt + luma(190))
  }
}

// 传声器图标（圆柱，带线）
#let mic(cx, cy, ang) = {
  let d = ang * 1deg
  let rot(x, y) = (cx + x * calc.cos(d) - y * calc.sin(d), cy + x * calc.sin(d) + y * calc.cos(d))
  let pts = ()
  for (x, y) in ((-9, -56), (9, -56), (11, 34), (-11, 34)) {
    let (rx, ry) = rot(x, y)
    pts.push(P(rx, ry))
  }
  draw.line(..pts, close: true, fill: rgb("#3a3a3a"), stroke: 0.9pt + ink)
  let (hx, hy) = rot(0, -56)
  draw.circle(P(hx, hy), radius: 10 * u, fill: rgb("#555"), stroke: 0.8pt + ink)
  let (bx, by) = rot(0, 40)
  draw.line(..(P(bx, by), P(bx - 12 * calc.cos(d), by - 12 * calc.sin(d) + 2), P(bx - 30 * calc.cos(d), by - 30 * calc.sin(d) + 14)), stroke: 2pt + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：两支心形 =====
  let lx = 285
  let ly = 265
  pgrid(lx, ly, 210)
  // 两支传声器（分别指向左上、右上）
  mic(lx - 92, ly + 96, -32)
  mic(lx + 92, ly + 96, 32)
  // 心形指向性（主轴方向 -50° / +50°）
  let heart(cx, cy, R, dir) = {
    let pts = ()
    for i in range(0, 361) {
      let a = i * 1deg
      let r = R * (0.35 + 0.65 * (0.5 + 0.5 * calc.cos(a)))
      pts.push(P(cx + calc.sin(dir * 1deg + a) * r, cy - calc.cos(dir * 1deg + a) * r))
    }
    draw.line(..pts, close: true, stroke: 1.4pt + (if dir < 0 { red } else { blue }))
  }
  heart(lx, ly, 195, -50)
  heart(lx, ly, 195, 50)

  // ===== 右：M/S =====
  let rx = 850
  let ry = 265
  pgrid(rx, ry, 210)
  mic(rx, ry + 52, 0)
  // 心形（中置，红）
  let pts = ()
  for i in range(0, 361) {
    let a = i * 1deg
    let r = 190 * (0.35 + 0.65 * (0.5 + 0.5 * calc.cos(a)))
    pts.push(P(rx + calc.sin(a) * r, ry - calc.cos(a) * r))
  }
  draw.line(..pts, close: true, stroke: 1.4pt + red)
  // 8 字形（侧向，蓝：两个圆）
  let fig8 = ()
  for i in range(0, 361) {
    let a = i * 1deg
    let r = 185 * calc.abs(calc.cos(a))
    fig8.push(P(rx + calc.cos(a) * r, ry - calc.sin(a) * r))
  }
  draw.line(..fig8, close: true, stroke: 1.4pt + blue)
})
