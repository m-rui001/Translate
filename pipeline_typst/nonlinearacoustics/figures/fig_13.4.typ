// =====================================================================
// 图 13.4 —— 脉冲声传播：(a) 100 ft 与 8500 ft 处波形 (b) 50 Hz 带宽相对功率谱
// 原图：figures/fig_13.4.png（1023×437 px）
//   (a) 两幅时域波形：纵轴 p [mbar]，横轴 time [msec] 0–16
//   (b) 纵轴相对功率（0 至 -60 dB），横轴频率 150–15000 Hz 对数；三条曲线 1 ft、49 ft、73 ft
//       INITIAL PULSE SPL 160 dB rms
// 坐标沿用原图像素（左上原点，y 向下）；曲线按解析近似采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1070
#let H = 495
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

// 留出左/下边距，避免刻度与轴标题被裁切
#let P(x, y) = ((x + 35) * u, -(y + 12) * u)
#let pl(pts, stroke: 1.3pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// (a) 上框：time 0..16 → px 18..205；p -40..60 → px 220..20
#let T1X(t) = 18 + (205 - 18) * t / 16
#let T1Y(v) = 150 - v * (150 - 20) / 60
// (a) 下框：time 0..16 → px 18..205；p -10..15 → px 410..285
#let T2X(t) = 18 + (205 - 18) * t / 16
#let T2Y(v) = 368 - v * (368 - 285) / 15
// (b) 框：log f∈[log150,log15000] → px 610..1000；dB 0..-65 → px 22..400
#let BX(f) = 610 + (1000 - 610) * (calc.log(f, base: 10) - calc.log(150, base: 10)) / (calc.log(15000, base: 10) - calc.log(150, base: 10))
#let BY(db) = 22 - 378 * db / 65

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 上 =================
  draw.content(P(155, 18), text(size: 10pt)[(a)], anchor: "center")
  draw.content(P(60, 40), text(size: 10pt)[距离 = 1.00 ft], anchor: "west")
  // 横轴（p=0 水平线）
  draw.line(P(18, T1Y(0)), P(230, T1Y(0)), stroke: 1pt)
  draw.line(P(18, 20), P(18, 225), stroke: 1.1pt)
  draw.content(P(10, 60), text(size: 9.5pt, weight: "bold")[+60], anchor: "east")
  draw.content(P(10, 100), text(size: 9.5pt, weight: "bold")[+40], anchor: "east")
  draw.content(P(10, 140), text(size: 9.5pt)[0], anchor: "east")
  draw.content(P(10, 180), text(size: 9.5pt)[-20], anchor: "east")
  draw.content(P(10, 220), text(size: 9.5pt)[-40], anchor: "east")
  draw.content(P(0, 120), rotate(-90deg, reflow: true, text(size: 9.5pt, weight: "bold")[p – mbar]), anchor: "center")
  // 波形：密集振荡衰减，随后低频大振幅
  let w1 = ()
  for i in range(0, 321) {
    let t = 16.5 * i / 320
    let env = calc.exp(-calc.pow((t - 9) / 7.5, 2))
    let ph = 2 * calc.pi * (1.35 * t + 0.55 * calc.sin(1.1 * t))
    let y = 42 * env * calc.sin(ph) * (0.55 + 0.45 * calc.exp(-calc.pow((t - 9) / 3, 2))) + 8 * calc.exp(-calc.pow((t - 14.2) / 0.5, 2))
    w1.push((T1X(t), T1Y(y)))
  }
  pl(w1, stroke: 1.1pt)
  for t in (0, 5, 10, 15) {
    draw.line(P(T1X(t), T1Y(-40)), P(T1X(t), T1Y(-40) + 8), stroke: 0.9pt)
    draw.content(P(T1X(t), T1Y(-40) + 22), text(size: 9.5pt)[#t], anchor: "center")
  }
  draw.content(P(112, 240), text(size: 9.5pt, weight: "bold")[时间 – ms], anchor: "center")

  // ================= (a) 下 =================
  draw.content(P(60, 290), text(size: 10pt)[距离 = 85.00 ft], anchor: "west")
  draw.line(P(18, T2Y(0)), P(230, T2Y(0)), stroke: 1pt)
  draw.line(P(18, 280), P(18, 415), stroke: 1.1pt)
  for (v, yy) in ((15, 290), (10, 315), (5, 340), (0, 368), (-5, 392), (-10, 410)) {
    draw.content(P(10, yy), text(size: 9.5pt, weight: "bold")[#v], anchor: "east")
  }
  draw.content(P(4, 350), rotate(-90deg, reflow: true, text(size: 9.5pt, weight: "bold")[p – mbar]), anchor: "center")
  // 锯齿波：先是小振幅三角，随后周期性尖峰，最后负向大尖峰
  let w2 = ()
  for i in range(0, 401) {
    let t = 16 * i / 400
    let ph = calc.rem(t, 1.55) / 1.55
    let saw = 11.5 * (1 - 2 * ph) * calc.exp(-0.05 * t)
    // 几个尖峰（在周期起点）
    let spike = 0
    if ph < 0.08 { spike = 8 * (1 - ph / 0.08) }
    let big = -8.5 * calc.exp(-calc.pow((t - 13.1) / 0.22, 2))
    let y = saw + spike + big + 2.0 * calc.sin(0.5 * t) * calc.exp(-0.05 * t)
    w2.push((T2X(t), T2Y(calc.max(calc.min(y, 15), -10))))
  }
  pl(w2, stroke: 1.1pt)
  for t in (0, 5, 10, 15) {
    draw.line(P(T2X(t), 410), P(T2X(t), 418), stroke: 0.9pt)
    draw.content(P(T2X(t), 428), text(size: 9.5pt)[#t], anchor: "center")
  }
  draw.content(P(112, 432), text(size: 9.5pt, weight: "bold")[时间 – ms], anchor: "center")

  // ================= (b) =================
  draw.rect(P(610, 22), P(1000, 400), stroke: 1.2pt)
  draw.content(P(975, 42), text(size: 10.5pt)[(b)], anchor: "center")
  // 横轴对数刻度 150, 1500, 15000
  for (lab, f) in (("150", 150), ("1500", 1500), ("15000", 15000)) {
    draw.line(P(BX(f), 400), P(BX(f), 412), stroke: 1pt)
    draw.content(P(BX(f), 430), text(size: 9.5pt)[#lab], anchor: "center")
  }
  for f in (300, 600, 1200, 3000, 6000) {
    draw.line(P(BX(f), 400), P(BX(f), 406), stroke: 0.8pt)
  }
  draw.content(P(805, 462), text(size: 10pt)[频率 – Hz], anchor: "center")
  for db in (0, -10, -20, -30, -40, -50, -60) {
    draw.line(P(610, BY(db)), P(598, BY(db)), stroke: 0.9pt)
    draw.content(P(592, BY(db)), text(size: 9pt)[#db], anchor: "east")
  }
  draw.content(P(560, 200), rotate(-90deg, reflow: true, text(size: 9.5pt, weight: "bold")[50 Hz 带宽相对功率 – dB]), anchor: "center")

  // 三条曲线
  let f1 = ()
  let f49 = ()
  let f73 = ()
  for i in range(0, 301) {
    let lg = calc.log(150, base: 10) + (calc.log(15000, base: 10) - calc.log(150, base: 10)) * i / 300
    let f = calc.pow(10, lg)
    let lf = calc.log(f, base: 10)
    // 1 ft：单峰在 ~1200 Hz，顶部 0 dB，高频陡降
    let v1 = -2 - 20 * calc.pow((lf - 3.02) / 0.42, 2)
    if lf < 3.0 { v1 = -2 - 28 * calc.pow((3.0 - lf) / 0.42, 2) }
    // 73 ft：宽峰 -9 dB @ 800 Hz，高频缓缓起伏
    let v73 = -9 - 8 * calc.pow((lf - 2.90) / 0.50, 2) - 11 * calc.pow(calc.max(lf - 3.05, 0), 1.3)
    // 49 ft：-10 dB 峰更宽，高频 -30 dB 平台
    let v49 = -10 - 5 * calc.pow((lf - 2.85) / 0.60, 2) - 7 * calc.pow(calc.max(lf - 3.0, 0), 1.1)
    f1.push((BX(f), BY(calc.max(v1, -65))))
    f49.push((BX(f), BY(calc.max(v49, -65))))
    f73.push((BX(f), BY(calc.max(v73, -65))))
  }
  draw.line(..f1.map(p => P(p.at(0), p.at(1))), stroke: 1.8pt)
  draw.line(..f49.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.5pt, dash: (8pt, 5pt)))
  draw.line(..f73.map(p => P(p.at(0), p.at(1))), stroke: (paint: black, thickness: 1.5pt, dash: (2pt, 3.5pt)))
  draw.content(P(838, 145), text(size: 10pt)[1 ft], anchor: "center")
  draw.content(P(800, 195), text(size: 10pt)[49 ft], anchor: "center")
  draw.content(P(778, 225), text(size: 10pt)[73 ft], anchor: "center")
  draw.content(P(790, 320), text(size: 10pt)[初始脉冲声压级 160 dB rms], anchor: "center")
})
