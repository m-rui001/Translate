// 图 22.5　辐射力 F 随速度 v 的变化（双色场）
// 蓝实线与红虚线分别对应两种失谐符号；纵轴单位 ℏkΓ，横轴单位 Γ/k。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1037
#let H = 743
#let w-cm = 11
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 3.5pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let blue = rgb("#3b45b5")
  let red = rgb("#e02020")
  // 绘图区：左 210 右 1020；上 28 下 545
  let X(v) = 210 + (v + 5) / 10 * 810
  let Y(f) = 290 - f / 0.28 * 245
  draw.rect(P(210, 28), P(1020, 545), stroke: 1.4pt + ink, fill: none)
  // 零线
  draw.line(P(210, Y(0)), P(1020, Y(0)), stroke: 0.9pt + rgb("#666666"))
  draw.line(P(X(0), 28), P(X(0), 545), stroke: 0.9pt + rgb("#666666"))
  // x 轴：-5..5，标 -4,-2,0,2,4
  for k in range(0, 11) {
    let v = -5 + k
    let len = if calc.rem(k, 2) == 0 { 16 } else { 8 }
    draw.line(P(X(v), 545), P(X(v), 545 - len), stroke: 1.0pt + ink)
    draw.line(P(X(v), 28), P(X(v), 28 + len), stroke: 1.0pt + ink)
    if calc.rem(k, 2) == 0 and k > 0 and k < 10 {
      draw.content(P(X(v), 588), text(size: 7.9pt)[#v])
    }
  }
  draw.content(P(615, 650), text(size: 8.6pt)[速度 v（Γ / k）])
  // y 轴：-0.2..0.2
  for (f, lab) in ((-0.2, "−0.2"), (-0.1, "−0.1"), (0.0, "0.0"), (0.1, "0.1"), (0.2, "0.2")) {
    draw.line(P(210, Y(f)), P(228, Y(f)), stroke: 1.0pt + ink)
    draw.line(P(1020, Y(f)), P(1002, Y(f)), stroke: 1.0pt + ink)
    draw.content(P(150, Y(f)), text(size: 7.9pt)[#lab])
  }
  draw.content(P(82, 285), text(size: 8.6pt, rotate(-90deg, reflow: true)[力 F（ℏ k Γ）]))

  // 蓝色实线：反对称双峰 + 中心小结构
  let bf = ()
  for k in range(0, 1001) {
    let v = -5 + k * 0.01
    let f = -0.25 * calc.exp(-0.5 * calc.pow((v + 2.02) / 0.36, 2)) + 0.262 * calc.exp(-0.5 * calc.pow((v - 2.02) / 0.42, 2))
    // 中心 v≈0 附近的小峰谷
    f = f - 0.070 * calc.exp(-0.5 * calc.pow((v + 0.12) / 0.10, 2)) + 0.078 * calc.exp(-0.5 * calc.pow((v - 0.28) / 0.10, 2))
    f = f - 0.070 * calc.exp(-0.5 * calc.pow((v - 0.02) / 0.13, 2))
    f = f + 0.012 * calc.exp(-0.5 * calc.pow((v + 0.5) / 0.3, 2))
    bf.push(P(X(v), Y(f)))
  }
  draw.line(..bf, stroke: 2.4pt + blue)
  // 红色虚线：与蓝色大致镜像并略有偏移
  let rf = ()
  for k in range(0, 1001) {
    let v = -5 + k * 0.01
    let f = 0.25 * calc.exp(-0.5 * calc.pow((v + 2.05) / 0.42, 2)) - 0.248 * calc.exp(-0.5 * calc.pow((v - 2.05) / 0.40, 2))
    f = f + 0.072 * calc.exp(-0.5 * calc.pow((v + 0.04) / 0.10, 2)) - 0.070 * calc.exp(-0.5 * calc.pow((v - 0.22) / 0.11, 2))
    f = f - 0.070 * calc.exp(-0.5 * calc.pow((v + 0.05) / 0.10, 2))
    f = f + 0.014 * calc.exp(-0.5 * calc.pow((v - 0.45) / 0.3, 2))
    rf.push(P(X(v), Y(f)))
  }
  draw.line(..rf, stroke: (paint: red, thickness: 2.4pt, dash: "dashed"))
})
