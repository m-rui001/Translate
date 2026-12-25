// 图 26.05　四种分子束的飞行时间（TOF）分布
// (a) CH3COOH 252 K；(b) (C2O2H4)2 365 K；(c) H2O 281 K 与 CH3COOH 275 K；
// (d) (C2O2H4)2 469 K。原图 1452×847 px，坐标沿用原图像素（左上原点）。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1452
#let H = 847
#let w-cm = 15
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// 坐标换算：时间 t（ms）→ 像素 x；归一化计数 v → 像素 y
#let xL(t) = 105 + 120 * t
#let xR(t) = 837 + 160 * t
#let yA(v) = 364 - 336 * v
#let yB(v) = 732 - 347 * v
#let yC(v) = 376 - 344 * v
#let yD(v) = 746 - 356 * v

// 归一化谱线数据（t [ms], v），由原图逐列量取平滑后折线化
#let a-smooth = ((0,0.05),(0.9,0.05),(1.0,0.09),(1.12,0.18),(1.25,0.37),(1.38,0.54),(1.5,0.71),(1.62,0.90),(1.75,0.96),(1.88,1.0),(2.0,0.97),(2.12,0.93),(2.25,0.88),(2.38,0.78),(2.5,0.72),(2.62,0.64),(2.75,0.56),(2.88,0.51),(3.0,0.46),(3.25,0.33),(3.5,0.25),(3.75,0.19),(4.0,0.15),(4.25,0.10),(4.5,0.07),(4.75,0.05),(5.1,0.04))
#let b-smooth = ((0,0.07),(1.0,0.08),(1.12,0.11),(1.25,0.19),(1.38,0.29),(1.5,0.40),(1.62,0.57),(1.75,0.78),(1.88,0.92),(2.0,0.98),(2.1,1.0),(2.2,0.97),(2.38,0.85),(2.5,0.80),(2.62,0.76),(2.75,0.67),(2.88,0.61),(3.0,0.53),(3.12,0.44),(3.25,0.38),(3.38,0.35),(3.5,0.32),(3.62,0.28),(3.75,0.24),(3.88,0.20),(4.0,0.18),(4.25,0.15),(4.5,0.11),(4.75,0.09),(5.1,0.08))
#let c1-smooth = ((0,0.02),(0.55,0.03),(0.62,0.07),(0.7,0.42),(0.8,0.70),(0.9,0.90),(1.0,0.98),(1.05,0.99),(1.1,0.96),(1.2,0.87),(1.3,0.78),(1.4,0.70),(1.5,0.62),(1.6,0.52),(1.7,0.45),(1.8,0.37),(1.9,0.33),(2.0,0.28),(2.1,0.25),(2.2,0.19),(2.3,0.15),(2.4,0.14),(2.5,0.11),(2.6,0.07),(2.8,0.06),(3.0,0.04),(3.2,0.02),(3.8,0.01))
#let c2-smooth = ((0,0.03),(0.9,0.03),(1.0,0.06),(1.1,0.20),(1.2,0.32),(1.3,0.49),(1.4,0.65),(1.5,0.82),(1.6,0.91),(1.7,0.95),(1.8,0.97),(1.9,0.96),(2.0,0.93),(2.1,0.88),(2.2,0.80),(2.3,0.75),(2.4,0.72),(2.5,0.62),(2.6,0.55),(2.7,0.53),(2.8,0.44),(2.9,0.40),(3.0,0.35),(3.1,0.30),(3.2,0.28),(3.3,0.23),(3.4,0.20),(3.5,0.15),(3.6,0.17),(3.7,0.13),(3.8,0.11))
#let d-smooth = ((0,0.16),(1.2,0.16),(1.35,0.22),(1.45,0.40),(1.6,0.65),(1.75,0.84),(1.88,0.90),(2.0,0.87),(2.15,0.80),(2.3,0.64),(2.5,0.47),(2.7,0.35),(2.9,0.31),(3.1,0.24),(3.3,0.20),(3.5,0.16),(3.7,0.15),(3.8,0.14))

// 确定性伪随机数（产生 TOF 通道统计涨落的阶梯形折线）
#let rnd(i) = {
  let z = calc.sin(i * 12.9898 + 78.233) * 43758.5453
  z - calc.floor(z) - 0.5
}

// 在给定平滑曲线上叠加锯齿噪声，生成“测量”折线
#let noisy(pts, xf, yf, amp, seed) = {
  let res = ()
  let k = 0
  for i in range(0, pts.len() - 1) {
    let (t0, v0) = pts.at(i)
    let (t1, v1) = pts.at(i + 1)
    let n = int(calc.max(1, calc.round((t1 - t0) * 46)))
    for j in range(0, n) {
      let s = j / n
      let t = t0 + (t1 - t0) * s
      let v = v0 + (v1 - v0) * s
      let nz = amp * (0.75 * rnd(k * 3.1 + seed) + 0.5 * rnd(k * 7.7 + 2.3 + seed) + 0.25 * rnd(k * 13.1 + 5.7 + seed))
      let vv = calc.max(0.0, calc.min(1.03, v + nz))
      res.push(P(xf(t), yf(vv)))
      k += 1
    }
  }
  let (tl, vl) = pts.at(pts.len() - 1)
  res.push(P(xf(tl), yf(vl)))
  res
}

// 平滑曲线折线
#let smooth(pts, xf, yf) = pts.map(p => P(xf(p.at(0)), yf(p.at(1))))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let axis = 1.0pt + rgb("#222222")
  let curve = 1.05pt + rgb("#111111")
  let thin = 0.75pt + rgb("#111111")

  // 四个面板的坐标框
  draw.rect(P(105, 20), P(718, 376), stroke: axis, fill: none)
  draw.rect(P(105, 376), P(718, 740), stroke: axis, fill: none)
  draw.rect(P(837, 27), P(1445, 382), stroke: axis, fill: none)
  draw.rect(P(837, 382), P(1445, 747), stroke: axis, fill: none)

  // 左列 x 轴刻度（0–5 ms）
  for k in range(0, 6) {
    let x = xL(k)
    draw.line(P(x, 740), P(x, 727), stroke: 0.9pt + rgb("#222222"))
    draw.content(P(x, 760), text(size: 8.2pt)[#str(k)])
  }
  // 右列 x 轴刻度（0–3 ms）
  for k in range(0, 4) {
    let x = xR(k)
    draw.line(P(x, 747), P(x, 734), stroke: 0.9pt + rgb("#222222"))
    draw.content(P(x, 767), text(size: 8.2pt)[#str(k)])
  }

  // 左列 y 轴刻度与数字（面板 a、b 共用左侧标签）
  for (y, s) in ((28, "1.0"), (196, "0.5"), (364, "0")) {
    draw.line(P(105, y), P(120, y), stroke: 0.9pt + rgb("#222222"))
    draw.line(P(718, y), P(703, y), stroke: 0.9pt + rgb("#222222"))
  }
  for (y, s) in ((385, "1.0"), (558, "0.5"), (732, "0")) {
    draw.line(P(105, y), P(120, y), stroke: 0.9pt + rgb("#222222"))
    draw.line(P(718, y), P(703, y), stroke: 0.9pt + rgb("#222222"))
  }
  draw.content(P(70, 28), text(size: 8.2pt)[1.0])
  draw.content(P(70, 196), text(size: 8.2pt)[0.5])
  draw.content(P(70, 348), text(size: 8.2pt)[0])
  draw.content(P(70, 398), text(size: 8.2pt)[1.0])
  draw.content(P(70, 562), text(size: 8.2pt)[0.5])
  draw.content(P(70, 728), text(size: 8.2pt)[0])
  // 右列 y 轴刻度（原图右侧无数字，仅保留刻度）
  for y in (32, 204, 376, 390, 568, 746) {
    draw.line(P(837, y), P(852, y), stroke: 0.9pt + rgb("#222222"))
    draw.line(P(1445, y), P(1430, y), stroke: 0.9pt + rgb("#222222"))
  }

  // 公共坐标轴标题
  draw.content(P(782, 820), text(size: 9.8pt, weight: "bold")[飞行时间（ms）])
  draw.content(P(24, 380), text(size: 9.8pt, weight: "bold", rotate(-90deg, reflow: true)[每 TOF 通道归一化计数]))

  // 面板编号（斜体小写）
  let panel(x, y, s) = draw.content(P(x, y), text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, style: "italic")[#s])
  panel(122, 62, [a])
  panel(122, 420, [b])
  panel(856, 72, [c])
  panel(856, 427, [d])

  // 测量曲线（带噪声）与平滑拟合曲线
  let draw-curve(sm, xf, yf, amp, seed, ymin, ymax) = {
    draw.line(..noisy(sm, xf, yf, amp, seed), stroke: curve)
    draw.line(..smooth(sm, xf, yf), stroke: thin)
  }
  draw-curve(a-smooth, xL, yA, 0.030, 1.0, 0.0, 1.02)
  draw-curve(b-smooth, xL, yB, 0.045, 2.0, 0.0, 1.02)
  draw-curve(c1-smooth, xR, yC, 0.019, 3.0, 0.0, 1.02)
  draw-curve(c2-smooth, xR, yC, 0.021, 4.0, 0.0, 1.02)
  draw-curve(d-smooth, xR, yD, 0.100, 5.0, 0.0, 1.02)

  // 各分子/温度标签
  let label(x, y, s) = draw.content(P(x, y), text(size: 8.8pt)[#s])
  label(588, 82, [CH#sub[3]COOH])
  label(564, 118, [252K])
  label(585, 445, [(C#sub[2]O#sub[2]H#sub[4])#sub[2]])
  label(570, 482, [365K])
  label(912, 115, [H#sub[2]O])
  label(912, 150, [281K])
  label(1336, 115, [CH#sub[3]COOH])
  label(1345, 150, [275K])
  label(1020, 452, [(C#sub[2]O#sub[2]H#sub[4])#sub[2]])
  label(1010, 490, [469K])
})
