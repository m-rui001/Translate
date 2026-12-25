// ============================================================
//  图：甘氨酸的合成与储存（FoN_OER_9-5_Glycine-Synthesis，1281x615）
//  丝氨酸羟甲基转移酶将丝氨酸转化为甘氨酸；
//  甘氨酸经囊泡抑制性氨基酸转运体（VIAAT）装入突触小泡。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 615 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 615), fill: white, stroke: none)

  // ---------- 突触前末梢轮廓与小泡转运（整体下移 5px）----------
  synth-shell(u, dy: 5)
  synth-vesicles(u, dy: 5)
  synth-transporter(u, ([囊泡], [抑制性氨基酸], [转运体], [(VIAAT)]), dy: 5)

  // ---------- 底物：丝氨酸 ----------
  T(P(505, 132), [丝氨酸], size: 10pt)
  draw.line(P(520, 150), P(520, 212), stroke: 2pt + INK)

  // ---------- 丝氨酸羟甲基转移酶 ----------
  enzyme-oval(u, 521, 240)
  atom(u, 540, 213, [丝氨酸], size: 10pt, anchor: "start")
  atom(u, 540, 245, [羟甲基], size: 10pt, anchor: "start")
  atom(u, 540, 277, [转移酶], size: 10pt, anchor: "start")

  // ---------- 产物：甘氨酸 ----------
  synth-arrow(u, 521, 271, 325, thick: 2.0pt)
  draw.circle(P(520, 340), radius: 5.5 * u, fill: NT-B, stroke: 1.4pt + INK)
  T(P(512, 374), [甘氨酸], size: 10pt)

  // 甘氨酸结构式：HO–C(=O)–CH2–NH2
  bond(u, (470, 432), (498, 439))
  bond(u, (498, 439), (532, 415))
  bond(u, (532, 415), (560, 430))
  // C 羰基双键（向下）
  dbond(u, (498, 439), (500, 459), off: 2.8)
  // 原子/基团标签
  atom(u, 458, 426, [HO])
  atom(u, 502, 469, [O])
  atom(u, 578, 433, [NH#sub[2]])
})
