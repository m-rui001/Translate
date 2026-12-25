// =====================================================================
// 图 4.3  BALD 与 Batch BALD 在 MNIST 子集上的选样示意
// 原图：fig_4_3.png（427×225 px）。3×3 黑底手写数字网格：
// 第 1 行（4）、第 3 列（4,0,5）被蓝色框选中。数字用衬线字体近似手写体。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 9
#let u = W / 427
#let H = 225
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Serif", "Times New Roman"), size: 9pt)

#canvas({
  draw.rect(P(0, 0), P(427, 225), fill: white, stroke: none)
  // 网格：3 列 × 3 行，覆盖 x 105–368，y 4–220
  let gx = (105, 193, 281, 369)
  let gy = (4, 76, 148, 220)
  let digits = ((4, 4, 4), (0, 0, 0), (5, 5, 5))
  for r in range(3) {
    for c in range(3) {
      draw.rect(P(gx.at(c), gy.at(r)), P(gx.at(c + 1), gy.at(r + 1)), fill: black, stroke: none)
      // 手写数字（白色、略倾斜以接近手写感）
      draw.content(
        P((gx.at(c) + gx.at(c + 1)) / 2, (gy.at(r) + gy.at(r + 1)) / 2),
        text(size: 24pt, fill: white, font: ("DejaVu Serif", "Times New Roman"))[#digits.at(r).at(c)],
        anchor: "center",
      )
    }
  }
  // 蓝色高亮框：第一行 + 第三列
  let blue = rgb("#4a86c5")
  draw.rect(P(gx.at(0), gy.at(0)), P(gx.at(3), gy.at(1)), fill: none, stroke: 2pt + blue)
  draw.rect(P(gx.at(2), gy.at(0)), P(gx.at(3), gy.at(3)), fill: none, stroke: 2pt + blue)
  // 左侧标签 BALD
  draw.rect(P(28, 28), P(102, 68), fill: rgb("#6d8fc0"), stroke: none, radius: 5pt)
  draw.content(P(65, 48), text(size: 9pt, fill: white)[BALD], anchor: "center")
  // 右下标签 Batch BALD
  draw.rect(P(332, 162), P(422, 206), fill: rgb("#6d8fc0"), stroke: none, radius: 5pt)
  draw.content(P(377, 176), text(size: 9pt, fill: white)[批次], anchor: "center")
  draw.content(P(377, 192), text(size: 9pt, fill: white)[BALD], anchor: "center")
})
