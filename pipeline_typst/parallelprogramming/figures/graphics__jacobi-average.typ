// =====================================================================
// 图 4.x  Jacobi 平均的相邻网格数据交换
// 原图：pipeline_typst/parallelprogramming/figures/graphics__jacobi-average.png（3954×2969 px）
// 4×4 网格；中间灰色方块跨越网格线（代表一个 halo 区域/中心子块），
// 上、下、左、右各有两个细箭头指向灰块内部，表示从相邻网格单元取数据。
// =====================================================================
#import "../figkit.typ": *

#let W = 12
#let u = W / 3954
#let H = 2969 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(3954, 2969), fill: white, stroke: none)

  // 4×4 网格（黑线）
  for x in (0, 977, 1957, 2938, 3920) {
    ln(P(x, 0), P(x, 2960), thick: 4pt, fill: ink)
  }
  for y in (10, 990, 1977, 2945) {
    ln(P(0, y), P(3940, y), thick: 4pt, fill: ink)
  }

  // 中央灰色方块（跨越网格线，表示 ghost / 中心子块）
  rc(P(1767, 787), P(3143, 2162), fill: rgb("#e7e7e7"), stroke: none)

  // 上、下各两个箭头指向灰块
  for x in (2274, 2653) {
    ln(P(x, 878), P(x, 1150), thick: 2pt, arrow: true, scale: 0.6)
    ln(P(x, 2155), P(x, 1866), thick: 2pt, arrow: true, scale: 0.6)
  }
  // 左、右各两个箭头指向灰块
  for y in (1277, 1660) {
    ln(P(1842, y), P(2088, y), thick: 2pt, arrow: true, scale: 0.6)
    ln(P(3068, y), P(2823, y), thick: 2pt, arrow: true, scale: 0.6)
  }
})
