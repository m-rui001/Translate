// 图 5.9 —— LDA 的图模型：话题-词分布 φ、文档-话题分布 θ 与词 w（原图 448×404）
#import "_kit.typ": *
#let W = 448
#let H = 404
#let K = kit(W, H, wcm: 11.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 11.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 右侧：beta -> phi -> w (topic plate)
    circle(96, 58, 21, fill: white, stroke: st(ink, 1.1pt)); txt(96, 58, [$beta$], size: 10pt)
    arr((96, 80), (96, 138), col: ink, t: 1.0pt, scale: 0.45)
    circle(96, 168, 21, fill: white, stroke: st(ink, 1.1pt)); txt(96, 168, [$phi$], size: 10pt)
    // 左下：alpha -> theta -> z -> w
    circle(48, 218, 21, fill: white, stroke: st(ink, 1.1pt)); txt(48, 218, [$alpha$], size: 10pt)
    arr((48, 240), (48, 284), col: ink, t: 1.0pt, scale: 0.45)
    circle(48, 314, 21, fill: white, stroke: st(ink, 1.1pt)); txt(48, 314, [$theta$], size: 10pt)
    // 词盘 4 个 z, w, c
    let cols = (150, 230, 310, 390)
    for x in cols {
      circle(x, 246, 18, fill: white, stroke: st(ink, 1.1pt)); txt(x, 246, [$z_i$], size: 8.5pt)
      circle(x, 322, 18, fill: white, stroke: st(ink, 1.1pt)); txt(x, 322, [$w_i$], size: 8.5pt)
      circle(x, 384, 18, fill: white, stroke: st(ink, 1.1pt)); txt(x, 384, [$c_i$], size: 8.5pt)
      arr((x, 264), (x, 304), col: ink, t: 0.9pt, scale: 0.4)
      arr((x, 340), (x, 366), col: ink, t: 0.9pt, scale: 0.4)
    }
    // α -> 各 z
    arr((70, 314), (136, 260), col: ink, t: 0.9pt, scale: 0.4)
    // φ -> 各 w
    arr((114, 168), (138, 232), col: ink, t: 0.9pt, scale: 0.4)
    // w 之间与 c 之间横向关系
    ln((168, 322), (212, 322), stroke: st(ink, 0.8pt)); ln((248, 322), (292, 322), stroke: st(ink, 0.8pt)); ln((328, 322), (372, 322), stroke: st(ink, 0.8pt))
    for i in range(3) { arr((168 + i * 80, 384), (212 + i * 80, 384), col: ink, t: 0.9pt, scale: 0.4) }
  })
}
