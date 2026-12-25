// ============================================================
// 图 10.9 空化面积分数—应变关系
// 原图：figures/fig10.9.png（886×690 px）
// 模型曲线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 690
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 690 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, 0, 0.5, 95, 860)
  let Y1(v) = lmap(v, 0, 0.012, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((0, [0]), (0.1, [0.1]), (0.2, [0.2]), (0.3, [0.3]), (0.4, [0.4]), (0.5, [0.5]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((0, [0]), (0.002, [0.002]), (0.004, [0.004]), (0.006, [0.006]), (0.008, [0.008]), (0.01, [0.01]), (0.012, [0.012]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((0, 0.001), (0.05, 0.0013), (0.1, 0.0016), (0.15, 0.002), (0.2, 0.0025), (0.25, 0.0031), (0.3, 0.004), (0.35, 0.005), (0.4, 0.0065), (0.45, 0.0085), (0.5, 0.012))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#d62728"), 1.9pt, dash: "dashed"))
  txt(480, 656, [应变], size: 12.8pt, fill: ink, anchor: "center")
  txt(30, 320, [空洞面积分数], size: 12.8pt, fill: ink, anchor: "center", angle: -90deg)
})
