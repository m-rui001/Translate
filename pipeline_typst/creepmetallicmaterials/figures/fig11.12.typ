// ============================================================
// 图 11.12 PM2000 热机械疲劳 800–1200°C 同相应力—应变回线
// 原图：figures/fig11.12.png（886×685 px）
// 模型与实验比较。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, paxes, legend, ink, st, mblue, dred, green, orange, purple, brown, pink

#let W = 886
#let H = 685
#let k = kit(W, H, wcm: 12.6)
#let (P, rect, circle, ln, arr, pl, curve, txt, marker, lmap, lgmap) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.marker, k.lmap, k.lgmap)
#set page(width: 12.6cm, height: 685 * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let X1(v) = lmap(v, -0.01, 0.01, 95, 860)
  let Y1(v) = lmap(v, -100, 80, 600, 35)
  // 坐标框与刻度
  ln((95, 35), (860, 35), stroke: st(ink, 0.75pt))
  ln((860, 35), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 600), (860, 600), stroke: st(ink, 0.75pt))
  ln((95, 35), (95, 600), stroke: st(ink, 0.75pt))
  for (v, lab) in ((-0.01, [-0.01]), (-0.005, [-0.005]), (0, [0]), (0.005, [0.005]), (0.01, [0.01]),) {
    let px = X1(v)
    ln((px, 600), (px, 600 + 6), stroke: st(ink, 0.75pt))
    txt(px, 600 + 18, lab, size: 10.0pt)
  }
  for (v, lab) in ((-100, [-100]), (-50, [-50]), (0, [0]), (50, [50]),) {
    let py = Y1(v)
    ln((95, py), (95 - 6, py), stroke: st(ink, 0.75pt))
    txt(95 - 10, py, lab, size: 10.0pt, anchor: "east")
  }
  let c1_1 = ((-0.0082, -68), (-0.0075, 30), (-0.007, 55), (-0.005, 62), (0, 60), (0.005, 58), (0.0085, 50), (0.009, 5), (0.0085, -55), (0.005, -57), (0, -57), (-0.005, -62), (-0.008, -70), (-0.0082, -68))
  pl(c1_1.map(q => (X1(q.at(0)), Y1(q.at(1)))), stroke: st(rgb("#b050a0"), 2.0pt, dash: "dashed"))
  for (qx, qy) in ((-0.0088, -73), (-0.0085, -60), (-0.0082, 20), (-0.0075, 45), (-0.007, 60), (-0.006, 64), (-0.004, 63), (-0.002, 64), (0, 61), (0.002, 62), (0.004, 60), (0.006, 57), (0.0075, 50), (0.0085, 40), (0.009, 20), (0.009, -20), (0.0085, -45), (0.008, -57), (0.006, -56), (0.004, -55), (0.002, -57), (0, -57), (-0.002, -58), (-0.004, -61), (-0.006, -62), (-0.007, -68), (-0.008, -70), (-0.0083, -65), (-0.0085, -40),) {
    marker(X1(qx), Y1(qy), shape: "x", r: 7.1, col: rgb("#111111"), fill: none, t: 2.08pt)
  }
  txt(360, 310, [PM2000 TMF 800-1200°C IP], size: 12.8pt, fill: ink, anchor: "center")
  txt(480, 656, [应变], size: 12.8pt, fill: ink, anchor: "center")
  txt(30, 320, [应力], size: 12.8pt, fill: ink, anchor: "center", angle: -90deg)
  // 图例
  legend(k, 600, 450, 850, 530, (("dash", rgb("#b050a0"), [模型]), ("x", rgb("#111111"), [实验])), size: 9.6pt)
})
