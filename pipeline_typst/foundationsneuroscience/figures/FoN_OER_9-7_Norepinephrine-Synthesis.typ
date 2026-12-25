// ============================================================
//  图：去甲肾上腺素的合成与储存（FoN_OER_9-7_Norepinephrine-Synthesis，1281x615）
//  多巴胺经囊泡单胺转运体（VMAT）进入小泡，在囊泡内被膜结合的
//  多巴胺 β-羟化酶（DBH）转化为去甲肾上腺素。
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

  // ---------- 突触前末梢轮廓（整体下移 5px）----------
  synth-shell(u, dy: 5)

  // ---------- 胞质中的多巴胺 ----------
  T(P(492, 364), [多巴胺], size: 10pt)
  draw.circle(P(500, 396), radius: 8.6 * u, fill: NT-B, stroke: 1.6pt + INK)
  // 多巴胺经 VMAT 进入小泡（弯曲线，穿过膜上的转运体）
  draw.bezier(P(522, 398), P(676, 231), P(560, 402), P(690, 290), stroke: 2.0pt + INK,
              mark: (end: ">", fill: INK, scale: 0.7))

  // ---------- 大突触小泡 ----------
  draw.circle(P(736, 300), radius: 106 * u, fill: white, stroke: 2.2pt + INK)
  // 膜上的 VMAT（两条斜置的棕色圆柱）
  draw.rect(P(611, 322), P(661, 373), radius: 0.05, fill: rgb("#534741"), stroke: 1.4pt + INK)
  draw.rect(P(626, 337), P(676, 388), radius: 0.05, fill: rgb("#534741"), stroke: 1.4pt + INK)
  // 囊泡内多巴胺（蓝）→ 去甲肾上腺素（青绿）
  draw.circle(P(676, 228), radius: 9 * u, fill: NT-B, stroke: 1.6pt + INK)
  draw.circle(P(776, 333), radius: 9 * u, fill: NT-T, stroke: 1.6pt + INK)
  draw.circle(P(813, 336), radius: 9 * u, fill: NT-T, stroke: 1.6pt + INK)
  draw.circle(P(769, 373), radius: 9 * u, fill: NT-T, stroke: 1.6pt + INK)

  // ---------- 多巴胺 β-羟化酶（囊泡膜内侧的绿色酶）----------
  enzyme-oval(u, 734, 192, w: 34, h: 49)
  T(P(726, 131), [多巴胺 β-], size: 10pt)
  T(P(724, 158), [羟化酶], size: 10pt)
  // 囊泡内反应弧线：多巴胺 → 去甲肾上腺素
  draw.bezier(P(690, 220), P(838, 305), P(752, 196), P(844, 240),
              stroke: 1.8pt + INK, mark: (end: ">", fill: INK, scale: 0.6))

  // ---------- 产物：去甲肾上腺素 ----------
  T(P(752, 428), [去甲肾上腺素], size: 10pt)

  // 去甲肾上腺素结构式：儿茶酚环 + CH(OH)–CH2–NH2
  let T1 = (720, 478)
  let UR = (746, 493)
  let LR = (746, 523)
  let B1 = (720, 538)
  let LL = (694, 523)
  let UL = (694, 493)
  draw.line(..(T1, UR, LR, B1, LL, UL).map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.35pt + INK, fill: none)
  // 苯环双键（右竖边、左上边、左下边）
  bond(u, (742, 496), (742, 520))
  bond(u, (718, 481), (697, 494))
  bond(u, (697, 522), (718, 535))
  // 两个羟基（左上 HO、左下 HO）
  bond(u, (694, 493), (684, 485))
  bond(u, (694, 523), (682, 533))
  atom(u, 672, 482, [HO])
  atom(u, 670, 539, [HO])
  // 侧链：UR → CH(OH) → CH2 → NH2
  bond(u, (746, 493), (765, 472))
  bond(u, (765, 472), (768, 461))
  atom(u, 769, 451, [OH])
  bond(u, (765, 472), (782, 488))
  bond(u, (782, 488), (795, 480))
  atom(u, 806, 478, [NH#sub[2]])
})
