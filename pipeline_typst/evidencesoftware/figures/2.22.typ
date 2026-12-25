// 图 2.22 —— 负性与正向条件下平均反应时间随条目数量变化
// 原图：figures/2.22.png（750×740）
// 说明：红色“+”折线为负性条件，青色“+”折线为正向条件；右下为图例。
#import "hug13_kit.typ": *

#fig(750, 740, wcm: 12.0, (u, P) => {
  let X = lin(0.65, 6.5, 138, 690)
  let Y = lin(396, 604, 642, 18)
  let neg = ((1, 456), (2, 465), (3, 503), (4, 527), (5, 592), (6, 627))
  let pos = ((1, 406), (2, 478), (3, 487), (4, 542), (5, 580), (6, 611))
  line(u, neg.map(p => (X(p.at(0)), Y(p.at(1)))), color: red, w: 1.8pt)
  line(u, pos.map(p => (X(p.at(0)), Y(p.at(1)))), color: cyan, w: 1.8pt)
  marks(u, neg, X, Y, kind: "plus", s: 8, color: red, w: 2.0pt)
  marks(u, pos, X, Y, kind: "plus", s: 8, color: cyan, w: 2.0pt)

  xaxis(u, 138, 646, 642, X, ticks: (1, 2, 3, 4, 5, 6), fs: 8.5pt, tick: 9)
  yaxis(u, 138, 18, 642, Y, ticks: (400, 450, 500, 550, 600), fs: 21pt, tick: 9)
  txt(u, 400, 706, [条目数量], size: 11pt)
  txt(u, 48, 330, [平均反应时间（毫秒）], size: 9.75pt, rot: -90deg)

  // 右下图例
  swatch(u, 550, 558, 30, fill: red, color: ink, w: 1.8pt)
  txt(u, 650, 578, [负], size: 9.75pt)
  swatch(u, 550, 606, 30, fill: cyan, color: ink, w: 1.8pt)
  txt(u, 650, 626, [正向], size: 9.75pt)
})
