// ============================================================
// 图 26-2：3×3 光源网格（每个方块标注 "Light"）
// 849×249 像素。浅蓝方块、白色文字与白色间隙。
// ============================================================
#set page(width: 849pt, height: 249pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 11pt, fill: white)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let blue = rgb(60, 150, 205)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 249), fill: white, stroke: none)
  let x0 = 332; let y0 = 30; let cs = 58
  for r in range(3) {
    for c in range(3) {
      let x = x0 + c * cs; let y = y0 + r * cs
      draw.rect(P(x, y), P(x + cs - 2, y + cs - 2), fill: blue, stroke: none)
      draw.content(P(x + (cs - 2) / 2, y + (cs - 2) / 2), anchor: "center", text(size: 11pt, fill: white)[Light])
    }
  }
  draw.line(P(14, 232), P(836, 232), stroke: 4pt + rgb(0, 71, 49))
})
