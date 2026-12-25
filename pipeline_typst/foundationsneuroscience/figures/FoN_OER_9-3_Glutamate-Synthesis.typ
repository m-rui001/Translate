// ============================================================
//  图：谷氨酸的合成与储存（FoN_OER_9-3_Glutamate-Synthesis，1281x605）
//  谷氨酰胺酶将谷氨酰胺水解为谷氨酸（限速步骤）；
//  谷氨酸经囊泡谷氨酸转运体（VGLUT）装入突触小泡。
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
  synth-transporter(u, ([囊泡], [谷氨酸], [转运体], [(VGLUT)]))

  // ---------- 底物：谷氨酰胺 ----------
  T(P(519, 135), [谷氨酰胺], size: 10pt)
  draw.line(P(520, 152), P(520, 207), stroke: 2pt + INK)

  // ---------- 谷氨酰胺酶 ----------
  enzyme-oval(u, 521, 235)
  atom(u, 540, 233, [谷氨酰胺酶], size: 10pt, anchor: "start")

  // ---------- 产物：谷氨酸 ----------
  synth-arrow(u, 521, 266, 320, thick: 2.6pt)
  draw.circle(P(520, 335), radius: 5.5 * u, fill: NT-B, stroke: 1.4pt + INK)
  T(P(511, 369), [谷氨酸], size: 10pt)

  // 谷氨酸结构式：HO–C(=O)–CH(NH2)–CH2–CH2–C(=O)–OH
  // 主链折线：C1 → C2 → C3 → C4 → C5
  bond(u, (436, 440), (457, 425))
  bond(u, (457, 425), (487, 455))
  bond(u, (487, 455), (515, 423))
  bond(u, (515, 423), (545, 457))
  bond(u, (545, 457), (575, 427))
  bond(u, (575, 427), (606, 443))
  // C1 羰基双键（向上）
  dbond(u, (457, 425), (457, 405), off: 3.0)
  // C5 羰基双键（向上）
  dbond(u, (575, 427), (575, 407), off: 3.0)
  // 原子/基团标签
  atom(u, 422, 452, [HO])
  atom(u, 457, 391, [O])
  atom(u, 615, 444, [OH])
  atom(u, 552, 484, [NH#sub[2]])
  atom(u, 574, 389, [O])
})
