// 图 5.9 北领地长英质火成岩 T2DM 年龄与纬度关系
#import "iso_lib.typ": *
#set page(width: 14cm, height: 14cm * 845 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 845
#let u = 14cm / W

#let diamond(x, y, r, fill) = { pg(u, ((x, y - r), (x + r, y), (x, y + r), (x - r, y)), fill: fill, stroke: black, sw: 0.8pt) }
#let square(x, y, r, fill) = { rc(u, x - r, y - r, 2*r, 2*r, fill: fill, stroke: black, sw: 0.8pt) }
#let triangle(x, y, r, fill) = { pg(u, ((x, y - r), (x + r, y + r), (x - r, y + r)), fill: fill, stroke: black, sw: 0.8pt) }

#context canvas({
  bg(u, W, H)
  frame(u, 100, 25, 930, 700, sw: 1pt)
  txt(u, 50, 375, [纬度 (°)], size: 14pt, rot: -90deg, weight: "bold")
  txt(u, 565, 785, [$T_("2DM") (" (Ma)")$], size: 15pt, weight: "bold")
  for (v, x) in ((1600, 110), (2000, 280), (2400, 440), (2800, 600), (3200, 760)) {
    ln(u, x, 725, x, 710, w: 1pt); txt(u, x, 752, str(v), size: 10pt)
  }
  for (v, y) in ((-10, 35), (-14, 160), (-18, 300), (-22, 450), (-26, 690)) {
    ln(u, 90, y, 108, y, w: 1pt); txt(u, 78, y, str(v), size: 11pt, anchor: "east")
  }
  // 灰色扇区
  let up = ((560, 35), (900, 35), (925, 220), (920, 440), (880, 580), (780, 680), (650, 715), (500, 715), (330, 680), (170, 620), (160, 600))
  let low = ((160, 600), (330, 650), (500, 680), (650, 680), (780, 640), (880, 540), (910, 390), (880, 160), (770, 35), (560, 35))
  pg(u, up, fill: rgb("#cccccc"), stroke: none, sw: 0pt)
  // 黑色趋势线
  let trend = ((180, 630), (350, 590), (500, 500), (650, 360), (740, 200), (790, 35))
  for i in range(trend.len() - 1) { ln(u, trend.at(i).at(0), trend.at(i).at(1), trend.at(i + 1).at(0), trend.at(i + 1).at(1), c: rgb("#444444"), w: 9pt) }
  // 图例
  let legend = ((rgb("#e06050"), "Pine Creek"), (rgb("#4ad0b0"), "Tennant"), (rgb("#f0a0a0"), "Tanami"),
    (rgb("#2a8a3a"), "Aileron"), (rgb("#f0b080"), "Warumpi"), (rgb("#3a50a0"), "Musgrave"))
  txt(u, 150, 45, [地质省], size: 12pt, anchor: "west")
  for (i, (col, name)) in legend.enumerate() {
    let y = 70 + i * 32
    if name == "Tennant" { triangle(170, y, 11, col) }
    else if name == "Tanami" { square(170, y, 10, col) }
    else if name == "Aileron" { diamond(170, y, 11, col) }
    else if name == "Musgrave" { square(170, y, 10, col) }
    else { dk(u, 170, y, 10, fill: col, stroke: black, sw: 0.8pt) }
    txt(u, 200, y, name, size: 11pt, anchor: "west")
  }
  // 数据群（示意分布，保持各群位置与标记）
  for i in range(18) { dk(u, 600 + calc.rem(i * 37, 300), 110 + calc.rem(i * 53, 120), 9, fill: rgb("#e06050"), stroke: black, sw: 0.7pt) }
  for i in range(8) { square(600 + calc.rem(i * 70, 260), 380 + calc.rem(i * 43, 120), 8, rgb("#f0a0a0")) }
  for i in range(4) { square(670 + i * 120 + calc.rem(i * 20, 30), 385 + calc.rem(i * 60, 80), 8, rgb("#f0a0a0")) }
  for i in range(3) { triangle(470 + i * 25, 370 + i * 10, 12, rgb("#4ad0b0")) }
  for i in range(70) {
    let x = 380 + calc.rem(i * 17, 260); let y = 460 + calc.rem(i * 29, 140)
    diamond(x, y, 9, rgb("#2a8a3a"))
  }
  for i in range(35) {
    let x = 270 + calc.rem(i * 23, 220); let y = 540 + calc.rem(i * 11, 85)
    dk(u, x, y, 9, fill: rgb("#f0b080"), stroke: black, sw: 0.7pt)
  }
  for i in range(24) {
    let x = 140 + calc.rem(i * 31, 250); let y = 665 + calc.rem(i * 7, 45)
    square(x, y, 8, rgb("#3a50a0"))
  }
  // 右上角额外 Tanami 点
  square(910, 380, 8, rgb("#f0a0a0"))
  // 小文字
  txt(u, 520, 90, [$T_("2DM") = 2400–2800$ Ma], size: 10pt)
})
