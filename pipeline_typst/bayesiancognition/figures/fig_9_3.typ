// 图 9.3 —— 印度自助餐过程（IBP）先验样本：对象×特征二值矩阵（原图 427×671）
#import "_kit.typ": *
#let W = 427
#let H = 671
#let K = kit(W, H, wcm: 8.5)
#let (rect, txt, ln) = (K.rect, K.txt, K.ln)
#set page(width: 8.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    txt(214, 26, [先验样本来自 IBP 带有 $alpha = 10$], size: 9pt)
    let x0 = 68; let y0 = 52; let w = 320; let h = 520
    rect(x0, y0, x0 + w, y0 + h, fill: white, stroke: st(ink, 1.0pt))
    let nr = 100; let nc = 52
    for r in range(nr) { for c in range(nc) {
      // IBP 稀疏结构：特征编号越大越稀疏（用确定性衰减）
      let p = 24.0 / (c + 4)
      let on = calc.rem(r * 37 + c * 53 + calc.quo(r * c, 7) * 11 + 5, 97) < p
      if on { rect(x0 + c * w / nc, y0 + r * h / nr, x0 + (c + 1) * w / nc, y0 + (r + 1) * h / nr, fill: ink, stroke: none) }
    }}
    // 刻度
    for t in range(11) {
      let xx = x0 + t * 5 / 52 * w
      ln((xx, y0 + h), (xx, y0 + h + 4), stroke: st(ink, 0.7pt)); txt(xx, y0 + h + 14, str(t * 5), size: 7pt)
    }
    for t in range(0, 101, step: 10) {
      let yy = y0 + t / 100 * h
      ln((x0, yy), (x0 - 4, yy), stroke: st(ink, 0.7pt)); txt(x0 - 8, yy, str(t), size: 7pt, anchor: "east")
    }
    txt(x0 + w / 2, y0 + h + 38, [特征 (dishes)], size: 9pt)
    txt(26, y0 + h / 2, [物体 (顾客)], size: 9pt, angle: -90deg)
  })
}
