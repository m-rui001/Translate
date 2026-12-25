// =====================================================================
// 图 11.39 —— 约 300 个 Java 项目的路径覆盖率与被杀变异体百分比
// 原图：figures/11.39.png（757×751）
// 空心圆颜色表示 LOC（10¹~10⁵）；红/绿/蓝线为 Beta/glm 回归模型与 95% CI。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 757
#let H = 751
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, circle, txt, axes, smooth, bg, st) = (K.P, K.L, K.line, K.circle, K.txt, K.axes, K.smooth, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(34), lang: "zh", region: "cn")

#context canvas({
  bg()
  let yel = rgb("#f0f010")
  let grn = rgb("#10e810")
  let blu = rgb("#1020f0")
  let pur = rgb("#b010e0")
  let cyan = rgb("#10e0e0")
  let x0 = 140
  let x1 = 720
  let yb = 640
  let yt = 34
  let X(v) = x0 + v * (x1 - x0)
  let Y(v) = yb - v / 1.02 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(0), "0.0"), (X(0.2), "0.2"), (X(0.4), "0.4"), (X(0.6), "0.6"), (X(0.8), "0.8"), (X(1.0), "1.0")),
    yt: ((Y(0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8"), (Y(1.0), "1.0")),
    w: 3.2, tick: 12, px: 32, xlabel: [路径覆盖], ylabel: [杀死变异体百分比])

  // 散点：按 LOC 分五组颜色，生成确定性分布
  let palettes = (yel, grn, blu, pur, cyan)
  for g in range(5) {
    let n = 58
    for i in range(n) {
      let k = g * 97 + i
      let r1 = calc.fract(calc.sin(k * 12.9898 + 1.7) * 43758.5453)
      let r2 = calc.fract(calc.sin(k * 78.233 + 3.3) * 12345.678)
      let r3 = calc.fract(calc.sin(k * 37.719 + 5.1) * 24680.135)
      let xv = calc.abs(r1)
      let base = 0.06 + 0.84 * calc.pow(xv, 0.55)
      let yv = calc.max(0, calc.min(0.98, base + (r2 - 0.5) * 0.52))
      let rad = 7.0 + g * 1.5 + r3 * 4
      circle(X(xv), Y(yv), rad, c: palettes.at(g), w: 2.6)
    }
  }
  // 红：Beta 回归（S 形上升）
  let beta = ()
  for i in range(41) {
    let t = i / 40
    let v = 1 - calc.pow(1 - calc.pow(t, 0.62), 2.1)
    beta.push((X(t), Y(calc.min(0.97, calc.max(0, 0.02 + 0.94 * v)))))
  }
  line(beta, c: rgb("#e01010"), w: 3.2)
  // 蓝：95% 置信带上下界（两条蓝线）
  let up = ()
  let lo = ()
  for i in range(41) {
    let t = i / 40
    let v = 1 - calc.pow(1 - calc.pow(t, 0.62), 2.1)
    let w = 0.06 * calc.sin(calc.pi * t) + 0.015
    up.push((X(t), Y(calc.min(0.97, 0.02 + 0.94 * v + w))))
    lo.push((X(t), Y(calc.min(0.97, 0.02 + 0.94 * v - w))))
  }
  line(up, c: blu, w: 2.8)
  line(lo, c: blu, w: 2.8)
  // 绿：glm 回归
  let glm = ()
  for i in range(41) {
    let t = i / 40
    let v = calc.pow(t, 0.48) * 0.97
    glm.push((X(t), Y(calc.min(0.98, 0.02 + v))))
  }
  line(glm, c: rgb("#10e010"), w: 3.0)
  // 图例（右下角）：黄色/青色/品红空心圆
  circle(560, 470, 10, fill: yel, c: yel, w: 2.4)
  txt(582, 470, $10^1$, px: 34, anchor: "west")
  circle(560, 515, 10, fill: cyan, c: cyan, w: 2.4)
  txt(582, 515, [代码行数 $approx 10^3$], px: 34, anchor: "west")
  circle(560, 560, 10, fill: rgb("#f0b0c0"), c: rgb("#e01060"), w: 2.4)
  txt(582, 560, $10^5$, px: 34, anchor: "west")
})
