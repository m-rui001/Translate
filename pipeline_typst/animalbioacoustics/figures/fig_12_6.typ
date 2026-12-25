// 图 12.6 三种昆虫的目标强度（Target strength, dB at 1 m）随回声定位频率（10–100 kHz）的变化
#set page(width: 9cm, height: 11.50cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 552
#let H = 705
#let u = 9 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#2a4fa8")
#let line(d, stroke) = draw.line(..d, stroke: stroke)
#let curve(fn, x0, x1, n: 80) = {
  let pts = ()
  for i in range(0, n + 1) {
    let x = x0 + (x1 - x0) * i / n
    let y = fn(x)
    pts.push(P(x, y))
  }
  pts
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 82
  let x1 = 520
  let y0 = 60
  let y1 = 580
  // 坐标：x 对数 10..100 kHz；y 线性 -80..-40 dB
  let fx(f) = x0 + (calc.log(f, base: 10) - 1) / (2 - 1) * (x1 - x0)
  let fy(v) = y1 - (v + 80) / 40 * (y1 - y0)
  // 网格
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.0pt + ink)
  for v in range(0, 9).map(i => -80 + i * 5) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.3pt + luma(215))
    draw.line(P(x0 - 5, fy(v)), P(x0, fy(v)), stroke: 0.7pt + ink)
    draw.content(P(x0 - 9, fy(v)), anchor: "east", text(size: 8pt, fill: ink)[#v])
  }
  for f in (10, 25, 50, 100) {
    draw.line(P(fx(f), y0), P(fx(f), y1), stroke: 0.35pt + luma(215))
    draw.line(P(fx(f), y1), P(fx(f), y1 + 5), stroke: 0.7pt + ink)
    draw.content(P(fx(f), y1 + 17), anchor: "center", text(size: 8pt, fill: ink)[#f])
  }
  for f in (12, 15, 20, 30, 40, 60, 70, 80, 90) {
    draw.line(P(fx(f), y1), P(fx(f), y1 + 3), stroke: 0.5pt + ink)
  }
  draw.content(P((x0 + x1) / 2, y1 + 44), anchor: "center", text(size: 9.4pt, fill: ink)[回声定位频率（kHz）])
  draw.content(P(22, (y0 + y1) / 2), anchor: "center", text(size: 9.4pt, fill: ink, rotate(-90deg, reflow: true)[目标强度（dB at 1 m）]))
  // 三条曲线（低频段上升，高频段饱和）
  // Caddisflies 8-9 mm：平台 -46 dB
  let f1(f) = -46 - 14 / (1 + calc.pow(f / 22, 1.0))
  // Large midges 4-5 mm：平台 -58 dB，约 25-40 kHz 上升
  let f2(f) = -58 - 16 / (1 + calc.pow(f / 32, 1.4))
  // Small midges 2.6-3.1 mm：平台 -70 dB，约 40-55 kHz 上升
  let f3(f) = -70 - 17 / (1 + calc.pow(f / 47, 1.8))
  let c1 = ()
  let c2 = ()
  let c3 = ()
  for i in range(0, 121) {
    let f = 10 * calc.pow(10, i / 120)
    c1.push(P(fx(f), fy(calc.max(-80, f1(f)))))
    c2.push(P(fx(f), fy(calc.max(-80, f2(f)))))
    c3.push(P(fx(f), fy(calc.max(-80, f3(f)))))
  }
  draw.line(..c1, stroke: 2.0pt + ink)
  draw.line(..c2, stroke: 2.0pt + luma(110))
  draw.line(..c3, stroke: 2.0pt + luma(150))
  // 曲线标签
  draw.content(P(255, 236), anchor: "west", text(size: 9pt, fill: ink)[石蛾])
  draw.content(P(255, 256), anchor: "west", text(size: 9pt, fill: ink)[8–9 mm])
  draw.content(P(345, 404), anchor: "west", text(size: 9pt, fill: ink)[大型摇蚊])
  draw.content(P(345, 424), anchor: "west", text(size: 9pt, fill: ink)[4–5 mm])
  draw.content(P(405, 536), anchor: "west", text(size: 9pt, fill: ink)[小型摇蚊])
  draw.content(P(405, 556), anchor: "west", text(size: 9pt, fill: ink)[2.6–3.1 mm])
})
