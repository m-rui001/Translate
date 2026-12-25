// 图 3.3 不一致主要原因在 Wetherill 与 Tera-Wasserburg 协和图中的表现
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 810 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 810
#let u = 15cm / W

#let panel(x, y, w, h, lab) = {
  frame(u, x, y, w, h, sw: 1pt)
  txt(u, x + 18, y + 20, lab, size: 13pt, weight: "bold")
}

#context canvas({
  bg(u, W, H)
  panel(70, 50, 580, 640, [A])
  panel(760, 50, 650, 640, [B])
  // panel A: Wetherill
  txt(u, 70, 30, [$""^(206)"Pb"$\*/$""^(238)"U"$], size: 10pt, rot: -90deg)
  txt(u, 330, 740, [$""^(207)"Pb"$\*/$""^(235)"U"$], size: 10pt)
  for (x, t) in ((80, "0"), (260, "5"), (440, "10"), (620, "15")) { ln(u, x, 690, x, 678, w: 0.8pt); txt(u, x, 712, t, size: 8pt) }
  for (y, t) in ((680, "0.0"), (560, "0.1"), (440, "0.2"), (320, "0.3"), (200, "0.4"), (90, "0.5")) { ln(u, 70, y, 82, y, w: 0.8pt); txt(u, 58, y, t, size: 8pt) }
  // 协和曲线
  let p = ((80, 685), (100, 640), (125, 585), (155, 520), (190, 455), (235, 390), (290, 325), (355, 265), (430, 205), (520, 150), (630, 95))
  for i in range(p.len()-1) { ln(u, p.at(i).at(0), p.at(i).at(1), p.at(i+1).at(0), p.at(i+1).at(1), c: black, w: 1.4pt) }
  for (x, y, t) in ((88, 660, "0"), (135, 555, "500"), (205, 420, "1000"), (300, 315, "1500"), (390, 235, "2000"), (500, 160, "2500")) {
    dk(u, x, y, 5, fill: white, stroke: black, sw: 1pt)
    txt(u, x + 14, y - 6, t, size: 7pt, anchor: "west")
  }
  ln(u, 100, 670, 600, 80, c: black, w: 1pt, dash: "dashed")
  // 红色椭圆群：两阶段混合
  for (x, y, rx, ry, r) in ((350, 415, 28, 12, 45deg), (430, 340, 34, 13, 46deg), (540, 255, 28, 11, 42deg), (600, 190, 32, 12, 44deg)) {
    el(u, x, y, rx, ry, fill: rgb("#ef9a8e"), stroke: red, sw: 0.8pt)
  }
  txt(u, 520, 410, [2704 ± 9 Ma], size: 11pt, weight: "bold")
  txt(u, 150, 480, [743 ± 4 Ma], size: 11pt, weight: "bold")
  // inset
  rc(u, 140, 80, 270, 240, fill: white, stroke: black, sw: 0.8pt)
  ln(u, 160, 290, 390, 110, c: rgb("#888888"), w: 15pt)
  ln(u, 180, 290, 380, 120, c: black, w: 1pt)
  for (x, y) in ((200, 260), (300, 185)) { dk(u, x, y, 5, fill: rgb("#ee8b7e"), stroke: red, sw: 0.7pt) }
  txt(u, 170, 300, [740], size: 7pt)
  txt(u, 300, 120, [760], size: 7pt)
  txt(u, 135, 190, [²³⁰Th 过剩], size: 7pt, rot: -90deg)
  txt(u, 190, 310, [近期 Pb 丢失], size: 7pt)
  // panel B: Tera-Wasserburg
  txt(u, 740, 370, [$""^(207)"Pb"$/$""^(206)"Pb"$], size: 10pt, rot: -90deg)
  txt(u, 1080, 740, [$""^(238)"U"$/$""^(206)"Pb"$], size: 10pt)
  for (x, t) in ((780, "0"), (950, "20"), (1120, "40"), (1290, "60")) { ln(u, x, 690, x, 678, w: 0.8pt); txt(u, x, 712, t, size: 8pt) }
  for (y, t) in ((690, "0"), (560, "0.2"), (430, "0.4"), (290, "0.6"), (150, "0.8")) { ln(u, 760, y, 772, y, w: 0.8pt); txt(u, 748, y, t, size: 8pt) }
  // 双曲线（近乎水平后上升）
  let tw = ((790, 600), (800, 380), (815, 270), (850, 185), (920, 140), (1040, 120), (1200, 100), (1400, 95))
  for i in range(tw.len()-1) { ln(u, tw.at(i).at(0), tw.at(i).at(1), tw.at(i+1).at(0), tw.at(i+1).at(1), c: black, w: 1.5pt) }
  for (x, y, t) in ((805, 300, "4000"), (900, 140, "3000"), (980, 125, "2000"), (1020, 130, "1000")) {
    dk(u, x, y, 5, fill: white, stroke: black, sw: 1pt)
    txt(u, x + 10, y - 14, t, size: 7pt, anchor: "west")
  }
  ln(u, 790, 600, 1280, 95, c: black, w: 1pt, dash: "dashed")
  // 黄色椭圆群
  for i in range(7) {
    let x = 840 + i * 34
    let y = 220 - i * 18
    el(u, x, y, 12, 45, fill: rgb("#f5e58a"), stroke: rgb("#b59b2e"), sw: 0.7pt)
  }
  txt(u, 1110, 160, [2704 ± 9 Ma], size: 10pt, weight: "bold")
  txt(u, 1230, 500, [142 ± 13 Ma], size: 11pt, weight: "bold")
  txt(u, 850, 480, [743 ± 4 Ma], size: 11pt, weight: "bold")
  // inset B
  rc(u, 1080, 100, 300, 260, fill: white, stroke: black, sw: 0.8pt)
  ln(u, 1110, 300, 1360, 140, c: rgb("#888888"), w: 17pt)
  ln(u, 1120, 300, 1340, 150, c: black, w: 1pt)
  el(u, 1260, 175, 36, 46, fill: rgb("#ef8b80"), stroke: red, sw: 0.8pt)
  txt(u, 1115, 320, [740], size: 7pt)
  txt(u, 1180, 160, [760], size: 7pt)
  txt(u, 1260, 240, [近期 Pb 丢失], size: 7pt)
  txt(u, 1140, 180, [²³⁰Th 过剩], size: 7pt)
  txt(u, 1300, 130, [普通 Pb], size: 7pt)
})
