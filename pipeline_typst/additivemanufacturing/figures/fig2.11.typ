// =====================================================================
// 图 2.11 —— 在 HP Jet Fusion 580 成形包络中嵌套的零件
// 原图：figures/fig2.11.jpg（510×524）
// 结构：灰色线框立方体（成形包络），底面为灰色网格；包络内密集堆叠
//       二十余个灰色零件（由圆筒与方形法兰组成，朝向各异，矢量示意）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 524
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let pc = rgb("#c8c8c8")
#let pc2 = rgb("#8a8a8a")
#let pc3 = rgb("#e0e0e0")
#let pc4 = rgb("#a8a8a8")

// 单个零件：方形法兰 + 圆筒（带朝向：0 朝左，1 朝右前，2 朝下）
#let part(cx, cy, kind: 0, sc: 1.0) = {
  if kind == 0 {
    // 方板（轴测）
    pl(((cx - 26, cy - 18), (cx + 4, cy - 28), (cx + 30, cy - 12), (cx, cy - 2)), close: true, fill: pc3, stroke: 0.6pt + pc2)
    draw.rect(P(cx - 26, cy - 18), P(cx, cy - 2), fill: pc, stroke: 0.6pt + pc2)
    draw.rect(P(cx, cy - 2), P(cx + 30, cy - 12), fill: pc4, stroke: 0.6pt + pc2)
    // 圆筒（向左前方）
    draw.rect(P(cx - 42, cy - 6), P(cx - 6, cy + 22), fill: pc, stroke: 0.6pt + pc2)
    ell(cx - 42, cy + 8, 10, 14, fill: pc3, stroke: 0.7pt + pc2)
    ell(cx - 42, cy + 8, 6, 9, fill: pc4, stroke: 0.5pt + pc2)
  } else if kind == 1 {
    // 方板（立式正面）
    draw.rect(P(cx - 24, cy - 26), P(cx + 22, cy + 24), fill: pc3, stroke: 0.6pt + pc2)
    draw.rect(P(cx - 16, cy - 16), P(cx + 14, cy + 14), fill: pc4, stroke: 0.5pt + pc2)
    // 圆筒（向下）
    draw.rect(P(cx - 12, cy + 20), P(cx + 10, cy + 44), fill: pc, stroke: 0.6pt + pc2)
    ell(cx - 1, cy + 44, 11, 6, fill: pc3, stroke: 0.6pt + pc2)
    ell(cx - 1, cy + 44, 7, 4, fill: pc4, stroke: 0.5pt + pc2)
  } else {
    // 斜放
    pl(((cx - 10, cy - 24), (cx + 26, cy - 14), (cx + 16, cy + 18), (cx - 20, cy + 8)), close: true, fill: pc3, stroke: 0.6pt + pc2)
    draw.rect(P(cx - 2, cy - 10), P(cx + 12, cy + 4), fill: pc4, stroke: 0.5pt + pc2)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 成形包络线框 =================
  let w = 0.8pt + rgb("#7a7a7a")
  let tA = (34, 118)
  let tB = (260, 14)
  let tC = (486, 118)
  let tD = (258, 224)
  let bA = (34, 326)
  let bB = (260, 222)
  let bC = (486, 326)
  let bD = (258, 432)
  for (t, b) in ((tA, bA), (tB, bB), (tC, bC), (tD, bD)) { ln(t, b, stroke: w) }
  ln(tA, tB, stroke: w); ln(tB, tC, stroke: w); ln(tC, tD, stroke: w); ln(tD, tA, stroke: w)
  ln(bA, bB, stroke: w); ln(bB, bC, stroke: w); ln(bC, bD, stroke: w); ln(bD, bA, stroke: w)

  // ================= 底部网格 =================
  let plA = (10, 344)
  let plB = (260, 228)
  let plC = (498, 344)
  let plD = (252, 460)
  pl((plA, plB, plC, plD), close: true, fill: rgb("#9a9a9a"), stroke: 0.8pt + rgb("#444444"))
  for k in range(1, 16) {
    let t = k / 16
    ln((plA.at(0) + t * (plB.at(0) - plA.at(0)), plA.at(1) + t * (plB.at(1) - plA.at(1))),
      (plD.at(0) + t * (plC.at(0) - plD.at(0)), plD.at(1) + t * (plC.at(1) - plD.at(1))), stroke: st(rgb("#5a5a5a"), 0.5pt))
    ln((plA.at(0) + t * (plD.at(0) - plA.at(0)), plA.at(1) + t * (plD.at(1) - plA.at(1))),
      (plB.at(0) + t * (plC.at(0) - plB.at(0)), plB.at(1) + t * (plC.at(1) - plB.at(1))), stroke: st(rgb("#5a5a5a"), 0.5pt))
  }

  // ================= 堆叠的零件（后 → 前）=================
  // 后排顶部零件（灰色圆筒）
  ell(176, 222, 26, 24, fill: pc, stroke: 0.6pt + pc2)
  ell(176, 232, 26, 16, fill: pc4, stroke: 0.5pt + pc2)
  ell(322, 204, 24, 22, fill: pc, stroke: 0.6pt + pc2)
  ell(322, 214, 24, 15, fill: pc4, stroke: 0.5pt + pc2)
  // 后排方板件
  part(128, 238, kind: 1)
  part(226, 216, kind: 0)
  part(268, 262, kind: 0)
  part(340, 254, kind: 2)
  part(146, 276, kind: 2)
  part(196, 268, kind: 1)
  // 中排
  part(90, 268, kind: 1)
  part(288, 296, kind: 0)
  part(382, 286, kind: 1)
  part(430, 266, kind: 2)
  part(112, 320, kind: 0)
  part(170, 316, kind: 1)
  part(236, 316, kind: 2)
  part(316, 336, kind: 0)
  part(372, 330, kind: 2)
  part(430, 316, kind: 0)
  // 前排
  part(84, 366, kind: 2)
  part(154, 368, kind: 0)
  part(228, 372, kind: 1)
  part(298, 378, kind: 2)
  part(362, 372, kind: 0)
  part(420, 358, kind: 1)
  part(120, 398, kind: 1)
  part(196, 404, kind: 0)
  part(268, 408, kind: 2)
  part(344, 400, kind: 1)
  part(402, 392, kind: 0)
})
