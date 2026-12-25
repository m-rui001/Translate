// 图 10.13 听觉电生理记录：上为实验箱与麻醉大鼠照片示意，下为 12 kHz 刺激下清醒/麻醉状态听神经反应的电位波形
#set page(width: 10.377cm, height: 8.19cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 956
#let H = 747
#let u = 10 / W
#let P(x, y) = ((x + 18) * u, -(y + 18) * u)
#let ink = luma(20)
#let blue = rgb("#2a4fa8")
#let red = rgb("#c03020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 上左：实验箱照片示意 =====
  draw.rect(P(4, 4), P(470, 330), fill: rgb("#d8d2c8"), stroke: 1.0pt + luma(120))
  // 箱体
  draw.rect(P(30, 40), P(440, 310), fill: rgb("#e6e2da"), stroke: 1.2pt + luma(120))
  draw.rect(P(70, 80), P(390, 290), fill: rgb("#cdc7bc"), stroke: 1.0pt + luma(130))
  // 白色圆形平台
  draw.circle(P(180, 200), radius: 62 * u, fill: white, stroke: 1.3pt + luma(110))
  draw.circle(P(180, 200), radius: 45 * u, fill: rgb("#e0e0e0"), stroke: 1.0pt + luma(130))
  // 小动物/装置
  draw.circle(P(172, 196), radius: 22 * u, fill: rgb("#3a3a3a"), stroke: 1.0pt + ink)
  draw.line(P(194, 196), P(270, 165), stroke: 3pt + luma(80))
  // 左上角小物体
  draw.circle(P(70, 40), radius: 24 * u, fill: luma(60), stroke: 1.0pt + ink)
  draw.line(P(40, 20), P(120, 20), stroke: 2pt + luma(80))
  // 电线
  draw.line(..(P(380, 70), P(410, 110), P(400, 200), P(430, 260)), stroke: 2pt + luma(80))

  // ===== 上右：麻醉大鼠照片示意 =====
  draw.rect(P(480, 4), P(952, 330), fill: rgb("#b07840"), stroke: 1.0pt + luma(110))
  draw.rect(P(500, 24), P(930, 320), fill: rgb("#c88a50"), stroke: 1.0pt + luma(120))
  // 大鼠身体（白色）
  let bl = ()
  for i in range(0, 33) {
    let a = i * 11.25deg
    bl.push(P(710 + calc.cos(a) * 95, 220 + calc.sin(a) * 45))
  }
  draw.line(..bl, close: true, fill: rgb("#e8dcc8"), stroke: 1.0pt + luma(100))
  // 头
  draw.line(..(P(780, 210), P(850, 235), P(838, 268), P(770, 262)), close: true, fill: rgb("#e0d4c0"), stroke: 0.9pt + luma(110))
  draw.circle(P(846, 218), radius: 12 * u, fill: rgb("#e0c8c0"), stroke: 0.7pt + luma(120))
  draw.circle(P(820, 240), radius: 5 * u, fill: luma(50), stroke: none)
  // 头部电极架
  draw.rect(P(766, 172), P(806, 208), fill: luma(60), stroke: 1.0pt + ink)
  draw.line(P(786, 172), P(786, 120), stroke: 2.5pt + luma(40))
  draw.line(P(760, 140), P(786, 170), stroke: 3pt + luma(90))
  draw.line(P(760, 160), P(786, 175), stroke: 2pt + luma(90))
  // 尾巴
  draw.line(..(P(620, 236), P(560, 270), P(530, 290)), stroke: 5pt + rgb("#d0a888"))
  // 下方操作台边缘
  draw.rect(P(480, 300), P(952, 330), fill: rgb("#8a5a30"), stroke: 1.0pt + luma(110))

  // ===== 下：波形图 =====
  let x0 = 110
  let x1 = 930
  let y0 = 420
  let y1 = 720
  let fx(t) = x0 + (t - 0) / 340 * (x1 - x0)
  let fy(v) = y1 - (v + 30) / 50 * (y1 - y0)
  // 网格
  for v in (-30, -20, -10, 0, 10) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.25pt + luma(210))
    draw.line(P(x0 - 5, fy(v)), P(x0, fy(v)), stroke: 0.7pt + ink)
    draw.content(P(x0 - 9, fy(v)), anchor: "east", text(size: 7.2pt, fill: ink)[#v])
  }
  for t in range(40, 321).map(i => 40 + i * 40) {
    draw.line(P(fx(t), y0), P(fx(t), y1), stroke: 0.25pt + luma(210))
    draw.line(P(fx(t), y1), P(fx(t), y1 + 5), stroke: 0.7pt + ink)
    draw.content(P(fx(t), y1 + 16), anchor: "center", text(size: 7.2pt, fill: ink)[#t])
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.0pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.0pt + ink)
  draw.content(P((x0 + x1) / 2, y1 + 36), anchor: "center", text(size: 9pt, fill: ink)[时间（ms）])
  draw.content(P(x0 - 46, (y0 + y1) / 2), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[幅值（mV）]))
  // 波形：t=0..340，负向大峰约 -28 mV 在 70 ms，随后恢复；两条曲线（清醒黑、麻醉蓝）
  let wave(amp, shift, phase) = {
    let pts = ()
    for i in range(0, 341) {
      let t = i
      let base = -3 + 1.5 * calc.sin(t / 23 + phase) + 0.8 * calc.sin(t / 7 + phase)
      // 负峰（在 70 ms）+ 正向回弹（100 ms）
      let n1 = -amp * 0.85 * calc.exp(-((t - 70) / 9) * ((t - 70) / 9))
      let p1 = amp * 0.75 * calc.exp(-((t - 88) / 11) * ((t - 88) / 11))
      let n2 = -amp * 0.38 * calc.exp(-((t - 108) / 14) * ((t - 108) / 14))
      let p2 = amp * 0.22 * calc.exp(-((t - 132) / 16) * ((t - 132) / 16))
      let n3 = -amp * 0.12 * calc.exp(-((t - 160) / 18) * ((t - 160) / 18))
      pts.push(P(fx(calc.max(0, calc.min(340, t + shift))), fy(base + n1 + p1 + n2 + p2 + n3)))
    }
    pts
  }
  // 清醒（黑，较大幅度）
  draw.line(..wave(26, 0, 0.2), stroke: 1.1pt + ink)
  // 麻醉（蓝，幅度小、峰更早）
  draw.line(..wave(15, -8, 1.4), stroke: 1.1pt + blue)
  // 图例
  draw.line(P(720, 590), P(800, 590), stroke: 1.4pt + blue)
  draw.content(P(810, 590), anchor: "west", text(size: 7.6pt, fill: ink)[12 kHz 麻醉])
  draw.line(P(720, 612), P(800, 612), stroke: 1.4pt + ink)
  draw.content(P(810, 612), anchor: "west", text(size: 7.6pt, fill: ink)[12 kHz 清醒])
})
