// 图 4.23 声谱图（时间-频率-功率谱密度灰度图 + 色标）
#set page(width: 10.5cm, height: 9.77cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 563
#let H = 524
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let gl = luma(200)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 90
  let x1 = 440
  let y0 = 18
  let y1 = 428
  // 绘图区与灰度背景（浅灰噪声底）
  draw.rect(P(x0, y0), P(x1, y1), fill: luma(238), stroke: 1.0pt + ink)
  // 灰噪点底（确定性细点）
  for i in range(0, 900) {
    let x = x0 + 3 + calc.rem(calc.abs(calc.sin(i * 12.9898) * 437), 340)
    let y = y0 + 3 + calc.rem(calc.abs(calc.sin(i * 78.233) * 437), 400)
    let g = 180 + calc.floor(calc.abs(calc.sin(i * 3.7)) * 55)
    draw.line(P(x - 1.5, y), P(x + 1.5, y), stroke: 0.8pt + luma(g))
  }
  // 坐标映射：t 0..40 s -> x0..x1；f 0..700 Hz -> y1..y0
  let tx(t) = x0 + t / 40 * (x1 - x0)
  let fy(f) = y1 - f / 700 * (y1 - y0)

  // 低频持续带（40..90 Hz 深灰）
  for i in range(0, 280) {
    let t = i / 7
    let x = tx(t)
    let f = 52 + 10 * calc.sin(t * 0.25)
    let h = 25 + 7 * calc.sin(t * 0.7)
    draw.line(P(x, fy(f - h / 2)), P(x, fy(f + h / 2)), stroke: 1.5pt + luma(70 + calc.floor(calc.abs(calc.sin(i * 1.1)) * 50)))
  }
  // 第二谐波带（80..130 Hz）
  for i in range(0, 200) {
    let t = i / 7 + 3
    let x = tx(t)
    let f = 92 + 15 * calc.sin(t * 0.2 + 1)
    draw.line(P(x, fy(f - 7)), P(x, fy(f + 7)), stroke: 1.2pt + luma(95))
  }
  // 上升调频弧线 (t=18..32, f=130..180)
  for i in range(0, 140) {
    let t = 17 + i / 10
    let f = 140 + 35 * calc.sin((t - 17) / 15 * 90deg)
    draw.line(P(tx(t), fy(f)), P(tx(t + 0.1), fy(f + 0.7)), stroke: 1.4pt + luma(55))
    draw.line(P(tx(t), fy(f - 9)), P(tx(t + 0.1), fy(f - 8.5)), stroke: 0.9pt + luma(120))
  }
  // 19 s 处竖向宽频脉冲（深灰柱）
  for j in range(0, 70) {
    let f = 150 + j * 8
    let xc = tx(19.5 + 0.5 * calc.sin(j * 0.7))
    draw.line(P(xc - 4, fy(f)), P(xc + 4, fy(f)), stroke: 1.0pt + luma(85 + calc.floor(calc.abs(calc.sin(j * 1.9)) * 55)))
  }
  // 24 s 处第二个竖向脉冲
  for j in range(0, 45) {
    let f = 280 + j * 8
    let xc = tx(24.2)
    draw.line(P(xc - 2, fy(f)), P(xc + 2, fy(f)), stroke: 0.8pt + luma(150))
  }
  // 10 s 处竖线
  draw.line(P(tx(9.8), fy(280)), P(tx(9.8), fy(700)), stroke: 0.7pt + luma(80))
  // 顶部 0..35 刻度
  for t in (10, 20, 30) {
    draw.line(P(tx(t), y1), P(tx(t), y1 + 6), stroke: 0.7pt + ink)
    draw.content(P(tx(t), y1 + 20), anchor: "center", text(size: 11pt, fill: ink)[#t])
  }
  draw.content(P((x0 + x1) / 2, y1 + 44), anchor: "center", text(size: 13pt, fill: ink)[Time [s]])
  // 频率刻度 100..700
  for f in (100, 200, 300, 400, 500, 600, 700) {
    draw.line(P(x0, fy(f)), P(x0 - 6, fy(f)), stroke: 0.7pt + ink)
    draw.content(P(x0 - 10, fy(f)), anchor: "east", text(size: 11pt, fill: ink)[#f])
  }
  draw.content(P(26, (y0 + y1) / 2), anchor: "center", text(size: 13pt, fill: ink, rotate(-90deg, reflow: true)[Frequency [Hz]]))

  // ===== 右侧色标 =====
  let cx0 = 470
  let cx1 = 500
  for i in range(0, 100) {
    let y = y1 - i / 99 * (y1 - y0)
    let g = 45 + i * 35 / 99
    draw.rect(P(cx0, y - 4), P(cx1, y + 1), fill: luma(255 - (g - 45) * 255 / 35), stroke: none)
  }
  draw.rect(P(cx0, y0), P(cx1, y1), fill: none, stroke: 0.8pt + ink)
  for v in (45, 50, 55, 60, 65, 70, 75, 80) {
    let y = y1 - (v - 45) / 35 * (y1 - y0)
    draw.line(P(cx1, y), P(cx1 + 6, y), stroke: 0.7pt + ink)
    draw.content(P(cx1 + 10, y), anchor: "west", text(size: 11pt, fill: ink)[#v])
  }
  draw.content(P(546, (y0 + y1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[PSD [dB re 1 µPa²/Hz]]))
})
