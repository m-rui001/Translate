// 原图：tables/ch08_04.png（936×179px）。表 4：K=3 欧氏 K-中心点解的中心点及观测索引。
#import "_hug_l3_tab.typ": tab
#set page(width: 336.96pt, height: 64.44pt, margin: 0pt, fill: white)
#place(top + left, dx: 1pt, dy: 1pt, tab(
  fs: 7.9pt,
  cols: (0.8fr, 0.95fr, 1.0fr, 1.45fr, 1.4fr, 0.85fr, 1.55fr, 1.0fr, 2.0fr),
  align: center + horizon,
  head: ([name], [InDegree], [OutDegree], [Closeness\_total], [Betweenness], [Eigen], [Diffusion.degree], [Coreness], [Cross\_clique\_connectivity]),
  rows: (
    ([88], [16], [14], [0.0011], [675.5726], [0.1096], [1415], [18], [157]),
    ([272], [1], [1], [0.0007], [0.0000], [0.0047], [41], [2], [2]),
    ([45], [1], [2], [0.0010], [29.4645], [0.0194], [684], [3], [5]),
  ),
))
