// =====================================================================
// 图 27.10 —— DUQuA 研究调查的层面和因素
// 原图：fig27.10.png（1098×921 px），原为论文双栏版面裁图。
// 左：Levels（Organisation hospital → Emergency department →
// Department* → Patient），灰底带层级框与向下/反馈箭头；
// 右：Factors 虚线框（QMS、领导力与文化、临床过程/患者感知/结局）；
// 底部为被原图边缘裁切的双栏英文图注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1098
#let PH = 921
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9.6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-navy = rgb("#1f3864")
#let c-blue1 = rgb("#5b8bc6")
#let c-blue2 = rgb("#9dc3e6")
#let c-blue3 = rgb("#d0e3f5")
#let c-border = rgb("#3a3a3a")

// 层级框（带描边）
#let levelbox(x1, y1, x2, y2, fill, lines, col: black) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: (paint: c-border, thickness: 1.6pt))
  let cy = (y1 + y2) / 2
  let y0 = cy - (lines.len() - 1) * 23
  for (i, ln) in lines.enumerate() {
    draw.content(P((x1 + x2) / 2, y0 + i * 46), text(size: 10.6pt, weight: "bold", fill: col)[#ln], anchor: "center")
  }
}
// 向下小箭头（两框之间）
#let block-down(cx, y1, y2) = {
  let hw = 11
  let hh = 13
  draw.line(P(cx - hw, y1), P(cx + hw, y1), P(cx + hw, y2 - hh), P(cx + 20, y2 - hh),
    P(cx, y2), P(cx - 20, y2 - hh), P(cx - hw, y2 - hh), close: true,
    fill: rgb("#44546a"), stroke: none)
}
// 虚线框
#let dashbox(x1, y1, x2, y2, col, thick: 2pt) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: none,
    stroke: (paint: col, thickness: thick, dash: (9pt, 6pt)))
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左侧灰底与标题 ----------
  draw.rect(P(52, 8), P(417, 720), fill: rgb("#efefef"), stroke: none)
  draw.content(P(231, 42), text(size: 12pt, weight: "bold")[Levels], anchor: "center")
  draw.content(P(640, 48), text(size: 12pt, weight: "bold")[Factors], anchor: "center")

  // ---------- 反馈弧线箭头（从上方层回到 Patient 左侧） ----------
  draw.bezier(P(70, 340), P(68, 665), P(28, 560), P(38, 660),
    stroke: (paint: c-navy, thickness: 1.8pt))
  draw.line(P(68, 662), P(56, 640), P(66, 628), fill: c-navy, stroke: none, close: true)
  draw.bezier(P(70, 490), P(74, 665), P(38, 610), P(52, 660),
    stroke: (paint: c-navy, thickness: 1.8pt))
  draw.line(P(70, 662), P(56, 640), P(66, 630), fill: c-navy, stroke: none, close: true)

  // ---------- 四个层级框 ----------
  levelbox(70, 100, 397, 238, c-navy, ("Organisation", "(hospital)"), col: white)
  levelbox(70, 262, 397, 402, c-blue1, ("Emergency", "department"))
  levelbox(70, 436, 397, 572, c-blue2, ("Department*",))
  levelbox(70, 608, 397, 712, c-blue3, ("Patient",))

  // 层级之间的向下箭头
  block-down(233, 238, 262)
  block-down(233, 402, 436)
  block-down(233, 572, 608)

  // ---------- 右侧：QMS / 领导力文化虚线框 ----------
  dashbox(450, 88, 960, 242, c-navy, thick: 2pt)
  draw.content(P(705, 142), text(size: 10.6pt, weight: "bold")[Quality Management Systems (QMS)], anchor: "center")
  draw.content(P(705, 176), text(size: 10.6pt, weight: "bold")[Hospital size], anchor: "center")
  draw.content(P(705, 207), text(size: 10.6pt, weight: "bold")[Hospital location], anchor: "center")

  dashbox(455, 262, 680, 402, rgb("#2f5597"), thick: 2pt)
  draw.content(P(567, 298), text(size: 10.4pt, weight: "bold")[QMS], anchor: "center")
  draw.content(P(567, 328), text(size: 10.4pt, weight: "bold")[Leadership], anchor: "center")
  draw.content(P(567, 358), text(size: 10.4pt, weight: "bold")[Culture], anchor: "center")

  dashbox(460, 440, 680, 572, rgb("#2f5597"), thick: 2pt)
  draw.content(P(570, 472), text(size: 10.4pt, weight: "bold")[QMS], anchor: "center")
  draw.content(P(570, 502), text(size: 10.4pt, weight: "bold")[Leadership], anchor: "center")
  draw.content(P(570, 532), text(size: 10.4pt, weight: "bold")[Culture], anchor: "center")

  draw.content(P(692, 438), text(size: 9.8pt, weight: "bold")[\*acute myocardial infarction,], anchor: "west")
  draw.content(P(692, 468), text(size: 9.8pt, weight: "bold")[stroke and hip fracture care], anchor: "west")
  draw.content(P(692, 498), text(size: 9.8pt, weight: "bold")[pathways], anchor: "west")

  // 底部虚线框（临床过程/患者感知/结局）
  dashbox(410, 605, 1035, 775, rgb("#9dc3e6"), thick: 2.4pt)
  draw.content(P(722, 650), text(size: 10.4pt, weight: "bold")[Clinical treatment processes], anchor: "center")
  draw.content(P(722, 682), text(size: 10.4pt, weight: "bold")[Patient perceptions of care], anchor: "center")
  draw.content(P(722, 715), text(size: 10.4pt, weight: "bold")[Nationally recorded clinical outcomes], anchor: "center")
  draw.content(P(722, 748), text(size: 10.4pt, weight: "bold")[Our country’s clinical outcomes], anchor: "center")

  // ---------- 底部双栏英文图注（原图边缘裁切，保留可见截断） ----------
  let cap(x, y, body) = draw.content(P(x, y), text(size: 8.2pt)[#body], anchor: "west")
  cap(2, 786, [Levels and factors investigated in the])
  cap(2, 808, [ur Understanding of Quality in Healthcare in])
  cap(2, 830, [dy. (Reproduced from Braithwaite J, Clay-])
  cap(2, 852, [Taylor N, Ting HP, Winata T, Hogden E, Li Z,])
  cap(2, 874, [Kell M, et al. (2020) The DUQuA study:])
  cap(492, 786, [our Understanding of Quality in Australia (DUQuA): an])
  cap(492, 808, [overview of a nation-wide, multilevel analysis of relation-])
  cap(492, 830, [ships between quality management systems and patient])
  cap(492, 852, [factors in 32 hospitals. International Journal for Quality in])
  cap(492, 874, [Health Care, 2019, 31(4), 286-294. doi: 10.1093/intqhc/mzz03])
})
