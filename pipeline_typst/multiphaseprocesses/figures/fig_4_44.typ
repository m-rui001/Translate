// =====================================================================
// 图 4.44 —— 水平分隔细线
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_44.png（1176×38 px）
//
// 原图内容极简：仅有一条位于顶边（y = 0）的水平横线，
// 横跨 x = 241 ~ 769 px（约占总宽度的中间 45%），其余区域为空白。
// 此处按原图像素坐标与比例精确还原。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 18
#let u = W / 1176
#set page(width: W * 1cm, height: 38 * u * 1cm, margin: 0pt)

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

#canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(1176, 38), fill: white, stroke: none)
  // 顶部水平细线：原图 1 px 粗，位于 y = 0，横跨 x = 241 ~ 769
  draw.line(
    P(241, 0.6),
    P(769, 0.6),
    stroke: stroke(paint: black, thickness: 0.55pt),
  )
})
