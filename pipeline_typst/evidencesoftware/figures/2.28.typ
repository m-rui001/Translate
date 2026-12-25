// 图 2.28 —— 两种、三种、四种颜色条件下的序列长度与正确比例
// 原图：figures/2.28.png（747×762）
// 说明：红色为两种颜色，绿色为三种颜色，蓝色为四种颜色；空心方块图例位于右上。
#import "hug13_kit.typ": *

#fig(747, 762, wcm: 12.0, (u, P) => {
  let X = lin(1.0, 10.3, 96, 700)
  let Y = lin(0, 1.02, 672, 50)
  let two = ((2, 0.965), (3, 0.955), (4, 0.93), (5, 0.84), (6, 0.73), (7, 0.63), (8, 0.47), (9, 0.36), (10, 0.27))
  let three = ((2, 0.97), (3, 0.96), (4, 0.90), (5, 0.82), (6, 0.62), (7, 0.45), (8, 0.29), (9, 0.18), (10, 0.09))
  let four = ((2, 0.975), (3, 0.955), (4, 0.895), (5, 0.79), (6, 0.57), (7, 0.39), (8, 0.20), (9, 0.09), (10, 0.04))
  // 拟合曲线（按原图平滑走势）
  let smooth = (d, col) => {
    line(u, d.map(p => (X(p.at(0)), Y(p.at(1)))), color: col, w: 1.6pt)
    marks(u, d, X, Y, kind: "plus", s: 8, color: col, w: 2.0pt)
  }
  smooth(two, rgb("#ff1010"))
  smooth(three, rgb("#00ff00"))
  smooth(four, rgb("#0000ff"))

  xaxis(u, 96, 700, 672, X, ticks: (2, 4, 6, 8, 10), fs: 8.5pt, tick: 9)
  yaxis(u, 96, 50, 672, Y, ticks: (0, 0.2, 0.4, 0.6, 0.8, 1.0),
    labels: ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0"), fs: 21pt, tick: 9)
  txt(u, 390, 720, [序列长度], size: 11pt, anchor: "west")
  txt(u, 45, 360, [正确比例], size: 11pt, rot: -90deg)

  // 右上图例（实心方块 + 黑框）
  let lg = (("两种颜色", rgb("#ff1010")), ("三种颜色", rgb("#00ff00")), ("四种颜色", rgb("#0000ff")))
  for i in range(lg.len()) {
    let yy = 55 + i * 38
    swatch(u, 490, yy, 26, fill: lg.at(i).at(1), color: ink, w: 2.0pt)
    txt(u, 545, yy + 14, lg.at(i).at(0), size: 8.5pt, anchor: "west")
  }
})
