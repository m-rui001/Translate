// 图 2.40 —— 已出版书籍数量随经过时间（月）的增长
// 原图：figures/2.40.png（751×733）
// 说明：红色与青色两条几乎重合的直线，观测点为“+”标记。
#import "hug13_kit.typ": *

#fig(751, 733, wcm: 12.0, (u, P) => {
  let X = lin(80, 520, 120, 740)
  let Y = lin(237, 500, 635, 15)
  let obs = ((100, 232), (200, 349), (300, 420), (400, 464), (500, 504))
  // 两条拟合线
  line(u, ((X(100), Y(240)), (X(500), Y(516))), color: red, w: 1.8pt)
  line(u, ((X(100), Y(232)), (X(500), Y(503))), color: cyan, w: 1.8pt)
  marks(u, obs, X, Y, kind: "plus", s: 8, color: rgb("#b04030"), w: 1.8pt)
  // 左侧残留的蓝色页码/标注
  txt(u, 60, 190, [1], size: 8.5pt, color: blue, anchor: "west")

  xaxis(u, 120, 730, 635, X, ticks: (100, 200, 300, 400, 500), fs: 9.75pt, tick: 10)
  yaxis(u, 132, 15, 635, Y, ticks: (250, 300, 350, 400, 450, 500), fs: 22pt, tick: 10)
  txt(u, 440, 700, [经过时间（月）], size: 11pt)
  txt(u, 50, 330, [已出版书籍], size: 11pt, rot: -90deg)
})
