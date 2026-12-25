// net226（CeTZ 重绘，交错领导者网络图）
// 原图：net226.png（667×338 px）；方块节点与连线按原图量取。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: 5.06747cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.6pt, lang: "en")
#let W = 667
#let H = 338
#let u = 10/667
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)
#let linec = luma(70)

#let nodes = (
  (x: 227, y: 9, label: "ANOLE", fill: rgb(24,112,185)),
  (x: 7, y: 12, label: "ADANAZIONALE", fill: rgb(24,112,185)),
  (x: 282, y: 8, label: "ISCOS", fill: rgb(24,112,185)),
  (x: 168, y: 21, label: "MLAL", fill: rgb(24,112,185)),
  (x: 254, y: 30, label: "ANPAS", fill: rgb(24,112,185)),
  (x: 292, y: 24, label: "ASSOCIAZIONENAZIONALEDILOTTACONTROLEILLEGALITA'ELEMAFIE", fill: rgb(24,112,185)),
  (x: 136, y: 33, label: "COPE", fill: rgb(24,112,185)),
  (x: 178, y: 38, label: "CEFA", fill: rgb(24,112,185)),
  (x: 268, y: 42, label: "FIMIV", fill: rgb(24,112,185)),
  (x: 310, y: 34, label: "ASSOCIAZIONENAZIONALEDIMEDLAZIONEEDISOLIDARIETA", fill: rgb(24,112,185)),
  (x: 52, y: 48, label: "Forum Sad", fill: rgb(24,112,185)),
  (x: 122, y: 43, label: "AIFO", fill: rgb(24,112,185)),
  (x: 142, y: 50, label: "PoSIV", fill: rgb(24,112,185)),
  (x: 156, y: 60, label: "CMSR", fill: rgb(24,112,185)),
  (x: 328, y: 57, label: "ForumNazionalesenvito cvit", fill: rgb(24,112,185)),
  (x: 544, y: 66, label: "CentroServisperIVolontariatoCSVnet", fill: rgb(24,112,185)),
  (x: 36, y: 84, label: "Aleanza Cattoica", fill: rgb(24,112,185)),
  (x: 124, y: 86, label: "CesPcocIs", fill: rgb(24,112,185)),
  (x: 24, y: 96, label: "ANN", fill: rgb(24,112,185)),
  (x: 118, y: 101, label: "Amnestyintemational Itala", fill: rgb(24,112,185)),
  (x: 525, y: 101, label: "UTLDM", fill: rgb(24,112,185)),
  (x: 182, y: 116, label: "Asstfero", fill: rgb(24,112,185)),
  (x: 19, y: 117, label: "ManTese", fill: rgb(24,112,185)),
  (x: 596, y: 109, label: "AISLA", fill: rgb(24,112,185)),
  (x: 8, y: 130, label: "ARCIRAGAZZI", fill: rgb(24,112,185)),
  (x: 290, y: 128, label: "fesat", fill: rgb(24,112,185)),
  (x: 332, y: 134, label: "EAIR", fill: rgb(24,112,185)),
  (x: 154, y: 136, label: "fondazioneftalaperDono", fill: rgb(24,112,185)),
  (x: 528, y: 129, label: "PISH", fill: rgb(24,112,185)),
  (x: 295, y: 147, label: "MOOAVI", fill: rgb(24,112,185)),
  (x: 350, y: 152, label: "ASFON", fill: rgb(24,112,185)),
  (x: 280, y: 160, label: "FonumNazionale dei govani", fill: rgb(24,112,185)),
  (x: 8, y: 160, label: "WWFItala Onis", fill: rgb(24,112,185)),
  (x: 152, y: 172, label: "Touring Cub ttalano", fill: rgb(24,112,185)),
  (x: 19, y: 174, label: "Save the Chidren Itala Onus", fill: rgb(24,112,185)),
  (x: 489, y: 172, label: "AIPD", fill: rgb(24,112,185)),
  (x: 221, y: 191, label: "CITTADINANZATTIVAOnus", fill: rgb(24,112,185)),
  (x: 410, y: 190, label: "Antigone", fill: rgb(24,112,185)),
  (x: 196, y: 210, label: "ActionAid Intermational tala Onlus", fill: rgb(24,112,185)),
  (x: 54, y: 218, label: "Confcooperative", fill: rgb(24,112,185)),
  (x: 435, y: 213, label: "JanuaForumLiguria", fill: rgb(24,112,185)),
  (x: 34, y: 232, label: "LEGACOPPSOCIALP", fill: rgb(24,112,185)),
  (x: 115, y: 224, label: "ANTEAS", fill: rgb(24,112,185)),
  (x: 360, y: 232, label: "AssociazioneItalanaperlaRicercasulCancro", fill: rgb(24,112,185)),
  (x: 208, y: 252, label: "IRIAD", fill: rgb(24,112,185)),
  (x: 54, y: 256, label: "UISP", fill: rgb(24,112,185)),
  (x: 368, y: 248, label: "Fondo Ambiente Italano", fill: rgb(24,112,185)),
  (x: 265, y: 262, label: "GruppoAbele", fill: rgb(24,112,185)),
  (x: 354, y: 262, label: "ACAP", fill: rgb(24,112,185)),
  (x: 223, y: 265, label: "Legacoop", fill: rgb(24,112,185)),
  (x: 508, y: 256, label: "ABiAssodiazioneamicdeibambrs", fill: rgb(24,112,185)),
  (x: 126, y: 279, label: "RICTUS", fill: rgb(24,112,185)),
  (x: 213, y: 281, label: "AICCON", fill: rgb(24,112,185)),
  (x: 265, y: 283, label: "Lbera", fill: rgb(24,112,185)),
  (x: 350, y: 279, label: "societ?dantealghieri", fill: rgb(24,112,185)),
  (x: 163, y: 289, label: "AICS", fill: rgb(24,112,185)),
  (x: 118, y: 296, label: "UNPUI", fill: rgb(24,112,185)),
  (x: 492, y: 284, label: "ForumFamgle", fill: rgb(24,112,185)),
  (x: 88, y: 307, label: "CONESC", fill: rgb(24,112,185)),
  (x: 208, y: 299, label: "Federsoldariet?-Confcooperative", fill: rgb(24,112,185)),
  (x: 132, y: 318, label: "ASC Ardi Servieio Ovle", fill: rgb(24,112,185)),
  (x: 272, y: 320, label: "Eaitade-itaia", fill: rgb(24,112,185)),
  (x: 112, y: 327, label: "AVIS", fill: rgb(24,112,185)),
  (x: 540, y: 321, label: "LEGAMBCENTE", fill: rgb(24,112,185)),
)
#let edges = (
  (0, 2),
  (3, 12),
  (4, 8),
  (5, 9),
  (6, 12),
  (7, 12),
  (11, 12),
  (12, 13),
  (12, 17),
  (12, 19),
  (14, 25),
  (14, 26),
  (14, 28),
  (14, 29),
  (16, 18),
  (17, 19),
  (20, 23),
  (20, 28),
  (21, 27),
  (22, 24),
  (23, 28),
  (26, 28),
  (28, 30),
  (28, 35),
  (29, 31),
  (33, 36),
  (36, 38),
  (37, 40),
  (43, 46),
  (47, 53),
  (48, 54),
  (49, 52),
  (49, 53),
  (49, 59),
  (50, 57),
  (51, 55),
  (51, 56),
  (52, 59),
  (58, 60),
  (61, 63),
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
