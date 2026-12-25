// 图 6.3 法国中央高原矿床富铅矿物铅同位素组成
#import "iso_lib.typ": *
#set page(width: 14cm, height: 14cm * 1326 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1326
#let u = 14cm / W

#let panel(x, y, w, h, lab) = { frame(u, x, y, w, h, sw: 1pt); txt(u, x + w - 40, y + 25, lab, size: 16pt, weight: "bold") }

#context canvas({
  bg(u, W, H)
  // (a)
  panel(90, 20, 650, 605, [(a)])
  txt(u, 50, 330, [$""^(207)"Pb"$/$""^(204)"Pb"$], size: 10pt, rot: -90deg); txt(u, 410, 640, [$""^(206)"Pb"$/$""^(204)"Pb"$], size: 10pt)
  for (v, x) in ((17.7, 100), (17.9, 250), (18.1, 400), (18.3, 550), (18.5, 700)) { ln(u, x, 625, x, 612, w: 0.8pt); txt(u, x, 650, str(v), size: 8pt) }
  for (v, y) in ((15.0, 610), (15.2, 490), (15.4, 370), (15.6, 250), (16.0, 40)) { ln(u, 82, y, 96, y, w: 0.8pt); txt(u, 72, y, str(v), size: 8pt, anchor: "east") }
  el(u, 210, 390, 85, 150, fill: rgb("#c7c3e8"), stroke: black, sw: 1.2pt)
  el(u, 510, 260, 165, 105, fill: rgb("#f2b1ab"), stroke: black, sw: 1.2pt)
  el(u, 480, 165, 100, 45, fill: none, stroke: black, sw: 1.2pt)
  txt(u, 200, 585, [总体 1], size: 12pt); txt(u, 450, 430, [总体 2], size: 12pt)
  lines(u, 380, 70, ([淋滤长石], [来自海西期], [花岗岩]), size: 10pt, lh: 18)
  for i in range(12) { dk(u, 150 + calc.rem(i * 67, 130), 340 + calc.rem(i * 43, 120), 5, fill: rgb("#e09090"), stroke: none) }
  for i in range(15) { dk(u, 420 + calc.rem(i * 37, 150), 230 + calc.rem(i * 53, 110), 5, fill: rgb("#e09090"), stroke: none) }
  for i in range(12) { rc(u, 380 + calc.rem(i * 53, 180), 220 + calc.rem(i * 31, 100), 7, 7, fill: rgb("#4a8ac0"), stroke: none) }
  rc(u, 340, 525, 13, 13, fill: rgb("#4a8ac0"), stroke: none); txt(u, 365, 531, [碳酸盐岩容矿矿床], size: 8pt, anchor: "west")
  dk(u, 350, 553, 6, fill: rgb("#2a3a8b")); txt(u, 365, 553, [层状砂岩容矿矿床（Largentière）], size: 8pt, anchor: "west")
  dk(u, 350, 576, 6, fill: rgb("#d9534f")); txt(u, 365, 576, [脉状矿床], size: 8pt, anchor: "west")
  // (b)
  panel(900, 20, 560, 605, [(b)])
  txt(u, 890, 330, [$""^(207)"Pb"$/$""^(204)"Pb"$], size: 10pt, rot: -90deg); txt(u, 1180, 640, [$""^(206)"Pb"$/$""^(204)"Pb"$], size: 10pt)
  for (v, x) in ((18.4, 910), (18.5, 1140), (18.6, 1440)) { ln(u, x, 625, x, 612, w: 0.8pt); txt(u, x, 650, str(v), size: 8pt) }
  for (v, y) in ((15.5, 610), (15.6, 380), (15.7, 40)) { ln(u, 890, y, 905, y, w: 0.8pt); txt(u, 880, y, str(v), size: 8pt, anchor: "east") }
  el(u, 1180, 300, 90, 75, fill: rgb("#c7c3e8"), stroke: black, sw: 1.2pt)
  el(u, 1280, 280, 80, 75, fill: rgb("#c7c3e8"), stroke: black, sw: 1.2pt)
  el(u, 1110, 380, 150, 42, fill: rgb("#c7c3e8"), stroke: black, sw: 1.2pt)
  for i in range(8) { dk(u, 1100 + i * 18, 375, 5, fill: rgb("#4a3a8b")) }
  for i in range(6) { dk(u, 1230 + i * 20, 300 + calc.rem(i * 13, 30), 5, fill: rgb("#2a3a8b")) }
  for i in range(6) { dk(u, 1180 + i * 24, 280 + calc.rem(i * 17, 30), 5, fill: rgb("#2a3a8b")) }
  txt(u, 1120, 340, [Kosaka], size: 10pt); txt(u, 1120, 356, [黑矿], size: 10pt)
  txt(u, 1250, 230, [Shakanai], size: 10pt); txt(u, 1250, 246, [黑矿], size: 10pt)
  txt(u, 1350, 230, [Fukazawa], size: 10pt); txt(u, 1350, 246, [黑矿], size: 10pt)
  // 图例
  lines(u, 1040, 70, ([矿石类型], [富铜 / 富锌]), size: 9pt, lh: 16)
  txt(u, 930, 100, [黄色], size: 8pt); txt(u, 1020, 100, [黑色], size: 8pt); txt(u, 1090, 80, [矿床], size: 9pt)
  txt(u, 930, 125, [富铜], size: 8pt); txt(u, 1020, 125, [富锌], size: 8pt)
  for (i, (sym, name)) in (("circle", "Fukazawa"), ("square", "Shakanai"), ("triangle", "Kosaka")).enumerate() {
    let y = 155 + i * 28
    dk(u, 1160, y, 7, fill: rgb("#c7c3e8"), stroke: black, sw: 1pt)
    txt(u, 1180, y, name, size: 9pt, anchor: "west")
  }
  // 底部误差十字
  ln(u, 1280, 500, 1410, 500, c: black, w: 1pt); ln(u, 1345, 445, 1345, 555, c: black, w: 1pt)
  lines(u, 1345, 575, ([不确定性], [(2σ)]), size: 9pt, lh: 16)
})
