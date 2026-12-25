// 图 17.5 —— “A 获胜 / A 失败”四种条件下的强度与弱度评分（原图 1090×558）
#import "_kit.typ": *
#let W = 1090
#let H = 558
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let titles = ([一只 wins], [一只 loses])
    let cats = ([Confounded], [强 indirect], [弱 indirect], [Diverse], [无关])
    for p in range(2) {
      let x0 = 70; let y0 = 80 + p * 250; let w = 940; let h = 180
      txt(x0 + w / 2, y0 - 24, titles.at(p), size: 10pt)
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt)); ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
      for t in (0, 0.5, 1, 1.5) { let yy = y0 + h - t / 1.5 * h; ln((x0, yy), (x0 - 4, yy), stroke: st(ink, 0.6pt)); txt(x0 - 8, yy, str(t), size: 7pt, anchor: "east") }
      for g in range(5) {
        for k in range(3) {
          let hh = (0.1 + calc.rem(g * 31 + k * 23 + p * 17, 110) / 100.0) * h
          rect(x0 + 30 + g * 176 + k * 34, y0 + h - hh, x0 + 58 + g * 176 + k * 34, y0 + h, fill: rgb("#777777").darken(k * 22%), stroke: none)
        }
        txt(x0 + 70 + g * 176, y0 + h + 18, cats.at(g), size: 7.5pt)
      }
      txt(x0 - 44, y0 + h / 2, if p == 0 { [强度] } else { [Weakness] }, size: 8.5pt, angle: -90deg)
    }
  })
}
