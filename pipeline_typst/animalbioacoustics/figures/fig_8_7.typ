// 图 8.7 20–60 Hz 低频声谱热图（黄-橙-红-黑能量分布）
#set page(width: 10.5cm, height: 6.82cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 561
#let H = 364
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

// 热图能量：用大量小椭圆叠加模拟，强度 0..1 映射黄→橙→红→黑
#let heat(x0, y0, x1, y1, tmax, fmin, fmax, blobs) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#fffbe8"), stroke: none)
  let tx(t) = x0 + t / tmax * (x1 - x0)
  let fy(f) = y1 - (f - fmin) / (fmax - fmin) * (y1 - y0)
  // 背景黄雾
  for i in range(0, 60) {
    let t = 1 + calc.rem(calc.abs(calc.sin(i * 12.9898) * 437), 16)
    let f = fmin + 2 + calc.rem(calc.abs(calc.sin(i * 78.233) * 437), (fmax - fmin - 4))
    draw.circle(P(tx(t), fy(f)), radius: 9 * u, fill: rgb("#fff0b0").transparentize(62%), stroke: none)
  }
  // 能量斑块（由外向内层叠）
  for b in blobs {
    let (ct, cf, wt, wf, amp) = b
    for layer in range(0, 7) {
      let frac = 1 - layer / 7 * 0.72
      let amp2 = amp * (0.4 + layer / 7 * 0.6)
      let col = if amp2 < 0.30 { rgb("#ffe08a") } else if amp2 < 0.48 { rgb("#f8a83a") } else if amp2 < 0.64 { rgb("#e86a1a") } else if amp2 < 0.80 { rgb("#c9301a") } else { rgb("#5a1408") }
      let pts = ()
      for k in range(36) {
        let a = k * 10deg
        pts.push(P(tx(ct + calc.cos(a) * wt * frac), fy(cf + calc.sin(a) * wf * frac)))
      }
      draw.line(..pts, close: true, fill: col.transparentize(30%), stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 60
  let x1 = 548
  let y0 = 8
  let y1 = 314
  heat(x0, y0, x1, y1, 20, 20, 65, (
    (4.5, 30, 1.6, 3.0, 0.90),
    (5.2, 25, 1.8, 1.8, 0.98),
    (4.0, 36, 1.4, 4.0, 0.60),
    (6.0, 40, 1.0, 1.6, 0.55),
    (14.0, 42, 1.5, 3.5, 0.72),
    (15.0, 26, 1.8, 2.4, 0.92),
    (17.2, 25, 1.2, 1.2, 0.96),
    (8.5, 28, 1.4, 1.8, 0.50),
  ))
  // 坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.9pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.9pt + ink)
  for f in (20, 30, 40, 50, 60) {
    let y = y1 - (f - 20) / 45 * (y1 - y0)
    draw.line(P(x0 - 5, y), P(x0, y), stroke: 0.7pt + ink)
    draw.content(P(x0 - 10, y), anchor: "east", text(size: 11pt, fill: ink)[#f])
  }
  for t in (0, 5, 10, 15, 20) {
    let x = x0 + t / 20 * (x1 - x0)
    draw.line(P(x, y1), P(x, y1 + 5), stroke: 0.7pt + ink)
    draw.content(P(x, y1 + 18), anchor: "center", text(size: 11pt, fill: ink)[#t])
  }
  draw.content(P((x0 + x1) / 2, y1 + 38), anchor: "center", text(size: 12pt, fill: ink)[时间（s）])
  draw.content(P(24, (y0 + y1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[频率（Hz）]))
})
