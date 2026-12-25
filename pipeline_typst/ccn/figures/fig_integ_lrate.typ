// 积分器学习率对比：lrate=1、0.1、0.005 三条曲线
#set page(width: 13cm, height: 8.13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(673, 421, wcm: 13.0)
#let (P, txt, arr, pl, ln, rect, dash) = (K.P, K.txt, K.arr, K.pl, K.ln, K.rect, K.dash)
#context canvas({
  draw.rect(P(0,0), P(673,421), fill: white, stroke: none)
  let ox = 70.0; let oy = 340.0; let sx = 21.5; let sy = 300.0
  arr((ox, oy), (ox + 560, oy), scale: 0.5)
  arr((ox, oy), (ox, oy - 310), scale: 0.5)
  for v in (0, 0.2, 0.4, 0.6, 0.8, 1) {
    let y = oy - v * sy
    ln((ox - 4, y), (ox, y), stroke: st(ink, 0.6pt)); txt(ox - 10, y, [#v], size: 7pt, anchor: "end")
  }
  for v in (0, 5, 10, 15, 20, 25) {
    let x = ox + v * sx
    ln((x, oy), (x, oy + 4), stroke: st(ink, 0.6pt)); txt(x, oy + 16, [#v], size: 7pt)
  }
  let sq = ((0,1),(2.6,1),(3,0),(6.5,0),(6.9,1),(7.3,0),(11.2,0.72),(11.8,1),(18.6,1),(19.2,0),(24,0),(24.4,1),(25,1))
  pl(sq.map(p => (ox + p.at(0)*sx, oy - p.at(1)*sy)), stroke: st(ink, 1.0pt))
  let d1 = ((0,0.42),(2,0.62),(4,0.68),(6,0.65),(8,0.67),(10,0.68),(12,0.67),(14,0.71),(15.5,0.88),(17,0.67),(19,0.71),(21,0.82),(23,0.71),(25,0.67))
  pl(d1.map(p => (ox + p.at(0)*sx, oy - p.at(1)*sy)), stroke: st(ink, 1.0pt, dash: (4pt, 3pt)))
  let d2 = ((0,0.68),(2,0.75),(4,0.68),(6,0.65),(8,0.67),(10,0.69),(12,0.70),(14,0.69),(16,0.70),(18,0.69),(20,0.70),(22,0.69),(25,0.68))
  pl(d2.map(p => (ox + p.at(0)*sx, oy - p.at(1)*sy)), stroke: st(ink, 1.0pt, dash: (1.5pt, 2.5pt)))
  rect(240, 210, 390, 320, fill: white, stroke: st(ink, 0.7pt))
  ln((252, 228), (300, 228), stroke: st(ink, 1.0pt)); txt(308, 228, [lrate = 1], size: 8pt, anchor: "start")
  ln((252, 262), (300, 262), stroke: st(ink, 1.0pt, dash: (4pt, 3pt))); txt(308, 262, [lrate = .1], size: 8pt, anchor: "start")
  ln((252, 296), (300, 296), stroke: st(ink, 1.0pt, dash: (1.5pt, 2.5pt))); txt(308, 296, [lrate = .005], size: 8pt, anchor: "start")
})
