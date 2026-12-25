// 图 13.6 —— 决策偏差与计算成本的关系（原图 1038×493）
#import "_kit.typ": *
#let W = 1038
#let H = 493
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    for p in range(2) {
      let x0 = 90 + p * 480; let y0 = 60; let w = 380; let h = 330
      txt(x0 + w / 2, y0 - 26, if p == 0 { [恒定认知成本] } else { [可变认知成本] }, size: 10pt)
      ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt))
      for t in (-1, 0, 1) { let yy = y0 + h / 2 - t * h * 0.4; ln((x0, yy), (x0 - 4, yy), stroke: st(ink, 0.6pt)); txt(x0 - 8, yy, str(t), size: 7pt, anchor: "east") }
      for c in range(4) {
        let col = if c == 0 { ink } else if c == 1 { rgb("#2a4ac0") } else if c == 2 { rgb("#d02020") } else { rgb("#2a9a5a") }
        let pts = range(0, 31).map(i => {
          let t = i / 30.0
          let v = if p == 0 { 0.15 + 0.5 * t - 0.1 * c } else { -0.3 + 0.9 * t + 0.12 * c }
          (x0 + 10 + t * (w - 20), y0 + h / 2 - v * h * 0.4)
        })
        draw.line(..pts.map(q => (K.P)(q.at(0), q.at(1))), stroke: st(col, 1.1pt))
      }
      txt(x0 + w / 2, y0 + h + 34, [奖励], size: 9pt)
      txt(x0 - 50, y0 + h / 2, [决策偏差], size: 9pt, angle: -90deg)
    }
  })
}
