// 图 3.39 —— 价格与转化率（端点标有估计值）
// 原图：figures/3.39.png（731×754）
#import "hug13_kit.typ": *

#fig(731, 754, wcm: 10.0, (u, P) => {
  let X(v) = 140 + (v - 1) * 82
  let Y(v) = 650 - (v - 1.8) * 130
  let bars = ((1, 1.99, 3.00), (2, 2.25, 5.20), (3, 2.10, 3.28), (4, 2.40, 3.19), (5, 3.82, 4.70), (6, 1.75, 1.82))
  for b in bars {
    let x = X(b.at(0))
    line(u, ((x, Y(b.at(1))), (x, Y(b.at(2)))), color: cyan, w: 2.6pt)
    mark(u, "plus", x, Y(b.at(1)), s: 7, color: red, w: 2.0pt)
    mark(u, "plus", x, Y(b.at(2)), s: 7, color: red, w: 2.0pt)
    txt(u, x + 22, Y(b.at(2)) - 12, str(b.at(2)), size: 8.5pt, anchor: "west")
    txt(u, x + 22, Y(b.at(1)) + 14, str(b.at(1)), size: 8.5pt, anchor: "west")
  }
  line(u, ((140, 30), (140, 650)), color: ink, w: 1.8pt)
  line(u, ((140, 650), (640, 650)), color: ink, w: 1.8pt)
  for v in (1, 2, 3, 4, 5, 6) {
    line(u, ((X(v), 650), (X(v), 660)), color: ink, w: 1.3pt)
    txt(u, X(v), 688, str(v), size: 9.75pt)
  }
  for v in (2, 3, 4, 5) {
    line(u, ((140, Y(v)), (152, Y(v))), color: ink, w: 1.3pt)
    txt(u, 128, Y(v), str(v), size: 9.75pt, anchor: "east")
  }
  txt(u, 390, 722, [价格（美元）], size: 11pt)
  txt(u, 55, 345, [转化率（%）], size: 9.75pt, rot: -90deg)
})
