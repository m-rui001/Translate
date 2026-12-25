// ============================================================
//  图：血清素的合成与储存（FoN_OER_9-9_Serotonin-Synthesis，1281x605）
//  色氨酸羟化酶将色氨酸转化为 5-羟色氨酸（限速步骤）；
//  芳香族 L-氨基酸脱羧酶再将其转化为血清素，血清素经 VMAT 装入小泡。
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

  // ---------- 底物：色氨酸 ----------
  T(P(510, 128), [色氨酸], size: 10pt)
  draw.line(P(519, 146), P(519, 166), stroke: 2pt + INK)

  // ---------- 色氨酸羟化酶（黄绿色，限速酶）----------
  enzyme-oval(u, 519, 188, w: 27, h: 41, fill: ENZ-L)
  atom(u, 540, 170, [色氨酸], size: 10pt, anchor: "start")
  atom(u, 540, 202, [羟化酶], size: 10pt, anchor: "start")

  // ---------- 中间产物：5-羟色氨酸 ----------
  synth-arrow(u, 519, 210, 236, thick: 2.0pt)
  T(P(566, 248), [5-羟色氨酸], size: 10pt)
  draw.line(P(519, 260), P(519, 291), stroke: 2pt + INK)

  // ---------- 芳香族 L-氨基酸脱羧酶（绿色）----------
  enzyme-oval(u, 519, 313, w: 27, h: 41, fill: ENZ-G)
  atom(u, 540, 287, [芳香族], size: 10pt, anchor: "start")
  atom(u, 540, 320, [L-氨基酸], size: 10pt, anchor: "start")
  atom(u, 540, 353, [脱羧酶], size: 10pt, anchor: "start")

  // ---------- 产物：血清素 ----------
  synth-arrow(u, 519, 335, 362, thick: 2.0pt)
  draw.circle(P(519, 380), radius: 5.5 * u, fill: NT-B, stroke: 1.4pt + INK)
  T(P(527, 404), [5-羟色胺], size: 10pt)

  // 血清素结构式：5-羟基吲哚 + 乙胺侧链
  // 苯环六顶点（尖顶朝上，左/右竖边）：T、UR、LR、B、LL、UL
  let BT = (519.5, 433)
  let BUR = (543, 447)
  let BLR = (543, 473)
  let BB = (519.5, 487)
  let BLL = (496, 473)
  let BUL = (496, 447)
  draw.line(..(BT, BUR, BLR, BB, BLL, BUL).map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.35pt + INK, fill: none)
  // 苯环双键（左竖边、右上边、右下边）
  bond(u, (500, 450), (500, 470))
  bond(u, (517, 437), (540, 450))
  bond(u, (540, 470), (517, 483))
  // 与苯环稠合的五元吡咯环（共享 BUR–BLR 竖边）
  draw.line(..(BUR, (568, 442), (576, 463), (563, 485), BLR).map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.35pt + INK, fill: none)
  bond(u, (547, 452), (565, 447))  // 吡咯环双键
  atom(u, 566, 486, [NH])
  // 5 位羟基（苯环左上）
  bond(u, (496, 447), (484, 438))
  atom(u, 474, 437, [HO])
  // 乙胺侧链：吡咯环右上 C → CH2 → CH2 → NH2
  bond(u, (568, 442), (589, 428))
  bond(u, (589, 428), (603, 414))
  atom(u, 616, 410, [NH#sub[2]])
})
