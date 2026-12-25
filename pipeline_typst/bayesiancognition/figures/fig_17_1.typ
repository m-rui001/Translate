// 图 17.1 —— 理论-模型-数据：经验与计算层面的对应（原图 1028×371）
#import "_kit.typ": *
#let W = 1028
#let H = 371
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    txt(20, 34, [(一只) 理论 / 模型 / 数据], size: 9.5pt)
    // 三行文字与箭头
    let rows = ([理论], [模型], [数据])
    for (i, s) in rows.enumerate() {
      txt(72, 92 + i * 112, s, size: 11pt)
      if i < 2 { arr((120, 110 + i * 112), (120, 172 + i * 112), col: ink, t: 1.2pt, scale: 0.55) }
    }
    // 右侧三个盒子
    txt(330, 78, [$Q(x) < Q(y) <-> D_1(x) < D_1(y)$], size: 9pt)
    // 模型框
    for i in range(5) {
      let x = 360 + i * 120
      rect(x, 136, x + 96, 216, fill: white, stroke: st(ink, 1.0pt))
      circle(x + 20, 176, 10, fill: white, stroke: st(ink, 1.0pt))
      rect(x + 18, 170, x + 80, 196, fill: rgb("#d0d0d0").darken(i * 12%), stroke: st(ink, 0.9pt))
    }
    // 数据框
    for i in range(5) {
      let x = 360 + i * 120
      if i == 1 {
        rect(x, 268, x + 96, 348, fill: white, stroke: st(ink, 1.0pt))
        for k in range(6) { ln((x + 6, 280 + k * 12), (x + 90, 292 + k * 12), stroke: st(ink, 0.8pt)) }
      } else {
        rect(x, 268, x + 96, 348, fill: white, stroke: st(ink, 1.0pt))
        circle(x + 20, 308, 10, fill: white, stroke: st(ink, 1.0pt))
        rect(x + 18, 302, x + 80, 328, fill: rgb("#d0d0d0").darken(i * 12%), stroke: st(ink, 0.9pt))
      }
    }
    txt(322, 258, [模型], size: 8.5pt, anchor: "west"); txt(322, 398 - 20, [数据], size: 8.5pt, anchor: "west")
  })
}
