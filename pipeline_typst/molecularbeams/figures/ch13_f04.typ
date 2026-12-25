// 图 13.4　轴向频率下的电压噪声密度谱（dBV）
// 横轴为相对于 671000 Hz 的轴向频率（−1500…1500 Hz），中心有极窄的相干尖峰。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 917
#let H = 726
#let w-cm = 9.5
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 3.6pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  // 绘图区：左 124 右 866；上 36 下 590
  let X(f) = 124 + (f + 1500) / 3000 * 742
  let Y(v) = 590 - v / 25 * 554
  draw.rect(P(124, 36), P(866, 590), stroke: 1.4pt + ink, fill: none)
  // x 轴：-1500..1500 每 500 标数字，每 100 刻度
  for k in range(0, 31) {
    let f = -1500 + k * 100
    let len = if calc.rem(k, 5) == 0 { 18 } else { 9 }
    draw.line(P(X(f), 590), P(X(f), 590 - len), stroke: 1.0pt + ink)
  }
  for f in (-1500, -1000, -500, 0, 500, 1000, 1500) {
    draw.content(P(X(f), 626), text(size: 6pt)[#f])
  }
  draw.content(P(495, 678), text(size: 6.8pt)[（轴向频率 / Hz）− 671000])
  // y 轴：0..25 每 5 标数字
  for k in range(0, 6) {
    draw.line(P(124, Y(k * 5)), P(142, Y(k * 5)), stroke: 1.0pt + ink)
    draw.content(P(88, Y(k * 5)), text(size: 6pt)[#(k * 5)])
  }
  draw.content(P(42, 315), text(size: 6.8pt, rotate(-90deg, reflow: true)[电压噪声密度（dBV）]))
  draw.line(P(866, 230), P(848, 230), stroke: 1.0pt + ink)
  draw.line(P(866, 230 + 111), P(848, 230 + 111), stroke: 1.0pt + ink)

  // 噪声峰：平滑包络 + 确定性抖动
  let env(f) = 10.2 * calc.exp(-calc.pow(calc.abs(f) / 780, 1.25))
  let pts = ()
  for k in range(0, 601) {
    let f = -1500 + k * 5
    let j = 0.55 * calc.sin(k * 1.7) * calc.sin(k * 0.31 + 0.7)
    let v = calc.max(0, env(f) + j * (0.4 + env(f) / 12))
    pts.push(P(X(f), Y(v)))
  }
  draw.line(..pts, stroke: 0.7pt + ink)
  // 中心极窄尖峰
  draw.line(P(X(0), Y(8.8)), P(X(0), Y(22.0)), stroke: 0.8pt + ink)
})
