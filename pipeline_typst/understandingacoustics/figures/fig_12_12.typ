// 图 12.12 三阶多极子水平指向性（左：r = |cos 3θ|）与三维指向性曲面（右，示意）
#set page(width: 14cm, height: 6.91cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1092
#let H = 539
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#3b55c8")
#let pink = rgb("#e080a0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：极坐标曲线 r = |cos 3θ| =====
  let cx = 230
  let cy = 267
  let R = 210
  // 方框坐标轴
  draw.rect(P(cx - R, cy - R), P(cx + R, cy + R), stroke: 1pt + ink)
  for k in (-1, -0.5, 0, 0.5, 1) {
    draw.line(P(cx + k * R, cy - R), P(cx + k * R, cy - R + 8), stroke: 0.8pt + ink)
    draw.line(P(cx + k * R, cy + R), P(cx + k * R, cy + R - 8), stroke: 0.8pt + ink)
    draw.line(P(cx - R, cy - k * R), P(cx - R + 8, cy - k * R), stroke: 0.8pt + ink)
    draw.line(P(cx + R, cy - k * R), P(cx + R - 8, cy - k * R), stroke: 0.8pt + ink)
    if k != 0 {
      draw.content(P(cx + k * R, cy + R + 16), anchor: "center", text(size: 8pt)[#k])
      draw.content(P(cx - R - 14, cy - k * R), anchor: "east", text(size: 8pt)[#k])
    }
  }
  draw.content(P(cx + R + 8, cy + R + 16), anchor: "west", text(size: 8pt)[1.0])
  draw.content(P(cx + R - 2, cy - R - 14), anchor: "center", text(size: 8pt)[1.0])
  // 曲线：θ 从 0 到 2π，r = |cos 3θ|
  let pts = ()
  for i in range(721) {
    let th = i * 0.5deg
    let r = calc.abs(calc.cos(3 * th))
    pts.push(P(cx + R * r * calc.cos(th), cy - R * r * calc.sin(th)))
  }
  draw.line(..pts, stroke: 1.4pt + ink)
  // ===== 右：三维指向性曲面示意（渐变着色 + 网格） =====
  // 立方体边框（透视）
  let bx = 565
  let by = 70
  let bs = 380
  draw.line(..(P(bx, by + 50), P(bx + 90, by), P(bx + bs, by + 10), P(bx + bs - 80, by + 70), P(bx, by + 50)), stroke: 0.7pt + luma(90))
  draw.line(..(P(bx, by + 50), P(bx + 10, by + bs + 20), P(bx + bs - 70, by + bs + 10), P(bx + bs, by + 10)), stroke: 0.7pt + luma(90))
  draw.line(..(P(bx + bs - 80, by + 70), P(bx + bs - 70, by + bs + 10)), stroke: 0.7pt + luma(90))
  // 壳体：用多层椭圆色带近似粉–蓝渐变（示意）
  let scx = 775
  let scy = 255
  let n = 26
  for k in range(n) {
    let t = k / (n - 1)
    let col = rgb(int(calc.round(120 + 120*t)), int(calc.round(130 + 10*t)), int(calc.round(230 + -50*t)))
    let rr = 165 - 10 * calc.sin(calc.pi * t)
    draw.circle(P(scx - 40 + 80 * t, scy), radius: rr * 0.62 * u, fill: col.transparentize(65%), stroke: none)
  }
  // 螺旋壳口（右侧内旋）
  for k in range(7) {
    let rr = 22 + k * 13
    draw.circle(P(scx + 118 - k * 5, scy - 22 + k * 11), radius: rr * u, fill: none, stroke: 0.7pt + ink)
  }
  // 经线网格
  for k in range(7) {
    let a = -100deg + k * 32deg
    let cp = ()
    for j in range(25) {
      let t = j / 24
      let ang = a + t * 1.1rad
      let rr = 155 - 25 * calc.sin(calc.pi * t)
      cp.push(P(scx - 30 + rr * calc.cos(ang) * 0.95, scy + rr * calc.sin(ang) * 0.9))
    }
    draw.line(..cp, stroke: 0.7pt + luma(70), smooth: true)
  }
  // 纬向环线
  for k in range(5) {
    let r2 = 45 + k * 30
    draw.circle(P(scx - 25, scy), radius: r2 * u, fill: none, stroke: 0.6pt + luma(80))
  }
})
