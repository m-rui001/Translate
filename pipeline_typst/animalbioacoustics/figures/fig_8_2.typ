// 图 8.2 两段动物声音的灰度声谱图：(左) 0..500 Hz 的调频曲线 (右) 10..50 Hz 的台阶状下降
#set page(width: 13cm, height: 6.89cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 832
#let H = 441
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

// 灰色噪声背景：确定性伪随机斑块
#let noisebg(x0, y0, x1, y1, seed, n: 420) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: luma(215), stroke: none)
  for i in range(n) {
    let x = x0 + calc.rem(calc.abs(calc.sin(i * 12.9898 + seed) * 437) * 1.0, x1 - x0 - 4)
    let y = y0 + calc.rem(calc.abs(calc.sin(i * 78.233 + seed) * 437) * 1.0, y1 - y0 - 4)
    let g = calc.floor(150 + calc.abs(calc.sin(i * 3.7)) * 95)
    let w = 4 + calc.floor(calc.abs(calc.sin(i * 1.3)) * 8)
    draw.line(P(x, y), P(x + w, y + calc.sin(i) * 2), stroke: 2.4pt + luma(g))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左图：0.5..1.5 s, 100..500 Hz =====
  let lx0 = 52
  let lx1 = 372
  let ly0 = 10
  let ly1 = 340
  noisebg(lx0, ly0, lx1, ly1, 1.0)
  draw.rect(P(lx0, ly0), P(lx1, ly1), fill: none, stroke: 0.4pt + luma(160))
  // 深色轨迹：从 (0.55s, 120Hz) 上升到 (1.0s, 300Hz) 再下弯到 (1.15s, 150Hz)
  let fx(t) = lx0 + t / 1.5 * (lx1 - lx0)
  let fy(f) = ly1 - f / 500 * (ly1 - ly0)
  let c1 = ((0.50, 110), (0.60, 125), (0.70, 150), (0.80, 195), (0.90, 240), (1.00, 275), (1.06, 260), (1.12, 215), (1.16, 160))
  draw.line(..c1.map(((t, f)) => P(fx(t), fy(f))), stroke: 7pt + luma(35))
  draw.line(..c1.map(((t, f)) => P(fx(t), fy(f))), stroke: 3pt + luma(20))
  // 坐标轴
  draw.line(P(lx0, ly0), P(lx0, ly1), stroke: 0.9pt + ink)
  draw.line(P(lx0, ly1), P(lx1, ly1), stroke: 0.9pt + ink)
  for (f, y) in ((100, fy(100)), (200, fy(200)), (300, fy(300)), (400, fy(400)), (500, fy(500))) {
    draw.line(P(lx0 - 5, y), P(lx0, y), stroke: 0.7pt + ink)
    draw.content(P(lx0 - 10, y), anchor: "east", text(size: 11pt, fill: ink)[#f])
  }
  for (t, s) in ((0.5, "0.5"), (1.0, "1"), (1.5, "1.5")) {
    let x = fx(t)
    draw.line(P(x, ly1), P(x, ly1 + 5), stroke: 0.7pt + ink)
    draw.content(P(x, ly1 + 18), anchor: "center", text(size: 11pt, fill: ink)[#s])
  }
  draw.content(P(214, 380), anchor: "center", text(size: 12pt, fill: ink)[Time [s]])
  draw.content(P(22, (ly0 + ly1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[Frequency [Hz]]))

  // ===== 右图：5..30 s, 10..50 Hz =====
  let rx0 = 470
  let rx1 = 790
  let ry0 = 10
  let ry1 = 340
  noisebg(rx0, ry0, rx1, ry1, 2.3)
  draw.rect(P(rx0, ry0), P(rx1, ry1), fill: none, stroke: 0.4pt + luma(160))
  let gx(t) = rx0 + (t - 2) / 30 * (rx1 - rx0)
  let gy(f) = ry1 - (f - 10) / 40 * (ry1 - ry0)
  // 台阶状轨迹：25 Hz 平台（5..15 s）→ 垂直下降到 18 Hz（15..17）→ 平台到 28 s
  let c2 = ((5, 25.5), (10, 25.2), (14.8, 25.5), (15.5, 24.5), (15.8, 18.5), (17, 18.2), (22, 18.4), (28, 18.0))
  draw.line(..c2.map(((t, f)) => P(gx(t), gy(f))), stroke: 6pt + luma(35))
  draw.line(..c2.map(((t, f)) => P(gx(t), gy(f))), stroke: 2.6pt + luma(15))
  draw.line(P(rx0, ry0), P(rx0, ry1), stroke: 0.9pt + ink)
  draw.line(P(rx0, ry1), P(rx1, ry1), stroke: 0.9pt + ink)
  for f in (10, 20, 30, 40, 50) {
    let y = gy(f)
    draw.line(P(rx0 - 5, y), P(rx0, y), stroke: 0.7pt + ink)
    draw.content(P(rx0 - 10, y), anchor: "east", text(size: 11pt, fill: ink)[#f])
  }
  for t in (10, 20, 30) {
    let x = gx(t)
    draw.line(P(x, ry1), P(x, ry1 + 5), stroke: 0.7pt + ink)
    draw.content(P(x, ry1 + 18), anchor: "center", text(size: 11pt, fill: ink)[#t])
  }
  draw.content(P(630, 380), anchor: "center", text(size: 12pt, fill: ink)[Time [s]])
  draw.content(P(440, (ry0 + ry1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[Frequency [Hz]]))
})
