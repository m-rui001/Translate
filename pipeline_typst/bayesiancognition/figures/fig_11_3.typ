// 图 11.3 —— 不同树结构/距离模型下的预测评分（原图 1372×449）
#import "_kit.typ": *
#let W = 1372
#let H = 449
#let K = kit(W, H, wcm: 14.5)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 14.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 三个面板 (a)(b)(c)
    let titles = ([(一只) 总体], [(b) 分类学的], [(c) 主题的])
    for p in range(3) {
      let x0 = 54 + p * 440
      let y0 = 70; let w = 350; let h = 290
      txt(x0 + w / 2, 46, titles.at(p), size: 9.5pt)
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt))
      ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
      // 5 组柱 + 误差棒
      for g in range(5) {
        let bx = x0 + 18 + g * 64
        for k in range(3) {
          let hh = 60 + calc.rem(g * 31 + k * 17 + p * 13, 140)
          rect(bx + k * 14, y0 + h - hh, bx + k * 14 + 11, y0 + h, fill: rgb("#2a2a2a").lighten(k * 30%), stroke: none)
          ln((bx + k * 14 + 5, y0 + h - hh - 7), (bx + k * 14 + 5, y0 + h - hh + 3), stroke: st(ink, 0.6pt))
        }
      }
      for t in (0, 50, 100) { let yy = y0 + h - t / 100 * h; ln((x0, yy), (x0 - 4, yy), stroke: st(ink, 0.7pt)); txt(x0 - 8, yy, str(t), size: 7pt, anchor: "east") }
      txt(x0 + w / 2, y0 + h + 42, [特征重叠], size: 8.5pt)
    }
    txt(22, 210, [相似度评分 / 选择], size: 9pt, angle: -90deg)
  })
}
