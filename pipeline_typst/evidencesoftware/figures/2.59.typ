// 图 2.59 —— 不同操作数族下的错误率（加拿大人 vs 中文）
// 原图：figures/2.59.png（734×751）
// 说明：横轴为操作数族 0—9，纵轴为错误率（%）；红=加拿大人，青=中文；
// 各数据点以“+”标出。
#import "hug13_kit.typ": *

#fig(734, 751, wcm: 10.5, (u, P) => {
  let grnc = rgb("#00ffff")
  let X(v) = 115 + v * 58
  let Y(v) = 642 - v * 86
  let can = ((0, 0.75), (1, 0.2), (2, 0.2), (3, 1.68), (4, 4.5), (5, 1.5), (6, 4.68), (7, 4.9), (8, 7.0), (9, 7.0))
  let chn = ((0, 0.9), (1, 0.55), (2, 0.55), (3, 0.5), (4, 1.38), (5, 0.55), (6, 2.35), (7, 1.38), (8, 0.55), (9, 1.18))
  for (d, col) in ((can, red), (chn, grnc)) {
    line(u, d.map(p => (X(p.at(0)), Y(p.at(1)))), color: col, w: 1.8pt)
    for p in d {
      mark(u, "plus", X(p.at(0)), Y(p.at(1)), s: 8, color: col, w: 2.0pt)
    }
  }
  line(u, ((93, 35), (93, 642)), color: ink, w: 1.5pt)
  line(u, ((93, 642), (640, 642)), color: ink, w: 1.5pt)
  for v in (0, 2, 4, 6, 8) {
    line(u, ((X(v), 642), (X(v), 634)), color: ink, w: 1.3pt)
    txt(u, X(v), 670, str(v), size: 8.5pt)
  }
  for v in (0, 1, 2, 3, 4, 5, 6, 7) {
    line(u, ((93, Y(v)), (101, Y(v))), color: ink, w: 1.3pt)
    txt(u, 80, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 390, 718, [操作数族], size: 11pt)
  txt(u, 45, 360, [错误率（%）], size: 9.75pt, rot: -90deg)
  // 图例
  swatch(u, 125, 58, 25, fill: red, color: ink, w: 1.8pt)
  txt(u, 180, 75, [加拿大人], size: 11pt, anchor: "west")
  swatch(u, 125, 100, 25, fill: grnc, color: ink, w: 1.8pt)
  txt(u, 180, 117, [中文], size: 11pt, anchor: "west")
})
