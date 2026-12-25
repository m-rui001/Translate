// 图 10.11 造山金矿脉硫化物 δ34S 直方图与储层分布
#import "iso_lib.typ": *
#set page(width: 13cm, height: 13cm * 2200 / 1112, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1112
#let H = 2200
#let u = 13cm / W
#let X = [$δ^(34)"S"$ VCDT (‰)]
#context canvas({
  bg(u, W, H)
  let A1 = (gauss(44, ((3,120,4),(-10,10,8)), -30, 30), rgb("#8fb8dc"))
  let A2 = (gauss(44, ((3,100,4),(-5,20,6)), -30, 30), rgb("#e8a070"))
  let A3 = (gauss(44, ((3,90,4),), -30, 30), rgb("#5fa85f"))
  let A4 = (gauss(44, ((3,80,4),(8,10,5)), -30, 30), rgb("#f0e070"))
  let A5 = (gauss(44, ((3,70,4),(-10,10,8)), -30, 30), rgb("#e8a0c0"))
  hist_chart(u, 70, 20, 470, 470, -30, 30, 120, (A1, A2, A3, A4, A5), ([毒砂], [黄铜矿], [辰砂], [方铅矿], [黄钾铁矾], [辉钼矿], [黄铁矿], [磁黄铁矿], [闪锌矿], [辉锑矿], [黝铜矿]), lab: [A], xlabel: X, xstep: 10)
  let Cz = (gauss(44, ((3,30,4),(-5,10,6)), -30, 30), rgb("#8fb8dc"))
  let Mz = (gauss(44, ((3,25,4),), -30, 30), rgb("#e86a4a"))
  let Pz = (gauss(44, ((3,60,4),(0,10,5)), -30, 30), rgb("#a0a0c8"))
  let Pr = (gauss(44, ((3,40,4),(8,10,5)), -30, 30), rgb("#f0e070"))
  let Ar = (gauss(44, ((3,120,4),(-10,20,8)), -30, 30), rgb("#6fa88a"))
  hist_chart(u, 605, 20, 470, 470, -30, 30, 120, (Cz, Mz, Pz, Pr, Ar), ([新生代], [中生代], [古生代], [元古宙], [太古宙]), lab: [B], xlabel: X, xstep: 10)
  let cr = (gauss(44, ((3,80,4),(-10,20,8)), -30, 30), rgb("#5fa85f"))
  hist_chart(u, 70, 570, 470, 470, -30, 30, 90, (cr, cr, cr, cr, cr, cr, cr, cr, cr, cr, cr, cr), ([达尔瓦尔克拉通], [斯莱夫克拉通], [苏必利尔克拉通], [伊尔冈克拉通], [皮尔巴拉克拉通], [圣弗朗西斯科克拉通], [跨哈得孙造山带], [西非克拉通], [阿巴拉契亚/加里东], [阿查恩造山带], [塔斯曼造山带], [科迪勒拉造山带]), lab: [C], xlabel: X, xstep: 10)
  let Ig = (gauss(44, ((3,90,4),(-10,10,8)), -30, 30), rgb("#e89aa0"))
  let Sd = (gauss(44, ((3,70,4),(-10,20,8)), -30, 30), rgb("#7a7a7a"))
  let Vs = (gauss(44, ((3,60,4),), -30, 30), rgb("#5fa86a"))
  hist_chart(u, 605, 570, 470, 470, -30, 30, 120, (Ig, Sd, Vs), ([火成岩], [沉积岩], [火山沉积岩]), lab: [D], xlabel: X, xstep: 10)
  let F = (gauss(44, ((3,80,4),(-8,10,6)), -30, 30), rgb("#2a6ab0"))
  let I = (gauss(44, ((3,40,4),(-8,10,6)), -30, 30), rgb("#a8c8e0"))
  let M = (gauss(44, ((3,30,4),(-8,12,6)), -30, 30), rgb("#5fa85f"))
  let Um = (gauss(44, ((3,10,4),(-8,4,5)), -30, 30), rgb("#7a4a9a"))
  hist_chart(u, 70, 1120, 470, 470, -30, 30, 75, (F, I, M, Um), ([长英质], [中性], [镁铁质], [超镁铁质]), lab: [E], xlabel: X, xstep: 10)
  let F2 = (gauss(44, ((3,30,4),(-8,10,6)), -30, 30), rgb("#8fb8dc"))
  let I2 = (gauss(44, ((3,20,4),(-8,10,6)), -30, 30), rgb("#e8a070"))
  let M2 = (gauss(44, ((3,25,4),(-8,10,6)), -30, 30), rgb("#a0a0c8"))
  hist_chart(u, 605, 1120, 470, 470, -30, 30, 40, (F2, I2, M2), ([新生代], [中生代], [古生代], [元古宙], [太古宙]), lab: [F], xlabel: X, xstep: 10)
  // G 储层示意
  txt(u, 70, 1670, [G], size: 16pt, weight: "bold")
  ln(u, 90, 2100, 1040, 2100, w: 1pt)
  for (v, x) in ((-30, 90), (-25, 170), (-20, 250), (-15, 330), (-10, 410), (-5, 490), (0, 570), (5, 650), (10, 730), (15, 810), (20, 890), (25, 970), (30, 1040)) { ln(u, x, 2100, x, 2088, w: 0.8pt); txt(u, x, 2125, str(v), size: 9pt) }
  txt(u, 565, 2165, X, size: 12pt, weight: "bold")
  ln(u, 570, 1700, 570, 2100, w: 1pt, dash: "dashed")
  txt(u, 545, 1708, [地幔], size: 10pt, anchor: "east")
  rc(u, 420, 1736, 290, 34, fill: white, stroke: black, sw: 1pt); txt(u, 565, 1753, [火成岩], size: 10pt)
  rc(u, 700, 1796, 370, 36, fill: white, stroke: black, sw: 1pt); txt(u, 885, 1814, [古代海相蒸发岩], size: 10pt)
  lines(u, 760, 1888, ([TSR: $Δ^(34)"S" = 11‰$ 至 $43‰$], [BSR: $Δ^(34)"S" = 15‰$ 至 $72‰$]), size: 9.5pt, lh: 36, anchor: "west")
  rc(u, 90, 1985, 540, 38, fill: white, stroke: black, sw: 1pt); txt(u, 360, 2004, [现代和古代沉积黄铁矿], size: 10pt)
})
