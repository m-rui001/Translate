// =====================================================================
// 图 32.1  星形与盒形模板
// 原图：pipeline_typst/parallelprogramming/figures/starbox.png（5547×3160 px）
// 左：Star stencil（4 邻点 + 中心）；右：Box stencil（8 邻点 + 中心）。
// =====================================================================
#import "../figkit.typ": *

#let W = 13
#let u = W / 1000
#let H = 570 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.89pt, lang: "en")

// 端点小方框标记（黑框 + 中心小块）
#let mark(x, y) = {
  rc(P(x - 11, y - 11), P(x + 11, y + 11), fill: white, stroke: 1.77pt + ink)
  rc(P(x - 3, y - 3), P(x + 3, y + 3), fill: ink, stroke: none)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 570), fill: white, stroke: none)

  // 标题
  tx(P(200, 45), "星形模板", size: 11.78pt)
  tx(P(620, 45), "盒式模板", size: 11.78pt)

  // ---------- Star stencil ----------
  let sx = 170
  let sy = 310
  for (dx, dy) in ((0, -195), (0, 195), (-155, 0), (155, 0)) {
    ln(P(sx, sy), P(sx + dx, sy + dy), thick: 2.36pt)
    mark(sx + dx, sy + dy)
  }

  // ---------- Box stencil ----------
  let bx = 555
  let by = 310
  // 8 条辐射线到远端点
  for (dx, dy) in ((0, -195), (0, 195), (-130, 0), (130, 0), (-100, -155), (100, -155), (-100, 155), (100, 155)) {
    ln(P(bx, by), P(bx + dx, by + dy), thick: 2.36pt)
    mark(bx + dx, by + dy)
  }
  // 轴上的中间标记
  for (dx, dy) in ((0, -78), (0, 78), (-58, 0), (58, 0)) {
    // 小方框（中间断口）
    rc(P(bx + dx - 9, by + dy - 9), P(bx + dx + 9, by + dy + 9), fill: white, stroke: 1.77pt + ink)
  }
})
