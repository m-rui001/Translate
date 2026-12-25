// ============================================================
// 图 20-1 的公式下沿残片（原图裁切所得 615×80 像素）
// 原式被从上截断，仅剩积分号下沿与两个下括号及标注 "light"、
// "BRDF and cosine"。坐标沿用原图像素。
// ============================================================
#set page(width: 615pt, height: 80pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 下括号：水平线 + 中间向下的小尖
#let underbrace(x0, x1, y) = {
  let xm = (x0 + x1) / 2
  draw.line(P(x0, y), P(xm - 10, y), stroke: 1.4pt + black)
  draw.line(P(xm - 10, y), P(xm, y + 8), stroke: 1.4pt + black)
  draw.line(P(xm, y + 8), P(xm + 10, y), stroke: 1.4pt + black)
  draw.line(P(xm + 10, y), P(x1, y), stroke: 1.4pt + black)
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(615, 80), fill: white, stroke: none)
  // 被截断的公式上沿（保留若干残留笔画）
  draw.line(P(90, 2), P(415, 2), stroke: 2pt + black)
  draw.line(P(430, 2), P(590, 2), stroke: 2pt + black)
  // 积分号下沿
  draw.content(P(22, 22), anchor: "center", text(size: 38pt)[$integral$])
  // 两个下括号
  underbrace(48, 278, 22)
  underbrace(300, 596, 22)
  draw.content(P(163, 52), anchor: "center", text(size: 22pt)[light])
  draw.content(P(448, 52), anchor: "center", text(size: 22pt)[BRDF and cosine])
})
