// 原图：tables/ch08_06.png（1435×183px）。表 6：K=3 欧氏 K-中心点解的中心点，附簇大小与经验变量。
#import "_hug_l3_tab.typ": tab
#set page(width: 516.60pt, height: 65.88pt, margin: 0pt, fill: white)
#place(top + left, dx: 1pt, dy: 1pt)[
  #set text(font: "Times New Roman", size: 9.2pt)
  and the corresponding values of the experience variable (which was not directly used by the clustering algorithm)
]
#place(top + left, dx: 1pt, dy: 17pt, tab(
  fs: 7.8pt,
  cols: (0.9fr, 1.0fr, 1.45fr, 1.4fr, 0.8fr, 1.5fr, 0.95fr, 1.9fr, 0.6fr, 1.0fr),
  align: center + horizon,
  head: ([InDegree], [OutDegree], [Closeness\_total], [Betweenness], [Eigen], [Diffusion.degree], [Coreness], [Cross\_clique\_connectivity], [size], [experience]),
  rows: (
    ([16], [14], [0.0011], [675.5726], [0.1096], [1415], [18], [157], [67], [1]),
    ([1], [1], [0.0007], [0.0000], [0.0047], [41], [2], [2], [122], [3]),
    ([1], [2], [0.0010], [29.4645], [0.0194], [684], [3], [5], [250], [2]),
  ),
))
