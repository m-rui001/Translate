// ============================================================
//  图：多巴胺的合成与储存（FoN_OER_9-6_Dopamine-Synthesis，1281x605）
//  酪氨酸羟化酶将酪氨酸转化为 DOPA（限速步骤）；
//  DOPA 脱羧酶再将其脱羧为多巴胺；多巴胺经 VMAT 装入小泡。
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
  synth-transporter(u, ([囊泡], [单胺], [转运体], [(VMAT)]))

  // ---------- 底物：酪氨酸 ----------
  T(P(510, 128), [酪氨酸], size: 10pt)
  draw.line(P(519, 146), P(519, 166), stroke: 2pt + INK)

  // ---------- 酪氨酸羟化酶（黄绿色，限速酶）----------
  enzyme-oval(u, 519, 188, w: 27, h: 41, fill: ENZ-L)
  atom(u, 540, 170, [酪氨酸], size: 10pt, anchor: "start")
  atom(u, 540, 202, [羟化酶], size: 10pt, anchor: "start")

  // ---------- 中间产物：DOPA ----------
  synth-arrow(u, 519, 210, 236, thick: 2.0pt)
  T(P(499, 248), [DOPA], size: 10pt)
  draw.line(P(519, 260), P(519, 291), stroke: 2pt + INK)

  // ---------- DOPA 脱羧酶（绿色）----------
  enzyme-oval(u, 519, 313, w: 27, h: 41, fill: ENZ-G)
  atom(u, 540, 287, [DOPA], size: 10pt, anchor: "start")
  atom(u, 540, 320, [脱羧酶], size: 10pt, anchor: "start")

  // ---------- 产物：多巴胺 ----------
  synth-arrow(u, 519, 335, 362, thick: 2.0pt)
  draw.circle(P(519, 380), radius: 5.5 * u, fill: NT-B, stroke: 1.4pt + INK)
  T(P(535, 403), [多巴胺], size: 10pt)

  // 多巴胺结构式：儿茶酚环（3,4-二羟基苯乙胺）
  // 苯环六顶点（尖顶朝上）：T、UR、LR、B、LL、UL
  let T1 = (558, 413)
  let UR = (585, 428.5)
  let LR = (585, 459.5)
  let B1 = (558, 476)
  let LL = (531, 459.5)
  let UL = (531, 428.5)
  draw.line(..(T1, UR, LR, B1, LL, UL).map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.35pt + INK, fill: none)
  // 苯环三个双键（左竖边、右上边、右下边）
  bond(u, (535, 432), (535, 456))
  bond(u, (556, 417), (582, 432))
  bond(u, (582, 456), (555, 472))
  // 两个羟基：左下（HO）与正下（OH）
  bond(u, (529, 462), (517, 474))
  bond(u, (558, 476), (558, 489))
  atom(u, 504, 482, [HO])
  atom(u, 560, 500, [OH])
  // 乙胺侧链：UR → CH2 → CH2 → NH2
  bond(u, (585, 428.5), (605, 420))
  bond(u, (605, 420), (628, 436))
  bond(u, (628, 436), (648, 424))
  atom(u, 664, 421, [NH#sub[2]])
})
