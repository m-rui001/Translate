// 图 15.15：两个极坐标方向性图（左、右各一，灰色极坐标网格；右图下方标注 −30 dB）
#set page(width: 14cm, height: 6.36cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1121
#let H = 509
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let gridc = luma(90)

// 极坐标网格：center (cx, cy)，半径 R
#let polar(cx, cy, R) = {
  for k in range(1, 8) {
    draw.circle(P(cx, cy), radius: R * k / 7 * u, stroke: 0.9pt + gridc)
  }
  for a in range(0, 36) {
    let ang = a * 10deg
    draw.line(P(cx, cy), P(cx + R * calc.cos(ang), cy - R * calc.sin(ang)), stroke: 0.7pt + gridc)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左极坐标网格与方向性花瓣
  polar(270, 252, 270)
  // 主瓣（向上）
  let lobe(cx, cy, ang, len, wid) = {
    let a = ang * 1deg
    let pts = range(-10, 11).map(i => {
      let da = i * wid * 1deg
      let rr = len * calc.cos(i * wid * 1deg / (10 * wid)) * 1
      P(cx + rr * calc.cos(a + da), cy - rr * calc.sin(a + da))
    })
    draw.line(..pts, stroke: 1.8pt + ink)
  }
  // 左侧：主瓣 + 若干旁瓣
  lobe(270, 252, 88, 255, 2.2)
  lobe(270, 252, 118, 160, 2.2)
  lobe(270, 252, 60, 150, 2.2)
  lobe(270, 252, 142, 115, 2.2)
  lobe(270, 252, 36, 105, 2.2)
  lobe(270, 252, 165, 70, 2.2)
  lobe(270, 252, 15, 65, 2.2)
  // 右侧：主瓣 + 若干小瓣
  lobe(865, 252, 88, 245, 2.4)
  lobe(865, 252, 140, 62, 2.8)
  lobe(865, 252, 40, 55, 2.8)
  lobe(865, 252, 250, 60, 3.0)
  lobe(865, 252, 300, 40, 3.0)
  lobe(865, 252, 210, 42, 3.0)
  // 红色角度小弧（左图中心附近）
  let red = rgb("#c03030")
  let arc = range(0, 25).map(i => {
    let a = -70deg - i * 3deg
    P(286, 246 + 0pt) + (26 * u * calc.cos(a + 90deg), -26 * u * calc.sin(a + 90deg))
  })
  draw.line(..arc, stroke: 3pt + red)
  draw.line(P(286 + 26 * calc.cos(-70deg + 90deg), 246 - 26 * calc.sin(-70deg + 90deg) + 0pt), P(276, 218), stroke: 3pt + red)
  // 左侧长指针与 −30 dB 标注
  draw.line(P(270, 252), P(490, 460), stroke: 4pt + ink)
  draw.content(P(512, 480), anchor: "center", text(size: 19pt, fill: ink)[− 30 dB])
})
