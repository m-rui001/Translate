// ============================================================
// 图 46-8：透明物体光栅化与光线追踪混合流程（849×123 像素）
// G-buffer depth → 透明物主光线/反射追踪 → 着色并写深度与辐亮度 →
// 光栅化透明物；底部绿色分隔线。
// ============================================================
#set page(width: 849pt, height: 123pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(200, 200, 200)
#let green = rgb(145, 195, 40)
#let box(x0, x1, fill, body) = {
  draw.rect(P(x0, 16), P(x1, 62), fill: fill, stroke: 1.4pt + black, radius: 7pt)
  draw.content(P((x0 + x1) / 2, 39), anchor: "center", text(size: 12.5pt, body))
}
#let arr(x0, x1) = {
  draw.line(P(x0, 39), P(x1, 39), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
}
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 123), fill: white, stroke: none)
  box(18, 127, gray, [G-buffer 深度])
  box(138, 434, green, [对透明物体追踪主光线\ 若命中，则追踪递归反射光线。])
  box(444, 676, green, [对命中点着色。\ 存储深度与辐射度。])
  box(686, 830, gray, [光栅化透明物体。])
  arr(127, 138)
  arr(434, 444)
  arr(676, 686)
  draw.line(P(14, 105), P(836, 105), stroke: 5pt + rgb(0, 71, 49))
})
