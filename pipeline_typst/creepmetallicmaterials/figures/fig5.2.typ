// ============================================================
// 图 5.2 316H 650°C 归一化应力—断裂时间关系
// 原图：figures/fig5.2.png（1064×625 px）
// 双对数坐标；不同应变硬化模型比较。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 1064
#let H = 625
#let k = kit(W, H, wcm: 12.4)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.4cm, height: 625 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lgmap(v, 1e-06, 0.1, 105, 1000)
  let Y1(v) = lgmap(v, 0.02, 1, 530, 35)
  // 坐标框与刻度
  ln((105, 35), (1000, 35), stroke: st(ink, 0.75pt))
  ln((1000, 35), (1000, 530), stroke: st(ink, 0.75pt))
  ln((105, 530), (1000, 530), stroke: st(ink, 0.75pt))
  ln((105, 35), (105, 530), stroke: st(ink, 0.75pt))
  for (v, lab) in ((1e-05, [$10^(-5)$]), (0.0001, [$10^(-4)$]), (0.001, [$10^(-3)$]), (0.01, [$10^(-2)$]), (0.1, [$10^(-1)$]),) {
    let px = X1(v)
    ln((px, 530), (px, 530 + 6), stroke: st(ink, 0.75pt))
    txt(px, 530 + 18, lab, size: 8.2pt)
  }
  for (v, lab) in ((0.05, [0.05]), (0.1, [0.1]), (0.2, [0.2]), (0.5, [0.5]), (1, [1]),) {
    let py = Y1(v)
    ln((105, py), (105 - 6, py), stroke: st(ink, 0.75pt))
    txt(105 - 10, py, lab, size: 8.2pt, anchor: "east")
  }
  let c1_1 = ((1e-06, 0.3), (3e-06, 0.27), (1e-05, 0.23), (3e-05, 0.2), (0.0001, 0.16), (0.0003, 0.13), (0.001, 0.095), (0.003, 0.065), (0.01, 0.042), (0.03, 0.028))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.8pt))
  let c1_2 = ((1e-06, 0.35), (3e-06, 0.31), (1e-05, 0.27), (3e-05, 0.235), (0.0001, 0.2), (0.0003, 0.17), (0.001, 0.14), (0.003, 0.115), (0.01, 0.095), (0.03, 0.08), (0.1, 0.068))
  pl(c1_2.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#1f4e9c"), 1.8pt, dash: "dotted"))
  let c1_3 = ((1e-06, 0.38), (3e-06, 0.34), (1e-05, 0.3), (3e-05, 0.26), (0.0001, 0.22), (0.0003, 0.185), (0.001, 0.15), (0.003, 0.12), (0.01, 0.095), (0.03, 0.075), (0.1, 0.06))
  pl(c1_3.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 1.8pt, dash: "dashed"))
  let c1_4 = ((1e-06, 0.42), (3e-06, 0.37), (1e-05, 0.32), (3e-05, 0.27), (0.0001, 0.225), (0.0003, 0.185), (0.001, 0.15), (0.003, 0.12), (0.01, 0.098), (0.03, 0.08), (0.1, 0.065))
  pl(c1_4.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#111111"), 1.8pt, dash: "dashed"))
  txt(180, 85, [316H], size: 11.4pt, fill: ink, anchor: "center")
  txt(180, 120, [650°C], size: 10.5pt, fill: ink, anchor: "center")
  txt(550, 587, [归一化断裂时间，$t_r / t_f$], size: 10.5pt, fill: ink, anchor: "center")
  txt(32, 280, [归一化应力，$sigma / sigma_0$], size: 10.5pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 330, 385, 930, 525, (("line", rgb("#d62728"), [运动硬化]), ("dot", rgb("#1f4e9c"), [各向同性硬化]), ("dash", rgb("#b050a0"), [组合硬化]), ("dash", rgb("#111111"), [无硬化]),), size: 6.7pt)
})
