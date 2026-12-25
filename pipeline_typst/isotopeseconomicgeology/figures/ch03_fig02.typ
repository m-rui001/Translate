// 图 3.2 U-Pb 数据的 Wetherill 与 Tera-Wasserburg 协和图
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 588 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 588
#let u = 15cm / W

#let panel(x, y, w, h, label, xl, yl) = {
  frame(u, x, y, w, h, sw: 1pt)
  txt(u, x + 22, y + 22, label, size: 13pt, weight: "bold")
  txt(u, x + w/2, y + h + 30, xl, size: 9pt)
  txt(u, x - 36, y + h/2, yl, size: 9pt, rot: -90deg)
}
#let ellipse(x, y, rx, ry, fill: rgb("#f2b8b0"), rot: 28deg) = {
  el(u, x, y, rx, ry, fill: fill, stroke: red, sw: 0.7pt)
  ln(u, x - rx, y, x + rx, y, c: red, w: 0.5pt)
}

#context canvas({
  bg(u, W, H)
  panel(70, 40, 400, 430, [a], [$""^(207)"Pb"$\*/$""^(235)"U"$], [$""^(206)"Pb"$\*/$""^(238)"U"$])
  // a: 协和曲线
  let pts = ((80, 435), (110, 400), (145, 350), (185, 285), (235, 210), (295, 145), (360, 95), (430, 60))
  for i in range(pts.len()-1) { ln(u, pts.at(i).at(0), pts.at(i).at(1), pts.at(i+1).at(0), pts.at(i+1).at(1), c: black, w: 1.3pt) }
  for (x, y, t) in ((95, 405, "0"), (125, 365, "500"), (170, 295, "1000"), (220, 225, "1500"), (280, 155, "2000"), (345, 100, "2500")) {
    dk(u, x, y, 4, fill: white, stroke: black, sw: 1pt)
    txt(u, x + 12, y - 14, t, size: 7pt, anchor: "west")
  }
  // 不一致线
  ln(u, 100, 420, 405, 85, c: black, w: 1pt, dash: "dashed")
  ellipse(215, 235, 20, 42)
  ellipse(345, 120, 14, 32)
  txt(u, 310, 210, [2704 ± 9 Ma], size: 8pt, anchor: "west")
  txt(u, 280, 270, [两个年龄域的混合], size: 8pt, rot: -26deg)
  // 插图：初始 230Th 不平衡
  frame(u, 150, 55, 240, 230, sw: 0.8pt)
  ln(u, 165, 265, 380, 80, c: rgb("#777777"), w: 12pt)
  ln(u, 175, 225, 360, 105, c: black, w: 1pt, dash: "dashed")
  ellipse(280, 165, 20, 42)
  txt(u, 185, 250, [740], size: 7pt)
  txt(u, 310, 125, [760], size: 7pt)
  txt(u, 210, 120, [²³⁰Th 过剩], size: 7pt, rot: -90deg)
  txt(u, 250, 235, [近期 Pb 丢失], size: 7pt)
  // b: Tera-Wasserburg
  panel(560, 40, 460, 430, [b], [$""^(238)"U"$/$""^(206)"Pb"$], [$""^(207)"Pb"$/$""^(206)"Pb"$])
  // 双曲线协和线
  let tw = ((580, 100), (595, 200), (610, 285), (640, 350), (690, 390), (760, 410), (860, 425), (1000, 438))
  for i in range(tw.len()-1) { ln(u, tw.at(i).at(0), tw.at(i).at(1), tw.at(i+1).at(0), tw.at(i+1).at(1), c: black, w: 1.3pt) }
  for (x, y, t) in ((585, 150, "4000"), (590, 220, "3000"), (595, 290, "2000"), (610, 340, "1000"), (620, 360, "743 ± 4 Ma")) {
    dk(u, x, y, 4, fill: white, stroke: black, sw: 1pt)
    txt(u, x + 12, y, t, size: 7pt, anchor: "west")
  }
  ln(u, 585, 140, 1000, 438, c: black, w: 1pt, dash: "dashed")
  txt(u, 790, 350, [2704 ± 9 Ma], size: 8pt, anchor: "west")
  txt(u, 850, 250, [142 ± 13 Ma], size: 8pt, anchor: "west")
  ellipse(650, 240, 11, 36, fill: rgb("#f5e58a"))
  ellipse(670, 280, 10, 34, fill: rgb("#f5e58a"))
  // 初始比标注
  txt(u, 720, 56, [$(""^207 "Pb/"^206 "Pb")_0 = 0.859 ± 0.035$], size: 9pt)
  ar(u, 600, 72, 580, 100, w: 0.8pt)
  // 插图
  frame(u, 760, 120, 250, 220, sw: 0.8pt)
  ln(u, 775, 325, 995, 160, c: rgb("#888888"), w: 14pt)
  ln(u, 800, 305, 960, 190, c: black, w: 1pt)
  ellipse(885, 220, 25, 50, fill: rgb("#ee9a90"))
  txt(u, 810, 300, [740], size: 7pt)
  txt(u, 850, 190, [760], size: 7pt)
  txt(u, 910, 280, [近期 Pb 丢失], size: 7pt)
  txt(u, 800, 160, [²³⁰Th 过剩], size: 7pt)
  txt(u, 940, 150, [普通 Pb], size: 7pt)
  // c 面板：合成数据排序
  panel(1080, 40, 350, 430, [c], [秩], [$""^(206)"Pb"$\*/$""^(238)"U"$])
  for i in range(16) {
    let x = 1100 + i * 19
    let y = 100 + i * 18 + (calc.rem(i, 3)) * 8
    dk(u, x, y, 4, fill: if calc.rem(i, 2) == 0 { blue } else { red })
  }
  ln(u, 1095, 90, 1095, 420, c: black, w: 1pt)
  ln(u, 1095, 90, 1415, 90, c: black, w: 1pt)
})
