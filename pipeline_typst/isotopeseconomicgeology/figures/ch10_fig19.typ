// 图 10.19 同一样品含 OH 矿物 δD_mineral 与流体包裹体 δD_FI
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 672 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 672
#let u = 13cm / W

#context canvas({
  bg(u, W, H)
  frame(u, 110, 15, 900, 570, sw: 1.2pt)
  txt(u, 22, 300, [$δ "D"$ VSMOW 矿物 (‰)], size: 10pt, rot: -90deg)
  txt(u, 560, 648, [$δ "D"$ VSMOW 流体包裹体 (‰)], size: 11pt)
  for (v, x) in ((-200, 120), (-180, 210), (-160, 300), (-140, 390), (-120, 475), (-100, 565), (-80, 650), (-60, 740), (-40, 825), (-20, 915), (0, 1000)) { ln(u, x, 585, x, 573, w: 0.7pt); txt(u, x, 603, str(v), size: 8.5pt) }
  for (v, y) in ((-200, 565), (-180, 510), (-160, 455), (-140, 400), (-120, 345), (-100, 290), (-80, 235), (-60, 180), (-40, 125), (-20, 70), (0, 25)) { ln(u, 100, y, 115, y, w: 0.7pt); txt(u, 85, y, str(v), size: 8pt, anchor: "east") }
  // 参考线
  ln(u, 360, 540, 920, 155, c: rgb("#d95f3a"), w: 1.2pt)
  ln(u, 360, 515, 920, 190, c: rgb("#b8c85a"), w: 1.2pt)
  pg(u, ((345, 520), (920, 130), (930, 100), (380, 505)), fill: rgb("#b8b8b8"), stroke: black, sw: 1pt)
  txt(u, 385, 470, [Ms–$H_2O$，550°C], size: 9pt, c: rgb("#d95f3a"), rot: -34deg)
  txt(u, 560, 360, [Bt–$H_2O$，400°C], size: 9pt, c: rgb("#8a9a3a"), rot: -30deg)
  txt(u, 520, 430, [绿泥石–$H_2O$，200–500°C], size: 9pt, c: rgb("#2f8f5f"), rot: -34deg)
  // 数据点
  let pts = ((565, 380, "ms"), (890, 400, "ms"), (680, 470, "c"), (700, 450, "c"), (650, 340, "c"), (780, 540, "s"), (690, 330, "c"), (765, 365, "c"),
    (770, 360, "c"), (480, 410, "d"), (520, 385, "d"), (535, 320, "s"), (570, 270, "s"), (600, 405, "c"), (630, 410, "t"), (690, 345, "t"),
    (720, 420, "t"), (740, 380, "t"), (750, 320, "c"), (780, 290, "t"), (800, 455, "t"), (810, 420, "t"), (880, 400, "c"), (900, 470, "t"),
    (640, 400, "s"), (700, 360, "c"), (720, 300, "t"), (560, 270, "t"), (520, 390, "t"), (650, 460, "t"), (850, 480, "s"), (855, 500, "s"))
  for (x, y, k) in pts {
    if k == "ms" { dk(u, x, y, 8, fill: black) }
    else if k == "c" { dk(u, x, y, 7, fill: black) }
    else if k == "t" { pg(u, ((x, y - 8), (x + 8, y + 7), (x - 8, y + 7)), fill: black, stroke: black, sw: 0.5pt) }
    else if k == "s" { rc(u, x - 7, y - 7, 14, 14, fill: black, stroke: black, sw: 0.5pt) }
    else { pg(u, ((x, y - 8), (x + 8, y), (x, y + 8), (x - 8, y)), fill: black, stroke: black, sw: 0.5pt) }
  }
  // 图例
  dk(u, 150, 60, 5, fill: black); txt(u, 165, 60, [绢云母], size: 11pt, anchor: "west")
  dk(u, 150, 95, 5, fill: black); txt(u, 165, 95, [白云母], size: 11pt, anchor: "west")
  pg(u, ((150, 125), (157, 138), (143, 138)), fill: black, stroke: black, sw: 0.5pt); txt(u, 165, 132, [绿泥石], size: 11pt, anchor: "west")
  rc(u, 143, 158, 14, 14, fill: black, stroke: black, sw: 0.5pt); txt(u, 165, 165, [黑云母], size: 11pt, anchor: "west")
  txt(u, 300, 58, [← 流体包裹体中晚期大气降水循环], size: 9.5pt, anchor: "west")
  txt(u, 895, 548, [± 误差], size: 10pt)
})
