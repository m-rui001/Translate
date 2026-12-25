// 图 9.38  通过 Gγ = 7 − νZ 自旋共振加速：不同 dp/p 下的 Sz 随圈数（0–6000）演化
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 13.5cm, height: 9.28cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt)
#let W = 886
#let H = 609
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let lcg(seed) = calc.rem(seed * 1103515245 + 12345, 2147483648)
#let rnd(seed) = lcg(seed) / 2147483648
#let gauss(seed) = rnd(seed * 2 + 3) + rnd(seed * 2 + 7) - 1
// 单条参量共振轨迹
#let spin-pts(X, Y, per, amp, phase, t0, tmax, seed) = {
  let pts = ()
  for k in range(0, 421) {
    let t = k / 420 * 6000
    if t < t0 {
      pts.push(P(X(t), Y(1.0 - 0.002 * calc.sin(t / 55 + phase) - 0.0015)))
    } else {
      let env = 0.020 + amp * calc.exp(-(t - t0) / 900)
      let osc = env * calc.sin(2 * calc.pi * (t - t0) / per + phase)
      // 带小尺度的快速抖动（点云状）
      let jit = 0.018 * calc.sin(t / 9.0 + seed)
      pts.push(P(X(t), Y(0.0 - 0.0 + osc + jit + calc.sin(t / 13 + phase) * 0.008)))
    }
  }
  pts
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(58, 2), anchor: "north-west", text(12pt)[Zgoubi | Zpop])
  draw.content(P(58, 22), anchor: "north-west", text(9pt)[25-08-2023])
  draw.content(P(330, 8), anchor: "north", text(12pt)[SZ 随 圈数 变化])
  let x0 = 60
  let x1 = 872
  let y0 = 34
  let y1 = 596
  let X(t) = x0 + t / 6000 * (x1 - x0)
  let Y(v) = y1 - (v + 0.65) / 1.72 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  let yz = Y(0)
  draw.line(P(x0, yz), P(x1, yz), stroke: (paint: black, thickness: 0.8pt))
  // 横轴 turn：1000..6000
  for k in range(1, 7) {
    let t = k * 1000
    draw.line(P(X(t), y1), P(X(t), y1 - 8), stroke: 0.6pt)
    draw.line(P(X(t), y0), P(X(t), y0 + 8), stroke: 0.6pt)
    draw.content(P(X(t), y1 + 16), anchor: "center", text(9pt)[#t])
  }
  // 纵轴 Sz：−0.6..1.0（步长 0.2）
  for (v, lab) in ((1.0, [1.]), (0.8, [0.8]), (0.6, [0.6]), (0.4, [0.4]), (0.2, [0.2]), (0.0, [0.0]), (-0.2, [−0.2]), (-0.4, [−0.4]), (-0.6, [−0.6])) {
    draw.line(P(x0, Y(v)), P(x0 + 8, Y(v)), stroke: 0.6pt)
    draw.line(P(x1, Y(v)), P(x1 - 8, Y(v)), stroke: 0.6pt)
    draw.content(P(x0 - 8, Y(v)), anchor: "east", text(9pt)[#lab])
  }
  // 四条轨迹：黑（dp/p=1.59e−3）、红（0）、绿（5e−4）、蓝（1e−3）
  let traces = (
    (rgb("#111111"), [dp/p=1.59e−3], 540, 0.42, 0.0, 1500),
    (rgb("#d22b2b"), [dp/p=0], 560, 0.30, 1.2, 1700),
    (rgb("#2e9e4a"), [dp/p=5e−4], 500, 0.48, 2.2, 1900),
    (rgb("#2b55c8"), [dp/p=1e−3], 600, 0.25, 0.8, 1600),
  )
  for (idx, (col, lab, per, amp, ph, t0)) in traces.enumerate() {
    // 初始段：贴近 Sz=1 的细波动
    for k in range(0, 80) {
      let t = k / 79 * t0
      let v = 1.0 - 0.004 * calc.pow(t / t0, 2) - 0.006 * (0.5 + 0.5 * calc.sin(t / 38 + ph))
      draw.circle(P(X(t), Y(v)), radius: 0.9 * u, fill: col, stroke: none)
    }
    // 共振交叉后的振荡衰减尾迹（点云形式）
    let base = if idx == 0 { -0.32 } else if idx == 1 { 0.20 } else if idx == 2 { -0.45 } else { 0.62 }
    let drop = if idx == 0 { 0.30 } else if idx == 1 { 0.25 } else if idx == 2 { 0.48 } else { 0.22 }
    // 由 Sz=1 平滑下降到 base 的过渡段
    for k in range(0, 160) {
      let t = t0 + k / 159 * 900
      let frac = k / 159
      let v = 1.0 - drop * (0.5 - 0.5 * calc.cos(calc.pi * frac)) + (base - (1.0 - 2 * drop)) * frac * 0.65
      // 叠加快速小振荡
      v += 0.07 * calc.sin((t - t0) / 14 + ph) * (0.3 + 0.7 * frac)
      draw.circle(P(X(t), Y(v)), radius: 0.9 * u, fill: col, stroke: none)
    }
    // 长时间振荡尾迹（幅值缓慢衰减）
    for k in range(0, 900) {
      let t = t0 + 900 + rnd(1001 + idx * 97 + k * 3) * (5850 - t0 - 900)
      let env = 0.035 + 0.20 * calc.exp(-(t - t0) / 2600)
      let v = base + env * calc.sin(2 * calc.pi * t / 330 + ph * 0.7) + 0.05 * calc.sin(t / 17 + k * 0.4) * 0.6 + 0.05 * gauss(2001 + idx * 53 + k * 5)
      draw.circle(P(X(t), Y(v)), radius: 0.9 * u, fill: col, stroke: none)
    }
    // 标注文字（彩色，右侧）
    let ty = if idx == 0 { -0.30 } else if idx == 1 { 0.32 } else if idx == 2 { -0.42 } else { 0.76 }
    let tx = if idx == 2 { 1750 } else { 4850 }
    draw.content(P(X(tx), Y(ty)), anchor: "center", text(11pt, fill: col)[#lab])
  }
})
