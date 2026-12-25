// 图 2.66 —— 受试者估计与正确比例（困难/容易/完美自知）
// 原图：figures/2.66.png（1224×742）
// 说明：蓝线为“容易”条件、红线为“困难”条件、绿线为“完美自知”（y=x）。
#import "hug13_kit.typ": *

#fig(1224, 742, wcm: 12.0, (u, P) => {
  let X(v) = 650 + (v - 0.5) * 1050
  let Y(v) = 525 - (v - 0.5) * 960
  // 完美自知对角线
  line(u, ((X(0.5), Y(0.5)), (X(1.0), Y(1.0))), color: rgb("#00e000"), w: 2.0pt)
  let hard = ((0.5, 0.48), (0.6, 0.59), (0.7, 0.57), (0.8, 0.64), (0.9, 0.64), (1.0, 0.79))
  let easy = ((0.5, 0.60), (0.6, 0.70), (0.7, 0.77), (0.8, 0.81), (0.9, 0.86), (1.0, 0.94))
  for (d, col) in ((hard, red), (easy, blue)) {
    line(u, d.map(p => (X(p.at(0)), Y(p.at(1)))), color: col, w: 2.0pt)
    for p in d {
      mark(u, "plus", X(p.at(0)), Y(p.at(1)), s: 11, color: col, w: 2.6pt)
    }
  }
  // 坐标轴
  line(u, ((615, 20), (615, 650)), color: ink, w: 1.8pt)
  line(u, ((615, 650), (1195, 650)), color: ink, w: 1.8pt)
  for v in (0.5, 0.6, 0.7, 0.8, 0.9, 1.0) {
    line(u, ((X(v), 650), (X(v), 640)), color: ink, w: 1.5pt)
    txt(u, X(v), 672, str(v), size: 8.5pt)
  }
  for v in (0.5, 0.6, 0.7, 0.8, 0.9, 1.0) {
    line(u, ((615, Y(v)), (628, Y(v))), color: ink, w: 1.5pt)
    txt(u, 602, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 900, 712, [受试者估计], size: 11pt)
  txt(u, 518, 360, [正确比例], size: 11pt, rot: -90deg)
  // 图例
  swatch(u, 665, 45, 28, fill: red, color: ink, w: 2.0pt)
  txt(u, 730, 66, [困难], size: 11pt, anchor: "west")
  swatch(u, 665, 100, 28, fill: rgb("#00e000"), color: ink, w: 2.0pt)
  txt(u, 730, 121, [容易], size: 11pt, anchor: "west")
  swatch(u, 665, 155, 28, fill: blue, color: ink, w: 2.0pt)
  txt(u, 730, 176, [容易], size: 11pt, anchor: "west")
  txt(u, 810, 135, [完美自知], size: 11pt)
})
