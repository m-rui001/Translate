// 图 9.5 —— 函数学习中的归纳偏置：线性、指数、二次函数（原图 860×735）
// (a) 人类/模型在训练点之间插值；(b) 不同先验下的后验预测。
#import "_kit.typ": *
#let W = 860
#let H = 735
#let K = kit(W, H, wcm: 13.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 13.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let titles = ([Linear], [Exponential], [Quadratic])
    let panels = ((40, 108, 250, 290), (320, 108, 530, 290), (600, 108, 810, 290))
    let panels2 = ((40, 446, 250, 636), (320, 446, 530, 636), (600, 446, 810, 636))
    // 顶部 (a)
    txt(18, 34, [(一只)], size: 10pt)
    for (k, (x0, y0, x1, y1)) in panels.enumerate() {
      txt((x0 + x1) / 2, 30, titles.at(k), size: 10.5pt)
      ln((x0, y1), (x1 + 8, y1), stroke: st(ink, 0.9pt))
      ln((x0, y1), (x0, y0), stroke: st(ink, 0.9pt))
      // 训练点竖线
      for xx in (x0 + 36, x0 + 120, x0 + 176) { ln((xx, y0), (xx, y1), stroke: st(ink, 0.7pt)) }
      let fn(x) = if k == 0 { x } else if k == 1 { 1 - calc.exp(-x * 2.6) } else { 4 * x * (1 - x) }
      // 灰色虚线真实函数
      let fpts = range(0, 41).map(i => {
        let t = i / 40.0
        let y = if k == 0 { 0.15 + t * 0.72 } else if k == 1 { 1 - calc.exp(-t * 3.2) } else { 0.05 + 0.9 * (4 * t * (1 - t)) }
        (x0 + 14 + t * 200, y1 - 20 - y * 170)
      })
      draw.line(..fpts.map(p => (K.P)(p.at(0), p.at(1))), stroke: (paint: rgb("#b0b0b0"), thickness: 0.9pt, dash: (1pt, 3pt)))
      // 黑色实线人类/模型
      let hpts = range(0, 41).map(i => {
        let t = i / 40.0
        let y = if k == 0 { 0.18 + t * 0.68 + 0.02 * calc.sin(t * 18) } else if k == 1 { 1 - calc.exp(-t * 3.0) + 0.03 * calc.sin(t * 16) } else { 0.08 + 0.85 * (4 * t * (1 - t)) + 0.03 * calc.sin(t * 14) }
        (x0 + 14 + t * 200, y1 - 20 - y * 170)
      })
      draw.line(..hpts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(ink, 1.2pt))
    }
    // 图例
    rect(112, 320, 420, 372, fill: white, stroke: st(ink, 1.0pt))
    draw.line((K.P)(126, 336), (K.P)(190, 336), stroke: (paint: rgb("#999999"), thickness: 1.0pt, dash: (1pt, 3pt)))
    circle(158, 336, 3, fill: rgb("#999999")); txt(200, 336, [函数], size: 9pt, anchor: "west")
    draw.line((K.P)(126, 358), (K.P)(190, 358), stroke: st(ink, 1.3pt))
    txt(200, 358, [人类 / 模型], size: 9pt, anchor: "west")
    // 底部 (b)
    txt(18, 414, [(b)], size: 10pt)
    for (k, (x0, y0, x1, y1)) in panels2.enumerate() {
      ln((x0, y1), (x1 + 8, y1), stroke: st(ink, 0.9pt))
      ln((x0, y1), (x0, y0), stroke: st(ink, 0.9pt))
      for xx in (x0 + 36, x0 + 120, x0 + 176) { ln((xx, y0), (xx, y1), stroke: st(ink, 0.7pt)) }
      let fpts = range(0, 41).map(i => {
        let t = i / 40.0
        let y = if k == 0 { 0.15 + t * 0.72 } else if k == 1 { 1 - calc.exp(-t * 3.2) } else { 0.05 + 0.9 * (4 * t * (1 - t)) }
        (x0 + 14 + t * 200, y1 - 20 - y * 170)
      })
      let gpts = range(0, 41).map(i => {
        let t = i / 40.0
        let y = if k == 0 { 0.12 + t * 0.74 } else if k == 1 { 1 - calc.exp(-t * 3.4) } else { 0.06 + 0.88 * (4 * t * (1 - t)) }
        (x0 + 14 + t * 200, y1 - 20 - y * 170)
      })
      draw.line(..fpts.map(p => (K.P)(p.at(0), p.at(1))), stroke: (paint: rgb("#b0b0b0"), thickness: 0.9pt, dash: (1pt, 3pt)))
      draw.line(..gpts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(ink, 1.2pt))
    }
  })
}
