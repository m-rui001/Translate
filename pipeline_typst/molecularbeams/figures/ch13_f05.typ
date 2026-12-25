// 图 13.5　信号强度谱（dBV_rms）与拟合曲线
// 横轴为相对于 411.756 kHz 的频率（−800…800 Hz）；黑线实测、红色虚线为拟合。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 926
#let H = 705
#let w-cm = 9.5
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 3.6pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let red = rgb("#c0392b")
  // 绘图区：左 140 右 860；上 40 下 562
  let X(f) = 140 + (f + 800) / 1600 * 720
  let Y(v) = 562 - (v + 3) / 28 * 522
  draw.rect(P(140, 40), P(860, 562), stroke: 1.4pt + ink, fill: none)
  // x 轴
  for k in range(-8, 9) {
    let f = k * 100
    let len = if calc.rem(k, 2) == 0 { 18 } else { 9 }
    draw.line(P(X(f), 562), P(X(f), 562 - len), stroke: 1.0pt + ink)
    if calc.rem(k, 2) == 0 {
      draw.content(P(X(f), 598), text(size: 6pt)[#f])
    }
  }
  draw.content(P(500, 652), text(size: 6.8pt)[频率 − 411.756 kHz（Hz）])
  // y 轴：0,5,10,15,20,25
  for (v, lab) in ((0, "0"), (5, "5"), (10, "10"), (15, "15"), (20, "20"), (25, "25")) {
    draw.line(P(140, Y(v)), P(158, Y(v)), stroke: 1.0pt + ink)
    draw.content(P(104, Y(v)), text(size: 6pt)[#lab])
  }
  draw.content(P(48, 300), text(size: 6.8pt, rotate(-90deg, reflow: true)[信号强度（dBV_rms）]))

  // 拟合曲线：峰值 21.5，中心凹陷，宽翼
  let fit(f) = {
    let core = 21.4 * calc.exp(-calc.pow(calc.abs(f) / 210, 0.82))
    let dip = 4.0 * calc.exp(-calc.pow(f / 22, 2))
    let v = core - dip
    v
  }
  // 实测（黑，带噪声）
  let pts = ()
  for k in range(0, 401) {
    let f = -800 + k * 4
    let j = 0.42 * calc.sin(k * 1.9) * calc.sin(k * 0.37 + 0.5)
    let v = fit(f) + j * (0.5 + fit(f) / 30)
    pts.push(P(X(f), Y(v)))
  }
  draw.line(..pts, stroke: 0.75pt + ink)
  // 拟合（红色虚线，中心两侧双峰 + 深谷）
  let fp = ()
  for k in range(0, 401) {
    let f = -800 + k * 4
    let core = 21.6 * calc.exp(-calc.pow(calc.abs(f) / 205, 0.80))
    let dip = 21.0 * calc.exp(-calc.pow(f / 18, 2))
    fp.push(P(X(f), Y(core - dip)))
  }
  draw.line(..fp, stroke: (paint: red, thickness: 1.4pt, dash: "dashed"))
  // 中心向下贯穿的红色细竖线
  draw.line(P(X(0), 160), P(X(0), 562), stroke: 1.2pt + red)
})
