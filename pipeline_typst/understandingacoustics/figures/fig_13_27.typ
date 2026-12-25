// 图 13.27：管道/腔体的频响谱峰（标注 81 Hz 至 2642 Hz 的 12 个共振峰）
#set page(width: 14cm, height: 6.96cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 557
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 频率 → 像素 x（0 Hz @ x=15，每 100 Hz 约 38.0 px）
#let fx(f) = 15 + f * 0.380
// y 基线 440

// 各共振峰：频率、峰高(px)、半宽(px)
#let peaks = (
  (81, 132, 38, 60), (430, 104, 38, 54), (860, 132, 36, 54), (1290, 185, 34, 50),
  (1720, 187, 34, 50), (2010, 384, 9, 85), (2056, 340, 9, 78), (2150, 236, 12, 76),
  (2186, 372, 9, 79), (2387, 388, 11, 86), (2580, 246, 11, 80), (2642, 320, 11, 80),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 频响曲线（各峰洛伦兹叠加）
  let curve = range(0, 1076).map(i => {
    let x = 8 + i
    let f = (x - 15) / 0.380
    let s = 0.0
    for (fp, amp, w, q) in peaks {
      s += amp / (1 + calc.pow((f - fp) / w, 1.6))
    }
    P(x, 440 - s)
  })
  draw.line(..curve, stroke: 1.6pt + ink)
  // 右端虚线尾段
  draw.line(P(1022, 340), P(1082, 430), stroke: (paint: ink, thickness: 1.4pt, dash: (4pt, 3pt)))

  // 横轴与刻度
  draw.line(P(10, 440), P(1090, 440), stroke: 2pt + ink)
  for k in range(0, 29) {
    let x = fx(k * 100)
    let major = calc.rem(k, 2) == 0
    draw.line(P(x, 440), P(x, 440 + if major { 12 } else { 6 }), stroke: 1.4pt + ink)
    if major {
      draw.content(P(x, 470), anchor: "center", text(size: 9pt, fill: ink)[#(k * 100)])
    }
  }
  draw.content(P(562, 512), anchor: "center", text(size: 13pt, fill: ink)[FREQ (HZ)])

  // 峰标注与箭头
  let labels = (
    (81, 222, 28), (430, 270, 26), (860, 228, 30), (1290, 182, 42), (1720, 172, 40),
    (2010, 16, 165), (2056, 42, 80), (2150, 152, 78), (2186, 54, 148), (2387, 86, 106),
    (2580, 152, 88), (2642, 110, 102),
  )
  for (f, ty, ay) in labels {
    let x = fx(f)
    draw.content(P(x + 6, ty), anchor: "center", text(size: 9pt, fill: ink)[#f])
    draw.line(P(x, ty + 10), P(x, ay - 6), stroke: 1.2pt + ink)
    draw.line(P(x, ay - 6), P(x - 4, ay - 16), stroke: 1.2pt + ink)
    draw.line(P(x, ay - 6), P(x + 4, ay - 16), stroke: 1.2pt + ink)
  }
})
