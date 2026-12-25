// 图 3.19 —— 人群规模与路人协助比例（查找 vs 停止中）
// 原图：figures/3.19.png（750×747）
#import "hug13_kit.typ": *

#fig(750, 747, wcm: 10.5, (u, P) => {
  let X(v) = 120 + v * 40
  let Y(v) = 640 - v * 5.8
  let cx = 120
  let cy(b) = 640 - b * 5.8
  // 查找（红）散点与曲线
  let red-sq = ((1,41),(2,57),(3,63),(5,79),(10,77),(15,87))
  for p in red-sq {
    mark(u, "square", X(p.at(0)), cy(p.at(1)), s: 7, color: red, w: 2.0pt)
  }
  line(u, ((X(1), cy(53)), (X(2), cy(59)), (X(3), cy(63)), (X(5), cy(69)), (X(10), cy(80)), (X(15), cy(88))), color: red, w: 1.8pt)
  // 停止中（青）散点与曲线
  let cyan-p = ((1,5),(2,12),(3,8),(5,16),(10,23),(15,39))
  for p in cyan-p {
    mark(u, "plus", X(p.at(0)), cy(p.at(1)), s: 7, color: cyan, w: 2.0pt)
  }
  line(u, ((X(1), cy(7)), (X(2), cy(9)), (X(3), cy(11)), (X(5), cy(16)), (X(10), cy(24)), (X(15), cy(39))), color: cyan, w: 1.8pt)
  // 坐标轴
  line(u, ((120, 20), (120, 645)), color: ink, w: 1.8pt)
  line(u, ((120, 645), (730, 645)), color: ink, w: 1.8pt)
  for v in (1, 2, 3, 5, 10, 15) {
    line(u, ((X(v), 645), (X(v), 655)), color: ink, w: 1.3pt)
    txt(u, X(v), 685, str(v), size: 9.33pt)
  }
  for v in (0, 20, 40, 60, 80, 100) {
    line(u, ((120, Y(v)), (132, Y(v))), color: ink, w: 1.3pt)
    txt(u, 108, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 420, 718, [人群规模], size: 11pt)
  txt(u, 48, 330, [路人（%）], size: 9.33pt, rot: -90deg)
  // 图例
  swatch(u, 440, 80, 24, fill: red, color: ink, w: 1.8pt)
  txt(u, 520, 98, [查找], size: 10.17pt, anchor: "west")
  swatch(u, 440, 135, 24, fill: cyan, color: ink, w: 1.8pt)
  txt(u, 520, 153, [停止中], size: 10.17pt, anchor: "west")
})
