// 图 6.1 —— 拒绝采样示意：目标 p(x) 与包络 c q(x)（原图 916×428）
#import "_kit.typ": *
#let W = 916
#let H = 428
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    ln((56, 382), (902, 382), stroke: st(ink, 1.0pt))
    ln((56, 382), (56, 44), stroke: st(rgb("#666666"), 1.2pt))
    txt(30, 230, [概率密度], size: 10.5pt, angle: -90deg)
    // 顶部虚线包络 c q(x)
    draw.line((K.P)(56, 78), (K.P)(902, 78), stroke: (paint: ink, thickness: 0.9pt, dash: (1pt, 3pt)))
    draw.line((K.P)(902, 78), (K.P)(902, 382), stroke: (paint: ink, thickness: 0.9pt, dash: (1pt, 3pt)))
    // p(x) 多峰曲线
    let mu = (250, 405, 540, 730)
    let amp = (85, 95, 95, 135)
    let pts = range(0, 121).map(i => {
      let x = i / 120
      let y = 0.0
      for k in range(4) { y += amp.at(k) * calc.exp(-calc.pow((x - (0.12 + k * 0.245)) / 0.065, 2)) }
      (56 + x * 846, 382 - y)
    })
    draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(ink, 1.1pt))
    txt(200, 90, [$c q(x)$], size: 11pt)
    txt(216, 254, [$p(x)$], size: 11pt)
    // 采样竖线与拒绝点 r
    ln((556, 78), (556, 382), stroke: st(ink, 0.9pt))
    circle(556, 300, 5, fill: ink, stroke: none)
    txt(568, 300, [$r$], size: 10pt, anchor: "west")
    txt(556, 402, [$x$], size: 11pt)
  })
}
