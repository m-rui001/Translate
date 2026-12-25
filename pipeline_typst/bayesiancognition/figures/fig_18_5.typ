// 图 18.5 —— 方块搭建游戏与粒子/目标显示界面截图（原图 1041×436，矢量示意）
#import "_kit.typ": *
#let W = 1041
#let H = 436
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, ellipse) = (K.rect, K.txt, K.ln, K.circle, K.ellipse)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let bg = rgb("#25262a"); let blk = rgb("#4a4f8a")
    txt(22, 24, [(一只)], size: 9.5pt)
    // 8 个搭建小屏
    for p in range(8) {
      let c = calc.rem(p, 4); let r = calc.quo(p, 4)
      let x0 = 28 + c * 92; let y0 = 38 + r * 188
      rect(x0, y0, x0 + 80, y0 + 172, fill: bg, stroke: st(rgb("#555"), 0.8pt))
      for k in range(4) {
        let yy = y0 + 120 - k * 20 + calc.rem(p * 7 + k * 3, 8)
        rect(x0 + 24 + calc.rem(p + k, 3) * 8, yy, x0 + 56 + calc.rem(p + k, 3) * 8, yy + 18, fill: blk, stroke: st(rgb("#343a66"), 0.6pt))
      }
    }
    // (b) 粒子屏
    txt(414, 24, [(b)], size: 9.5pt)
    rect(406, 38, 766, 404, fill: bg, stroke: st(rgb("#555"), 0.8pt))
    for i in range(12) { for j in range(10) {
      if calc.rem(i * 7 + j * 11, 5) < 3 { circle(424 + i * 29, 62 + j * 26, 2.2, fill: rgb("#4a7a4a")) }
    }}
    for i in range(9) { rect(460 + i * 28, 322, 468 + i * 28, 400, fill: rgb("#3a6a3a")) }
    for i in range(22) { circle(480 + calc.rem(i * 37, 120) + (if i > 14 { 60 } else { 0 }), 286 + calc.rem(i * 53, 100), 6, fill: rgb("#5a5a9a"), stroke: st(rgb("#8a8ad0"), 0.6pt)) }
    // (c) 目标屏 + 柱状图
    txt(780, 24, [(c)], size: 9.5pt)
    rect(780, 38, 1016, 260, fill: bg, stroke: st(rgb("#555"), 0.8pt))
    circle(846, 118, 44, fill: rgb("#3a8a5a"), stroke: none)
    ln((810, 118), (884, 118), stroke: st(rgb("#c0e0c0"), 1.0pt))
    circle(952, 180, 26, fill: rgb("#3a8a5a"), stroke: none)
    ln((930, 180), (976, 180), stroke: st(rgb("#c0e0c0"), 1.0pt))
    // 下方柱
    ln((790, 422), (1008, 422), stroke: st(ink, 0.9pt))
    for i in range(22) {
      let hh = 10 + calc.rem(i * 23 + 7, 60)
      rect(792 + i * 10, 422 - hh, 800 + i * 10, 422, fill: rgb("#2a5a9a"), stroke: none)
    }
    let pts = range(0, 21).map(i => (792 + i * 10, 400 - calc.rem(i * 17 + 5, 45)))
    draw.line(..pts.map(p => (K.P)(p.at(0), p.at(1))), stroke: st(ink, 1.0pt))
  })
}
