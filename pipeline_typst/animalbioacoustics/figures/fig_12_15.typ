// 图 12.14 回声定位信号的三域表示：上 波形（相对声压-时间）、中 语谱图（频率-时间）、下 频谱（相对幅度-dB-频率）
#set page(width: 11cm, height: 9.20cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 780
#let H = 652
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 110
  let x1 = 600
  // ===== 上：波形 =====
  let ay0 = 24
  let ay1 = 180
  draw.line(P(x0, ay0), P(x0, ay1), stroke: 0.9pt + ink)
  draw.line(P(x0, ay1), P(x1, ay1), stroke: 0.9pt + ink)
  let yc = (ay0 + ay1) / 2
  draw.line(P(x0, yc), P(x1, yc), stroke: 0.3pt + luma(210))
  for v in (-1, 0, 1) {
    let y = yc - v * (ay1 - ay0) * 0.38
    draw.line(P(x0 - 4, y), P(x0, y), stroke: 0.6pt + ink)
    draw.content(P(x0 - 7, y), anchor: "east", text(size: 6.6pt, fill: ink)[#v])
  }
  draw.content(P(x0 - 52, (ay0 + ay1) / 2), anchor: "center", text(size: 7.6pt, fill: ink, rotate(-90deg, reflow: true)[相对幅值])) 
  let wpts = ()
  for i in range(0, 261) {
    let t = i / 260
    let env = calc.exp(-t * 3.2)
    let y = yc - 54 * env * calc.sin(t * 9 * 360deg * 1.1) * (0.55 + 0.45 * calc.sin(t * 6 * 360deg))
    wpts.push(P(x0 + t * (x1 - x0), y))
  }
  draw.line(..wpts, stroke: 1.0pt + ink)
  draw.content(P(x0 + 4, ay0 + 12), anchor: "west", text(size: 7.4pt, fill: ink)[（a）波形])

  // ===== 中：语谱图 =====
  let sy0 = 230
  let sy1 = 410
  draw.rect(P(x0, sy0), P(x1, sy1), fill: luma(40), stroke: 0.9pt + ink)
  // 一个下扫 FM 脉冲
  let fpts1 = ()
  let fpts2 = ()
  for k in range(0, 41) {
    let s = k / 40
    let t = 0.06 + s * 0.5
    let f = 120 - s * 85
    let y = sy1 - f / 140 * (sy1 - sy0)
    fpts1.push(P(x0 + t * (x1 - x0), y))
    fpts2.push(P(x0 + t * (x1 - x0), y + 9))
  }
  draw.line(..fpts1, stroke: 6pt + rgb("#f0a020"))
  draw.line(..fpts2, stroke: 3.5pt + rgb("#f0d060"))
  // 频率刻度 0..140 kHz
  for f in (0, 20, 40, 60, 80, 100, 120, 140) {
    let y = sy1 - f / 140 * (sy1 - sy0)
    draw.line(P(x0 - 4, y), P(x0, y), stroke: 0.5pt + ink)
    draw.content(P(x0 - 7, y), anchor: "east", text(size: 6.2pt, fill: ink)[#f])
  }
  draw.content(P(x0 - 50, (sy0 + sy1) / 2), anchor: "center", text(size: 7.6pt, fill: ink, rotate(-90deg, reflow: true)[频率（kHz）]))
  draw.content(P(x0 + 4, sy0 - 10), anchor: "west", text(size: 7.4pt, fill: ink)[（b）声谱图])
  for t in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    let x = x0 + t * (x1 - x0)
    draw.line(P(x, sy1), P(x, sy1 + 4), stroke: 0.5pt + ink)
    draw.content(P(x, sy1 + 13), anchor: "center", text(size: 6.2pt, fill: ink)[#t])
  }
  draw.content(P((x0 + x1) / 2, sy1 + 28), anchor: "center", text(size: 7.6pt, fill: ink)[时间（s）])

  // ===== 下：频谱 =====
  let fy0 = 480
  let fy1 = 630
  draw.line(P(x0, fy0), P(x0, fy1), stroke: 0.9pt + ink)
  draw.line(P(x0, fy1), P(x1, fy1), stroke: 0.9pt + ink)
  for v in (0, -10, -20, -30, -40, -50, -60) {
    let y = fy1 - (v + 60) / 60 * (fy1 - fy0)
    draw.line(P(x0, y), P(x1, y), stroke: 0.25pt + luma(215))
    draw.content(P(x0 - 7, y), anchor: "east", text(size: 6.2pt, fill: ink)[#v])
  }
  for f in (0, 20, 40, 60, 80, 100, 120, 140) {
    let x = x0 + f / 140 * (x1 - x0)
    draw.line(P(x, fy1), P(x, fy1 + 4), stroke: 0.5pt + ink)
    draw.content(P(x, fy1 + 13), anchor: "center", text(size: 6.2pt, fill: ink)[#f])
  }
  draw.content(P((x0 + x1) / 2, fy1 + 28), anchor: "center", text(size: 7.6pt, fill: ink)[频率（kHz）])
  draw.content(P(x0 - 52, (fy0 + fy1) / 2), anchor: "center", text(size: 7.6pt, fill: ink, rotate(-90deg, reflow: true)[相对幅值（dB）]))
  draw.content(P(x0 + 4, fy0 - 10), anchor: "west", text(size: 7.4pt, fill: ink)[（c）频谱])
  let sp = ()
  for k in range(0, 281) {
    let f = k / 2
    let v = -4 - 30 * calc.pow(calc.abs((f - 85) / 45), 0.9) - 9 * calc.exp(-((f - 30) / 12) * ((f - 30) / 12))
    sp.push(P(x0 + f / 140 * (x1 - x0), fy1 - (calc.max(-60, v) + 60) / 60 * (fy1 - fy0)))
  }
  draw.line(..sp, stroke: 1.3pt + ink)
  // 右侧说明
  draw.content(P(620, 490), anchor: "west", text(size: 7.2pt, fill: luma(90))[同一脉冲])
  draw.content(P(620, 512), anchor: "west", text(size: 7.2pt, fill: luma(90))[示于])
  draw.content(P(620, 534), anchor: "west", text(size: 7.2pt, fill: luma(90))[三种域])
})
