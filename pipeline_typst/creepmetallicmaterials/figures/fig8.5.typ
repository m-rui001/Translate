// ============================================================
// 图 8.5 CuOFP 胞尺寸随应变变化
// 原图：figures/fig8.5.png（887×688 px）
// 模型与实验。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 887
#let H = 688
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 688 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 0.45, 95, 860)
  let Y1(v) = lmap(v, 0.45, 1.75, 610, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 610), stroke: st(ink, 0.75pt))
  ln((95, 610), (860, 610), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 610), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]),) {
    let px = X1(v)
    ln((px, 610), (px, 610 + 6), stroke: st(ink, 0.75pt))
    txt(px, 610 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0.5, [0.5]), (1, [1.0]), (1.5, [1.5]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0.002, 1.65), (0.02, 1.35), (0.05, 1.05), (0.1, 0.82), (0.15, 0.75), (0.25, 0.65), (0.35, 0.58), (0.42, 0.53), (0.45, 0.51))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.6pt, dash: "dashed"))
  for (qx, qy) in ((0.12, 0.72), (0.245, 0.55),) {
    marker(X1(qx), Y1(qy), shape: "o", r: 10.5, col: rgb("#1f4e9c"), fill: none, t: 3.38pt)
  }
  txt(480, 666, [应变], size: 12.8pt, fill: ink, anchor: "center")
  txt(34, 320, [胞直径，$mu$m], size: 12.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 530, 50, 850, 200, (("dash", rgb("#d62728"), [模型]), ("o", rgb("#1f4e9c"), [实验s]),), size: 9.6pt)
})
