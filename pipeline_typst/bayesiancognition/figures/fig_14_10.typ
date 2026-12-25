// 图 14.10 —— 4×4 迷宫中的单步转移示意（原图 221×301）
#import "_kit.typ": *
#let W = 221
#let H = 301
#let K = kit(W, H, wcm: 5.5)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 5.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let x0 = 38; let y0 = 62; let cs = 40
    for r in range(4) { for c in range(4) {
      rect(x0 + c * cs, y0 + r * cs, x0 + (c + 1) * cs, y0 + r * cs + cs, fill: white, stroke: st(ink, 0.9pt))
    }}
    for c in range(4) { txt(x0 + c * cs + 20, y0 - 14, str(c + 1), size: 9pt) }
    for r in range(4) { txt(x0 - 14, y0 + r * cs + 20, ("一只","b","c","d").at(r), size: 9pt) }
    // 蓝色圆（在 c3）
    circle(x0 + 2.5 * cs, y0 + 2.5 * cs, 12, fill: rgb("#28a8d8"), stroke: st(ink, 0.9pt))
    // 箭头
    txt(x0 + 1.5 * cs, y0 + 1.5 * cs, [←], size: 12pt); txt(x0 + 2.5 * cs, y0 + 0.5 * cs, [←], size: 12pt)
    txt(x0 + 2.5 * cs, y0 + 3.5 * cs, [↓], size: 12pt, fill: rgb("#d02020"))
    txt(x0 + 1.5 * cs, y0 + 3.5 * cs, [→], size: 12pt, fill: rgb("#d02020")); txt(x0 + 2.5 * cs, y0 + 3.5 * cs, [→], size: 12pt, fill: rgb("#d02020"))
  })
}
