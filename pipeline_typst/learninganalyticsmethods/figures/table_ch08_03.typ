// 原图：tables/ch08_03.png（937×211px）。表 3：原始数据尺度下 K=4 的 K 均值解的质心。
#import "_hug_l3_tab.typ": tab
#set page(width: 337.32pt, height: 75.96pt, margin: 0pt, fill: white)
#place(top + left, dx: 1pt, dy: 1pt, tab(
  fs: 7.9pt,
  cols: (0.95fr, 1.0fr, 1.45fr, 1.45fr, 0.85fr, 1.6fr, 1.05fr, 2.05fr),
  align: (right + horizon, right + horizon, right + horizon, right + horizon, right + horizon, right + horizon, right + horizon, right + horizon),
  head: ([InDegree], [OutDegree], [Closeness\_total], [Betweenness], [Eigen], [Diffusion.degree], [Coreness], [Cross\_clique\_connectivity]),
  rows: (
    ([1.1024], [1.7480], [0.0008], [20.7010], [0.0071], [144.1732], [2.6378], [4.6850]),
    ([15.3684], [14.8421], [0.0010], [849.9328], [0.0996], [1370.1053], [16.1053], [157.5789]),
    ([33.6250], [47.3750], [0.0011], [1816.6608], [0.3492], [2212.1250], [26.2500], [703.6250]),
    ([1.9919], [3.7206], [0.0010], [100.8842], [0.0308], [751.5061], [4.6437], [13.0526]),
  ),
))
