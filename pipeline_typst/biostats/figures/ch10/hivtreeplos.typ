#import "../_vec_common.typ": *
// HIV/SIV 系统发育树：蓝色主干，绿色 HIV-2 分支，红色 HIV-1 分支
#fig(996, 1515, 10.5 / 996, P => {
  draw.rect(P(0, 0), P(996, 1515), fill: white, stroke: none)
  let blue = rgb("#1a1a8a")
  let green = rgb("#00a000")
  let red = rgb("#e01a1a")
  let st = (paint: blue, thickness: 3pt, join: "round")
  // 根与主干
  draw.line(P(80, 380), P(80, 1460), stroke: st)
  draw.line(P(80, 1460), P(300, 1460), stroke: st)
  draw.line(P(80, 380), P(150, 380), stroke: st)
  // 顶部蓝色 SIV 群
  draw.line(P(150, 380), P(150, 130), stroke: st)
  draw.line(P(150, 130), P(260, 130), stroke: st)
  draw.line(P(260, 130), P(260, 90), stroke: st)
  draw.line(P(260, 90), P(380, 90), stroke: st)
  draw.line(P(260, 130), P(260, 165), stroke: st)
  draw.line(P(260, 165), P(400, 165), stroke: st)
  draw.line(P(150, 380), P(210, 380), stroke: st)
  // 中部蓝色主干
  draw.line(P(210, 380), P(210, 620), stroke: st)
  draw.line(P(210, 620), P(300, 620), stroke: st)
  draw.line(P(210, 620), P(210, 760), stroke: st)
  draw.line(P(210, 760), P(340, 760), stroke: st)
  draw.line(P(340, 760), P(340, 450), stroke: st)
  draw.line(P(340, 450), P(430, 450), stroke: st)
  // 蓝色小分支
  for (y, xl) in ((520, 400), (560, 420), (600, 390), (650, 420), (700, 400), (740, 400)) {
    draw.line(P(300, y), P(xl, y), stroke: (paint: blue, thickness: 2pt))
  }
  draw.line(P(300, 480), P(300, 740), stroke: st)
  // 绿色 HIV-2 / SIVsm 群
  let gs = (paint: green, thickness: 3pt)
  draw.line(P(340, 450), P(390, 450), stroke: gs)
  draw.line(P(390, 450), P(390, 300), stroke: gs)
  draw.line(P(390, 300), P(490, 300), stroke: gs)
  draw.line(P(490, 300), P(490, 260), stroke: gs)
  draw.line(P(490, 260), P(570, 260), stroke: gs)
  for y in (320, 360, 400, 440, 480) {
    draw.line(P(390, y), P(470, y), stroke: gs)
  }
  // 红色 HIV-1 群
  let rs = (paint: red, thickness: 3pt)
  draw.line(P(300, 1120), P(360, 1120), stroke: rs)
  draw.line(P(360, 1120), P(360, 900), stroke: rs)
  draw.line(P(360, 900), P(460, 900), stroke: rs)
  draw.line(P(460, 900), P(460, 1180), stroke: rs)
  for y in (900, 960, 1010, 1060, 1110, 1160, 1210, 1260, 1300) {
    draw.line(P(460, y), P(520, y), stroke: rs)
  }
  // 标签
  let lb(s, x, y, c: blue) = t(P, x, y, s, size: 8.5pt, fill: c)
  lb("SIVdrl", 560, 62)
  lb("SIVmnd-2", 520, 90)
  lb("SIVmnd-1", 515, 125)
  lb("SIVlho/", 545, 155)
  lb("SIVsun", 545, 180)
  lb("SIVlho", 545, 430, c: green)
  lb("SIVsm/", 520, 260, c: green)
  lb("HIV-2", 520, 292, c: green)
  lb("SIVrcm", 480, 350)
  lb("SIVagm", 480, 400)
  lb("SIVsyk", 450, 510)
  lb("SIVlho", 450, 555)
  lb("SIVden", 450, 590)
  lb("SIVtal", 450, 640)
  lb("SIVmon", 450, 700)
  lb("SIVmus", 450, 735)
  lb("SIVgsn", 450, 765)
  lb("SIVcpz/", 540, 1090, c: red)
  lb("HIV-1", 540, 1130, c: red)
  lb("SIVcol", 380, 1400)
  // 比例尺
  draw.line(P(120, 1470), P(250, 1470), stroke: (paint: black, thickness: 2.4pt))
  draw.line(P(120, 1462), P(120, 1478), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(250, 1462), P(250, 1478), stroke: (paint: black, thickness: 1.6pt))
  t(P, 270, 1476, [0.3 substitutions/site], size: 7pt)
  // 星标
  t(P, 440, 250, [☆], size: 20pt, fill: green)
  t(P, 440, 880, [☆], size: 20pt, fill: red)
  t(P, 400, 1380, [♦], size: 10pt, fill: black)
})
