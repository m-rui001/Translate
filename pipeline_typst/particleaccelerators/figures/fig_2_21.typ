// 图 2.21  透镜色散/能量依赖的双对数图：蓝线、红曲线与红色数据点
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 8.44cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt)
#let W = 256
#let H = 180
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f4fc0")
#let red = rgb("#d0332b")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 绘图框
  draw.rect(P(44, 20), P(240, 156), stroke: (paint: black, thickness: 0.5pt), fill: none)
  // 坐标刻度（对数）
  for k in range(5) {
    let x = 44 + k * 46
    draw.line(P(x, 156), P(x, 152), stroke: 0.4pt)
    draw.content(P(x, 166), anchor: "center", text(5pt)[#(("0.001", "0.01", "0.1", "1", "10").at(k))])
  }
  for k in range(4) {
    let y = 156 - k * 38
    draw.line(P(44, y), P(48, y), stroke: 0.4pt)
    draw.content(P(40, y), anchor: "east", text(5pt)[#(("1e-3", "1e-2", "1e-1", "1e0").at(k))])
  }
  draw.content(P(140, 6), anchor: "center", text(5.5pt)[$T$])
  draw.content(P(14, 90), anchor: "center", text(5.5pt, rotate(-90deg)[$(p_1 - p_0) / p_0$]))
  draw.content(P(46, 14), anchor: "west", text(4.2pt)[Zgoubi 13.6 ...])
  // 蓝色直线（斜率约 1/2）
  draw.line(P(46, 150), P(238, 40), stroke: (paint: blue, thickness: 0.8pt))
  // 红色曲线：左侧平缓、在 x≈0.1 处骤降后上升趋平
  let pts = ()
  for k in range(40) {
    let t = k / 39
    let x = 56 + t * 180
    let lx = (x - 44) / 46
    let yy = if lx < 2.2 { -1.2 + 0.4 * lx } else { -0.65 - 1.1 * calc.exp(-(lx - 2.2) * 4) + 0.35 * (lx - 2.2) }
    pts.push(P(x, 156 - (yy + 3) * 36))
  }
  draw.line(..pts, stroke: (paint: red, thickness: 0.7pt))
  // 红色散点（陡直 V 形）
  for k in range(12) {
    let y = 30 + k * 7
    let x = 132 + (k - 4) * (k - 4) * 0.6
    draw.circle(P(x, y), radius: 0.7 * u, fill: red, stroke: none)
  }
  // 标注线
  draw.line(P(152, 84), P(152, 156), stroke: (paint: black, thickness: 0.3pt, dash: "dotted"))
})
