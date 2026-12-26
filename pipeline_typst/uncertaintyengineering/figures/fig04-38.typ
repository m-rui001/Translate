// =====================================================================
// 图 4.38 —— 最大振动幅值的概率密度函数（两种工况/来源对比）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-38.png（922×699 px）
// 画面：横轴“最大振动幅值 (m/s²/V)”（12–17），纵轴“概率密度函数”（0–1.8）。
// 虚线钟形曲线中心约 13.10、实线钟形曲线中心约 14.14，两者峰高均约 1.66；
// 横轴附近用 × 标出样本点位置。
// 两条曲线经原图逐列采样后拟合为高斯形，采样点坐标见下；坐标轴按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 922
#set page(width: 14cm, height: 699 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 坐标轴几何（原图像素）：x=91..901 对应幅值 12..17；y=607 对应密度 0，325 px/单位
#let ox = 91
#let oy = 607
#let sx = 162.0   // px per (m/s²/V)
#let sy = 325.0   // px per density unit

// 数据坐标 → 图像素坐标
#let dx(v) = ox + (v - 12) * sx
#let dy(d) = oy - d * sy

// 高斯钟形曲线（数据坐标）
#let bell(mu, sigma, peak, step: 0.02) = {
  let pts = ()
  for i in range(0, 190) {
    let v = 12 + i * step
    let t = (v - mu) / sigma
    let d = peak * calc.exp(-0.5 * t * t)
    if d > 0.004 {
      pts.push((dx(v), dy(d)))
    }
  }
  pts
}

#canvas({
  draw.rect(P(0, 0), P(922, 699), fill: white, stroke: none)

  // --- 1. 坐标轴 ---
  draw.line(P(ox, oy), P(905, oy), stroke: 1.2pt + c-ink)
  draw.line(P(ox, 18), P(ox, oy), stroke: 1.2pt + c-ink)

  // y 轴刻度与标签（0..1.8，步长 0.2）
  for k in range(10) {
    let val = k * 0.2
    let yy = dy(val)
    draw.line(P(ox - 9, yy), P(ox, yy), stroke: 1.0pt + c-ink)
    let label = if k == 0 { "0" } else if calc.rem(k, 5) == 0 { str(k / 5) } else { str(calc.round(val, digits: 1)) }
    draw.content(P(ox - 14, yy), text(size: 10.5pt)[#label], anchor: "east")
  }
  // x 轴刻度与标签（12..17，步长 0.5）
  for k in range(11) {
    let val = 12 + k * 0.5
    let xx = dx(val)
    draw.line(P(xx, oy), P(xx, oy + 8), stroke: 1.0pt + c-ink)
    let label = if calc.rem(k, 2) == 0 { str(int(val)) } else { str(val) }
    draw.content(P(xx, oy + 27), text(size: 10.5pt)[#label], anchor: "center")
  }

  // --- 2. 两条概率密度曲线 ---
  // 虚线曲线：原图峰值 x≈281 px（13.17），σ≈0.232，峰高 1.65
  draw.line(..bell(13.17, 0.232, 1.65).map(p => P(p.at(0), p.at(1))), stroke: (paint: c-ink, thickness: 1.2pt, dash: "dashed"))
  // 实线曲线：原图峰值 x≈447 px（14.20），σ≈0.232，峰高 1.65
  draw.line(..bell(14.20, 0.232, 1.65).map(p => P(p.at(0), p.at(1))), stroke: 1.2pt + c-ink)

  // --- 3. 横轴上的样本点标记 × ---
  let marks = (13.05, 13.22, 13.51, 14.17, 14.28, 14.38, 14.50, 14.73, 16.31)
  for v in marks {
    let xx = dx(v)
    let yy = oy - 1
    draw.line(P(xx - 5, yy - 5), P(xx + 5, yy + 5), stroke: 1.0pt + c-ink)
    draw.line(P(xx - 5, yy + 5), P(xx + 5, yy - 5), stroke: 1.0pt + c-ink)
  }

  // --- 4. 轴标题 ---
  // 纵轴：概率密度函数（旋转 -90°，自下而上）
  draw.content(
    P(23, 320),
    text(size: 12pt, rotate(-90deg, reflow: true)[概率密度函数]),
    anchor: "center",
  )
  // 横轴标题（含上标 2）
  draw.content(
    P(490, 672),
    text(size: 12.5pt)[最大振动幅值（m/s#super[2]/V）],
    anchor: "center",
  )
})
