// 图 3.5 —— 六个 Beta 先验分布的概率密度（原图 1039×771）
#import "_kit.typ": *
#let W = 1039
#let H = 771
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, pl) = (K.rect, K.txt, K.ln, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 计算 Beta(a,b) 密度（归一化常数用已知闭式值）
    let pdf(x, a, b) = {
      if a == 1 and b == 1 { 1.0 }
      else if a == 0.5 and b == 0.5 { 1 / (calc.pi * calc.sqrt(x * (1 - x))) }
      else if a == 0.5 and b == 5 { 1.2307 * calc.pow(x, -0.5) * calc.pow(1 - x, 4) }
      else if a == 1 and b == 5 { 5 * calc.pow(1 - x, 4) }
      else if a == 5 and b == 5 { 630 * calc.pow(x, 4) * calc.pow(1 - x, 4) }
      else { 1001 * calc.pow(x, 4) * calc.pow(1 - x, 9) }
    }
    let panel(x0, y0, w, h, a, b, title, ymax, ytick) = {
      rect(x0, y0, x0 + w, y0 + h, fill: white, stroke: st(ink, 1.0pt))
      // 轴刻度
      for t in (0, 0.2, 0.4, 0.6, 0.8, 1) {
        let xx = x0 + t * w
        ln((xx, y0 + h), (xx, y0 + h - 5), stroke: st(ink, 0.8pt))
        txt(xx, y0 + h + 14, if t == 0 { [0] } else if t == 1 { [1] } else { str(t) }, size: 8.5pt)
      }
      for t in ytick {
        let yy = y0 + h - t / ymax * h
        ln((x0, yy), (x0 + 5, yy), stroke: st(ink, 0.8pt))
        ln((x0 + w, yy), (x0 + w - 5, yy), stroke: st(ink, 0.8pt))
        txt(x0 - 6, yy, if t == 0 { [0] } else { str(t) }, size: 8.5pt, anchor: "east")
      }
      // 采样 80 点
      let pts = range(1, 80).map(i => {
        let x = i / 80.0
        let y = calc.min(pdf(x, a, b), ymax * 1.02)
        (x0 + x * w, y0 + h - y / ymax * h)
      })
      draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(rgb("#222222"), 1.2pt))
      txt(x0 + w / 2, y0 - 12, title, size: 9pt)
      txt(x0 - 54, y0 + h / 2, [概率密度], size: 8.5pt, angle: -90deg)
    }
    panel(118, 66, 432, 190, 1, 1, [Beta(1,1)], 2, (0, 0.5, 1, 1.5, 2))
    panel(604, 66, 402, 190, 0.5, 5, [Beta(0.5,5)], 15, (0, 5, 10, 15))
    panel(118, 286, 432, 190, 0.5, 0.5, [Beta(0.5,0.5)], 4, (0, 1, 2, 3, 4))
    panel(604, 286, 402, 190, 1, 5, [Beta(1,5)], 6, (0, 2, 4, 6))
    panel(118, 520, 432, 190, 5, 5, [Beta(5,5)], 3, (0, 1, 2, 3))
    panel(604, 520, 402, 190, 5, 10, [Beta(5,10)], 4, (0, 1, 2, 3, 4))
  })
}
