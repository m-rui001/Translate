// ============================================================
//  图：组胺的合成与储存（FoN_OER_9-10_Histamine-Synthesis，1281x625）
//  组氨酸脱羧酶将组氨酸脱羧生成组胺（限速步骤）；
//  组胺经囊泡单胺转运体（VMAT）装入突触小泡。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 625 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 625), fill: white, stroke: none)

  // ---------- 突触前末梢轮廓与小泡转运（整体下移 10px）----------
  synth-shell(u, dy: 10)
  synth-vesicles(u, dy: 10)
  synth-transporter(u, ([囊泡], [单胺], [转运体], [(VMAT)]), dy: 10)

  // ---------- 底物：组氨酸 ----------
  T(P(500, 143), [组氨酸], size: 10pt)
  draw.line(P(520, 160), P(520, 217), stroke: 2pt + INK)

  // ---------- 组氨酸脱羧酶 ----------
  enzyme-oval(u, 521, 245)
  atom(u, 540, 230, [组氨酸], size: 10pt, anchor: "start")
  atom(u, 540, 262, [脱羧酶], size: 10pt, anchor: "start")

  // ---------- 产物：组胺 ----------
  synth-arrow(u, 521, 276, 330, thick: 2.0pt)
  draw.circle(P(520, 345), radius: 5.5 * u, fill: NT-B, stroke: 1.4pt + INK)
  T(P(524, 376), [组胺], size: 10pt)

  // 组胺结构式：咪唑环（五元环：N、C、C、NH、C）+ 乙胺侧链
  let nt = (522, 408)     // 顶部 N
  let cr = (550, 428)     // 右侧 C
  let cbr = (540, 470)    // 右下 C
  let nhb = (497, 472)    // 左下 NH
  let cl = (487, 432)     // 左侧 C
  draw.line(..(nt, cr, cbr, nhb, cl).map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.35pt + INK, fill: none)
  // 咪唑环两个双键（左上边、右边）
  bond(u, (503, 420), (519, 411))
  bond(u, (543, 432), (537, 465))
  atom(u, 522, 400, [N])
  atom(u, 491, 474, [NH])
  // 乙胺侧链：右侧 C → CH2 → CH2 → NH2
  bond(u, (550, 428), (572, 413))
  bond(u, (572, 413), (592, 428))
  bond(u, (592, 428), (611, 418))
  atom(u, 628, 414, [NH#sub[2]])
})
