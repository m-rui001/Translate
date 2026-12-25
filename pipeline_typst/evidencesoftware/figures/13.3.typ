// =====================================================================
// 图 13.3 —— 不同矩阵大小下的 GPU 计算时间构成（堆叠柱状图）
// 原图：figures/13.3.png（749×744）
// 粉：传输数据到 GPU；绿：GPU 矩阵乘法；蓝：从 GPU 传回结果。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 749
#let H = 744
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(30), lang: "zh", region: "cn")

#context canvas({
  bg()
  let pink = rgb("#f0a0b0")
  let grn = rgb("#70b070")
  let blu = rgb("#70b0e0")
  let x0 = 150
  let x1 = 720
  let yb = 640
  let yt = 30
  let Y(v) = yb - v / 85 * (yb - yt)
  // 横轴按 log2(矩阵大小) 分布：128..2048，共 17 根柱
  axes(x0, yb, x1, yt,
    xt: ((x0 + 40, "128"), (x0 + 190, "512"), (x0 + 310, "896"), (x0 + 430, "1280"), (x0 + 520, "1664"), (x0 + 560, "2048")),
    yt: ((Y(0), "0"), (Y(20), "20"), (Y(40), "40"), (Y(60), "60"), (Y(80), "80")),
    w: 3.0, tick: 12, px: 29, xlabel: [矩阵大小（N x N）], ylabel: [时间（毫秒）])
  let nbar = 17
  for i in range(nbar) {
    let t = i / (nbar - 1)
    let nval = 128 * calc.pow(2, 4 * t)
    let scale = calc.pow(nval / 128, 1.15)
    let h1 = 2.0 * scale
    let h2 = 1.9 * scale
    let h3 = 0.75 * scale
    let bw = 24
    let bx = x0 + 40 + i * 32
    rect(bx, Y(h1), bx + bw, Y(0), fill: pink, c: rgb("#404040"), w: 1.4)
    rect(bx, Y(h1 + h2), bx + bw, Y(h1), fill: grn, c: rgb("#404040"), w: 1.4)
    rect(bx, Y(h1 + h2 + h3), bx + bw, Y(h1 + h2), fill: blu, c: rgb("#404040"), w: 1.4)
  }
  // 图例（左上）
  rect(170, 50, 196, 76, fill: blu, c: black, w: 2.2); txt(206, 63, [从 GPU 传回结果], px: 28, anchor: "west")
  rect(170, 96, 196, 122, fill: grn, c: black, w: 2.2); txt(206, 109, [GPU 矩阵乘法], px: 28, anchor: "west")
  rect(170, 142, 196, 168, fill: pink, c: black, w: 2.2); txt(206, 155, [传输数据到 GPU], px: 28, anchor: "west")
})
