// 图 6.14 埃利奥特湾地区矿点与主要矿床铅同位素对比
#import "iso_lib.typ": *
#set page(width: 14cm, height: 14cm * 937 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 937
#let u = 14cm / W

#let blob(pts, fill, dash: none) = { pg(u, pts, fill: fill, stroke: black, sw: 1.4pt) }

#context canvas({
  bg(u, W, H)
  frame(u, 95, 25, 940, 820, sw: 1.2pt)
  txt(u, 50, 440, [$""^(207)"Pb"$/$""^(204)"Pb"$], size: 13pt, rot: -90deg, weight: "bold")
  txt(u, 565, 900, [$""^(206)"Pb"$/$""^(204)"Pb"$], size: 13pt, weight: "bold")
  for (v, y) in ((15.5, 840), (15.6, 560), (15.7, 280), (15.8, 135)) {
    ln(u, 85, y, 105, y, w: 1pt); txt(u, 72, y, [#v], size: 11pt, anchor: "east")
  }
  for (v, x) in ((18.0, 100), (18.1, 265), (18.2, 430), (18.3, 590), (18.4, 750), (18.5, 900), (18.6, 1000)) {
    ln(u, x, 845, x, 830, w: 1pt); txt(u, x, 868, [#v], size: 11pt)
  }
  // 蓝色火山成因块状硫化物区
  blob(((210, 690), (260, 560), (350, 450), (500, 430), (620, 450), (720, 520), (720, 620), (680, 680), (590, 700), (480, 680), (360, 700), (260, 700)), rgb("#b7c9e2"))
  blob(((280, 650), (330, 570), (400, 540), (440, 580), (420, 650), (350, 680)), rgb("#3a5fb0"))
  blob(((520, 540), (560, 450), (610, 420), (650, 460), (640, 560), (590, 650), (540, 620)), rgb("#3a4fa0"))
  blob(((600, 525), (640, 460), (680, 465), (690, 540), (660, 590), (610, 565)), rgb("#2a3a7a"))
  blob(((470, 570), (490, 520), (530, 510), (550, 550), (520, 610), (480, 600)), rgb("#3a8a5a"))
  blob(((730, 450), (760, 380), (800, 360), (820, 410), (800, 470), (760, 490)), rgb("#b7c9e2"))
  // 红色 Devonian 脉状区
  blob(((850, 610), (870, 480), (920, 350), (980, 300), (1030, 350), (1030, 480), (1010, 570), (950, 620), (890, 640)), rgb("#f2b0b0"))
  blob(((980, 520), (1005, 440), (1025, 460), (1020, 540), (990, 590)), rgb("#9b1a1a"))
  // 黑色虚线
  draw.line((340*u, -520*u), (470*u, -390*u), (600*u, -520*u), close: true, stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line((760*u, -420*u), (800*u, -350*u), (860*u, -380*u), close: true, stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  // 图例
  lines(u, 160, 52, ([目标特征],), size: 13pt, lh: 20)
  el(u, 160, 120, 28, 35, fill: rgb("#f2b0b0"), stroke: black, sw: 1.2pt)
  dk(u, 160, 105, 9, fill: rgb("#9b1a1a")); dk(u, 160, 130, 9, fill: rgb("#d9534f"))
  lines(u, 205, 95, ([泥盆纪花岗岩相关], [Queen Hill], [Renison Bell]), size: 10pt, lh: 20, anchor: "west")
  el(u, 160, 245, 28, 50, fill: rgb("#b7c9e2"), stroke: black, sw: 1.2pt)
  dk(u, 160, 215, 10, fill: rgb("#3a4fa0")); dk(u, 160, 245, 10, fill: rgb("#3a5fb0")); dk(u, 160, 275, 10, fill: rgb("#3a4fa0"))
  lines(u, 205, 215, ([寒武纪火山成因块状硫化物], [Hellyer - Que River], [Rosebery - Hercules], [Voyager 19]), size: 10pt, lh: 20, anchor: "west")
  // 误差棒
  ln(u, 920, 60, 920, 190, c: black, w: 1.5pt); ln(u, 900, 60, 940, 60, w: 1.5pt); ln(u, 900, 190, 940, 190, w: 1.5pt)
  ln(u, 900, 125, 940, 125, w: 1.5pt)
  lines(u, 960, 70, ([不确定性], [(2σ)]), size: 9pt, lh: 16)
  // 标注
  lines(u, 300, 230, ([Voyager 19], [浸染状/脉状], [硫化物]), size: 9pt, lh: 17, anchor: "west"); ln(u, 390, 280, 430, 340, w: 0.6pt)
  lines(u, 470, 230, ([Voyager 29], [土壤异常]), size: 9pt, lh: 17, anchor: "west"); ln(u, 510, 270, 520, 330, w: 0.6pt)
  lines(u, 680, 210, ([Voyager 31], [露头], [Pb-Zn-As], [矿化]), size: 9pt, lh: 17, anchor: "west"); ln(u, 760, 290, 810, 370, w: 0.6pt)
  lines(u, 800, 150, ([土壤异常], [伴生], [泥盆纪脉型], [矿化]), size: 9pt, lh: 17)
  lines(u, 165, 680, ([Voyager 19], [硫化物碎屑]), size: 9pt, lh: 17, anchor: "west"); ln(u, 210, 675, 245, 650, w: 0.6pt)
  lines(u, 220, 870, ([Voyager 33 东部和], [Voyager 34 土壤异常]), size: 9pt, lh: 17, anchor: "west"); ln(u, 320, 860, 400, 690, w: 0.6pt)
  lines(u, 725, 705, ([Voyager 19], [土壤异常]), size: 9pt, lh: 17); ln(u, 740, 680, 700, 640, w: 0.6pt)
  lines(u, 840, 650, ([Voyager 33 西部], [土壤异常]), size: 9pt, lh: 17); ln(u, 915, 640, 900, 590, w: 0.6pt)
})
