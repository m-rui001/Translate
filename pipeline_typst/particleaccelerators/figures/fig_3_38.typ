// 图 3.38  自旋追踪三维可视化：左：平面投影轨迹；右：自旋矢量在三维空间形成的锥面
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 5.29cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.5pt)
#let W = 1358
#let H = 513
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#3b6fc4")
#let red = rgb("#c0392b")
#let teal = rgb("#2f8f8f")
#let gold = rgb("#c09a20")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：平面投影 =====
  draw.rect(P(20, 110), P(470, 470), stroke: (paint: rgb("#333"), thickness: 0.6pt), fill: none)
  // 若干不同颜色、不同半径的闭合轨迹（近似为偏心圆/螺旋环）
  for j in range(5) {
    let pts = ()
    let cx = 250 + j * 12
    let cy = 290 - j * 8
    let r = 40 + j * 22
    for k in range(61) {
      let a = k / 60 * 2 * calc.pi
      let rr = r * (1 + 0.18 * calc.sin(3 * a + j))
      pts.push(P(cx + rr * calc.cos(a), cy + rr * 0.8 * calc.sin(a)))
    }
    draw.line(..pts, stroke: (paint: (blue, teal, gold, red, rgb("#7a3fa8")).at(j), thickness: 0.7pt))
  }
  draw.content(P(245, 492), anchor: "center", text(5pt)[$X_("Lab")$ [m]])
  draw.content(P(8, 290), anchor: "center", text(5pt, rotate(-90deg)[$Y_("Lab")$ [m]]))
  // ===== 右：三维锥面（螺旋线族） =====
  // 底部椭圆（Z=0）与顶部椭圆（Z=1）
  draw.line(P(700, 400), P(880, 440), P(1100, 420), P(1180, 360), P(1080, 300), P(860, 290), P(680, 330), P(700, 400),
    stroke: (paint: rgb("#555"), thickness: 0.6pt))
  draw.line(P(720, 170), P(880, 190), P(1060, 175), P(1110, 140), P(1030, 105), P(870, 100), P(710, 120), P(720, 170),
    stroke: (paint: rgb("#555"), thickness: 0.6pt))
  // 中间锥面：许多斜线（多色）
  let cols = (blue, teal, gold, red, rgb("#7a3fa8"), rgb("#2f8f5f"))
  for j in range(14) {
    let a = j / 14 * 2 * calc.pi
    let xb = 940 + 240 * calc.cos(a)
    let yb = 365 + 62 * calc.sin(a)
    let xt = 915 + 190 * calc.cos(a + 0.9)
    let yt = 140 + 40 * calc.sin(a + 0.9)
    draw.line(P(xb, yb), P(xt, yt), stroke: (paint: cols.at(calc.rem(j, 6)), thickness: 0.45pt))
  }
  // 轴标注
  draw.line(P(940, 400), P(940, 90), stroke: 0.5pt, mark: (end: "stealth", fill: black, scale: 0.4))
  draw.content(P(920, 70), anchor: "center", text(5pt)[$Z$])
  draw.content(P(1140, 280), anchor: "center", text(5pt)[$X_("Lab")$])
  draw.content(P(1080, 440), anchor: "center", text(5pt)[$Y_("Lab")$])
  for k in range(6) {
    draw.content(P(940, 400 - k * 56), anchor: "east", text(4pt)[#(k * 0.2)])
  }
})
