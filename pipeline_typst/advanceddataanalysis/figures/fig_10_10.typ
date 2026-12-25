// 图 10.10：真实条件方差估计（黑色）与同方差模拟数据上同一程序所得的估计（多条灰线）
#set page(width: 12cm, height: (12 * 778 / 818) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 818
#let H = 778
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let X(x) = 164.5 + (x - 1) * 139.0
#let Y(y) = 648.0 - y * 1.9133
// 确定性伪随机数
#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1414) * 43758.5453
  v - calc.floor(v)
}
// 黑色真实方差曲线控制点（从原图量取）
#let kern = ((0.85,165),(1.0,162),(1.15,80),(1.23,28),(1.4,42),(1.6,46),(1.8,44),(1.95,47),(2.1,30),(2.3,45),(2.5,62),(2.65,80),(2.85,96),(3.05,101),(3.25,65),(3.45,72),(3.6,88),(3.75,125),(3.9,152),(4.15,178),(4.35,197),(4.5,190),(4.7,160),(4.9,115),(5.05,80),(5.15,58),(5.3,48),(5.45,50))
#let smooth(curve, n: 10) = {
  let out = ()
  for i in range(0, curve.len() - 1) {
    let a = curve.at(i)
    let b = curve.at(i + 1)
    for j in range(0, n) {
      let t = j / n
      let tt = (1 - calc.cos(calc.pi * t)) / 2
      out.push(P(X(a.at(0) + (b.at(0) - a.at(0)) * t), Y(a.at(1) + (b.at(1) - a.at(1)) * tt)))
    }
  }
  out.push(P(X(curve.at(-1).at(0)), Y(curve.at(-1).at(1))))
  out
}
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw.rect(P(116, 51), P(809, 672), stroke: 1pt + ink)
  xaxis(P, 672, ((164.5, [1]), (303.5, [2]), (442.5, [3]), (581, [4]), (720, [5])))
  yaxis(P, 116, ((74, [300]), (169.5, [250]), (265, [200]), (361, [150]), (457, [100]), (552.5, [50]), (648, [0])))
  draw.content(P(470, 745), text(size: 8pt)[持续时间（分钟）], anchor: "center")
  draw.content(P(42, 360), text(size: 7.5pt, rotate(-90deg, reflow: true)[线性模型的残差平方（分钟²）]), anchor: "center")
  // 同方差参考虚线（≈ 110）
  draw.line(P(116, Y(110)), P(809, Y(110)), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  // 30 条同方差模拟的方差估计灰线（确定性公式生成，走势与原图一致）
  for k in range(0, 30) {
    let base = 58 + rnd(k + 1) * 78
    let amp = 12 + rnd(k + 31) * 42
    let f1 = 1.1 + rnd(k + 61) * 2.2
    let f2 = 3.0 + rnd(k + 91) * 4.5
    let p1 = rnd(k + 121) * 6.28
    let p2 = rnd(k + 151) * 6.28
    let c = 1.5 + rnd(k + 181) * 2.5
    let pts2 = ()
    for i in range(0, 61) {
      let x = 0.85 + i * (4.6 / 60)
      let env = calc.exp(-((x - c) / 1.9) * ((x - c) / 1.9))
      let yy = base + amp * (0.5 + 0.5 * calc.sin(f1 * x + p1)) * env + 0.55 * amp * calc.sin(f2 * x + p2) * env
      pts2.push(P(X(x), Y(calc.max(4, yy))))
    }
    draw.line(..pts2, stroke: 0.55pt + luma(170))
  }
  // 少数在两端翘起的灰线（拟合边界效应）
  for (k, hi) in ((0, 208), (1, 185), (2, 280), (3, 300), (4, 160)) {
    let pts2 = ()
    for i in range(0, 61) {
      let x = 0.85 + i * (4.6 / 60)
      let yy = 55 + rnd(k + 11) * 35 + (hi - 80) * calc.exp(-((x - 0.85) / 0.35) * ((x - 0.85) / 0.35)) + (hi * 0.5 - 30) * calc.exp(-((x - 5.45) / 0.3) * ((x - 5.45) / 0.3))
      pts2.push(P(X(x), Y(calc.min(298, calc.max(4, yy)))))
    }
    draw.line(..pts2, stroke: 0.55pt + luma(170))
  }
  // 黑色真实曲线
  draw.line(..smooth(kern), stroke: 1.1pt + ink)
})
