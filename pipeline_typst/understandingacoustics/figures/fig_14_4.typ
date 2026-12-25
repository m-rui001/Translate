// 图 14.4：氟气（102°C）中声速与强度衰减随频率/压力的变化
#set page(width: 14cm, height: 16.77cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 909
#let H = 1089
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let blue = rgb("#2f4f8f")

// 横轴：频率/压力（kC/atm），对数刻度，1 @ x=80，600 @ x=810
#let fx(f) = 80 + 730 * calc.log(f) / calc.ln(600)
// 左轴声速：330 @ y=1010 → 340 @ y=300
#let fyv(v) = 1010 - (v - 330) * 71
// 右轴衰减：0.01 @ y=1020 → 0.14 @ y=110
#let fya(a) = 1020 - (a - 0.01) * 7000

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 网格
  for e in range(0, 13) {
    let y = 105 + e * 78
    draw.line(P(80, y), P(810, y), stroke: 1pt + luma(60))
  }
  for f in (1, 2, 4, 6, 10, 20, 40, 60, 100, 200, 400, 600) {
    let x = fx(f)
    draw.line(P(x, 30), P(x, 1040), stroke: 1pt + luma(60))
    draw.content(P(x, 1058), anchor: "center", text(size: 10pt, fill: ink)[#f])
  }

  // 声速曲线（S 形）
  let vel = range(0, 241).map(i => {
    let f = calc.exp(calc.ln(1) + i / 240 * calc.ln(600))
    let v = 331.2 + 8.7 / (1 + calc.pow(16 / f, 1.6))
    P(fx(f), fyv(v))
  })
  draw.line(..vel, stroke: 2pt + ink)
  // 衰减曲线（单峰）
  let absn = range(0, 241).map(i => {
    let f = calc.exp(calc.ln(1) + i / 240 * calc.ln(600))
    let a = 0.14 / (1 + calc.pow(calc.ln(f / 19) / 0.85, 2))
    P(fx(f), fya(a))
  })
  draw.line(..absn, stroke: 2pt + ink)

  // 数据点（速度：圆点；吸收：方点，带少量离散）
  let velpts = ((1.1, 331.2), (3.8, 332.5), (6.2, 333.2), (6.8, 333.4), (7.2, 334.2), (8.5, 334.8),
    (12, 335.3), (15, 336.0), (19, 336.7), (28, 337.5), (35, 338.0), (48, 338.4), (62, 338.9),
    (95, 339.2), (120, 339.4), (160, 338.9), (300, 338.5), (360, 338.4))
  for (f, v) in velpts {
    draw.circle(P(fx(f), fyv(v)), radius: 4.2 * u, fill: ink, stroke: none)
  }
  let abspts = ((1.2, 0.012), (3.0, 0.022), (5.8, 0.030), (6.3, 0.036), (7.5, 0.038), (9.0, 0.045),
    (12, 0.052), (15, 0.060), (18, 0.065), (20, 0.070), (22, 0.072), (25, 0.068), (30, 0.064),
    (38, 0.060), (50, 0.056), (80, 0.050), (140, 0.042), (300, 0.022))
  for (f, a) in abspts {
    let x = fx(f)
    let y = fya(a)
    draw.rect(P(x - 4, y - 4), P(x + 4, y + 4), fill: ink, stroke: none)
  }

  // 图例
  draw.content(P(588, 122), anchor: "west", text(size: 12pt, fill: ink)[氟])
  draw.content(P(600, 154), anchor: "west", text(size: 12pt, fill: ink)[102° C])
  draw.circle(P(566, 196), radius: 8 * u, fill: ink, stroke: none)
  draw.content(P(588, 196), anchor: "west", text(size: 12pt, fill: ink)[速度])
  draw.rect(P(558, 224), P(574, 240), fill: ink, stroke: none)
  draw.content(P(588, 232), anchor: "west", text(size: 12pt, fill: ink)[吸收])

  // 轴标题与刻度
  draw.content(P(28, 540), anchor: "center", text(size: 13pt, weight: "bold", fill: ink, rotate(-90deg, reflow: true)[速度（m/s）]))
  draw.content(P(862, 540), anchor: "center", text(size: 13pt, fill: ink, rotate(90deg, reflow: true)[强度衰减（奈培/波长）]))
  for k in range(0, 11) {
    let v = 330 + k
    draw.content(P(66, fyv(v)), anchor: "east", text(size: 10pt, fill: ink)[#v])
  }
  for k in range(1, 15) {
    let a = k * 0.01
    let lab = if k < 10 { "0.#k" } else { "0.#k" }
    draw.content(P(826, fya(a)), anchor: "west", text(size: 10pt, fill: ink)[0.#k])
  }
  draw.content(P(445, 1082), anchor: "center", text(size: 14pt, fill: ink)[频率/压力（kHz/atm）])
})
