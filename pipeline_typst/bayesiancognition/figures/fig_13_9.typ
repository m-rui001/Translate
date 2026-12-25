// 图 13.9 —— 最优资源分配/计算步数随奖励与成本的变化（原图 810×318）
#import "_kit.typ": *
#let W = 810
#let H = 318
#let K = kit(W, H, wcm: 13.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 13.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    for p in range(3) {
      let x0 = 60 + p * 256; let y0 = 60; let w = 210; let h = 200
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt))
      ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
      for c in range(3) {
        let col = if c == 0 { ink } else if c == 1 { rgb("#2a4ac0") } else { rgb("#d02020") }
        let pts = range(0, 21).map(i => {
          let t = i / 20.0
          let v = calc.min(1, 0.12 + (0.5 + c * 0.2) * calc.pow(t, 1.4))
          (x0 + 10 + t * (w - 20), y0 + h - 10 - v * (h - 20))
        })
        draw.line(..pts.map(q => (K.P)(q.at(0), q.at(1))), stroke: st(col, 1.1pt))
      }
      txt(x0 + w / 2, y0 + h + 32, [奖励], size: 8pt)
      txt(x0 - 40, y0 + h / 2, [数量调整], size: 8pt, angle: -90deg)
    }
  })
}
