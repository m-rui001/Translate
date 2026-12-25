// ============================================================
//  图：GABA 的合成与储存（FoN_OER_9-4_GABA-Synthesis，1281x605）
//  谷氨酸脱羧酶（GAD）将谷氨酸脱羧生成 GABA（限速步骤）；
//  GABA 经囊泡抑制性氨基酸转运体（VIAAT）装入突触小泡。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 605 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 605), fill: white, stroke: none)

  // ---------- 突触前末梢轮廓与小泡转运 ----------
  synth-shell(u)
  synth-vesicles(u)
  synth-transporter(u, ([囊泡], [抑制性氨基酸], [转运体], [(VIAAT)]))

  // ---------- 底物：谷氨酸 ----------
  T(P(520, 135), [谷氨酸], size: 10pt)
  draw.line(P(520, 152), P(520, 207), stroke: 2pt + INK)

  // ---------- 谷氨酸脱羧酶（GAD）----------
  enzyme-oval(u, 521, 235)
  atom(u, 540, 203, [谷氨酸], size: 10pt, anchor: "start")
  atom(u, 540, 235, [脱羧酶], size: 10pt, anchor: "start")
  atom(u, 540, 266, [(GAD)], size: 10pt, anchor: "start")

  // ---------- 产物：GABA ----------
  synth-arrow(u, 521, 266, 320, thick: 2.6pt)
  draw.circle(P(520, 335), radius: 5.5 * u, fill: NT-B, stroke: 1.4pt + INK)
  T(P(492, 367), [GABA], size: 10pt)

  // GABA 结构式：HO–C(=O)–CH2–CH2–CH2–NH2
  bond(u, (430, 447), (453, 427))
  bond(u, (453, 427), (480, 450))
  bond(u, (480, 450), (504, 426))
  bond(u, (504, 426), (530, 448))
  bond(u, (530, 448), (550, 431))
  // C1 羰基双键（向上）
  dbond(u, (453, 427), (453, 411), off: 2.8)
  // 原子/基团标签
  atom(u, 419, 453, [HO])
  atom(u, 455, 398, [O])
  atom(u, 568, 436, [NH#sub[2]])
})
