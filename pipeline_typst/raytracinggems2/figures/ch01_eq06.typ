// ============================================================
// 公式 (1.5)：快门角定义
// 原图为 1342×60 像素的公式行，左侧正文、右侧编号 (1.5)。
// ============================================================
#set page(width: 1342pt, height: 60pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1342, 60), fill: white, stroke: none)
  // 公式主体（无衬线体，与原图一致）
  draw.content(P(20, 33), anchor: "west", scale(x: 78%, reflow: true, text(font: "Arial", size: 32pt)[shutter angle = shutter speed · frame rate · 360 degrees]))
  // 右侧公式编号
  draw.content(P(1330, 33), anchor: "east", text(font: "Arial", size: 32pt)[(1.5)])
})
