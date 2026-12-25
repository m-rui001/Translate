// 原图：figures/ch18_06.png（892×1024px）。SecondGame：上图为 ENA 散点、均值点与置信区间（蓝色虚线箱）；
// 下图为 SecondGame 平均网络及其点（蓝色圆点聚集在 Data 附近）。原图 18_07 与此完全相同。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 892
#let H = 1024
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 1024 / 892 * 1cm, margin: 0pt, fill: white)

// 上图 SecondGame 个体点（按原图提取，另补足密集区小点）
#let pts = (
  (748,57),(722,59),(776,121),(877,178),(663,183),(675,194),(853,204),(786,211),(600,228),
  (782,240),(842,244),(329,252),(822,271),(842,283),(823,306),(817,313),(863,319),(796,324),
  (728,354),(785,383),(700,300),(710,310),(720,318),(735,322),(745,330),(760,300),(770,310),
  (777,318),(688,330),(792,290),(800,300),(812,338),(806,350),(760,340),(690,346),(778,360),
  (815,368),(840,360),(870,290),
)

#context canvas({
  BG(P, W, H)
  ena-title(P, W, H, "points (dots), mean point (square), and confidence interval (box)", y: 18, font-px: 12.8)
  ena-axes(P, 642, 240, 300, 884, 30, 405)
  ena-points(P, u, W, pts, color: rgb("#2a3ac8"), r: 3.8)
  // 置信区间虚线箱与均值方块
  draw.rect(P(720, 330), P(850, 282), fill: none, stroke: (paint: rgb("#3040c0"), thickness: 1.1pt, dash: "dashed"))
  draw.rect(P(778, 312), P(788, 302), fill: rgb("#2a3ac8"), stroke: none)

  ena-title(P, W, H, "SecondGame mean network and its points", y: 480, font-px: 13.5)
  ena-axes(P, 422, 762, 7, 838, 500, 1016)
  ena-net(P, u, 422, 762, 1.18, W, (
    ("TC", "DR", 0.20), ("TC", "Data", 0.15), ("TC", "Perf", 0.85), ("DR", "Data", 0.88),
    ("DR", "Collab", 0.18), ("DR", "Client", 0.08), ("Data", "Perf", 0.16),
  ), color: rgb("#3a3fc8"), max-w: 6.0, faint: 0.05, node-r: 4.6, core: rgb("#a8b0f0"))
  // 聚集在 Data 附近的蓝色个体点
  let cluster = ((410,760),(418,766),(424,762),(414,774),(422,780),(430,772),(404,768),(432,762),(420,754),(426,786),(412,782),(418,750),(436,778),(408,778),(428,756),(434,768),(416,788),(422,770),(402,776),(430,784))
  for pt in cluster {
    draw.circle(P(pt.at(0), pt.at(1)), radius: 3.8 * u * 1cm, fill: rgb("#2a3ac8"), stroke: none)
  }
})
