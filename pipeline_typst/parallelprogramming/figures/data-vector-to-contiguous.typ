// =====================================================================
// 图 6.3  以向量数据类型发送，并以预定义或连续方式接收
// 原图：pipeline_typst/parallelprogramming/figures/data-vector-to-contiguous.png（5263×2942 px）
// 上：发送方的带步长向量类型（3 块 × 4 元素）；下：接收方连续缓冲区（12 个元素）。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1000
#let H = 559 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Sans SC"), size: 8pt, lang: "en")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 559), fill: white, stroke: none)

  // ---------- 上方发送缓冲区 ----------
  rc(P(4, 105), P(996, 210), fill: white, stroke: 0.8pt + rgb("#444444"))
  for b in (5, 300, 600) {
    for i in range(4) {
      hatch-cell(P(b + i * 49.5, 107), P(b + (i + 1) * 49.5, 208))
    }
  }
  // 顶部 count 尺寸线与块号
  ln(P(5, 20), P(650, 20), thick: 0.8pt)
  ln(P(5, 8), P(5, 32), thick: 0.8pt)
  ln(P(650, 8), P(650, 32), thick: 0.8pt)
  rc(P(275, 4), P(380, 36), fill: white, stroke: none)
  tx(P(327, 20), "count", size: 15pt)
  tx(P(30, 66), "1", size: 15pt)
  tx(P(328, 66), "2", size: 15pt)
  tx(P(628, 66), "3", size: 15pt)

  // blklen 尺寸线
  ln(P(300, 265), P(500, 265), thick: 0.8pt, arrow: true, start-arrow: true, scale: 0.6)
  rc(P(350, 250), P(450, 280), fill: white, stroke: none)
  tx(P(400, 265), "blklen", size: 15pt)

  // 三条粗箭头：各块落入底部连续缓冲区起点
  ln(P(30, 212), P(30, 400), thick: 5pt, arrow: true, scale: 0.6)
  ln(P(325, 212), P(340, 400), thick: 5pt, arrow: true, scale: 0.6)
  ln(P(628, 212), P(655, 400), thick: 5pt, arrow: true, scale: 0.6)

  // ---------- 下方连续接收缓冲区 ----------
  rc(P(4, 415), P(996, 520), fill: white, stroke: 0.8pt + rgb("#444444"))
  for i in range(12) {
    hatch-cell(P(10 + i * 50, 417), P(10 + (i + 1) * 50, 518))
  }

  // 底部尺寸线 count * blklen
  ln(P(10, 545), P(605, 545), thick: 0.8pt, arrow: true, start-arrow: true, scale: 0.6)
  rc(P(175, 530), P(435, 559), fill: white, stroke: none)
  tx(P(305, 545), "count * blklen", size: 15pt)
})
