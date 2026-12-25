// 图 10.14 造山金矿矿物 δ30Si 直方图与地质储层
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1264 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1264
#let u = 15cm / W
#let X = [$δ^(30)"Si"_("NBS28")$ (‰)]
#context canvas({
  bg(u, W, H)
  let Q = (gauss(60, ((-0.12,3,0.12),(0.05,3,0.12),(0.45,1,0.15)), -2, 2), rgb("#8a6a4a"))
  let S = (gauss(60, ((-0.12,2,0.12),(0.05,9,0.12),(0.15,2,0.12)), -2, 2), rgb("#f0e6a0"))
  hist_chart(u, 85, 25, 640, 520, -2, 2, 12, (Q, S), ([石英], [绢云母]), lab: [A], xlabel: X, xstep: 1)
  let Pz = (gauss(60, ((-0.12,2,0.12),(0.05,4,0.12),(0.45,1,0.15)), -2, 2), rgb("#a8a8c8"))
  let Ar = (gauss(60, ((-0.12,2,0.12),(0.05,10,0.12),(0.45,2,0.15)), -2, 2), rgb("#8fc0b8"))
  hist_chart(u, 820, 25, 640, 520, -2, 2, 12, (Pz, Ar), ([古生代], [太古宙]), lab: [B], xlabel: X, xstep: 1)
  // C 储层示意
  txt(u, 85, 595, [C], size: 16pt, weight: "bold")
  ln(u, 100, 1150, 1290, 1150, w: 1pt)
  for (v, x) in ((-2, 100), (-1.5, 240), (-1, 385), (-0.5, 530), (0, 670), (0.5, 820), (1, 965), (1.5, 1110), (2, 1260)) { ln(u, x, 1150, x, 1138, w: 0.8pt); txt(u, x, 1178, str(v), size: 10pt) }
  txt(u, 700, 1230, X, size: 13pt, weight: "bold")
  ln(u, 670, 640, 670, 1150, w: 1pt, dash: "dashed")
  let rows = (([河水], -1.7, 0.0), ([海水], -0.9, 0.2), ([燧石和 BIF], -1.5, 1.0), ([沉积岩], -1.4, 0.0),
    ([洋壳 (MORB + OIB)], -0.35, 0.05), ([麻粒岩相下大陆地壳], -0.45, 0.05), ([火成大陆岩石], -0.4, 0.0), ([地幔], -0.3, 0.0))
  for (i, (name, x1, x2)) in rows.enumerate() {
    let y = 660 + i * 55
    rc(u, 670 + x1 * 290, y, (x2 - x1) * 290, 26, fill: white, stroke: black, sw: 1pt)
    txt(u, 1300, y + 13, name, size: 11pt, anchor: "west")
  }
  txt(u, 1260, 640, [+4.7‰], size: 11pt); txt(u, 1260, 715, [+4.4‰], size: 11pt); txt(u, 1260, 765, [+5.0‰], size: 11pt); txt(u, 90, 800, [-3.7‰], size: 11pt)
})
