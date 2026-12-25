// 图 4.17 六种典型信号的时域波形（左列）与幅度谱（右列）
#set page(width: 12.5cm, height: 14.37cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1126
#let H = 1295
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let gl = luma(205)

// 通用：一行波形 + 一行频谱的子图框
// 左框：x 0..5（a,b）或 0..20（c-f），y -1..1
#let waveframe(x0, y0, x1, y1, tmax, label) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + ink)
  for i in range(1, 5) {
    let x = x0 + i / 5 * (x1 - x0)
    draw.line(P(x, y0), P(x, y1), stroke: 0.35pt + gl)
  }
  for i in range(1, 2) {
    let y = y0 + i / 2 * (y1 - y0)
    draw.line(P(x0, y), P(x1, y), stroke: 0.35pt + gl)
  }
  draw.content(P(x0 - 10, y0 + 10), anchor: "east", text(size: 8.6pt, fill: ink)[1])
  draw.content(P(x0 - 10, (y0 + y1) / 2), anchor: "east", text(size: 8.6pt, fill: ink)[0])
  draw.content(P(x0 - 10, y1 - 6), anchor: "east", text(size: 8.6pt, fill: ink)[-1])
  draw.content(P(x0 - 32, (y0 + y1) / 2), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[h(t)]))
  draw.content(P(14, y0 - 14), anchor: "west", text(size: 11pt, fill: ink)[#label])
  if tmax == 5 {
    for (i, s) in ((0, "0"), (1, "1"), (2, "2"), (3, "3"), (4, "4"), (5, "5")) {
      draw.content(P(x0 + i / 5 * (x1 - x0), y1 + 14), anchor: "center", text(size: 8.4pt, fill: ink)[#s])
    }
  } else {
    for (i, s) in ((0, "0"), (1, "5"), (2, "10"), (3, "15"), (4, "20")) {
      draw.content(P(x0 + i / 4 * (x1 - x0), y1 + 14), anchor: "center", text(size: 8.4pt, fill: ink)[#s])
    }
  }
  draw.circle(P(x0 + 6, y0 - 18), radius: 5 * u, stroke: 0.7pt + ink, fill: white)
}

// 频谱框：x 0..fmax（a,b:10000; c-f:2000）或 0..2500；y -40..0 dB
#let specframe(x0, y0, x1, y1, fmax, xticks, label) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + ink)
  let fy(db) = y1 - (db + 40) / 40 * (y1 - y0)
  for db in (-40, -20, 0) {
    let y = fy(db)
    draw.line(P(x0, y), P(x1, y), stroke: 0.4pt + gl)
    draw.content(P(x0 - 8, y), anchor: "east", text(size: 8.4pt, fill: ink)[#db])
  }
  for t in xticks {
    draw.content(P(x0 + t / fmax * (x1 - x0), y1 + 14), anchor: "center", text(size: 8.4pt, fill: ink)[#t])
  }
  draw.content(P(x0 - 38, (y0 + y1) / 2), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[|H(f)| (dB)]))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 列标题
  draw.content(P(330, 22), anchor: "center", text(size: 14pt, weight: "bold", fill: ink)[波形])
  draw.content(P(880, 22), anchor: "center", text(size: 14pt, weight: "bold", fill: ink)[频谱])
  // 底部横轴标题
  draw.content(P(330, 1255), anchor: "center", text(size: 14pt, weight: "bold", fill: ink)[时间（ms）])
  draw.content(P(880, 1255), anchor: "center", text(size: 14pt, weight: "bold", fill: ink)[频率（Hz）])

  let xl0 = 96
  let xl1 = 556
  let xr0 = 650
  let xr1 = 1110
  let row-h = 185
  let row-gap = 30
  let ystart = 60

  // ---------- (a) 1 kHz 正弦 ----------
  let y0 = ystart
  let y1 = y0 + row-h
  waveframe(xl0, y0, xl1, y1, 5, "a)")
  // 5 个周期正弦
  let pts = ()
  for i in range(0, 501) {
    let t = i / 100
    pts.push(P(xl0 + t / 5 * (xl1 - xl0), (y0 + y1) / 2 - 0.82 * calc.sin(t * 2 * 360deg) * (y1 - y0) / 2))
  }
  draw.line(..pts, stroke: 0.9pt + ink)
  specframe(xr0, y0, xr1, y1, 10000, (0, 2000, 4000, 6000, 8000, 10000), "a)")
  // 1 kHz 单谱线
  draw.line(P(xr0 + 0.1 * (xr1 - xr0), y0), P(xr0 + 0.1 * (xr1 - xr0), y1), stroke: 1.2pt + ink)

  // ---------- (b) 1 kHz 方波/准方波 ----------
  let y0 = y1 + row-gap
  let y1 = y0 + row-h
  waveframe(xl0, y0, xl1, y1, 5, "b)")
  let pts = ()
  for i in range(0, 1001) {
    let t = i / 200
    let s = calc.sin(t * 2 * 360deg)
    // 五阶谐波叠加近似方波
    let v = 0.82 * (calc.sin(t * 2 * 360deg) + calc.sin(t * 2 * 360deg * 3) / 3 + calc.sin(t * 2 * 360deg * 5) / 5) * 0.85
    pts.push(P(xl0 + t / 5 * (xl1 - xl0), (y0 + y1) / 2 - v * (y1 - y0) / 2))
  }
  draw.line(..pts, stroke: 0.9pt + ink)
  specframe(xr0, y0, xr1, y1, 10000, (0, 2000, 4000, 6000, 8000, 10000), "b)")
  // 奇次谐波谱线：1k,3k,5k,7k
  for (f, db) in ((1000, 0), (3000, -9.5), (5000, -14), (7000, -17)) {
    let x = xr0 + f / 10000 * (xr1 - xr0)
    let yy = y1 - (db + 40) / 40 * (y1 - y0)
    draw.line(P(x, y1), P(x, yy), stroke: 1.2pt + ink)
  }

  // ---------- (c) 平滑窗（约 1 个 20 ms 长的平台） ----------
  let y0 = y1 + row-gap
  let y1 = y0 + row-h
  waveframe(xl0, y0, xl1, y1, 20, "c)")
  let pts = ()
  for i in range(0, 801) {
    let t = i / 40
    let v = 0
    if t > 5 and t < 13 {
      let tt = (t - 5) / 8
      v = 0.82 * calc.pow(calc.sin(tt * 180deg), 0.45)
    }
    pts.push(P(xl0 + t / 20 * (xl1 - xl0), (y0 + y1) / 2 - v * (y1 - y0) / 2))
  }
  draw.line(..pts, stroke: 0.9pt + ink)
  specframe(xr0, y0, xr1, y1, 2000, (0, 500, 1000, 1500, 2000), "c)")
  // 谱：0 dB 在 0 Hz，主瓣在 125 Hz 附近，随后衰减并带零点
  let pts = ()
  let spec-c(t) = {
    if t < 1e-6 { 1 } else { calc.abs(calc.sin(t * 360deg / (2 * 125)) / (t * 360deg / (2 * 125))) }
  }
  // 用 sin(pi f T)/(pi f T)，T=8ms → 零点 125 Hz 间隔
  for i in range(0, 500) {
    let f = i / 499 * 2000
    let x = f / 125
    let v = if x < 1e-6 { 1 } else { calc.abs(calc.sin(calc.pi * x) / (calc.pi * x)) }
    let db = 20 * calc.log(calc.max(v, 0.01), base: 10)
    pts.push(P(xr0 + f / 2000 * (xr1 - xr0), y1 - (db + 40) / 40 * (y1 - y0)))
  }
  draw.line(..pts, stroke: 1.0pt + ink)

  // ---------- (d) 10 周期 1 kHz 突发 ----------
  let y0 = y1 + row-gap
  let y1 = y0 + row-h
  waveframe(xl0, y0, xl1, y1, 20, "d)")
  let pts = ()
  for i in range(0, 900) {
    let t = i / 45
    let v = 0
    if t > 6 and t < 14 { v = 0.82 * calc.sin((t - 6) * 360deg) * calc.min(1, (t - 6) / 0.5) * calc.min(1, (14 - t) / 0.5) }
    pts.push(P(xl0 + t / 20 * (xl1 - xl0), (y0 + y1) / 2 - v * (y1 - y0) / 2))
  }
  draw.line(..pts, stroke: 0.9pt + ink)
  specframe(xr0, y0, xr1, y1, 2000, (0, 500, 1000, 1500, 2000), "d)")
  let pts = ()
  for i in range(0, 600) {
    let f = i / 599 * 2000
    let x = (f - 1000) / 71.4
    let v = if calc.abs(x) < 1e-6 { 1 } else { calc.abs(calc.sin(calc.pi * x * 0.8) / (calc.pi * x * 0.8)) }
    let db = 20 * calc.log(calc.max(v, 0.01), base: 10)
    pts.push(P(xr0 + f / 2000 * (xr1 - xr0), y1 - (db + 40) / 40 * (y1 - y0)))
  }
  draw.line(..pts, stroke: 1.0pt + ink)

  // ---------- (e) 高斯包络 1 kHz 突发 ----------
  let y0 = y1 + row-gap
  let y1 = y0 + row-h
  waveframe(xl0, y0, xl1, y1, 20, "e)")
  let pts = ()
  for i in range(0, 900) {
    let t = i / 45
    let v = 0
    if t > 6 and t < 14 { v = 0.82 * calc.exp(-calc.pow((t - 10) / 2.6, 2)) * calc.sin((t - 6) * 360deg) }
    pts.push(P(xl0 + t / 20 * (xl1 - xl0), (y0 + y1) / 2 - v * (y1 - y0) / 2))
  }
  draw.line(..pts, stroke: 0.9pt + ink)
  specframe(xr0, y0, xr1, y1, 2000, (0, 500, 1000, 1500, 2000), "e)")
  let pts = ()
  for i in range(0, 600) {
    let f = i / 599 * 2000
    let x = (f - 1000) / 200
    let v = calc.exp(-calc.pow(x * 1.6, 2))
    let db = 20 * calc.log(calc.max(v, 0.01), base: 10)
    pts.push(P(xr0 + f / 2000 * (xr1 - xr0), y1 - (db + 40) / 40 * (y1 - y0)))
  }
  draw.line(..pts, stroke: 1.0pt + ink)

  // ---------- (f) 噪声 ----------
  let y0 = y1 + row-gap
  let y1 = y0 + row-h
  waveframe(xl0, y0, xl1, y1, 20, "f)")
  let pts = ()
  for i in range(0, 900) {
    let t = i / 45
    let v = 0.36 * (calc.sin(i * 1.73) * 0.5 + calc.sin(i * 2.91 + 1) * 0.35 + calc.sin(i * 4.37 + 2) * 0.25 + calc.sin(i * 0.73) * 0.3)
    pts.push(P(xl0 + t / 20 * (xl1 - xl0), (y0 + y1) / 2 - v * (y1 - y0) / 2))
  }
  draw.line(..pts, stroke: 0.45pt + ink)
  specframe(xr0, y0, xr1, y1, 2000, (0, 500, 1000, 1500, 2000), "f)")
  let pts = ()
  for i in range(0, 401) {
    let f = i / 400 * 2000
    let db = -12 + 9 * calc.sin(i * 1.37) + 5 * calc.sin(i * 2.73 + 1) - 8 * calc.pow(calc.max(0, calc.sin(i * 0.41)), 6)
    pts.push(P(xr0 + f / 2000 * (xr1 - xr0), y1 - (db + 40) / 40 * (y1 - y0)))
  }
  draw.line(..pts, stroke: 0.7pt + ink)
})
