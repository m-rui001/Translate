// 图 12.10 四种咔哒声类型（I–IV）的波形（左，202–213 dB）与相对幅度谱（右）
#set page(width: 13cm, height: 5.45cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 868
#let H = 364
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：4 列波形 =====
  let labels = ("202±5", "205±5", "209±4", "213±3")
  for i in range(0, 4) {
    let x0 = 8 + i * 108
    let x1 = x0 + 100
    let y0 = 44
    let y1 = 176
    draw.line(P(x0, y0), P(x0, y1), stroke: 0.8pt + ink)
    draw.line(P(x0, y1), P(x1, y1), stroke: 0.8pt + ink)
    // 0 基线
    let yc = (y0 + y1) / 2
    draw.line(P(x0, yc), P(x1, yc), stroke: 0.35pt + luma(200))
    draw.content(P((x0 + x1) / 2, y0 - 8), anchor: "center", text(size: 6.4pt, fill: ink)[#labels.at(i)])
    if i == 0 { draw.content(P(x0 - 1, y0 - 28), anchor: "west", text(size: 7pt, fill: ink)[声压]) }
    // 波形：高频衰减振荡
    let pts = ()
    for k in range(0, 101) {
      let t = k / 100
      let env = calc.exp(-t * 5.5)
      let y = yc - 48 * env * calc.sin(t * 30 + i * 0.8) * (0.7 + 0.3 * calc.exp(-((t - 0.05) / 0.04) * ((t - 0.05) / 0.04)))
      pts.push(P(x0 + t * (x1 - x0), y))
    }
    draw.line(..pts, stroke: 0.9pt + ink)
    // 时间刻度 0, 50, 100 µs
    for t in (0, 50, 100) {
      let x = x0 + t / 100 * (x1 - x0)
      draw.line(P(x, y1), P(x, y1 + 3), stroke: 0.5pt + ink)
      draw.content(P(x, y1 + 11), anchor: "center", text(size: 5.4pt, fill: ink)[#t])
    }
  }
  draw.content(P(225, 204), anchor: "center", text(size: 7.4pt, fill: ink)[时间（µs）])
  draw.content(P(20, 220), anchor: "west", text(size: 7.4pt, fill: ink)[声压级（dB re 1 µPa）])

  // ===== 右：四类 click 频谱 =====
  let rx0 = 480
  let rx1 = 856
  let ry0 = 34
  let ry1 = 220
  draw.line(P(rx0, ry0), P(rx0, ry1), stroke: 0.8pt + ink)
  draw.line(P(rx0, ry1), P(rx1, ry1), stroke: 0.8pt + ink)
  for v in (0, -10, -20, -30, -40) {
    let y = ry1 - (v + 40) / 40 * (ry1 - ry0)
    draw.line(P(rx0, y), P(rx1, y), stroke: 0.25pt + luma(210))
    draw.content(P(rx0 - 4, y), anchor: "east", text(size: 6.4pt, fill: ink)[#v])
  }
  for f in (0, 50, 100, 150, 200) {
    let x = rx0 + f / 220 * (rx1 - rx0)
    draw.line(P(x, ry1), P(x, ry1 + 4), stroke: 0.6pt + ink)
    draw.content(P(x, ry1 + 12), anchor: "center", text(size: 6.4pt, fill: ink)[#f])
  }
  draw.content(P((rx0 + rx1) / 2, ry1 + 28), anchor: "center", text(size: 8pt, fill: ink)[频率（kHz）])
  draw.content(P(rx0 - 34, (ry0 + ry1) / 2), anchor: "center", text(size: 7pt, fill: ink)[相对幅值（dB）])
  // 四个频谱峰（I 低、II 中、III 较高、IV 高）
  let peaks = ((60, 110, 12), (80, 95, 12), (95, 70, 13), (110, 55, 14))
  for (i, (fc, bw, amp)) in peaks.enumerate() {
    let pts = ()
    for k in range(0, 101) {
      let f = k / 100 * 220
      let a = -amp * 2.2 * calc.exp(-((f - fc) / bw) * ((f - fc) / bw)) + 2 * calc.sin(f / 9 + i)
      let a2 = calc.max(-40, calc.min(0, a - i * 1.5))
      pts.push(P(rx0 + f / 220 * (rx1 - rx0), ry1 - (a2 + 40) / 40 * (ry1 - ry0)))
    }
    draw.line(..pts, stroke: 0.9pt + luma(40 + i * 35))
    draw.content(P(rx0 + fc / 220 * (rx1 - rx0), ry0 + 22 + i * 16), anchor: "center", text(size: 7pt, fill: luma(40 + i * 35))[#(("I", "II", "III", "IV").at(i))])
  }
})
