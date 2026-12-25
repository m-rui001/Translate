// ============================================================
//  图：肾上腺素的合成与储存（FoN_OER_9-8_Epinephrine-Synthesis，1281x605）
//  去甲肾上腺素离开小泡进入胞质，被苯乙醇胺-N-甲基转移酶（PNMT）
//  转化为肾上腺素，再由 VMAT 重新装入小泡。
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

  // ---------- 顶部：去甲肾上腺素从小泡释放入胞质 ----------
  draw.circle(P(657, 101), radius: 36 * u, fill: white, stroke: 2.1pt + INK)
  for (dx, dy) in ((1, -15), (21, -6), (17, 13)) {
    draw.circle(P(657 + dx, 101 + dy), radius: 5.5 * u, fill: NT-B, stroke: 1.4pt + INK)
  }
  // 释放箭头（小泡 → 游离的去甲肾上腺素）
  draw.bezier(P(636, 84), P(578, 103), P(614, 86), P(596, 91),
              stroke: 2.0pt + INK, mark: (end: ">", fill: INK, scale: 0.65))
  draw.circle(P(569, 107), radius: 5.5 * u, fill: NT-B, stroke: 1.4pt + INK)
  T(P(520, 128), [去甲肾上腺素], size: 10pt)
  draw.line(P(520, 145), P(520, 206), stroke: 2pt + INK)

  // ---------- 苯乙醇胺-N-甲基转移酶（PNMT）----------
  enzyme-oval(u, 521, 235)
  atom(u, 540, 212, [苯乙醇胺], size: 10pt, anchor: "start")
  atom(u, 540, 244, [#emph[N]-Methyltransferase], size: 10pt, anchor: "start")

  // ---------- 产物：肾上腺素 ----------
  synth-arrow(u, 521, 266, 320, thick: 2.0pt)
  draw.circle(P(520, 335), radius: 5.5 * u, fill: NT-T, stroke: 1.4pt + INK)
  T(P(528, 372), [肾上腺素], size: 10pt)

  // 肾上腺素结构式：儿茶酚环 + CH(OH)–CH2–NH–CH3
  let T1 = (566, 409)
  let UR = (593, 424.5)
  let LR = (593, 455.5)
  let B1 = (566, 471)
  let LL = (539, 455.5)
  let UL = (539, 424.5)
  draw.line(..(T1, UR, LR, B1, LL, UL).map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.35pt + INK, fill: none)
  // 苯环双键（右竖边、左上边、左下边）
  bond(u, (589, 427), (589, 452))
  bond(u, (564, 412), (543, 425))
  bond(u, (543, 454), (564, 467))
  // 两个羟基（左上 HO、左下 HO）
  bond(u, (539, 424.5), (527, 416))
  bond(u, (539, 455.5), (524, 468))
  atom(u, 514, 413, [HO])
  atom(u, 515, 480, [HO])
  // 侧链：UR → CH(OH) → NH → CH3
  bond(u, (593, 424.5), (619, 406))
  bond(u, (619, 406), (621, 391))
  atom(u, 618, 380, [OH])
  bond(u, (619, 406), (634, 420))
  atom(u, 648, 418, [NH])
  bond(u, (658, 412), (668, 400))
})
