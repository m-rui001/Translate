// 图 14.5：不同相对湿度下空气吸收系数 ᾱ/p_s 随频率/压力的变化（双对数坐标）
#set page(width: 14cm, height: 16.99cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 1359
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 对数坐标：x 10^1 @ 105 → 10^6 @ 1095（每十倍频程 198 px）
#let fx(e) = 105 + (e - 1) * 198
// y：10^-3 @ 1196 → 10^4 @ 6（每十倍频程 170 px）
#let fy(e) = 1196 - (e + 3) * 170

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框与对数网格
  draw.rect(P(105, 6), P(1095, 1196), stroke: 2pt + ink)
  for k in range(1, 7) {
    let x = fx(k)
    draw.line(P(x, 6), P(x, 1196), stroke: 0.7pt + luma(90))
    let lab = ("10", "10#super[2]", "10#super[3]", "10#super[4]", "10#super[5]", "10#super[6]").at(k - 1)
    draw.content(P(x, 1218), anchor: "center", text(size: 14pt, fill: ink)[#lab])
  }
  for k in range(-3, 5) {
    let y = fy(k)
    draw.line(P(105, y), P(1095, y), stroke: 0.7pt + luma(90))
    let lab = if k == 0 { "1" } else if k > 0 { "10#super[#k]" } else { "10#super[#(k)]" }
    draw.content(P(88, y), anchor: "east", text(size: 14pt, fill: ink)[#lab])
  }
  // 次刻度
  for k in range(1, 6) {
    for j in (2, 3, 4, 5, 6, 7, 8, 9) {
      let x = fx(k) + 198 * calc.log(j) / calc.ln(10)
      draw.line(P(x, 6), P(x, 16), stroke: 1pt + ink)
    }
  }
  for k in range(-3, 4) {
    for j in (2, 3, 4, 5, 6, 7, 8, 9) {
      let y = fy(k) - 170 * calc.log(j) / calc.ln(10)
      draw.line(P(105, y), P(115, y), stroke: 1pt + ink)
    }
  }

  // 相对湿度族曲线：α = 0.02 + 1e-11 f^2 + (1+0.08 r) * 2.2e-4 f^0.72 / (1+(f/22000)^1.5)
  let alpha(f, r) = {
    let a = 0.02 + 1e-11 * f * f
    let t = (1 + 0.08 * r) * 2.2e-4 * calc.pow(f, 0.72) / (1 + calc.pow(f / 22000, 1.5))
    a + t
  }
  for r in (10, 20, 30, 40, 50, 60, 70, 80, 90, 100) {
    let pts = range(0, 121).map(i => {
      let e = 1 + i * (5 / 120)
      let f = calc.pow(10, e)
      P(fx(e), fy(calc.log(alpha(f, r)) / calc.ln(10)))
    })
    draw.line(..pts, stroke: 1.5pt + ink)
  }
  // RH=0 曲线（加粗）
  let pts0 = range(0, 121).map(i => {
    let e = 1 + i * (5 / 120)
    let f = calc.pow(10, e)
    P(fx(e), fy(calc.log(0.02 + 1e-11 * f * f) / calc.ln(10)))
  })
  draw.line(..pts0, stroke: 2.4pt + ink)
  // 顶部共用的陡升段（所有曲线在高频汇聚）
  let top = range(0, 101).map(i => {
    let e = 4.2 + i * (1.2 / 100)
    let f = calc.pow(10, e)
    P(fx(e), fy(calc.log(0.02 + 1e-11 * f * f) / calc.ln(10)))
  })
  draw.line(..top, stroke: 2.4pt + ink)

  // 左上角说明文字
  draw.content(P(180, 92), anchor: "north-west", text(size: 13pt, fill: ink)[Numbers indicate relative])
  draw.content(P(180, 134), anchor: "north-west", text(size: 13pt, fill: ink)[humidity/pressure (%/atm)])
  draw.content(P(180, 176), anchor: "north-west", text(size: 13pt, fill: ink)[at 20°C.])

  // 右侧与中部标注及引线
  draw.content(P(820, 578), anchor: "west", text(size: 13pt, fill: ink)[0])
  for (k, r) in (1, 100), (2, 90), (3, 80), (4, 70), (5, 60) {
    draw.content(P(842, 578 + k * 22), anchor: "west", text(size: 13pt, fill: ink)[#r])
    draw.line(P(838, 582 + k * 22), P(800, 500 + k * 14), stroke: 1pt + ink)
  }
  for (k, r) in (1, 10), (2, 20), (3, 30), (4, 40), (5, 50) {
    draw.content(P(248, 578 + (5 - k) * 20), anchor: "east", text(size: 13pt, fill: ink)[#r])
    draw.line(P(252, 582 + (5 - k) * 20), P(330, 640 - k * 12), stroke: 1pt + ink)
  }
  // 左下标注 100..10 与引线
  for (k, r) in (1, 100), (2, 90), (3, 80), (4, 70), (5, 60), (6, 50), (7, 40), (8, 30), (9, 20), (10, 10) {
    draw.content(P(448, 982 + k * 19), anchor: "west", text(size: 12pt, fill: ink)[#r])
    draw.line(P(444, 986 + k * 19), P(395, 1050 + k * 10), stroke: 1pt + ink)
  }
  draw.content(P(138, 845), anchor: "east", text(size: 13pt, fill: ink)[0])
  draw.line(P(140, 848), P(245, 890), stroke: 1pt + ink)

  // 轴标题
  draw.content(P(32, 600), anchor: "center", text(size: 15pt, weight: "bold", fill: ink, rotate(-90deg, reflow: true)[Absorption Coefficient  [$overline(alpha) \/ rho_s$]  (dB/100 m·atm)]))
  draw.content(P(560, 1315), anchor: "center", text(size: 16pt, fill: ink)[Frequency/pressure (Hz/atm)])
})
