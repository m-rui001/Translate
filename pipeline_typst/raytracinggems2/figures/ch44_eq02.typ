// ============================================================
// 图 44-2：公式下沿残片（603×52 像素，仅显示积分号下半与符号）
// 原式被上边缘裁切；可辨 J_0、L、J_{4π} 的底部轮廓。
// ============================================================
#set page(width: 603pt, height: 52pt, margin: 0pt)
#set text(font: ("Cambria Math", "Times New Roman"), lang: "en", size: 34pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(603, 52), fill: white, stroke: none)
  // 被裁切的三个大符号下沿
  draw.content(P(30, 40), anchor: "west", text(size: 40pt)[$J_0$])
  draw.content(P(248, 40), anchor: "west", text(size: 40pt)[$L$])
  draw.content(P(470, 40), anchor: "west", text(size: 40pt)[$J_(4π)$])
  // 顶部残留的分数线/笔画
  draw.line(P(70, 2), P(160, 2), stroke: 1.4pt + black)
  draw.line(P(300, 2), P(430, 2), stroke: 1.4pt + black)
})
