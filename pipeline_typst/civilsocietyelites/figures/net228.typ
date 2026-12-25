// net228（CeTZ 重绘，交错领导者网络图）
// 原图：net228.png（667×342 px）；方块节点与连线按原图量取。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 5.12744cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.6pt, lang: "en")
#let W = 667
#let H = 342
#let u = 10/667
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let linec = luma(70)

#let nodes = (
  (x: 58, y: 8, label: "kosC ewangel reformowanyRP", fill: rgb(24,112,185)),
  (x: 186, y: 12, label: "koscdl adnentystow", fill: rgb(24,112,185)),
  (x: 309, y: 7, label: "stownarzrozwpsychiatriiopiekicerod", fill: rgb(24,112,185)),
  (x: 220, y: 22, label: "kosc zieonoswiat", fill: rgb(24,112,185)),
  (x: 354, y: 14, label: "stour rodzin zdroviepsych", fill: rgb(24,112,185)),
  (x: 162, y: 24, label: "bbline", fill: rgb(24,112,185)),
  (x: 74, y: 29, label: "Lrada-eleumenicons", fill: rgb(24,112,185)),
  (x: 350, y: 29, label: "kion jawor", fill: rgb(24,112,185)),
  (x: 116, y: 42, label: "Koscmacautow", fill: rgb(24,112,185)),
  (x: 176, y: 46, label: "kosc posko katolcki", fill: rgb(24,112,185)),
  (x: 264, y: 52, label: "wriemstowkutwpolsce", fill: rgb(24,112,185)),
  (x: 137, y: 56, label: "koscolbaptystow", fill: rgb(24,112,185)),
  (x: 420, y: 53, label: "stowpomocyChorymnagist", fill: rgb(24,112,185)),
  (x: 439, y: 63, label: ".fundpdkoalpacjertowonkolo", fill: rgb(24,112,185)),
  (x: 576, y: 60, label: "federstowamazonki", fill: rgb(24,112,185)),
  (x: 396, y: 78, label: "stow riepehospr inteleit", fill: rgb(24,112,185)),
  (x: 62, y: 93, label: "2wreniz spol socjalhych", fill: rgb(24,112,185)),
  (x: 352, y: 98, label: "pEterapi zajecowej", fill: rgb(24,112,185)),
  (x: 20, y: 99, label: "stowprzyjac", fill: rgb(24,112,185)),
  (x: 132, y: 104, label: "Zvezektptarow", fill: rgb(24,112,185)),
  (x: 554, y: 98, label: "fundurszul jawoeskoej", fill: rgb(24,112,185)),
  (x: 70, y: 110, label: "wspolroboczzwo", fill: rgb(24,112,185)),
  (x: 24, y: 118, label: "fundintegraca", fill: rgb(24,112,185)),
  (x: 271, y: 112, label: "stowprasoznawczestopka", fill: rgb(24,112,185)),
  (x: 285, y: 128, label: "zwirwaldowwojennychrp", fill: rgb(24,112,185)),
  (x: 414, y: 130, label: "nse-rezar zyca", fill: rgb(24,112,185)),
  (x: 480, y: 122, label: "polforumoszniepehospr", fill: rgb(24,112,185)),
  (x: 218, y: 142, label: "polskizrrmotorowy", fill: rgb(24,112,185)),
  (x: 90, y: 151, label: "erdours", fill: rgb(24,112,185)),
  (x: 576, y: 148, label: "stowmiastawintermece", fill: rgb(24,112,185)),
  (x: 405, y: 160, label: "fund rosa", fill: rgb(24,112,185)),
  (x: 185, y: 166, label: "posii sw ple siatkowej", fill: rgb(24,112,185)),
  (x: 7, y: 168, label: "stowkolber", fill: rgb(24,112,185)),
  (x: 475, y: 159, label: "-ronrsg", fill: rgb(24,112,185)),
  (x: 31, y: 179, label: "ziwstowkonfedinicjatywpozarz", fill: rgb(24,112,185)),
  (x: 301, y: 178, label: "tow przyrod\"bocian\"", fill: rgb(24,112,185)),
  (x: 96, y: 189, label: "eksSemide zwiaz sportowy", fill: rgb(24,112,185)),
  (x: 186, y: 194, label: "federorgkatolckich", fill: rgb(24,112,185)),
  (x: 442, y: 184, label: "fund sensoria", fill: rgb(24,112,185)),
  (x: 334, y: 198, label: "pol tow ochrony ptakow", fill: rgb(24,112,185)),
  (x: 497, y: 197, label: "pokska zeha siec", fill: rgb(24,112,185)),
  (x: 190, y: 213, label: "fundmalzrodzina", fill: rgb(24,112,185)),
  (x: 426, y: 208, label: "stowjatymy", fill: rgb(24,112,185)),
  (x: 274, y: 220, label: "kraj feder sport dla wiszystkich", fill: rgb(24,112,185)),
  (x: 24, y: 221, label: "stowtrzykeopke", fill: rgb(24,112,185)),
  (x: 500, y: 213, label: "fund ekorozuoju", fill: rgb(24,112,185)),
  (x: 124, y: 226, label: "stosr reumatykowim hanki zechouskoej", fill: rgb(24,112,185)),
  (x: 36, y: 238, label: "konfinicj pozarzad", fill: rgb(24,112,185)),
  (x: 126, y: 240, label: "ogolfedstow reumatykowr'ref", fill: rgb(24,112,185)),
  (x: 395, y: 240, label: "layjkomwychresocja", fill: rgb(24,112,185)),
  (x: 522, y: 230, label: "ogohop sejm os z niepeho", fill: rgb(24,112,185)),
  (x: 272, y: 248, label: "tpw krzew kaut fizycznej", fill: rgb(24,112,185)),
  (x: 49, y: 251, label: "fund suatba riepodegke)", fill: rgb(24,112,185)),
  (x: 420, y: 250, label: "towprzyydtied", fill: rgb(24,112,185)),
  (x: 536, y: 246, label: "palstonazdtiedchorychnapadaczke", fill: rgb(24,112,185)),
  (x: 56, y: 266, label: "fundrozw spolgospprespeit", fill: rgb(24,112,185)),
  (x: 238, y: 263, label: "pol zw kelkie) ptet masters", fill: rgb(24,112,185)),
  (x: 287, y: 277, label: "szkohy zwiazeksportowy", fill: rgb(24,112,185)),
  (x: 118, y: 286, label: "fanuma.indbsierlowefsakctsa", fill: rgb(24,112,185)),
  (x: 380, y: 284, label: "federacjapacjentowpol", fill: rgb(24,112,185)),
  (x: 537, y: 284, label: "pz nievidomych", fill: rgb(24,112,185)),
  (x: 220, y: 306, label: "palradaorg.mlodziezowych", fill: rgb(24,112,185)),
  (x: 417, y: 306, label: "arsvend", fill: rgb(24,112,185)),
  (x: 514, y: 299, label: "foalcja na rz eseb z niepelnosp", fill: rgb(24,112,185)),
  (x: 310, y: 312, label: "ZHP", fill: rgb(24,112,185)),
  (x: 154, y: 328, label: "sedeka", fill: rgb(24,112,185)),
  (x: 246, y: 328, label: "ogohop.federoco.poacad", fill: rgb(24,112,185)),
  (x: 396, y: 328, label: "fund aktywnosci lokane)", fill: rgb(24,112,185)),
)
#let edges = (
  (0, 5),
  (0, 6),
  (1, 5),
  (2, 4),
  (3, 5),
  (3, 6),
  (5, 6),
  (5, 9),
  (6, 8),
  (6, 9),
  (6, 11),
  (12, 13),
  (13, 14),
  (15, 17),
  (15, 26),
  (16, 21),
  (18, 22),
  (23, 24),
  (25, 26),
  (28, 34),
  (29, 33),
  (30, 38),
  (31, 36),
  (32, 34),
  (35, 39),
  (37, 41),
  (40, 45),
  (42, 50),
  (43, 51),
  (43, 56),
  (43, 57),
  (44, 47),
  (44, 52),
  (44, 55),
  (47, 52),
  (47, 55),
  (49, 53),
  (52, 55),
  (54, 59),
  (59, 62),
  (60, 63),
  (61, 64),
  (64, 66),
  (66, 67),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for (i, j) in edges {
    let a = nodes.at(i); let b = nodes.at(j)
    draw.line(P(a.x, a.y), P(b.x, b.y), stroke: 0.42pt + linec)
  }
  for n in nodes {
    draw.rect(P(n.x - 2.6, n.y - 2.6), P(n.x + 2.6, n.y + 2.6), fill: n.fill, stroke: 0.4pt + luma(60))
    draw.content(P(n.x + 5, n.y), anchor: "west", text(size: 3.6pt, fill: ink, n.label))
  }
})
