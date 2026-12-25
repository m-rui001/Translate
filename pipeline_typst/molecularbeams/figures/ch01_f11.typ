// 图 1.11：《Zeitschrift für Physik D – Atoms, Molecules and Clusters》第 10 卷第 2/3 期（1988）
// 奥托·施特恩百年诞辰纪念专辑封面（左）与专辑文章目录（右）
// 原图 1309×983 px。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1309
#let H = 983
#let w-cm = 14
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let brown = rgb("#6b4a3a")
#let yellow = rgb("#f2c200")
#let pblue = rgb("#2b4a8c")

#context canvas({
  // 浅灰纸底
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f3f3f1"), stroke: none)

  // ================= 左半：封面 =================
  // 封面上部棕色标题块
  draw.rect(P(0, 0), P(742, 225), fill: brown, stroke: none)
  draw.content(P(88, 40), anchor: "north-west", text(size: 22pt, font: "Arial", fill: white)[Atoms, Molecules])
  draw.content(P(52, 92), anchor: "north-west", text(size: 8.5pt, font: "Arial", fill: white)[Zeitschrift])
  draw.content(P(52, 115), anchor: "north-west", text(size: 8.5pt, font: "Arial", fill: white)[für Physik D])
  draw.content(P(240, 142), anchor: "north-west", text(size: 23pt, font: "Arial", fill: white)[and Clusters])
  // 黄色横条
  draw.rect(P(0, 225), P(742, 272), fill: yellow, stroke: none)
  draw.content(P(118, 243), anchor: "north-west", text(size: 7.5pt, font: "Arial")[Volume 10 Number 2/3 1988])
  draw.content(P(535, 239), anchor: "north-west", text(size: 5pt, font: "Arial")[Recognized by])
  draw.circle(P(662, 246), radius: 14 * u, stroke: 1pt + brown, fill: none)
  draw.content(P(662, 240), text(size: 4.5pt, fill: brown)[EPS])

  // 封面中部纪念文字
  draw.content(P(118, 415), anchor: "north-west", text(size: 8pt, font: "Arial", fill: rgb("#555555"))[In memoriam])
  draw.content(P(118, 452), anchor: "north-west", text(size: 11pt, font: "Arial", fill: rgb("#333333"))[Otto Stern])
  draw.content(P(118, 490), anchor: "north-west", text(size: 7.5pt, font: "Arial", fill: rgb("#555555"))[on the 100th anniversary of his birth])
  draw.content(P(118, 540), anchor: "north-west", text(size: 7.5pt, font: "Arial", fill: rgb("#555555"))[Guest editor: Dudley Herschbach, Harvard])

  // 封面底部出版社
  draw.line(P(0, 888), P(742, 888), stroke: 0.8pt + rgb("#bbbbbb"))
  draw.circle(P(130, 925), radius: 18 * u, stroke: 1.2pt + black, fill: none)
  draw.content(P(130, 916), text(size: 8pt, font: "Times New Roman")[S])
  draw.content(P(175, 918), anchor: "north-west", text(size: 8pt, font: "Arial", fill: rgb("#555555"))[Springer International])
  draw.content(P(175, 938), anchor: "north-west", text(size: 4pt, font: "Times New Roman", fill: rgb("#888888"))[Z. Phys. D – Atoms, Molecules and Clusters 10, 103-107 (1988)])

  // ================= 右半：文章目录 =================
  let rx = 760
  draw.content(P(rx + 258, 312), text(size: 7pt, font: "Times New Roman", weight: "bold")[Some articles from Z. f. Phys. D – Atoms])
  draw.content(P(rx + 258, 332), text(size: 7pt, font: "Times New Roman", weight: "bold", style: "italic")[Molecules and Clusters, 10 (1988)])

  // 条目：标题（粗体） + 作者（斜体）
  let entries = (
    ([Molecular beams: our legacy from Otto Stern], [N.F. Ramsey, Harvard University, USA], 380),
    ([New continuous Stern-Gerlach effect], [H. Dehmelt, University of Washington, USA], 440),
    ([and a hint of “the” elementary particle], [H. Dehmelt, University of Washington, USA], 462),
  )
  // 逐条手工排版（居中）
  let cx = rx + 258
  // 1
  draw.content(P(cx, 388), text(size: 6.3pt, font: "Times New Roman", weight: "bold")[Molecular beams: our legacy from Otto Stern])
  draw.content(P(cx, 407), text(size: 5.4pt, font: "Times New Roman", style: "italic")[N.F. Ramsey, Harvard University, USA])
  // 2
  draw.content(P(cx, 442), text(size: 6.3pt, font: "Times New Roman", weight: "bold")[New continuous Stern-Gerlach effect])
  draw.content(P(cx, 461), text(size: 6.3pt, font: "Times New Roman", weight: "bold")[and a hint of “the” elementary particle])
  draw.content(P(cx, 480), text(size: 5.4pt, font: "Times New Roman", style: "italic")[H. Dehmelt, University of Washington, USA])
  // 3
  draw.content(P(cx, 516), text(size: 6.3pt, font: "Times New Roman", weight: "bold")[Is spin coherence like Humpty-Dumpty?])
  draw.content(P(cx, 535), text(size: 5.4pt, font: "Times New Roman", style: "italic")[J. Schwinger, M.O. Scully, B.-G. Englert,])
  draw.content(P(cx, 553), text(size: 5.4pt, font: "Times New Roman", style: "italic")[Max-Planck Inst. f. Quantenoptik, Garching…])
  // 4
  draw.content(P(cx, 592), text(size: 6.3pt, font: "Times New Roman", weight: "bold")[A molecular beam study of the evaporation])
  draw.content(P(cx, 611), text(size: 6.3pt, font: "Times New Roman", weight: "bold")[of water from a liquid jet])
  draw.content(P(cx, 630), text(size: 5.4pt, font: "Times New Roman", style: "italic")[M. Faubel, S. Schlemmer, J.P. Toennies,])
  draw.content(P(cx, 648), text(size: 5.4pt, font: "Times New Roman", style: "italic")[Max-Planck Inst. f. Strömungsforschung, Gött…])
  // 5
  draw.content(P(cx, 686), text(size: 6.3pt, font: "Times New Roman", weight: "bold")[Of protons or proteins])
  draw.content(P(cx, 705), text(size: 6.3pt, font: "Times New Roman", weight: "bold")[“A beam’s a beam for a’ that.” (O.S. Burns)])
  draw.content(P(cx, 724), text(size: 5.4pt, font: "Times New Roman", style: "italic")[C.K. Meng, M. Mann, J.B. Fenn,])
  draw.content(P(cx, 742), text(size: 5.4pt, font: "Times New Roman", style: "italic")[Yale University, USA])
  // 6
  draw.content(P(cx, 780), text(size: 6.3pt, font: "Times New Roman", weight: "bold")[Otto Stern and the double bank shot])
  draw.content(P(cx, 799), text(size: 5.4pt, font: "Times New Roman", style: "italic")[R.N. Zare, Stanford University, USA])
})
