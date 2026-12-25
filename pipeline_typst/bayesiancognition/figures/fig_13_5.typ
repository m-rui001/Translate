// 图 13.5 —— 认知成本与外部奖励的权衡：两类错误成本曲线（原图 548×542）
#import "_kit.typ": *
#let W = 548
#let H = 542
#let K = kit(W, H, wcm: 10.5)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 10.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    for row in range(2) {
      let x0 = 72; let y0 = 70 + row * 250; let w = 420; let h = 170
      txt(x0 + w / 2, y0 - 26, if row == 0 { [恒定认知成本] } else { [可变认知成本] }, size: 9.5pt)
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt))
      ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
      txt(x0 + w / 2, y0 + h + 26, [数量的计算], size: 8.5pt)
      txt(x0 - 46, y0 + h / 2, [期望误差], size: 8.5pt, angle: -90deg)
      // 三条成本曲线：先降后升
      for c in range(3) {
        let col = if c == 0 { ink } else if c == 1 { rgb("#2a4ac0") } else { rgb("#d02020") }
        let pts = range(0, 41).map(i => {
          let t = i / 40.0
          let base = if row == 0 { 0.8 * calc.exp(-t * 4) + 0.15 + 0.5 * t * (0.4 + c * 0.3) } else { 0.8 * calc.exp(-t * 3) + 0.1 + (0.1 + c * 0.25) * t * t }
          (x0 + 10 + t * (w - 20), y0 + h - 10 - calc.min(0.95, base) * (h - 20))
        })
        draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(col, 1.1pt))
      }
    }
  })
}
