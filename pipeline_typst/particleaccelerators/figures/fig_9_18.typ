// 图 9.15  射频电压 V(φ) 与同步相位 φs 附近的同步振荡（上方过渡）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 8.6cm, height: 7.5cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.4pt)
#let W = 591
#let H = 515
#let u = 8.6 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(0, 330), P(575, 330), stroke: (paint: black, thickness: 0.9pt), mark: (end: "stealth", fill: black, scale: 0.6))
  draw.line(P(58, 515), P(58, 12), stroke: (paint: black, thickness: 0.9pt), mark: (end: "stealth", fill: black, scale: 0.6))
  draw.content(P(20, 336), anchor: "north", text(14pt)[O])
  draw.content(P(30, 26), anchor: "west", text(12pt)[V])
  draw.content(P(562, 352), anchor: "center", text(12pt)[$φ$])
  // 射频电压曲线 V(φ) = -sin 形式（与图一致：过原点上升、峰、谷、再上升）
  let pts = ()
  for k in range(0, 201) {
    let x = 0 + k / 200 * 500
    let y = 330 - 230 * calc.sin(2 * calc.pi * (x - 58) / 440)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: rgb("#2a4fc0"), thickness: 1.4pt))
  // 同步相位 φs 虚线（位于峰后下降段）
  let xs = 195
  draw.line(P(xs, 330), P(xs, 110), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  draw.content(P(xs + 4, 366), anchor: "north", text(12pt)[$φ_s$])
  // 峰值附近的 B 与振荡斜箭头（相稳定/不稳定区）
  draw.content(P(210, 44), anchor: "west", text(10pt)[B])
  draw.line(P(218, 70), P(170, 108), stroke: (paint: black, thickness: 0.9pt), mark: (end: "stealth", fill: black, scale: 0.55))
  draw.line(P(170, 100), P(150, 82), stroke: (paint: black, thickness: 0.9pt), mark: (end: "stealth", fill: black, scale: 0.55))
  draw.line(P(214, 150), P(246, 200), stroke: (paint: black, thickness: 0.9pt), mark: (end: "stealth", fill: black, scale: 0.55))
  // 峰顶与 φs 之间的虚线连接
  draw.line(P(178, 100), P(195, 112), stroke: (paint: black, thickness: 0.5pt, dash: "dashed"))
})
