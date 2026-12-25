// 图 17.4 —— 六种因果条件下的强度/弱度评分（原图 873×813）
#import "_kit.typ": *
#let W = 873
#let H = 813
#let K = kit(W, H, wcm: 13.5)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 13.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let names = ([全部维度对齐], [一维度反向-对齐], [原因更多可能比效应], [预防性原因], [多个原因], [Background factor])
    for p in range(6) {
      let c = calc.rem(p, 2); let r = calc.quo(p, 2)
      let x0 = 70 + c * 420; let y0 = 64 + r * 260
      txt(x0 + 150, y0 - 24, names.at(p), size: 9pt)
      let w = 290; let h = 180
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt)); ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
      for t in (0, 0.5, 1) { let yy = y0 + h - t * h; ln((x0, yy), (x0 - 4, yy), stroke: st(ink, 0.6pt)); txt(x0 - 8, yy, str(t), size: 7pt, anchor: "east") }
      for g in range(3) {
        for k in range(3) {
          let hh = 40 + calc.rem(g * 29 + k * 17 + p * 13, 120)
          rect(x0 + 28 + g * 88 + k * 18, y0 + h - hh, x0 + 42 + g * 88 + k * 18, y0 + h, fill: rgb("#888888").darken(k * 25%))
        }
      }
    }
  })
}
