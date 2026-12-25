// =====================================================================
// 图 17.3 —— 各年代寄生虫学发表文献数量（Number of publications）
// 原图：figures/fig17_3.png（1675 × 922 px）
//   · 纵轴：Number of publications（0–90，每 10 一标）；
//   · 横轴：7 个年代组 <1960、1960's、1970's、1980's、1990's、2000's、2010's；
//   · 每根柱为堆叠柱：下段白色 = Parasitological（寄生虫学专门期刊），
//     上段蓝色 = Multidisciplinary（综合性/多学科期刊）；
//   · 底部图例给出两种填充含义。
// 柱的上下界按原图像素量取（基线 y = 745，每 10 篇 ≈ 80.5 px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1675
#let H = 922
#let u = 14.0 / W
#let S(x) = x * u * 1cm
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(36), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(36), fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 坐标轴 =====================
  draw.line(P(140, 12), P(140, 746), stroke: (paint: black, thickness: S(5)))
  draw.line(P(140, 746), P(1668, 746), stroke: (paint: black, thickness: S(5)))
  // 纵轴刻度（0→745，90→20.5，约 8.05 px/篇）
  for v in range(0, 91, step: 10) {
    let y = 738 - v * 8.03
    draw.line(P(140, y), P(122, y), stroke: (paint: black, thickness: S(4)))
    T(112, y, str(v), size: S(36), anchor: "east", weight: "bold")
  }
  T(34, 378, [发文数量], size: S(42), ang: -90deg, weight: "bold")

  // ===================== 堆叠柱 =====================
  // (x0, x1, 蓝色上界, 蓝/白分界)
  let bars = (
    (228, 316, 655, 676), (450, 537, 600, 613), (668, 760, 498, 500),
    (893, 982, 142, 181), (1115, 1204, 181, 200), (1337, 1426, 77, 124),
    (1560, 1648, 127, 186),
  )
  let labels = ("<1960", "1960's", "1970's", "1980's", "1990's", "2000's", "2010's")
  for i in range(0, bars.len()) {
    let b = bars.at(i)
    let x0 = b.at(0); let x1 = b.at(1); let top = b.at(2); let mid = b.at(3)
    draw.rect(P(x0, mid), P(x1, 746), fill: white, stroke: none)
    draw.rect(P(x0, top), P(x1, mid), fill: rgb("#3d5a86"), stroke: none)
    // 外轮廓与蓝白分界线
    draw.rect(P(x0, top), P(x1, 746), fill: none, stroke: (paint: black, thickness: S(5)))
    draw.line(P(x0, mid), P(x1, mid), stroke: (paint: black, thickness: S(4)))
    T((x0 + x1) / 2, 784, labels.at(i), size: S(38), weight: "bold")
  }

  // ===================== 图例 =====================
  let ly = 892
  draw.rect(P(450, 865), P(522, 918), fill: white, stroke: (paint: black, thickness: S(5)))
  T(540, 891, [寄生虫学], size: S(42), anchor: "west", weight: "bold")
  draw.rect(P(946, 865), P(996, 918), fill: rgb("#3d5a86"), stroke: (paint: black, thickness: S(5)))
  T(1018, 891, [多学科], size: S(42), anchor: "west", weight: "bold")
})
