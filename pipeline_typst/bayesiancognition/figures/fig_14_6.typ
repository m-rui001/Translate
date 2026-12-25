// 图 14.6 —— 反应时/选择概率曲线与模型拟合（原图 1001×890）
#import "_kit.typ": *
#let W = 1001
#let H = 890
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    for r in range(3) {
      for c in range(2) {
        let x0 = 70 + c * 440; let y0 = 60 + r * 250; let w = 350; let h = 170
        ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt))
        ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
        for k in range(2) {
          let col = if k == 0 { ink } else { rgb("#2a4ac0") }
          let pts = range(0, 13).map(i => { let t = i / 12.0; (x0 + 10 + t * (w - 20), y0 + h - 10 - (0.12 + 0.75 * calc.exp(-t * 2.4) + k * 0.05) * (h - 20)) })
          draw.line(..pts.map(q => (K.P)(q.at(0), q.at(1))), stroke: st(col, 1.1pt))
        }
        for i in range(7) { circle(x0 + 26 + i * 50, y0 + h - 12 - calc.rem(i * 37 + r * 17 + c * 23, 90), 3.5, fill: ink, stroke: none) }
      }
    }
    // 右下散点
    let x0 = 560; let y0 = 580; let w = 360; let h = 250
    ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt)); ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
    draw.line((K.P)(x0, y0 + h), (K.P)(x0 + w, y0), stroke: (paint: rgb("#999"), thickness: 0.8pt, dash: (2pt, 3pt)))
    for i in range(30) { circle(x0 + 20 + calc.rem(i * 41, 300), y0 + h - 20 - calc.rem(i * 23 + 7, 200), 3, fill: ink, stroke: none) }
    txt(x0 + w / 2, y0 + h + 24, [模型], size: 8pt)
  })
}
