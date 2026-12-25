// 图 14.12 —— 9×2 走廊迷宫（原图 422×179）
#import "_kit.typ": *
#let W = 422
#let H = 179
#let K = kit(W, H, wcm: 10.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 10.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let x0 = 36; let y0 = 54; let cs = 40
    for r in range(2) { for c in range(9) {
      rect(x0 + c * cs, y0 + r * cs, x0 + (c + 1) * cs, y0 + r * cs + cs, fill: white, stroke: st(ink, 0.9pt))
    }}
    for c in range(9) { txt(x0 + c * cs + 20, y0 - 14, str(c + 1), size: 9pt) }
    txt(x0 - 14, y0 + 20, [一只], size: 9pt); txt(x0 - 14, y0 + 60, [b], size: 9pt)
    // 黑色障碍
    rect(x0 + 1 * cs + 2, y0 + cs + 2, x0 + 2 * cs - 2, y0 + 2 * cs - 2, fill: rgb("#222222"), stroke: none)
    rect(x0 + 7 * cs + 2, y0 + cs + 2, x0 + 8 * cs - 2, y0 + 2 * cs - 2, fill: rgb("#222222"), stroke: none)
    txt(x0 + 0.5 * cs, y0 + 1.5 * cs, [?], size: 10pt); txt(x0 + 8.5 * cs, y0 + 1.5 * cs, [?], size: 10pt)
    // 蓝色圆（在 a6）
    circle(x0 + 5.5 * cs, y0 + 0.5 * cs, 12, fill: rgb("#28a8d8"), stroke: st(ink, 0.9pt))
    txt(x0 + 4.5 * cs, y0 + 0.5 * cs, [←], size: 11pt); txt(x0 + 6.5 * cs, y0 + 0.5 * cs, [→], size: 11pt, fill: rgb("#d02020"))
  })
}
