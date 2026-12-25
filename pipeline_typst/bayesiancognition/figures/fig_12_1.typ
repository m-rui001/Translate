// 图 12.1 —— 结构化与无结构表征下的归纳推理（原图 1040×361）
#import "_kit.typ": *
#let W = 1040
#let H = 361
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // (a) 三个水平面板：奖励学习/探索/泛化
    let x0 = 70; let x1 = 1000; let ybase = 280; let ytop = 78
    for p in range(3) {
      let px0 = 62 + p * 322
      if p > 0 { ln((px0 - 20, ytop), (px0 - 20, ybase), stroke: st(rgb("#ccc"), 0.5pt)) }
      // 曲线：随试验下降/上升
      let pts = range(0, 31).map(i => {
        let t = i / 30.0
        let y = if p == 0 { 0.22 + 0.6 * calc.exp(-t * 2.4) } else if p == 1 { 0.65 - 0.4 * calc.exp(-t * 2.2) } else { 0.32 + 0.18 * calc.sin(t * 3) }
        (px0 + t * 280, ybase - y * (ybase - ytop))
      })
      draw.line(..pts.map(q => (K.P)(q.at(0), q.at(1))), stroke: st(ink, 1.0pt))
      // 另一条红色
      let pts2 = range(0, 31).map(i => {
        let t = i / 30.0
        let y0v = if p == 0 { 0.22 + 0.6 * calc.exp(-t * 2.4) } else if p == 1 { 0.65 - 0.4 * calc.exp(-t * 2.2) } else { 0.32 + 0.18 * calc.sin(t * 3) }
        (px0 + t * 280, ybase - (y0v + 0.06 * calc.sin(t * 7)) * (ybase - ytop))
      })
      draw.line(..pts2.map(q => (K.P)(q.at(0), q.at(1))), stroke: st(rgb("#e02020"), 0.9pt))
      txt(px0 + 140, ybase + 30, [区组], size: 8.5pt)
    }
    // 底部图例
    txt(42, 330, [结构化], size: 9pt); txt(190, 330, [非结构化], size: 9pt)
  })
}
