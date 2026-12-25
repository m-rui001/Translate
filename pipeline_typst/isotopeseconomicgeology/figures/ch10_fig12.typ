// 图 10.12 造山金矿脉矿物 δ15N 直方图与地质储层
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 1867 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 1867
#let u = 15cm / W
#let X = [$δ^(15)"N"_("AIR")$ (‰)]
#context canvas({
  bg(u, W, H)
  let A = (gauss(56, ((3,30,2),(-1,2,2)), 0, 30), rgb("#8a8a8a"))
  let B = (gauss(56, ((2,28,2),(4,18,3)), 0, 30), rgb("#e8a070"))
  let C = (gauss(56, ((2,15,2),(4,10,2),(15,6,3)), 0, 30), rgb("#5f9a4f"))
  hist_chart(u, 85, 25, 630, 560, 0, 30, 32, (A, B, C), ([黑云母], [钾长石], [白云母]), lab: [A], xlabel: X)
  let Cz = (gauss(56, ((2,8,2),(4,10,2)), 0, 30), rgb("#8fb8dc"))
  let Mz = (gauss(56, ((2,32,2),(4,18,3),(5,8,2)), 0, 30), rgb("#e86a4a"))
  let Pz = (gauss(56, ((2,26,2),(10,5,3)), 0, 30), rgb("#a0a0c8"))
  let Pr = (gauss(56, ((2,15,2),(8,7,3)), 0, 30), rgb("#f0e070"))
  let Ar = (gauss(56, ((2,6,2),(15,6,4)), 0, 30), rgb("#6fa88a"))
  hist_chart(u, 820, 25, 630, 560, 0, 30, 32, (Cz, Mz, Pz, Pr, Ar), ([新生代], [中生代], [古生代], [元古宙], [太古宙]), lab: [B], xlabel: X)
  let cr = (gauss(56, ((2,12,2),(4,8,2),(15,6,3)), 0, 30), rgb("#5fa85f"))
  hist_chart(u, 85, 670, 630, 560, 0, 30, 32, (cr, cr, cr, cr, cr, cr, cr, cr, cr), ([苏必利尔克拉通], [伊尔冈克拉通], [津巴布韦克拉通], [跨哈得孙造山带], [西非克拉通], [塔斯曼造山带], [科迪勒拉造山带], [天山造山带], [华北克拉通], [阿尔卑斯造山带]), lab: [C], xlabel: X)
  let Ig = (gauss(56, ((2,32,2),(4,20,3)), 0, 30), rgb("#e89aa0"))
  let Sd = (gauss(56, ((2,24,2),(6,12,3)), 0, 30), rgb("#7a7a7a"))
  let Vs = (gauss(56, ((2,20,2),(5,10,3)), 0, 30), rgb("#5fa86a"))
  hist_chart(u, 820, 670, 630, 560, 0, 30, 32, (Ig, Sd, Vs), ([火成岩], [沉积岩], [火山沉积岩]), lab: [D], xlabel: X)
  // E 储层示意
  txt(u, 350, 1260, [E], size: 14pt, weight: "bold")
  ln(u, 330, 1620, 1350, 1620, w: 1pt)
  for (v, x) in ((-5, 350), (0, 520), (5, 670), (10, 820), (15, 970), (20, 1120), (25, 1270), (30, 1340)) { ln(u, x, 1620, x, 1608, w: 0.8pt); txt(u, x, 1645, str(v), size: 10pt) }
  txt(u, 850, 1680, X, size: 13pt, weight: "bold")
  ln(u, 520, 1300, 520, 1620, w: 1pt, dash: "dashed")
  txt(u, 470, 1300, [大气 δ¹⁵N = 0‰], size: 11pt, anchor: "east")
  let boxes = (([大气降水], 520, 720, 1300), ([地表有机质], 430, 1090, 1340), ([干酪根], 520, 680, 1380),
    ([海相沉积物], 520, 1010, 1420), ([变质岩], 550, 1090, 1460), ([火成岩], 400, 1010, 1500), ([地幔], 350, 510, 1540))
  for (name, x1, x2, y) in boxes { rc(u, x1, y, x2 - x1, 30, fill: white, stroke: black, sw: 1pt); txt(u, (x1 + x2)/2, y + 15, name, size: 10pt) }
})
