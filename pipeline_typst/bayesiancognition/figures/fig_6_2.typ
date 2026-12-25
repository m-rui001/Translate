// 图 6.2 —— 重要性采样示意：提议分布 q(x) 与权重 w=p(x)/q(x)（原图 917×428）
#import "_kit.typ": *
#let W = 917
#let H = 428
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    ln((56, 382), (902, 382), stroke: st(ink, 1.0pt))
    ln((56, 382), (56, 44), stroke: st(rgb("#666666"), 1.2pt))
    txt(30, 230, [概率密度], size: 10.5pt, angle: -90deg)
    // 目标 p(x) 四峰
    let amp = (72, 88, 100, 130)
    let pts = range(0, 121).map(i => {
      let x = i / 120
      let y = 0.0
      for k in range(4) { y += amp.at(k) * calc.exp(-calc.pow((x - (0.20 + k * 0.22)) / 0.06, 2)) }
      (56 + x * 846, 382 - y)
    })
    draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(ink, 1.1pt))
    // 提议 q(x) 虚线
    let qpts = range(0, 121).map(i => {
      let x = i / 120
      let y = 135 * calc.exp(-calc.pow((x - 0.5) / 0.25, 2))
      (56 + x * 846, 382 - y)
    })
    draw.line(..qpts.map(p => (K.P)(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 1.0pt, dash: (1pt, 3pt)))
    txt(216, 254, [$p(x)$], size: 11pt)
    txt(340, 184, [$q(x)$], size: 11pt)
    // 样本点与权重竖线
    let samples = (0.12, 0.30, 0.32, 0.44, 0.50, 0.55, 0.57, 0.59, 0.61, 0.66)
    let weights = (58, 105, 100, 48, 55, 32, 28, 32, 20, 86)
    for (i, s) in samples.enumerate() {
      let x = 56 + s * 846
      let h = weights.at(i)
      ln((x, 382), (x, 382 - h), stroke: st(ink, 1.0pt))
      circle(x, 382, 5, fill: ink, stroke: none)
      if i == 9 { txt(x + 12, 382 - h + 6, [$w$], size: 11pt, anchor: "west") }
    }
    txt(540, 404, [$x$], size: 11pt)
  })
}
