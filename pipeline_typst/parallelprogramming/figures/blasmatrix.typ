// =====================================================================
// 图 6.4  列主序存储中矩阵的一行和一列的内存布局
// 原图：pipeline_typst/parallelprogramming/figures/blasmatrix.png（5007×3963 px）
// 6 列 × 8 行网格（LDA=7，前导维为 7）；灰色 3×3 子矩阵为一个处理器的局部块，
// N=3 为子矩阵宽，M=3 为高。
// =====================================================================
#import "../figkit.typ": *

#let W = 10
#let u = W / 1000
#let H = 791 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.4pt, lang: "en")

// 带两端空心三角的尺寸线（水平或垂直）
#let tri(x, y, dir) = {
  // dir: "up"/"down"/"left"/"right"
  let d = 12
  let pts = if dir == "up" { ((x, y - d), (x - d, y + d), (x + d, y + d)) } else if dir == "down" { ((x, y + d), (x - d, y - d), (x + d, y - d)) } else if dir == "left" { ((x - d, y), (x + d, y - d), (x + d, y + d)) } else { ((x + d, y), (x - d, y - d), (x - d, y + d)) }
  poly(pts.map(p => P(p.at(0), p.at(1))), area: white, fill: ink, thick: 1.1pt, close: true)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 791), fill: white, stroke: none)

  // 6 列 × 8 行网格
  let gx = 156
  let gy = 148
  let cw = 91.5
  let ch = 79.5
  // 灰色 3×3 局部块
  rc(P(gx + 2 * cw, gy + 1 * ch), P(gx + 5 * cw, gy + 4 * ch), fill: rgb("#b3b3b3"), stroke: none)
  for i in range(7) {
    ln(P(gx + i * cw, gy), P(gx + i * cw, gy + 8 * ch), thick: 1.32pt)
  }
  for j in range(9) {
    ln(P(gx, gy + j * ch), P(gx + 6 * cw, gy + j * ch), thick: 1.32pt)
  }

  // N=3：顶部水平尺寸线
  tx(P(470, 40), "N=3", size: 16.5pt)
  let yN = 95
  ln(P(gx + 2 * cw + 2, yN), P(gx + 5 * cw - 2, yN), thick: 2.2pt, arrow: true, start-arrow: true, scale: 0.65)

  // M=3：左侧垂直尺寸线
  tx(P(80, 190), "M=3", size: 16.5pt)
  let xM = 75
  ln(P(xM, gy + 1 * ch + 2), P(xM, gy + 4 * ch - 2), thick: 2.2pt, arrow: true, start-arrow: true, scale: 0.65)

  // LDA=7：右侧垂直尺寸线
  tx(P(900, 400), "LDA=7", size: 16.5pt)
  let xL = 788
  ln(P(xL, gy + 8), P(xL, gy + 8 * ch - 2), thick: 2.2pt, arrow: true, start-arrow: true, scale: 0.65)
})
