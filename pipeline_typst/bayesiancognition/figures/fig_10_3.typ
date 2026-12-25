// 图 10.3 —— 六类日常数量的真实分布与迭代学习后的平稳分布（原图 1102×799）
#import "_kit.typ": *
#let W = 1102
#let H = 799
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln) = (K.rect, K.txt, K.ln)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let titles = ([真总收入], [真诗], [真寿命], [真法老], [真运行次数], [真蛋糕])
    let titles2 = ([静止总收入], [静止诗], [静止寿命], [静止法老], [静止运行次数], [静止蛋糕])
    let peaks = (0.70, 0.22, 0.78, 0.55, 0.62, 0.55)
    let xmax = (300, 700, 100, 60, 200, 60)
    for c in range(6) {
      let x0 = 68 + c * 172; let w = 136; let h = 92
      for row in range(2) {
        let y0 = 62 + row * 250
        let ytop = y0
        txt(x0 + w / 2, y0 - 10, if row == 0 { titles.at(c) } else { titles2.at(c) }, size: 8pt)
        ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.8pt))
        ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.8pt))
        // 灰色直方图
        for i in range(24) {
          let pos = (i + 0.5) / 24
          let d = calc.abs(pos - peaks.at(c))
          let hh = if row == 0 { calc.max(0.05, 0.95 - d * 1.7 + calc.rem(i * 13 + c, 5) * 0.04) } else { calc.max(0.05, 0.9 - d * 1.5) }
          rect(x0 + i * w / 24, y0 + h - hh * h, x0 + (i + 1) * w / 24 - 0.6, y0 + h, fill: rgb("#9a9a9a"), stroke: st(rgb("#555555"), 0.3pt))
        }
        // 黑色叠加曲线
        let pts = range(1, 40).map(i => {
          let pos = i / 40.0
          let d = calc.abs(pos - (if row == 0 { peaks.at(c) } else { peaks.at(c) + 0.04 }))
          (x0 + pos * w, y0 + h - calc.max(0.03, 1 - d * 1.6) * h * 0.9)
        })
        draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(ink, 1.0pt))
        for t in (0, xmax.at(c)) { ln((x0 + t / xmax.at(c) * w, y0 + h), (x0 + t / xmax.at(c) * w, y0 + h + 4), stroke: st(ink, 0.6pt)); txt(x0 + t / xmax.at(c) * w, y0 + h + 12, str(t), size: 6pt) }
        txt(x0 + w / 2, y0 + h + 24, str(xmax.at(c)), size: 6pt)
      }
    }
  })
}
