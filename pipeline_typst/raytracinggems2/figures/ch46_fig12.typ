// ============================================================
// 图 46-12：接触阴影渲染管线（849×119 像素）
// Shadow Maps → 选择接触阴影光源 → 追踪可见性 → 降噪接触阴影 →
// 延迟光照；灰/绿节点；底部绿色分隔线。
// ============================================================
#set page(width: 849pt, height: 119pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 13pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let gray = rgb(200, 200, 200)
#let green = rgb(145, 195, 40)
#let box(x0, x1, fill, body) = {
  draw.rect(P(x0, 14), P(x1, 60), fill: fill, stroke: 1.4pt + black, radius: 7pt)
  draw.content(P((x0 + x1) / 2, 37), anchor: "center", text(size: 12.5pt, body))
}
#let arr(x0, x1) = {
  draw.line(P(x0, 37), P(x1, 37), stroke: 1.4pt + black, mark: (end: "stealth", scale: 0.6, fill: black))
}
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 119), fill: white, stroke: none)
  box(18, 122, gray, [阴影贴图])
  box(132, 398, green, [为接触阴影选择光源])
  box(408, 614, green, [追踪可见性])
  box(624, 728, green, [接触阴影降噪])
  box(738, 830, gray, [延迟光照])
  arr(122, 132)
  arr(398, 408)
  arr(614, 624)
  arr(728, 738)
  draw.line(P(14, 101), P(836, 101), stroke: 5pt + rgb(0, 71, 49))
})
