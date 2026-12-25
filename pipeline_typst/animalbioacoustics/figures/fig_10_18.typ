// 图 10.18 多次试验的耳蜗微音电位/听神经反应叠加波形（黑/红两组轨迹，无坐标轴）
#set page(width: 12cm, height: 7.32cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 661
#let H = 403
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let red = rgb("#c02010")

// 单条衰减振荡波形
#let trace(y0, amp, shift, phase, color, w) = {
  let pts = ()
  for i in range(0, 401) {
    let t = i / 400
    let env = calc.exp(-t * 6.5) * (0.35 + 0.65 * calc.sin(t * 11 + phase) * calc.sin(t * 11 + phase))
    let y = y0 - amp * env * calc.sin(t * 72 + phase * 3) - amp * 0.35 * calc.exp(-(((t - 0.12) / 0.03) * ((t - 0.12) / 0.03)))
    pts.push(P(40 + t * 590, calc.max(8, calc.min(396, y))))
  }
  draw.line(..pts, stroke: w + color)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 红色轨迹（下层）
  for k in range(0, 9) {
    trace(250 + k * 14, 62 + k * 5, k, k * 0.7, red, 0.9pt)
  }
  // 黑色轨迹（上层，重叠）
  for k in range(0, 9) {
    trace(150 + k * 22, 55 + k * 6, k, 1.1 + k * 0.9, ink, 0.8pt)
  }
  // 末端陡升的尖峰（右侧）
  for k in range(0, 6) {
    let x = 470 + k * 22
    draw.line(..(P(x, 390), P(x + 8, 260), P(x + 14, 350), P(x + 22, 120), P(x + 28, 300)), stroke: 1.0pt + (if k < 3 { ink } else { red }))
  }
})
