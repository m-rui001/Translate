// 图 6.7 —— 主题模型在 90 篇文档上的主题分配（三列行 × 团簇颜色）（原图 1040×1165）
#import "_kit.typ": *
#let W = 1040
#let H = 1165
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let cols = (rgb("#2a7ab8"), rgb("#d04a2a"), rgb("#2a9a5a"), rgb("#8a4ab0"), rgb("#c8a020"), rgb("#555555"))
    // 三列每列 30 行小点
    for c in range(3) {
      let x0 = 40 + c * 320
      for r in range(30) {
        let y = 46 + r * 34
        // 每行几个点，按行/列/种子分配颜色与位置
        for k in range(7) {
          let v = calc.rem(r * 17 + k * 31 + c * 13, 29)
          let cx = x0 + 10 + (v / 29.0) * 280
          let cy = y + (calc.rem(k * 7 + r * 3, 12) - 6) * 0.6
          circle(cx, cy, 2.0 + calc.rem(k + r, 3) * 0.6, fill: cols.at(calc.rem(v + r * 3 + c, 5)), stroke: none)
        }
      }
    }
  })
}
