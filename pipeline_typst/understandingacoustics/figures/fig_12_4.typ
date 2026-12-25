// 图 12.4 球面坐标几何关系直角三角形：边长 kr、l 与 sqrt(1+(kr)²)，夹角 φ
#set page(width: 10.2cm, height: 6.65cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 402
#let H = 262
#let u = 10.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let blue = rgb("#2c4f8a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 直角三角形
  draw.line(..(P(8, 238), P(360, 230), P(360, 15)), close: true, stroke: 1.8pt + blue)
  // 各边标注
  draw.content(P(190, 252), anchor: "center", text(size: 14pt, style: "italic")[$k r$])
  draw.content(P(383, 120), anchor: "center", text(size: 14pt, style: "italic")[l])
  draw.content(P(165, 115), anchor: "center", rotate(-34deg, reflow: true, text(size: 12pt)[$sqrt(1 + (k r)^2)$]))
  // 底角 φ 弧
  let arc = ()
  for k in range(13) {
    let a = -28deg + k * 7deg
    arc.push(P(8 + 105 * calc.cos(a), 238 - 105 * calc.sin(a)))
  }
  draw.line(..arc, stroke: 1.5pt + ink)
  draw.content(P(78, 190), anchor: "center", text(size: 14pt)[$phi$])
})
