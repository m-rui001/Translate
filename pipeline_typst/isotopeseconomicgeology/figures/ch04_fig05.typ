// 图 4.5 布什维尔德杂岩初始 Os 同位素地层学
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 898 / 827, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 827
#let H = 898
#let u = 13cm / W

#let layer(y, name, h: 1) = {
  ln(u, 160, y, 750, y, c: rgb("#aaaaaa"), w: 1.2pt)
  txt(u, 755, y, name, size: 8pt, anchor: "west")
}
#context canvas({
  bg(u, W, H)
  frame(u, 115, 15, 680, 790, sw: 1pt)
  txt(u, 38, 410, [相对 Merensky 礁的高度 (m)], size: 11pt, rot: -90deg, weight: "bold")
  txt(u, 455, 850, [$""^(187)"Os"$/$""^(188)"Os"$ (initial)], size: 12pt, weight: "bold")
  for (v, x) in ((0.10, 125), (0.12, 290), (0.14, 470), (0.16, 620), (0.18, 740), (0.20, 795)) {
    ln(u, x, 805, x, 790, w: 0.8pt); txt(u, x, 828, [#v], size: 9pt)
  }
  for (v, y) in ((200, 30), (0, 105), (-200, 280), (-400, 430), (-600, 590), (-800, 750), (-1000, 900)) {
    let yy = 105 + (0 - v) * 0.72
    ln(u, 105, yy, 120, yy, w: 0.8pt); txt(u, 94, yy, str(v), size: 9pt, anchor: "east")
  }
  // 0 m 虚线
  ln(u, 115, 105, 795, 105, c: black, w: 1.2pt, dash: "dashed")
  // 图例横线
  ln(u, 795, 105, 827, 105, c: black, w: 1.5pt)
  ln(u, 795, 280, 827, 280, c: black, w: 1.5pt)
  // 层位条带
  rc(u, 215, 27, 26, 500, fill: rgb("#9a9a9a"), stroke: black, sw: 0.7pt)
  for i in range(20) { ln(u, 215, 30 + i * 25, 241, 30 + i * 25, c: rgb("#555555"), w: 0.4pt) }
  // 岩石/矿化透镜体
  let lens(x, y, rx, ry, fill, stripe: false) = {
    el(u, x, y, rx, ry, fill: fill, stroke: black, sw: 1pt)
    if stripe { for i in range(-4, 5) { ln(u, x + i*18 - 15, y - ry*0.7, x + i*18 + 15, y + ry*0.7, c: black, w: 0.6pt) } }
  }
  lens(240, 105, 46, 22, black)
  txt(u, 240, 40, [埃利希曼矿], size: 9pt)
  lens(490, 90, 40, 24, rgb("#888888"), stripe: true)
  txt(u, 470, 38, [Bastard 礁], size: 9pt)
  lens(720, 110, 140, 20, black)
  lines(u, 690, 25, ([硫钌矿], [钌砷硫矿], [Ir–Os 合金]), size: 9pt, lh: 18)
  // UG2 铬铁岩
  el(u, 490, 160, 160, 36, fill: white, stroke: black, sw: 1pt)
  for (x, y) in ((300, 160), (350, 160), (390, 155), (430, 150), (470, 150), (520, 150), (560, 148), (610, 148), (650, 148)) {
    dk(u, x, y, 15, fill: white, stroke: black, sw: 1.5pt)
  }
  txt(u, 680, 205, [UG2 铬铁岩], size: 10pt)
  // 数据点
  let pts = ((410, 245), (440, 250), (460, 242), (480, 225), (510, 215), (460, 315), (470, 290), (495, 290), (520, 290), (545, 300), (465, 370),
    (280, 500), (315, 500), (325, 545), (310, 610), (330, 640), (290, 680), (295, 710), (320, 790))
  for (x, y) in pts { dk(u, x, y, 15, fill: white, stroke: black, sw: 1.5pt) }
  // 层位名称
  layer(55, [主带], h: 0)
  layer(220, [上临界带], h: 0)
  layer(600, [下临界带], h: 0)
  txt(u, 740, 170, [UG2 铬铁岩], size: 8pt, anchor: "west")
})
