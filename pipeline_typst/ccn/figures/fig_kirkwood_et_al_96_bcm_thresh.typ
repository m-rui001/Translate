// Kirkwood et al. 1996 BCM 阈值实验：刺激频率 vs 突触变化百分比
#set page(width: 14cm, height: 7.69cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(1335, 733, wcm: 14.0)
#let (P, txt, arr, pl, ln, circle, dash) = (K.P, K.txt, K.arr, K.pl, K.ln, K.circle, K.dash)
#context canvas({
  draw.rect(P(0,0), P(1335,733), fill: white, stroke: none)
  let ox = 120.0; let oy = 330.0; let sy = 8.2
  arr((ox, oy), (ox + 950, oy), scale: 0.55)
  arr((ox, oy), (ox, oy - 300), scale: 0.55)
  dash((ox, oy), (ox + 950, oy), t: 1.0pt, d: (4pt, 3pt))
  for v in (-20, -10, 0, 10, 20, 30) {
    let y = oy - v * sy
    ln((ox - 5, y), (ox, y), stroke: st(ink, 0.7pt)); txt(ox - 14, y, [#v], size: 7pt, anchor: "end")
    if v != 0 { dash((ox, y), (ox + 940, y), col: rgb("#e0e0e0"), t: 0.5pt, d: (3pt, 3pt)) }
  }
  for v in (-2, -1, 0, 1, 2, 3) {
    let x = ox + (v + 2) * 237.5
    ln((x, oy), (x, oy + 5), stroke: st(ink, 0.7pt))
    txt(x, oy + 20, if v == -2 { [0.01] } else if v == -1 { [0.1] } else if v == 0 { [1] } else if v == 1 { [10] } else if v == 2 { [100] } else { [1000] }, size: 7pt)
  }
  txt(ox + 470, oy + 48, [刺激频率], size: 9pt)
  txt(ox - 70, oy - 150, [Change (%)], size: 9pt, angle: -90deg)
  let c1 = ((0.1, 0), (1, -6), (10, 17), (100, 20))
  let c2 = ((0.1, 0), (1, -15), (10, 6), (100, 10))
  let px(v) = ox + (calc.log(v, base: 10) + 2) * 237.5
  pl(c1.map(p => (px(p.at(0)), oy - p.at(1) * sy)), stroke: st(ink, 1.4pt))
  for p in c1 { circle(px(p.at(0)), oy - p.at(1) * sy, 5.5, fill: rgb("#222222"), stroke: st(ink, 1.0pt)) }
  pl(c2.map(p => (px(p.at(0)), oy - p.at(1) * sy)), stroke: st(ink, 1.4pt, dash: (4pt, 3pt)))
  for p in c2 { circle(px(p.at(0)), oy - p.at(1) * sy, 5.5, fill: white, stroke: st(ink, 1.0pt)) }
})
