// ============================================================
//  图：乙酰胆碱的合成与储存（FoN_OER_9-2_Acetylcholine-Synthesis，1281x605）
//  胆碱乙酰转移酶（ChAT）将乙酰 CoA 与胆碱缩合为乙酰胆碱；
//  乙酰胆碱经囊泡乙酰胆碱转运体（VAChT）装入突触小泡。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 605 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 结构式三键甲基标签（H3C）
#let h3c(x, y) = atom(u, x, y, [H#sub[3]C])
#let h3c-r(x, y) = atom(u, x, y, [H#sub[3]C], anchor: "start")
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 605), fill: white, stroke: none)

  // ---------- 突触前末梢轮廓与小泡转运 ----------
  synth-shell(u)
  synth-vesicles(u)
  synth-transporter(u, ([囊泡], [乙酰胆碱], [转运体], [(VAChT)]))

  // ---------- 底物：乙酰 CoA 与胆碱 ----------
  T(P(450, 134), [乙酰], size: 10pt)
  T(P(450, 158), [CoA], size: 10pt)
  T(P(600, 148), [胆碱], size: 10pt)
  // 两条底物汇入酶顶部的弯曲进料线
  draw.bezier(P(468, 164), P(510, 204), P(482, 168), P(500, 186), stroke: 2pt + INK)
  draw.bezier(P(522, 162), P(528, 204), P(524, 172), P(528, 190), stroke: 2pt + INK)

  // ---------- 胆碱乙酰转移酶（ChAT）----------
  enzyme-oval(u, 521, 235)
  // 酶名（洋红色，左对齐三行）
  atom(u, 540, 203, [胆碱], size: 10pt, anchor: "start")
  atom(u, 540, 235, [乙酰转移酶], size: 10pt, anchor: "start")
  atom(u, 540, 266, [(ChAT)], size: 10pt, anchor: "start")

  // ---------- 产物：乙酰胆碱 ----------
  synth-arrow(u, 521, 266, 320, thick: 2.6pt)
  draw.circle(P(520, 335), radius: 5.5 * u, fill: NT-B, stroke: 1.4pt + INK)
  T(P(511, 371), [乙酰胆碱], size: 10pt)

  // 乙酰胆碱结构式：H3C–C(=O)–O–CH2–CH2–N(CH3)3
  // 碳链骨架：C1（羰基）→ O（酯）→ C2 → C3 → N
  bond(u, (436, 447), (451, 430))
  bond(u, (451, 430), (482, 445))
  bond(u, (482, 445), (500, 428))
  bond(u, (500, 428), (522, 442))
  bond(u, (522, 442), (545, 430))
  // 羰基 C=O
  dbond(u, (451, 430), (451, 407), off: 3.0)
  // 季铵氮上的三个甲基
  bond(u, (545, 430), (548, 405))
  bond(u, (545, 430), (570, 430))
  bond(u, (545, 430), (548, 458))
  // 原子/基团标签
  h3c(422, 452)
  atom(u, 451, 394, [O])
  atom(u, 482, 454, [O])
  atom(u, 545, 438, [N])
  h3c(548, 392)
  atom(u, 580, 430, [H#sub[3]C], anchor: "start")
  atom(u, 546, 478, [H#sub[3]C])
})
