#import "../_vec_common.typ": *
// countblue 直方图（紫色柱，ggplot 风格）
#fig(960, 640, 11.5 / 960, P => {
  gpanel(P, 100, 30, 930, 540, xg: (130, 220, 330, 440, 550, 660, 770, 880), yg: (55, 165, 285, 405, 515))
  let vals = (0.03, 0.08, 0.2, 0.45, 0.75, 0.93, 0.99, 0.86, 0.66, 0.37, 0.22, 0.12, 0.06, 0.02, 0.01)
  for (i, v) in vals.enumerate() {
    let xa = 135 + i * 52
    draw.rect(P(xa, 520), P(xa + 46, 520 - v * 470), fill: rgb("#9b30d0"), stroke: none)
  }
  t(P, 520, 595, [countblue], size: 10pt, anchor: "center")
  t(P, 35, 290, [计数], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((150, [0]), (330, [5]), (550, [10]), (770, [15])) { t(P, x, 565, s, size: 8pt, anchor: "center") }
  for (y, s) in ((520, [0]), (410, [1000]), (290, [2000]), (170, [3000])) { t(P, 90, y, s, size: 8pt, anchor: "end") }
})
