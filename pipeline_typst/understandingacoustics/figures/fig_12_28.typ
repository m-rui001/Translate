// 图 12.28 N=5 线列阵的极坐标指向性图（d = 1.5λ）：六个主/栅瓣与垂直小瓣
#set page(width: 12.0cm, height: 11.8cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 542
#let H = 533
#let u = 12.0 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let grid = luma(200)

// 阵列因子 H(θ) = |sin(N u)/(N sin u)|，u = π (d/λ) sinθ
#let af(th) = {
  let uu = calc.pi * 1.5 * calc.sin(th)
  if calc.abs(calc.sin(uu)) < 1e-7 { 1 } else { calc.abs(calc.sin(5 * uu) / (5 * calc.sin(uu))) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 270
  let cy = 268
  let R = 228
  // 极坐标网格
  for k in range(1, 6) {
    draw.circle(P(cx, cy), radius: R * k / 5 * u, fill: none, stroke: 0.6pt + grid)
  }
  for k in range(12) {
    let a = k * 30deg
    draw.line(P(cx, cy), P(cx + R * calc.cos(a), cy - R * calc.sin(a)), stroke: 0.6pt + grid)
    draw.content(P(cx + (R + 32) * calc.cos(a), cy - (R + 32) * calc.sin(a)), anchor: "center", text(size: 10pt)[#(k * 30)])
  }
  // 径向刻度 0.2..1（沿 72° 方向）
  for k in range(1, 6) {
    let a = 72deg
    draw.content(P(cx + R * k / 5 * calc.cos(a) + 8, cy - R * k / 5 * calc.sin(a)), anchor: "west", text(size: 10pt)[#(k * 0.2)])
  }
  // 指向性曲线
  let pts = ()
  for i in range(721) {
    let th = i * 0.5deg
    let r = af(th) * R
    pts.push(P(cx + r * calc.cos(th), cy - r * calc.sin(th)))
  }
  draw.line(..pts, close: true, stroke: 1.5pt + ink)
})
