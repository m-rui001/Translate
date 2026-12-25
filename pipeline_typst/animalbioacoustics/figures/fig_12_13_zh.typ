// 图 12.13 (A) 单个回声定位咔哒声的波形（负声压 vs 时间 µs）；(B) 其能量谱（dB vs 频率 kHz）
#set page(width: 12cm, height: 5.76cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 956
#let H = 459
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：(A) 波形 =====
  draw.content(P(60, 34), anchor: "west", text(size: 11pt, weight: "bold", fill: ink)[(A)])
  let x0 = 84
  let x1 = 430
  let y0 = 60
  let y1 = 370
  // 时间 0..600 µs；压力 -1.0..0.2
  let ft(t) = x0 + t / 600 * (x1 - x0)
  let fp(v) = y1 - (v + 1.0) / 1.2 * (y1 - y0)
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.9pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.9pt + ink)
  for v in (-1.0, -0.8, -0.6, -0.4, -0.2, 0.0, 0.2) {
    draw.line(P(x0, fp(v)), P(x1, fp(v)), stroke: 0.25pt + luma(215))
    draw.content(P(x0 - 5, fp(v)), anchor: "east", text(size: 7pt, fill: ink)[#v])
  }
  for t in range(0, 7).map(i => i * 100) {
    draw.line(P(ft(t), y1), P(ft(t), y1 + 4), stroke: 0.6pt + ink)
    draw.content(P(ft(t), y1 + 14), anchor: "center", text(size: 7pt, fill: ink)[#t])
  }
  draw.content(P((x0 + x1) / 2, y1 + 34), anchor: "center", text(size: 9pt, fill: ink)[时间（µs）])
  draw.content(P(26, (y0 + y1) / 2), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[声压（Pa）]))
  // 波形：t=120 µs 开始，负向双峰（约 -0.95，再 -0.5），指数衰减振铃
  let pts = ()
  for i in range(0, 601) {
    let t = i
    let env = if t >= 110 { calc.exp(-(t - 110) / 85) } else { 0.0 }
    let y = -env * (0.92 * calc.sin((t - 110) / 19) + 0.28 * calc.sin((t - 110) / 6.5))
    pts.push(P(ft(t), fp(calc.max(-1.05, y))))
  }
  draw.line(..pts, stroke: 1.3pt + ink)

  // ===== 右：(B) 谱 =====
  draw.content(P(500, 34), anchor: "west", text(size: 11pt, weight: "bold", fill: ink)[(B)])
  let rx0 = 540
  let rx1 = 900
  let ry0 = 60
  let ry1 = 370
  // 频率 0..250 kHz；dB -60..0
  let ff(f) = rx0 + f / 250 * (rx1 - rx0)
  let fd(v) = ry1 - (v + 60) / 60 * (ry1 - ry0)
  draw.line(P(rx0, ry0), P(rx0, ry1), stroke: 0.9pt + ink)
  draw.line(P(rx0, ry1), P(rx1, ry1), stroke: 0.9pt + ink)
  for v in (-60, -50, -40, -30, -20, -10, 0) {
    draw.line(P(rx0, fd(v)), P(rx1, fd(v)), stroke: 0.25pt + luma(215))
    draw.content(P(rx0 - 5, fd(v)), anchor: "east", text(size: 7pt, fill: ink)[#v])
  }
  for f in (0, 50, 100, 150, 200, 250) {
    draw.line(P(ff(f), ry1), P(ff(f), ry1 + 4), stroke: 0.6pt + ink)
    draw.content(P(ff(f), ry1 + 14), anchor: "center", text(size: 7pt, fill: ink)[#f])
  }
  draw.content(P((rx0 + rx1) / 2, ry1 + 34), anchor: "center", text(size: 9pt, fill: ink)[频率（kHz）])
  draw.content(P(482, (ry0 + ry1) / 2), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[dB]))
  // 谱：单峰约 130 kHz，主瓣 + 旁瓣
  let sp = ()
  for i in range(0, 501) {
    let f = i / 2
    let main = -2.5 - 38 * calc.pow(calc.abs((f - 132) / 52), 0.85)
    let lobe = -14 * calc.exp(-((f - 42) / 22) * ((f - 42) / 22)) - 18 * calc.exp(-((f - 215) / 22) * ((f - 215) / 22))
    let v = calc.max(-60, calc.min(0, main + lobe))
    sp.push(P(ff(f), fd(v)))
  }
  draw.line(..sp, stroke: 1.4pt + ink)
})
