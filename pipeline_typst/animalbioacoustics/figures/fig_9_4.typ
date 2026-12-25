// 图 9.4 九种常见概率分布的 PMF/PDF 直方图（3×3；红/紫/青/蓝/深蓝/绿/深紫/棕/灰）
#set page(width: 13cm, height: 11.10cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1143
#let H = 976
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(232)

// 直方图面板：x0..x1, y0..y1，条中心/高度列表，颜色
#let hist(x0, y0, x1, y1, title, bars, col, ymax, xticks, xlabel: none) = {
  // 标题条
  draw.rect(P(x0, y0), P(x1, y0 + 24), fill: luma(225), stroke: 0.5pt + luma(160))
  draw.content(P((x0 + x1) / 2, y0 + 12), anchor: "center", text(size: 10pt, fill: ink)[#title])
  // 绘图区
  draw.rect(P(x0, y0 + 24), P(x1, y1), fill: white, stroke: 0.6pt + luma(160))
  let px0 = x0 + 34
  let px1 = x1 - 8
  let py0 = y0 + 32
  let py1 = y1 - 22
  // 网格
  for i in range(0, 4) {
    draw.line(P(px0, py0 + i / 3 * (py1 - py0)), P(px1, py0 + i / 3 * (py1 - py0)), stroke: 0.35pt + gl)
  }
  // 柱子
  let n = bars.len()
  let bw = (px1 - px0) / n
  for (i, h) in bars.enumerate() {
    let hh = calc.max(0.005, h) / ymax * (py1 - py0)
    draw.rect(P(px0 + i * bw, py1 - hh), P(px0 + (i + 1) * bw - 1, py1), fill: col, stroke: 0.5pt + ink)
  }
  // x 刻度标签
  for (frac, s) in xticks {
    draw.content(P(px0 + frac * (px1 - px0), py1 + 12), anchor: "center", text(size: 8pt, fill: ink)[#s])
  }
  // y 刻度（0 与 max）
  draw.content(P(px0 - 6, py1), anchor: "east", text(size: 8pt, fill: ink)[0.0])
  draw.content(P(px0 - 6, py0), anchor: "east", text(size: 8pt, fill: ink)[#ymax])
}

// 高斯柱形生成
#let gauss-bars(xs, mu, sig) = xs.map(x => calc.exp(-calc.pow((x - mu) / sig, 2) / 2) / (sig * 2.5066))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 轴标题
  draw.content(P(26, 500), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[概率质量 p(x) / 密度 f(x)]))
  draw.content(P(570, 962), anchor: "center", text(size: 13pt, fill: ink)[x])

  // 面板尺寸
  let pw = 340
  let ph = 280
  // ===== 第一行 =====
  // Binomial(20,0.2) mean=4：x 0..15，柱
  let xs1 = range(0, 16).map(i => i * 1.0)
  let b1 = xs1.map(x => if x > 20 { 0 } else { (calc.binom(20, calc.floor(x)) * calc.pow(0.2, calc.floor(x)) * calc.pow(0.8, 20 - calc.floor(x))) })
  hist(18 + 0 * 386, 6, 18 + 340, 286, "二项分布（N=20，p=0.2），均值 4", b1, rgb("#b02a3a"), 0.22, ((0, "0"), (0.33, "5"), (0.67, "10"), (1, "15")))
  // Poisson mean=2
  let xs2 = range(0, 16).map(i => i * 1.0)
  let b2 = xs2.map(x => calc.pow(2, x) * calc.exp(-2) / (if x <= 1 { 1 } else { 2 * 6 * 20 }))
  hist(18 + 386, 6, 18 + 386 + 340, 286, "泊松分布，均值 2", b2, rgb("#8a2a8a"), 0.28, ((0, "0"), (0.33, "5"), (0.67, "10"), (1, "15")))
  // Poisson mean=4
  let b3 = xs2.map(x => calc.pow(4, x) * calc.exp(-4) / (if x <= 1 { 1 } else { 2 * 6 * 20 }))
  hist(18 + 772, 6, 18 + 772 + 340, 286, "泊松分布，均值 4", b3, rgb("#3a9a9a"), 0.20, ((0, "0"), (0.33, "5"), (0.67, "10"), (1, "15")))

  // ===== 第二行 =====
  // Beta(0.7,0.3)：U 形，右端高
  let b4 = range(0, 60).map(i => {
    let t = i / 59
    calc.pow(calc.max(0.001, t), -0.3) * calc.pow(calc.max(0.001, 1 - t), -0.7) * 0.25
  })
  hist(18, 300, 18 + 340, 580, "Beta(0.7,0.3)", b4, rgb("#3a5fa8"), 7.0, ((0, "0.00"), (0.33, "0.25"), (0.5, "0.50"), (0.67, "0.75"), (1, "1.00")))
  // Beta(1,1)=Uniform
  let b5 = range(0, 60).map(i => 1.0)
  hist(18 + 386, 300, 18 + 386 + 340, 580, "Beta(1,1)=均匀", b5, rgb("#2a2a8a"), 1.1, ((0, "0.00"), (0.33, "0.25"), (0.5, "0.50"), (0.67, "0.75"), (1, "1.00")))
  // Beta(5,2)
  let b6 = range(0, 60).map(i => {
    let t = i / 59
    calc.pow(t, 4) * calc.pow(1 - t, 1) * 42
  })
  hist(18 + 772, 300, 18 + 772 + 340, 580, "Beta(5,2)", b6, rgb("#1a7a8a"), 2.6, ((0, "0.00"), (0.5, "0.50"), (1, "1.00")))

  // ===== 第三行 =====
  // Gamma(4,7) mean=0.5：x 0..2.5
  let b7 = range(0, 60).map(i => {
    let t = i / 59 * 2.5
    calc.pow(calc.max(0.01, t), 3) * calc.exp(-t / 0.125)
  })
  let m7 = calc.max(..b7)
  hist(18, 594, 18 + 340, 874, "Gamma(4,7)，均值 0.5", b7.map(v => v / m7 * 1.8), rgb("#5a1a8a"), 1.8, ((0, "0.0"), (0.2, "0.5"), (0.4, "1.0"), (0.6, "1.5"), (0.8, "2.0"), (1.0, "2.5")))
  // Gamma(4,7) mean=32：x 0..150
  let b8 = range(0, 60).map(i => {
    let t = i / 59 * 150
    calc.pow(calc.max(0.01, t), 3) * calc.exp(-t / 8)
  })
  let m8 = calc.max(..b8)
  hist(18 + 386, 594, 18 + 386 + 340, 874, "Gamma(4,7)，均值 32", b8.map(v => v / m8 * 0.028), rgb("#b86a6a"), 0.028, ((0, "0"), (0.33, "50"), (0.67, "100"), (1, "150")))
  // Standard Gaussian
  let b9 = range(0, 60).map(i => {
    let t = -3.5 + i / 59 * 7
    calc.exp(-t * t / 2) / 2.5066
  })
  hist(18 + 772, 594, 18 + 772 + 340, 874, "标准高斯", b9, rgb("#a8b8d0"), 0.42, ((0, "-2.5"), (0.28, "0.0"), (0.72, "2.5")))
})
