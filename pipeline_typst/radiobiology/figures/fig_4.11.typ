// =====================================================================
// 图 4.11 —— 微剂量学谱的三种表示
// a：原始道计数（计数-道数）；b：刻度后的线能量谱（计数-线能量）；
// c：频率分布 f(y)；d：转换为剂量分布 y·d(y)（横轴对数刻度）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1000
#set page(width: W * 1cm, height: 640 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 单个谱线（面板 a、b 共用，peak 位于 135 道/keV·µm⁻¹）
#let spectrum(x0, y0, w, h, xmax) = {
  let sx(v) = x0 + v / xmax * w
  let sy(c) = y0 + h - c / 2000 * h
  let data = ((0, 200), (25, 230), (50, 190), (80, 130), (110, 620), (122, 1050), (133, 1350),
    (145, 1180), (160, 820), (185, 650), (230, 540), (300, 430), (380, 330), (500, 190),
    (620, 130), (780, 95), (1000, 70))
  let pts = ()
  for (v, c) in data {
    if v <= xmax {
      pts.push(P(sx(v), sy(c)))
    }
  }
  draw.line(..pts, stroke: 1.8pt + black)
}

#context canvas({
  draw.rect(P(0, 0), P(1000, 640), fill: white, stroke: none)

  // ================= 面板 a：原始道计数 =================
  draw.content(P(42, 38), text(size: 12pt, weight: "bold")[a], anchor: "center")
  draw.line(P(80, 50), P(80, 270), P(455, 270), stroke: 1.2pt + black)
  for k in range(5) {
    let c = k * 500
    let y = 270 - c / 2000 * 220
    draw.line(P(74, y), P(80, y), stroke: 0.9pt + black)
    draw.content(P(68, y), text(size: 8.5pt)[#c], anchor: "mid-east")
  }
  for (v, t) in ((0, "0"), (200, "200"), (400, "400"), (600, "600"), (800, "800"), (1000, "1000")) {
    let x = 80 + v / 1000 * 375
    draw.line(P(x, 270), P(x, 276), stroke: 0.9pt + black)
    draw.content(P(x, 290), text(size: 8.5pt)[#t], anchor: "center")
  }
  spectrum(80, 50, 375, 220, 1000)
  draw.content(P(270, 320), text(size: 10pt)[道数（Channel N.）], anchor: "center")
  draw.content(P(34, 160), rotate(-90deg, reflow: true, text(size: 10pt)[计数]), anchor: "center")

  // ================= 面板 b：刻度后的线能量谱 =================
  draw.content(P(522, 38), text(size: 12pt, weight: "bold")[b], anchor: "center")
  draw.line(P(560, 50), P(560, 270), P(935, 270), stroke: 1.2pt + black)
  for k in range(5) {
    let c = k * 500
    let y = 270 - c / 2000 * 220
    draw.line(P(554, y), P(560, y), stroke: 0.9pt + black)
    draw.content(P(548, y), text(size: 8.5pt)[#c], anchor: "mid-east")
  }
  for (v, t) in ((0, "0"), (200, "200"), (400, "400"), (600, "600"), (800, "800"), (1000, "1000")) {
    let x = 560 + v / 1000 * 375
    draw.line(P(x, 270), P(x, 276), stroke: 0.9pt + black)
    draw.content(P(x, 290), text(size: 8.5pt)[#t], anchor: "center")
  }
  spectrum(560, 50, 375, 220, 1000)
  draw.content(P(750, 320), text(size: 10pt)[线能量 y（keV/µm）], anchor: "center")
  draw.content(P(514, 160), rotate(-90deg, reflow: true, text(size: 10pt)[计数]), anchor: "center")

  // ================= 面板 c：频率分布 f(y) =================
  draw.content(P(42, 360), text(size: 12pt, weight: "bold")[c], anchor: "center")
  draw.line(P(80, 380), P(80, 575), P(455, 575), stroke: 1.2pt + black)
  for k in range(5) {
    let c = k * 40000
    let y = 575 - c / 160000 * 195
    draw.line(P(74, y), P(80, y), stroke: 0.9pt + black)
    let t = if k == 0 { "0" } else if k == 1 { "40000" } else if k == 2 { "80000" } else if k == 3 { "120000" } else { "160000" }
    draw.content(P(68, y), text(size: 8pt)[#t], anchor: "mid-east")
  }
  for (v, t) in ((0, "0"), (500, "500"), (1000, "1000"), (1500, "1500"), (2000, "2000")) {
    let x = 80 + v / 2000 * 375
    draw.line(P(x, 575), P(x, 581), stroke: 0.9pt + black)
    draw.content(P(x, 595), text(size: 8.5pt)[#t], anchor: "center")
  }
  let fy = ((0, 0), (70, 0), (110, 15000), (140, 80000), (170, 155000), (185, 160000), (205, 130000),
    (260, 80000), (350, 52000), (480, 33000), (600, 24000), (680, 21000), (720, 20000), (750, 0), (2000, 0))
  let fyp = ()
  for (v, c) in fy { fyp.push(P(80 + v / 2000 * 375, 575 - c / 160000 * 195)) }
  draw.line(..fyp, stroke: 1.8pt + black)
  draw.content(P(270, 615), text(size: 10pt)[线能量 y（keV/µm）], anchor: "center")
  draw.content(P(34, 478), rotate(-90deg, reflow: true, text(size: 10pt)[f(y)]), anchor: "center")

  // ================= 面板 d：剂量分布 y·d(y) =================
  draw.content(P(522, 360), text(size: 12pt, weight: "bold")[d], anchor: "center")
  draw.line(P(560, 380), P(560, 575), P(935, 575), stroke: 1.2pt + black)
  for k in range(6) {
    let yy = (k * 0.2) * 1e10
    let y = 575 - yy / 1.05e10 * 195
    draw.line(P(554, y), P(560, y), stroke: 0.9pt + black)
    let t = if k == 0 { "0" } else if k == 5 { "1E+10" } else { "E+09" }
    if k == 0 {
      draw.content(P(548, y), text(size: 8pt)[0], anchor: "mid-east")
    } else if k == 5 {
      draw.content(P(548, y), text(size: 8pt)[1E+10], anchor: "mid-east")
    } else {
      draw.content(P(548, y), text(size: 8pt)[#(k * 2)E+09], anchor: "mid-east")
    }
  }
  // 对数 x 轴 10..2000
  let dx(v) = 560 + (calc.log(v, base: 10) - 1) / (calc.log(2000, base: 10) - 1) * 375
  for (v, t) in ((10, "10"), (100, "100"), (1000, "1000")) {
    draw.line(P(dx(v), 575), P(dx(v), 581), stroke: 0.9pt + black)
    draw.content(P(dx(v), 595), text(size: 8.5pt)[#t], anchor: "center")
  }
  let yd = ((10, 0), (70, 5e6), (100, 4.2e9), (150, 3.2e9), (250, 3.8e9), (380, 4.2e9),
    (500, 4.8e9), (580, 5.6e9), (640, 6.6e9), (690, 8.0e9), (740, 9.8e9), (780, 9.0e9),
    (820, 8.5e9), (850, 0), (1100, 1.0e9), (1150, 0), (2000, 0))
  let ydp = ()
  for (v, c) in yd { ydp.push(P(dx(v), 575 - c / 1.05e10 * 195)) }
  draw.line(..ydp, stroke: 1.8pt + black)
  draw.content(P(750, 615), text(size: 10pt)[线能量 y（keV/µm）], anchor: "center")
  draw.content(P(514, 478), rotate(-90deg, reflow: true, text(size: 10pt)[y·d(y)]), anchor: "center")
})