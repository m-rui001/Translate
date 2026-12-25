// 图 17.3 —— 理论-模型-数据：五级大小刺激与单峰先验（原图 970×711）
#import "_kit.typ": *
#let W = 970
#let H = 711
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    txt(20, 48, [(一只)], size: 9.5pt)
    txt(84, 84, [理论], size: 10pt)
    txt(360, 62, [$forall Q forall x forall y space Q(x) < Q(y) <-> D_1(x) < D_1(y)$], size: 9pt)
    arr((120, 110), (120, 172), col: ink, t: 1.0pt, scale: 0.45)
    arr((636, 110), (636, 172), col: ink, t: 1.0pt, scale: 0.45)
    txt(84, 254, [模型], size: 10pt)
    for i in range(5) {
      let x = 360 + i * 120
      rect(x, 208, x + 96, 304, fill: white, stroke: st(ink, 1.0pt))
      circle(x + 20, 250, 10, fill: white, stroke: st(ink, 1.0pt))
      rect(x + 18, 246, x + 80, 272, fill: rgb("#d0d0d0").darken(i * 15%), stroke: st(ink, 0.9pt))
    }
    arr((120, 350), (120, 420), col: ink, t: 1.0pt, scale: 0.45)
    arr((636, 350), (636, 420), col: ink, t: 1.0pt, scale: 0.45)
    txt(84, 498, [数据], size: 10pt)
    for i in range(5) {
      let x = 360 + i * 120
      if i == 1 {
        rect(x, 446, x + 96, 546, fill: white, stroke: st(ink, 1.0pt))
        for k in range(7) { ln((x + 6, 462 + k * 13), (x + 90, 472 + k * 13), stroke: st(ink, 0.8pt)) }
      } else {
        rect(x, 446, x + 96, 546, fill: white, stroke: st(ink, 1.0pt))
        circle(x + 20, 490, 10, fill: white, stroke: st(ink, 1.0pt))
        rect(x + 18, 486, x + 80, 512, fill: rgb("#d0d0d0").darken(i * 15%), stroke: st(ink, 0.9pt))
      }
    }
    // 底部先验曲线
    let bx = 380; let by = 590; let bw = 440; let bh = 100
    ln((bx, by + bh), (bx + bw, by + bh), stroke: st(ink, 0.9pt)); ln((bx, by), (bx, by + bh), stroke: st(ink, 0.9pt))
    let pts = range(0, 41).map(i => { let t = i / 40.0; (bx + t * bw, by + bh - calc.exp(-calc.pow((t - 0.5) / 0.12, 2)) * bh * 0.9) })
    draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(ink, 1.1pt))
    txt(bx + bw / 2, by + bh + 24, [$D_1$], size: 9pt)
  })
}
