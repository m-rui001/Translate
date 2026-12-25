#import "@preview/cetz:0.5.3": draw
// 图 4.3　法文手稿第 9 页（原图 948×579，矢量重绘）
// 语义：泛黄纸页，顶部页码「( 9 )」，正文为关于文明与疾病的法文印刷体，
//       左侧空白处有大量手写边注与划线，正文中夹有删改。
#import "_kit_pp.typ": *

#fig(948, 579, wcm: 14.0, h => {
  let (rect, ellipse, circle, pl, ln, txt, curve, P) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.txt, h.curve, h.P)
  rect(0, 0, 948, 579, fill: rgb("#f2ede6"))
  // 纸页边缘暗角
  rect(0, 0, 22, 579, fill: rgb("#e7e0d7"))
  rect(926, 0, 948, 579, fill: rgb("#e8e2d9"))
  rect(0, 560, 948, 579, fill: rgb("#ece5dc"))

  let inkc = rgb("#2a2a2c")
  let hand = "Segoe Script"
  let serif = "Times New Roman"

  // 页码
  txt(524, 58, [( 9 )], size: 20pt, fill: inkc, anchor: "center", font: serif)

  // 正文（印刷体，逐行）
  let rows = (
    [ces nations, dis-je, ne se rapprochent qu'en un],
    [seul point, le défaut de civilisation..... Quelle],
    [source féconde de méditations pour le médecin],
    [philosophe.....!],
    [En effet, quelle cohorte effroyable de mala-],
    [dies de toute espèce qui n'ont d'autre source que],
    [les progrès même de notre civilisation!... Déli-],
    [vrez l'humanité de toutes celles qui ne dépendent],
    [que de l'entassement des hommes dans les cités],
    [trop populeuses ; de toutes celles produites par],
  )
  // 先用统一行距排，个别行（第 5 行起）因手写覆盖略向右缩进
  for (i, r) in rows.enumerate() {
    let y = 126 + i * 44
    let x = if i >= 4 { 152 } else { 168 }
    draw.content(P(x, y), anchor: "west", text(size: 13.2pt, fill: inkc, font: serif, r))
  }

  // 手写划线：defaut de civilisation 与 meditin
  ln((500, 172), (720, 170), stroke: st(rgb("#5a4a44"), 1.6pt))
  ln((440, 214), (900, 216), stroke: st(rgb("#5a4a44"), 1.8pt))
  ln((520, 258), (884, 260), stroke: st(rgb("#5a4a44"), 1.8pt))
  // 右侧大括号形手写括线
  curve(((884, 130), (918, 160), (912, 250), (884, 294)), stroke: st(rgb("#5a4a44"), 2pt))
  // 第 4 行右侧手写插入
  txt(540, 248, [non civilisation], size: 12pt, fill: rgb("#52433e"), anchor: "west", font: hand, angle: -2deg)

  // 左侧手写边注（多行，上下排列）
  let notes = (
    (42, 102, [santé], 11pt, -8deg),
    (56, 122, [lien], 10pt, -6deg),
    (64, 140, [à leur], 10pt, -4deg),
    (52, 162, [vie], 11pt, -4deg),
    (48, 182, [simple], 11pt, -3deg),
    (46, 200, [hygiène], 10pt, -3deg),
    (38, 218, [naturelle], 10pt, -3deg),
    (34, 246, [et facile], 10pt, -4deg),
    (52, 270, [que], 10pt, -2deg),
    (46, 288, [voilà le], 10pt, 0deg),
    (34, 310, [vrai but], 10pt, -2deg),
    (30, 336, [de la], 10pt, -2deg),
    (30, 356, [médecine], 11pt, -4deg),
    (26, 382, [et non pas], 10pt, -3deg),
    (28, 404, [l'art de], 10pt, 0deg),
    (34, 426, [guérir], 11pt, -4deg),
    (30, 452, [les hommes], 10pt, -2deg),
  )
  for (x, y, t, sz, ang) in notes {
    txt(x, y, t, size: sz, fill: rgb("#544541"), anchor: "west", font: hand, angle: ang)
  }
  // 左下手写转行标记
  curve(((40, 272), (60, 266), (76, 276)), stroke: st(rgb("#544541"), 1.4pt))
})
