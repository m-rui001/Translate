// 图 18.9：飞行时间质谱（左：全谱；右：局部放大对数刻度）
// 原图 1355×433 px；红色框与引线把 7⁺–14⁺ 峰段放大到右侧插图，蓝箭头指向 H₂⁺ 峰。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1355
#let H = 433
#let w-cm = 14
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let red = rgb("#d62728")
#let blue = rgb("#3a6fc4")
#let rv(k) = calc.rem(calc.abs(k * 1103515245 + 12345), 2147483648) / 2147483648

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图：全谱 =================
  let x0 = 48
  let x1 = 860
  let y0 = 10
  let y1 = 385
  draw.rect(P(x0, y0), P(x1, y1), stroke: 2.4pt + black)
  // y 轴小刻度（无数字）
  for k in range(0, 16) {
    let yy = y0 + 12 + k * 23
    draw.line(P(x0, yy), P(x0 + 9, yy), stroke: 1.2pt + black)
    draw.line(P(x1, yy), P(x1 - 9, yy), stroke: 1.2pt + black)
  }
  // x 轴小刻度
  for k in range(0, 22) {
    let xx = x0 + 60 + k * 34
    draw.line(P(xx, y1), P(xx, y1 - 8), stroke: 1.2pt + black)
    draw.line(P(xx, y0), P(xx, y0 + 8), stroke: 1.0pt + black)
  }

  // 峰位置与高度（基线 y=355，峰自基线向上）
  let peaks = (
    (140, 215), (372, 170), (470, 190), (545, 175), (630, 145), (672, 118),
    (705, 102), (736, 90), (764, 82), (790, 74), (814, 68), (836, 60),
    (600, 46), (654, 30), (682, 36), (796, 46), (830, 36), (1210, 0),
  )
  // 基线与连续噪声迹线
  let baseY = 355
  let tr = ()
  for k in range(0, 400) {
    let xx = x0 + 10 + k * 2.1
    let amp = 0.0
    for (px, ph) in peaks {
      if px > 100 {
        let wdt = if px < 700 { 8 } else { 5 }
        amp += ph * calc.exp(-calc.pow((xx - px) / wdt, 2))
      }
    }
    let noise = 8 + 16 * rv(k * 3 + 11) + 10 * calc.sin(k * 0.9)
    let yy = baseY - amp - noise
    tr.push(P(xx, yy))
  }
  draw.line(..tr, stroke: 1.5pt + black)
  // 最右侧 H+ 峰（344 px 处）
  let hh = ()
  for k in range(0, 40) {
    let xx = 694 + k * 0.9
    let amp = 190 * calc.exp(-calc.pow((xx - 728) / 6, 2))
    hh.push(P(xx, baseY - amp - 10))
  }
  // 标注各峰
  let labels = (
    ("1⁺", 140, 200), ("2⁺", 372, 155), ("3⁺", 470, 175), ("4⁺", 545, 160),
    ("5⁺", 630, 130), ("6⁺", 672, 104), ("7⁺", 705, 88), ("8⁺", 736, 76),
    ("9⁺", 764, 68), ("10⁺", 790, 58), ("11⁺", 814, 52), ("12⁺", 836, 44),
    ("13⁺", 836, 100), ("14⁺", 842, 124), ("H⁺", 728, 40), ("H₂⁺", 700, 300),
  )
  for (lab, px, py) in labels {
    draw.content(P(px, py), text(size: 8pt)[#lab])
  }

  // 红色高亮框（7⁺–14⁺ 区段）
  draw.line(P(628, 170), P(880, 170), P(880, 385), P(628, 385), close: true, stroke: 2.6pt + red, fill: none)

  // ================= 右图：放大对数谱 =================
  let rx0 = 916
  let rx1 = 1336
  let ry0 = 34
  let ry1 = 382
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: 2.4pt + black)
  // y 轴对数刻度：10, 100
  for (v, lab, yy) in ((100, "100", 186), (10, "10", 292)) {
    draw.line(P(rx0, yy), P(rx0 + 9, yy), stroke: 1.2pt + black)
    draw.content(P(rx0 - 42, yy - 10), text(size: 9pt)[#lab])
  }
  // 刻度线（对数）
  for k in range(0, 12) {
    let yy = ry0 + 10 + k * 28
    draw.line(P(rx0, yy), P(rx0 + 7, yy), stroke: 1.0pt + black)
    draw.line(P(rx1, yy), P(rx1 - 7, yy), stroke: 1.0pt + black)
  }
  // 对数谱峰：7⁺ 到 17⁺、H⁺、H₂⁺
  let rpeaks = (
    (28, 290, "7⁺"), (66, 270, "8⁺"), (110, 250, "9⁺"), (154, 228, "10⁺"),
    (196, 210, "11⁺"), (236, 196, "12⁺"), (272, 186, "13⁺"), (304, 178, "14⁺"),
    (332, 170, "15⁺"), (358, 160, "16⁺"), (382, 148, "17⁺"), (430, 130, "H⁺"),
  )
  let tr2 = ()
  for k in range(0, 300) {
    let xx = rx0 + 6 + k * 1.35
    let amp = 0.0
    for (px, ph, _) in rpeaks {
      let wdt = if px < 400 { 5.5 } else { 7 }
      amp += ph * calc.exp(-calc.pow((rx0 + px - xx) / wdt, 2))
    }
    // 基线随 x 递减（对数尺度上的噪声平台）
    let base = 300 - 2.2 * (xx - rx0) * 0.1
    let noise = 5 + 10 * rv(k * 5 + 50)
    let yy = calc.min(ry1 - 12, base - amp + noise)
    tr2.push(P(xx, yy))
  }
  draw.line(..tr2, stroke: 1.4pt + black)
  for (px, ph, lab) in rpeaks {
    draw.content(P(rx0 + px, ry0 + (if lab == "H⁺" { 330 } else { 330 - px * 0.34 })), text(size: 7.4pt)[#lab])
  }
  // H₂⁺ 峰
  let tr2b = ()
  for k in range(0, 20) {
    let xx = rx0 + 458 + k * 1.2
    let amp = 120 * calc.exp(-calc.pow((xx - rx0 - 468) / 6, 2))
    tr2b.push(P(xx, 330 - amp))
  }
  draw.line(..tr2b, stroke: 1.4pt + black)
  draw.content(P(rx0 + 458, 346), text(size: 7.4pt)[H₂⁺])

  // 红色引线（从左图红框右上角到右图左上角）
  draw.line(P(880, 170), P(rx0, ry0), stroke: 2.2pt + red)
  draw.line(P(880, 385), P(rx0, ry1), stroke: 2.2pt + red)

  // 蓝色箭头（指向 17⁺ 峰下方）
  draw.line(P(1128, 116), P(1188, 252), stroke: 7pt + blue)
  draw.line(P(1176, 234), P(1188, 252), stroke: 7pt + blue)
  draw.line(P(1196, 232), P(1188, 252), stroke: 7pt + blue)
})
