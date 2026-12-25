// 图 5.6 地面反射干涉：(a) 直达波 P_D 与地面反射波 P_G (b) 衰减随频率的梳状干涉曲线
#set page(width: 9.5cm, height: 6.36cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 563
#let H = 422
#let u = 9.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let red = rgb("#c92a1a")
#let blue = rgb("#2a4fa8")
#let green = rgb("#2a8a2a")
#let gl = luma(205)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== (a) 树、声源 S、接收点 R、地面 =====
  draw.content(P(16, 22), anchor: "west", text(size: 14pt, fill: ink)[a.])
  // 地面
  draw.line(P(10, 172), P(552, 172), stroke: 2.4pt + green)
  // 树（绿色锯齿树冠 + 橙色树干）
  draw.rect(P(114, 92), P(132, 172), fill: rgb("#c96a2a"), stroke: luma(100))
  let crown = ()
  for i in range(0, 24) {
    let a = i * 15deg
    let r = if calc.rem(i, 2) == 0 { 44 } else { 30 }
    crown.push(P(122 + calc.cos(a) * r, 76 + calc.sin(a) * r * 0.8))
  }
  draw.line(..crown, close: true, fill: green, stroke: luma(60))
  // S 点（红）与标注
  draw.circle(P(190, 54), radius: 8 * u, fill: red, stroke: 0.6pt + luma(60))
  draw.content(P(198, 34), anchor: "west", text(size: 12pt, fill: ink)[S])
  // R 点（黑圆）+ 麦克风杆
  draw.circle(P(500, 120), radius: 10 * u, fill: ink, stroke: none)
  draw.line(P(500, 120), P(536, 136), stroke: 6pt + luma(50))
  draw.content(P(510, 100), anchor: "west", text(size: 12pt, fill: ink)[R])
  // 直达路径（蓝实线）
  draw.line(P(190, 54), P(490, 118), stroke: 1.8pt + blue)
  draw.content(P(320, 70), anchor: "center", text(size: 12pt, fill: ink)[P#sub[D]])
  // 反射路径（蓝实线：S → 地面 → R）
  draw.line(P(190, 54), P(382, 168), stroke: 1.8pt + blue)
  draw.line(P(382, 168), P(490, 120), stroke: 1.8pt + blue)
  draw.content(P(310, 140), anchor: "center", text(size: 12pt, fill: ink)[P#sub[G]])

  // ===== (b) 衰减曲线 =====
  draw.content(P(16, 204), anchor: "west", text(size: 14pt, fill: ink)[b.])
  let x0 = 62
  let x1 = 548
  let y0 = 218
  let y1 = 398
  let db(v) = y0 + (10 - v) / 40 * (y1 - y0)
  let fx(f) = x0 + f / 10000 * (x1 - x0)
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + ink)
  for v in range(0, 9).map(i => i * 5 - 30) {
    let y = db(v)
    draw.line(P(x0, y), P(x1, y), stroke: 0.3pt + luma(220))
    draw.line(P(x0 - 4, y), P(x0, y), stroke: 0.5pt + ink)
    draw.content(P(x0 - 8, y), anchor: "east", text(size: 8.4pt, fill: ink)[#v])
  }
  for f in range(0, 6).map(i => i * 2000) {
    draw.line(P(fx(f), y1), P(fx(f), y1 + 4), stroke: 0.5pt + ink)
    draw.content(P(fx(f), y1 + 16), anchor: "center", text(size: 8.4pt, fill: ink)[#f])
  }
  draw.content(P((x0 + x1) / 2, y1 + 38), anchor: "center", text(size: 11pt, fill: ink)[Frequency [Hz]])
  draw.content(P(16, (y0 + y1) / 2), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[Attenuation [dB]]))
  // 黑色梳状曲线：直达+反射的相消干涉
  let pts = ()
  for i in range(0, 1201) {
    let f = i / 1200 * 10000
    // 相对延迟 ~ 0.0055 s，周期 ~ 182 Hz
    let ph = f * 0.011 * 2 * calc.pi
    let amp = calc.abs(calc.cos(ph / 2))
    let v = 20 * calc.log(calc.max(amp, 0.001), base: 10) * 0.55 + 5.5 - 0.00035 * f
    pts.push(P(fx(f), db(calc.max(-28, calc.min(8, v)))))
  }
  draw.line(..pts, stroke: 1.5pt + ink)
  // 红色平滑包络
  let pts2 = ()
  for i in range(0, 401) {
    let f = i / 400 * 10000
    let v = 5.6 - 5.6 * calc.pow(f / 10000, 0.55) - 1.2 * calc.exp(-calc.pow((f - 4200) / 900, 2)) - 0.8 * calc.exp(-calc.pow((f - 7000) / 700, 2))
    pts2.push(P(fx(f), db(v)))
  }
  draw.line(..pts2, stroke: 1.7pt + red)
})
