// =====================================================================
// 图 13.6 —— 不同畸变参数 σ 下的 100 Hz 带宽声压级谱（0–20 kHz，四幅）
// 原图：figures/fig_13.6.png（976×682 px）
//   纵轴 SPL (100 Hz BAND) – dB（71–151），横轴 FREQUENCY – kHz（0–20）
//   σ=0（含时域波形插图 ⋆s̃(t)、30 msec）、σ=0.2、σ=0.6、σ=1.0
// 坐标沿用原图像素（左上原点，y 向下）；谱线按梳状谐波叠加基底采样。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 976
#let H = 682
#let u = 15 / W
#set page(width: 15cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "en", region: "us")

#let P(x, y) = (x * u, -y * u)
#let pl(pts, stroke: 1.2pt) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 四面板框：左上(70,15)-(400,320)，左下(70,335)-(400,640)，右上(510,10)-(930,315)，右下(510,330)-(930,635)
#let boxes = ((70, 400, 15, 320), (70, 400, 335, 640), (510, 930, 10, 315), (510, 930, 330, 635))
#let sigmas = ("σ = 0", "σ = 0.2", "σ = 0.6", "σ = 1.0")

// 频率→面板 x；dB→面板 y
#let FX(b, f) = b.at(0) + (b.at(1) - b.at(0)) * f / 20
#let FY(b, db) = b.at(3) - (b.at(3) - b.at(2)) * (db - 71) / 80

// 谱模型：基底 + 谐波梳（谐波间隔约 1 kHz）
#let spec(k, f) = {
  let base = 104 - 0.8 * k * f / 20
  // 谐波峰值随阶数衰减；σ 越大谐波越多
  let decay = (0.0, 0.28, 0.16, 0.10).at(k)
  let maxh = (1, 8, 20, 40).at(k)
  let pk = 0
  let hmax = if k == 0 { 1 } else { 8 + 8 * k }
  for j in range(1, 42) {
    if j > maxh { break }
    let fj = 1.0 * j
    let amp = 40 * calc.exp(-decay * (j - 1)) + (if k == 0 { 0 } else { 0 })
    let a = if k == 0 { 44 } else { 38 * calc.exp(-decay * (j - 1)) }
    if k == 1 and j > 3 { a = 12 * calc.exp(-0.5 * (j - 3)) }
    if k == 2 { a = 38 * calc.exp(-0.14 * (j - 1)) * calc.max(1 - fj / 24, 0.1) }
    pk = calc.max(pk, a - 90 * calc.pow((f - fj) / 0.22, 2))
  }
  base + pk
}

// 噪声起伏（确定性伪随机）
#let noise(f, s) = 2.2 * calc.sin(f * 17.3 + s) + 1.6 * calc.sin(f * 31.1 + 2 * s) + 1.2 * calc.sin(f * 53.7 + 3 * s)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for (k, b) in boxes.enumerate() {
    let (x0, x1, y0, y1) = (b.at(0), b.at(1), b.at(2), b.at(3))
    draw.rect(P(x0, y0), P(x1, y1), stroke: 1.2pt)
    // 纵轴刻度 71,91,111,131,151
    if k == 0 or k == 2 {
      for (lab, db) in (("71", 71), ("91", 91), ("111", 111), ("131", 131), ("151", 151)) {
        draw.line(P(x0, FY(b, db)), P(x0 - 9, FY(b, db)), stroke: 0.9pt)
        draw.content(P(x0 - 13, FY(b, db)), text(size: 9pt)[#lab], anchor: "east")
      }
    } else {
      for db in (71, 91, 111, 131, 151) {
        draw.line(P(x0, FY(b, db)), P(x0 - 6, FY(b, db)), stroke: 0.9pt)
      }
    }
    // 横轴刻度 0,5,10,15,20（下排显示数字）
    for i in range(0, 21) {
      let xp = FX(b, i)
      draw.line(P(xp, y1), P(xp, y1 + (if calc.rem(i, 5) == 0 { 8 } else { 4 })), stroke: 0.8pt)
      if k >= 2 and calc.rem(i, 5) == 0 {
        draw.content(P(xp, y1 + 22), text(size: 9pt)[#i], anchor: "center")
      }
    }
    draw.content(P(x1 - 15, y0 + 20), text(size: 11pt)[#sigmas.at(k)], anchor: "center")

    // 谱线
    let pts = ()
    for i in range(0, 501) {
      let f = 20 * i / 500
      let db = spec(k, f) + noise(f * 3, k) * (if k == 0 { 0.6 } else { 0.9 })
      pts.push((FX(b, f), FY(b, calc.max(calc.min(db, 151), 71))))
    }
    pl(pts, stroke: 1.1pt)
  }

  // 纵轴总标题（旋转）
  draw.content(P(28, 340), rotate(-90deg, reflow: true, text(size: 11.5pt, weight: "bold")[声压级（100 Hz 带宽）– dB]), anchor: "center")
  draw.content(P(560, 665), text(size: 12pt, weight: "bold")[频率 – kHz], anchor: "center")

  // 左上插图：σ=0 的时域波形 s̃(t)
  let (x0, x1, y0, y1) = (270, 400, 180, 235)
  let w = ()
  for i in range(0, 100) {
    let t = i / 99
    let y = 208 - (9 * calc.sin(2 * calc.pi * 7 * t) + 4 * calc.sin(2 * calc.pi * 17 * t + 1) + 3 * calc.sin(2 * calc.pi * 29 * t))
    w.push((x0 + (x1 - x0) * t, y))
  }
  pl(w, stroke: 0.8pt)
  draw.content(P(287, 176), text(size: 10pt)[s̃(t)], anchor: "center")
  draw.line(P(300, 165), P(355, 165), stroke: 1.2pt)
  draw.line(P(300, 165), P(309, 161), stroke: 1.2pt)
  draw.line(P(355, 165), P(346, 161), stroke: 1.2pt)
  draw.content(P(328, 184), text(size: 8.5pt)[30 ms], anchor: "center")
  draw.content(P(390, 238), text(size: 10pt)[t], anchor: "center")
})
