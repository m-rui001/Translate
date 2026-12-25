// 图 3.49  正弦形色散/相位曲线（蓝、橙分段）与 δs、0.005、0.1 标注
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 6.36cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5pt)
#let W = 213
#let H = 148
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#2f5fc0")
#let orange = rgb("#d07020")
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.rect(P(26, 16), P(196, 110), stroke: 0.5pt, fill: none)
  // 正弦曲线：蓝色在上半、橙色在下半
  let n = 120
  for k in range(n) {
    let t0 = k / n
    let t1 = (k + 1) / n
    let x0 = 28 + t0 * 164
    let x1 = 28 + t1 * 164
    let y0 = 62 - 40 * calc.sin(t0 * 3 * calc.pi)
    let y1 = 62 - 40 * calc.sin(t1 * 3 * calc.pi)
    draw.line(P(x0, y0), P(x1, y1), stroke: (paint: if calc.sin((t0 + t1) / 2 * 3 * calc.pi) > 0 { blue } else { orange }, thickness: 1.0pt))
  }
  // 坐标刻度
  for k in range(11) {
    let x = 26 + k * 17
    draw.line(P(x, 110), P(x, 105), stroke: 0.35pt)
    draw.content(P(x, 118), anchor: "center", text(4pt)[#(k * 0.1)])
  }
  draw.content(P(110, 132), anchor: "center", text(5pt)[$B rho$ [T m]])
  draw.content(P(10, 60), anchor: "center", text(4.5pt, rotate(-90deg)[$R$ / cm]))
  // 标注文字
  draw.content(P(156, 32), anchor: "center", text(4.5pt)[$delta s$ = 0.1])
  draw.content(P(170, 46), anchor: "center", text(4.5pt)[0.005])
  draw.content(P(176, 60), anchor: "west", text(4.5pt)[$X$ [mm]])
  draw.line(P(120, 106), P(150, 88), stroke: 0.4pt)
  draw.line(P(150, 88), P(180, 88), stroke: 0.4pt)
})
