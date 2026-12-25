// 图 13.4 —— 不同“认知成本”下决策偏差随奖励值的变化（原图 736×622）
#import "_kit.typ": *
#let W = 736
#let H = 622
#let K = kit(W, H, wcm: 12.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 12.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let panels = ((60, 70, [乐观偏差]), (420, 70, [悲观偏差]), (60, 350, [风险厌恶]), (420, 350, [风险寻求]))
    for (x0, y0, title) in panels {
      let w = 290; let h = 200
      txt(x0 + w / 2, y0 - 22, title, size: 10pt)
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.8pt))
      ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.8pt))
      for t in (-1, -0.5, 0, 0.5, 1) {
        let yy = y0 + h / 2 - t * h * 0.42
        ln((x0, yy), (x0 - 4, yy), stroke: st(ink, 0.6pt)); txt(x0 - 8, yy, str(t), size: 7pt, anchor: "east")
      }
      for t in (0, 1, 2, 3) { let xx = x0 + 20 + t * 80; txt(xx, y0 + h + 14, str(t), size: 7pt) }
      for c in range(3) {
        let col = if c == 0 { ink } else if c == 1 { rgb("#2a4ac0") } else { rgb("#d02020") }
        let pts = range(0, 31).map(i => {
          let t = i / 30.0
          let v = if title == [乐观偏差] { 0.5 + 0.4 * t } else if title == [悲观偏差] { -0.5 * t } else if title == [风险厌恶] { 0.6 * (1 - t) - 0.2 } else { 0.7 * t - 0.2 }
          v += (c - 1) * 0.1
          (x0 + 24 + t * 240, y0 + h / 2 - v * h * 0.38)
        })
        draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(col, 1.1pt))
      }
      txt(x0 + w / 2, y0 + h + 36, [奖励大小], size: 8pt)
    }
  })
}
