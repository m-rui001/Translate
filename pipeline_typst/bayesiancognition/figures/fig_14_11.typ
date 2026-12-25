// 图 14.11 —— 路径类型/欲望与信念判断的实验结果（原图 1039×549）
#import "_kit.typ": *
#let W = 1039
#let H = 549
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.6pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let titles = ([(一只)], [(b)], [(c)], [(d)])
    for p in range(4) {
      let x0 = 40 + p * 196
      txt(x0 + 6, 26, titles.at(p), size: 9pt)
      // 小迷宫
      rect(x0 + 4, 44, x0 + 170, 120, fill: rgb("#1a1a1a"), stroke: st(ink, 0.8pt))
      rect(x0 + 14, 52, x0 + 148, 64, fill: white, stroke: none)
      rect(x0 + 14, 80, x0 + 148, 90, fill: white, stroke: none)
      rect(x0 + 14, 98, x0 + 126, 110, fill: white, stroke: none)
      rect(x0 + 150, 40, x0 + 168, 58, fill: rgb("#f0e020"), stroke: st(ink, 0.7pt))
      // 两组柱
      for g in range(2) {
        let gy = 154 + g * 146
        let vals = if g == 0 { if p == 0 { (7, 6, 3, 1) } else if p == 1 { (4, 3, 2, 1) } else if p == 2 { (4, 4, 7, 6) } else { (1, 1, 7, 2) } }
        else { if p == 0 { (0.3, 0.4, 0.4) } else if p == 1 { (0.3, 0.4, 0.1) } else if p == 2 { (0.3, 0.1, 0.05) } else { (0.1, 0.5, 0.05) } }
        let n = vals.len()
        ln((x0 + 14, gy + 70), (x0 + 160, gy + 70), stroke: st(ink, 0.8pt))
        for i in range(n) {
          let hh = vals.at(i) / 8 * 62
          rect(x0 + 24 + i * 36, gy + 70 - hh, x0 + 44 + i * 36, gy + 70, fill: if calc.rem(i, 2) == 0 { rgb("#2a3a8a") } else { rgb("#8a1a1a") }, stroke: none)
          txt(x0 + 34 + i * 36, gy + 82, ("K","L","M","N","O").at(i), size: 7pt)
        }
        txt(x0 + 88, gy + 98, if g == 0 { [奖励] } else { [概率] }, size: 7.5pt)
      }
    }
    // (e) 两个散点
    let ex = 804
    txt(ex, 26, [(e)], size: 9pt)
    for p in range(2) {
      let x0 = 810; let y0 = 46 + p * 250; let w = 180; let h = 170
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt)); ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
      draw.line((K.P)(x0, y0 + h), (K.P)(x0 + w, y0), stroke: (paint: rgb("#999"), thickness: 0.8pt, dash: (2pt, 3pt)))
      for i in range(13) { circle(x0 + 24 + i * 11 + calc.rem(i * 7, 5), y0 + h - 26 - i * 10 - calc.rem(i * 5, 7), 2.6, fill: ink, stroke: none) }
      txt(x0 + w / 2, y0 + 20, if p == 0 { [欲望] } else { [信念] }, size: 8.5pt)
      txt(x0 + w - 40, y0 + 70, if p == 0 { [$r = 0.97$] } else { [$r = 0.90$] }, size: 8pt)
    }
  })
}
