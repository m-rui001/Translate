// =====================================================================
// 图 33.1  DMPLEX 网格示例
// 原图：pipeline_typst/parallelprogramming/figures/dmplex4x4.png（638×688 px）
// 4×4 红色单元网格，每个单元按棋盘式方向切分为三角形，构成非结构网格。
// =====================================================================
#import "../figkit.typ": *

#let W = 10
#let u = W / 638
#let H = 688 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.42pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(638, 688), fill: white, stroke: none)

  // 窗口标题栏
  rc(P(2, 2), P(636, 686), fill: rgb("#f0f0f0"), stroke: 0.55pt + rgb("#999999"))
  rc(P(2, 2), P(636, 44), fill: rgb("#e8e8e8"), stroke: 0.55pt + rgb("#999999"))
  tx(P(318, 23), "Mesh", size: 5.52pt)
  // 窗口按钮
  for (i, s) in ("□", "−", "▲").enumerate() {
    tx(P(540 + i * 28, 23), s, size: 4.42pt, fill: rgb("#666666"))
  }
  tx(P(618, 23), "✕", size: 4.42pt, fill: rgb("#666666"))

  // 4×4 红色网格
  let x0 = 10
  let y0 = 50
  let cw = 154
  let ch = 154
  for r in range(4) {
    for c in range(4) {
      let ax = x0 + c * cw
      let ay = y0 + r * ch
      rc(P(ax, ay), P(ax + cw, ay + ch), fill: rgb("#ff0000"), stroke: 0.77pt + ink)
      if calc.rem(r + c, 2) == 0 {
        ln(P(ax, ay), P(ax + cw, ay + ch), thick: 0.66pt)
      } else {
        ln(P(ax + cw, ay), P(ax, ay + ch), thick: 0.66pt)
      }
    }
  }
  // 网格外框
  rc(P(x0, y0), P(x0 + 4 * cw, y0 + 4 * ch), fill: none, stroke: 0.99pt + ink)
  // 底部滚动条
  rc(P(10, 672), P(628, 684), fill: rgb("#e0e0e0"), stroke: 0.44pt + rgb("#aaaaaa"))
})
