// 图 10.31  RACCAM 螺旋扇形偶极子中平面磁场三维分布：B [kG] 对 Y [cm] 与 X [cm]
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 7.33cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt)
#let W = 1181
#let H = 577
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 伪彩色标（黑→紫→红橙→黄）
#let cmap(t) = {
  let t = calc.max(0, calc.min(1, t))
  if t < 0.25 { rgb(int(8 + t * 4 * 78), int(8 + t * 4 * 8), int(8 + t * 4 * 98)) }
  else if t < 0.55 { let q = (t - 0.25) / 0.30; rgb(int(86 + q * 152), int(16 + q * 46), int(106 + q * 6)) }
  else if t < 0.8 { let q = (t - 0.55) / 0.25; rgb(int(238 - q * 8), int(62 + q * 120), int(112 - q * 96)) }
  else { let q = (t - 0.8) / 0.2; rgb(int(230 + q * 25), int(182 + q * 55), int(16 + q * 60)) }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三维坐标框架
  let oy = 472
  let ox = 300
  // 底部 Y 轴（x 位置随透视向右上倾斜）
  draw.line(P(150, oy), P(1010, oy), stroke: (paint: black, thickness: 0.8pt))
  for k in range(0, 11) {
    let v = -60 + k * 20
    let x = 150 + (v + 60) / 200 * 860
    draw.line(P(x, oy), P(x - 2, oy + 9), stroke: 0.6pt)
    if k > 0 { draw.content(P(x - 2, oy + 14), anchor: "north", text(11pt)[#v]) }
  }
  draw.content(P(148, oy + 14), anchor: "north", text(11pt)[−60])
  draw.content(P(520, oy + 42), anchor: "north", text(12pt)[Y [cm]])
  // 右侧 X 轴（斜向上）
  draw.line(P(1010, oy), P(1150, 235), stroke: (paint: black, thickness: 0.8pt))
  draw.content(P(1088, 240), anchor: "west", text(12pt)[X [cm]])
  draw.content(P(1072, oy - 10), anchor: "west", text(11pt)[340])
  // 左侧竖轴 B [kG]
  draw.line(P(150, oy), P(150, 80), stroke: (paint: black, thickness: 0.8pt))
  for (v, yy) in ((0, 420), (5, 372), (10, 324), (15, 276), (20, 228)) {
    draw.line(P(150, yy), P(160, yy), stroke: 0.6pt)
    draw.content(P(144, yy), anchor: "east", text(11pt)[#v])
  }
  draw.content(P(80, 170), anchor: "center", text(13pt, rotate(-90deg)[B [kG]]))
  // 透视：表面在 Y 方向的条带网格；底部沿 X 方向前后展开
  // 参数化：s=Y(-60..140)，每条切片画出 B 的高度，形成扭曲的彩带
  let N = 60
  let ymin = -60
  let ymax = 140
  let xv = 1340 // X=340 cm 的视觉偏移
  // 色带：自左端黑色、上升段紫橙、顶部黄、右端黑
  let B(y) = {
    let t = (y - ymin) / (ymax - ymin)
    if t < 0.26 { 19.0 * calc.pow(t / 0.26, 0.8) }
    else if t < 0.62 { 18.5 + 0.5 * calc.sin((t - 0.44) * 9) }
    else if t < 0.87 { 18.5 - 14.8 * calc.pow((t - 0.62) / 0.25, 0.95) }
    else { 3.7 + 8.3 * calc.pow((t - 0.87) / 0.13, 1.2) }
  }
  for i in range(N) {
    let ya = ymin + i / N * (ymax - ymin)
    let yb = ymin + (i + 1) / N * (ymax - ymin)
    let ba = B(ya)
    let bb = B(yb)
    let xa0 = 150 + (ya - ymin) / 200 * 860
    let xb0 = 150 + (yb - ymin) / 200 * 860
    let h = 420
    // 前侧（X=0）与后侧（X=340）透视：右端上移
    let dy_f = -(ba / 20) * 240 + 30 + (ya - ymin) * 1.55
    let dy_b = -(bb / 20) * 240 + 30 + (yb - ymin) * 1.55
    // 画两条前后的景深边，形成带状四边形
    let p1 = (xa0, oy - ba / 20 * h * 0.94)
    let p2 = (xb0, oy - bb / 20 * h * 0.94)
    let depth = 260
    let p3 = (xb0 + 120, oy - bb / 20 * h * 0.94 - depth * 0.42 + 30)
    let p4 = (xa0 + 120, oy - ba / 20 * h * 0.94 - depth * 0.42 + 30)
    let tb = ba / 20
    let col = if tb < 0.03 { black } else if tb > 0.97 { rgb("#f0d020") } else { cmap(tb * 0.97) }
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), P(p3.at(0), p3.at(1)), P(p4.at(0), p4.at(1)), close: true, fill: col, stroke: none)
  }
  // 表面轮廓线
  let top = ()
  for i in range(N + 1) {
    let y = ymin + i / N * (ymax - ymin)
    let b = B(y)
    let x = 150 + (y - ymin) / 200 * 860
    top.push(P(x, oy - b / 20 * 420 * 0.94))
  }
  draw.line(..top, stroke: (paint: black, thickness: 1.0pt))
})
