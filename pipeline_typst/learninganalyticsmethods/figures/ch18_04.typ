// 原图：figures/ch18_04.png（837×908px）。FirstGame：上图为 ENA 散点、均值点（方块）与置信区间（虚线箱）；
// 下图为 FirstGame 平均网络及其点（红色圆点聚集在 Data 节点附近）。原图 18_05 与此完全相同。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *
#import "_la18_ena.typ": *

#let W = 837
#let H = 908
#let u = 14.0 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 14cm, height: 14 * 908 / 837 * 1cm, margin: 0pt, fill: white)

// 上图 48 个 FirstGame ENA 个体的像素坐标（按原图提取）
#let pts = (
  (588,53),(582,66),(544,126),(578,134),(650,134),(390,138),(622,138),(550,142),(500,144),
  (668,154),(760,158),(572,168),(702,168),(730,172),(525,174),(641,174),(532,176),(650,180),
  (694,180),(444,196),(500,205),(552,216),(568,216),(678,218),(556,226),(589,232),(779,234),
  (566,238),(464,246),(548,256),(477,258),(561,261),(734,264),(504,284),(536,284),(490,288),
  (688,296),(374,300),(626,302),(608,306),(416,308),(644,318),(576,320),(611,323),(336,344),
  (609,350),(362,364),(541,389),
)

#context canvas({
  BG(P, W, H)
  // 上图：标题与坐标轴
  ena-title(P, W, H, "points (dots), mean point (square), and confidence interval (box)", y: 18, font-px: 12.5)
  ena-axes(P, 588, 232, 323, 829, 30, 392)
  ena-points(P, u, W, pts, color: rgb("#e03a3a"), r: 3.8)
  // 置信区间虚线箱与均值方块
  draw.rect(P(548, 258), P(630, 207), fill: none, stroke: (paint: rgb("#d02090"), thickness: 1.1pt, dash: "dashed"))
  draw.rect(P(583, 238), P(593, 228), fill: rgb("#c82828"), stroke: none)

  // 下图：平均网络及其点
  ena-title(P, W, H, "FirstGame mean network and its points", y: 480, font-px: 13.5)
  ena-axes(P, 368, 680, 7, 729, 495, 900)
  ena-net(P, u, 368, 680, 1.16, W, (
    ("TC", "DR", 0.90), ("TC", "Perf", 1.0), ("TC", "Data", 0.35), ("DR", "Data", 0.85),
    ("DR", "Perf", 0.70), ("Data", "Perf", 0.55), ("DR", "Client", 0.15), ("TC", "Client", 0.10),
  ), color: rgb("#e04040"), max-w: 6.0, faint: 0.05, node-r: 4.6)
  // 聚集在 Data 附近的红色个体点
  let cluster = ((348,670),(356,676),(362,672),(352,684),(360,690),(368,682),(342,678),(370,672),(358,664),(364,696),(350,692),(356,660),(374,688),(346,688),(366,666),(372,678),(354,698),(360,680),(340,686),(368,694))
  for pt in cluster {
    draw.circle(P(pt.at(0), pt.at(1)), radius: 3.8 * u * 1cm, fill: rgb("#d62728"), stroke: none)
  }
})
