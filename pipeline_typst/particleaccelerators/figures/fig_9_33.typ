// 图 9.28（正文内小图）SR 阻尼下三相空间运动：(a) Y [cm]、(b) Z [cm]、(c) dp/p 随圈数（0–6000）的衰减
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 11cm, height: 7.65cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.8pt)
#let W = 256
#let H = 178
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
// 16 条多粒子轨迹使用的颜色
#let cols = (rgb("#d62728"), rgb("#2ca02c"), rgb("#1f77b4"), rgb("#ff7f0e"), rgb("#9467bd"), rgb("#17becf"), rgb("#8c564b"), rgb("#e377c2"))
// 线性同余伪随机（确定性，仅用于多粒子初相位/幅度分布）
#let lcg(seed) = calc.rem(seed * 1103515245 + 12345, 2147483648)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 14
  let x1 = 249
  let X(t) = x0 + t / 6000 * (x1 - x0)
  // 三个面板：y 轴范围与位置
  let panel(py0, py1, ymin, ymax, lab: "", ysc: "") = {
    draw.rect(P(x0, py0), P(x1, py1), stroke: (paint: black, thickness: 0.5pt), fill: none)
    draw.line(P(x0, (py0 + py1) / 2), P(x1, (py0 + py1) / 2), stroke: (paint: black, thickness: 0.35pt))
    for k in range(0, 7) {
      let t = k * 1000
      draw.line(P(X(t), py1), P(X(t), py1 - 2), stroke: 0.35pt)
    }
    for (v, lab2) in ((ymin, str(ymin)), (0, "0"), (ymax, str(ymax))) {
      let y = py1 - (v - ymin) / (ymax - ymin) * (py1 - py0)
      draw.line(P(x0, y), P(x0 + 2, y), stroke: 0.35pt)
      draw.content(P(x0 - 2, y), anchor: "east", text(4.5pt)[#lab2])
    }
    draw.content(P(14, py0 - 5), anchor: "west", text(5pt)[#lab])
    draw.content(P(242, py0 - 4), anchor: "east", text(5.5pt)[#ysc])
  }
  // (a) Y [cm]：±0.02 → ±0.008 阻尼
  panel(4, 48, -0.024, 0.024, lab: [$Y$ [cm]], ysc: "(a)")
  // (b) Z [cm]：±0.002 → ±0.0008
  panel(64, 108, -0.0024, 0.0024, lab: [$Z$ [cm]], ysc: "(b)")
  // (c) dp/p：在 ~330 圈跳变后围绕 −0.0005 阻尼振荡
  panel(124, 168, -0.004, 0.002, lab: [$delta p \/ p$], ysc: "(c)")
  // 多粒子轨迹（12 条，不同颜色/初相/幅度）
  for j in range(12) {
    let seed0 = 7 + j * 131
    let ph = calc.rem(calc.rem(lcg(seed0), 6283) / 1000, 6.283)
    let amp0 = 0.7 + 0.35 * calc.rem(lcg(seed0 + 1) / 2147483648, 1)
    let col = cols.at(calc.rem(j, cols.len()))
    // (a) Y：阻尼时间常数 ~2500 圈
    let a = ()
    for k in range(0, 121) {
      let t = k / 120 * 6000
      let damp = 0.0020 + 0.012 * calc.exp(-t / 2200)
      let v = amp0 * damp * calc.sin(2 * calc.pi * t / 62 + ph) + 0.003 * calc.sin(2 * calc.pi * t / 430 + ph * 0.7)
      a.push(P(X(t), 26 - (v / 0.024) * 21))
    }
    draw.line(..a, stroke: (paint: col, thickness: 0.3pt))
    // (b) Z
    let b = ()
    for k in range(0, 121) {
      let t = k / 120 * 6000
      let damp = 0.0003 + 0.0013 * calc.exp(-t / 2400)
      let v = amp0 * damp * calc.sin(2 * calc.pi * t / 58 + ph * 1.3) + 0.00012 * calc.sin(2 * calc.pi * t / 400 + ph)
      b.push(P(X(t), 86 - (v / 0.0024) * 21))
    }
    draw.line(..b, stroke: (paint: col, thickness: 0.3pt))
    // (c) dp/p：约 300 圈处 RF 相位跳变诱发能量振荡
    let c = ()
    for k in range(0, 141) {
      let t = k / 140 * 6000
      let env = if t < 330 { 0.0005 * (t / 330) } else { 0.0004 + 0.0012 * calc.exp(-(t - 330) / 2100) }
      let v = -0.00055 + amp0 * env * calc.sin(2 * calc.pi * (t - 330) / 255 + ph) + 0.0002 * calc.sin(2 * calc.pi * t / 80 + ph * 2)
      c.push(P(X(t), 146 - ((v + 0.001) / 0.003) * 21))
    }
    draw.line(..c, stroke: (paint: col, thickness: 0.3pt))
  }
  // 横轴标题与刻度数字
  for k in range(0, 7) {
    draw.content(P(X(k * 1000), 174), anchor: "north", text(5pt)[#(k * 1000)])
  }
  draw.content(P(140, 185), anchor: "center", text(6pt)[圈数])
})
