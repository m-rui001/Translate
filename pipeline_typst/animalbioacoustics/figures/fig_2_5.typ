// 图 2.5 四种麦克风指向性极坐标图（a 全向、b 心形/超心形、c 双向、d 多瓣）
#set page(width: 13cm, height: 11.03cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1122
#let H = 952
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)
#let gl = luma(120)

// 在 (cx,cy) 处绘制极坐标网格；R 为外圈半径，labels：标注侧（"in" 沿 0° 轴内侧 / "out" 在图外）
#let polar(cx, cy, R, labels: "in", label-side: 1) = {
  // 同心圆：0, -5, -10, -15, -20, -25 dB
  let radii = (R, R * 0.85, R * 0.71, R * 0.57, R * 0.43, R * 0.29)
  for r in radii {
    draw.circle(P(cx, cy), radius: r * u, stroke: 0.45pt + gl, fill: none)
  }
  // 中心空心圆
  draw.circle(P(cx, cy), radius: R * 0.09 * u, stroke: 0.45pt + gl, fill: white)
  // 径向辐条：每 30 度，加上 45 度斜线
  for i in range(12) {
    let a = i * 30deg
    draw.line(P(cx + calc.sin(a) * R * 0.09, cy - calc.cos(a) * R * 0.09), P(cx + calc.sin(a) * R, cy - calc.cos(a) * R), stroke: 0.4pt + gl)
  }
  for a in (45deg, 135deg, 225deg, 315deg) {
    draw.line(P(cx + calc.sin(a) * R * 0.09, cy - calc.cos(a) * R * 0.09), P(cx + calc.sin(a) * R, cy - calc.cos(a) * R), stroke: 0.3pt + luma(170))
  }
  // 0/90/180/270 标注
  draw.content(P(cx, cy - R - 14), anchor: "center", text(size: 7pt, fill: ink)[0°])
  draw.content(P(cx + R + 16, cy), anchor: "center", text(size: 7pt, fill: ink)[90°])
  draw.content(P(cx, cy + R + 15), anchor: "center", text(size: 7pt, fill: ink)[180°])
  draw.content(P(cx - R - 16, cy), anchor: "center", text(size: 7pt, fill: ink)[270°])
  // dB 刻度（沿上轴内侧或下轴内侧）
  let dbs = ("-5 dB", "-10 dB", "-15 dB", "-20 dB", "-25 dB")
  for i in range(5) {
    let r = R * (0.85 - i * 0.14)
    let yy = if label-side > 0 { cy - r + 6 } else { cy + r - 6 }
    draw.content(P(cx + 32, yy), anchor: "west", text(size: 6.6pt, fill: ink)[#dbs.at(i)])
  }
}

// 极坐标曲线：rfun(deg) 返回 0..1 的归一化半径
#let polar-curve(cx, cy, R, rfun, thick: 1.3pt) = {
  let pts = ()
  for i in range(361) {
    let a = i * 1deg
    let r = R * calc.max(0, rfun(a))
    pts.push(P(cx + calc.sin(a) * r, cy - calc.cos(a) * r))
  }
  draw.line(..pts, stroke: thick + ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let R = 178

  // (a) 全向
  draw.content(P(14, 26), anchor: "west", text(size: 13pt, weight: "bold", fill: ink)[a.])
  polar(258, 232, R)
  polar-curve(258, 232, R * 0.985, a => 1)

  // (b) 心形（指向 0°，180° 有凹陷）
  draw.content(P(600, 26), anchor: "west", text(size: 13pt, weight: "bold", fill: ink)[b.])
  polar(848, 232, R)
  polar-curve(848, 232, R, a => calc.max(0, 0.32 + 0.68 * calc.cos(a)))

  // (c) 双向（上下两瓣）
  draw.content(P(14, 516), anchor: "west", text(size: 13pt, weight: "bold", fill: ink)[c.])
  polar(258, 728, R)
  polar-curve(258, 728, R, a => 0.96 * calc.pow(calc.abs(calc.cos(a)), 0.75))

  // (d) 多瓣（上下主瓣 + 左右小旁瓣）
  draw.content(P(600, 516), anchor: "west", text(size: 13pt, weight: "bold", fill: ink)[d.])
  polar(848, 728, R, label-side: -1)
  polar-curve(848, 728, R, a => {
    let main = 0.92 * calc.pow(calc.abs(calc.cos(a)), 3)
    let side = 0.32 * calc.pow(calc.abs(calc.sin(a)), 14)
    calc.max(main, side)
  })
})
