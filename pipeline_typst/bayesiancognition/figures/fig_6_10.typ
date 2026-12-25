// 图 6.10 —— 全局贝叶斯、局部贝叶斯与因子化贝叶斯学习（原图 999×468）
#import "_kit.typ": *
#let W = 999
#let H = 468
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let n(x, y) = circle(x, y, 24, fill: white, stroke: st(ink, 1.1pt))
    let arrow(a, b) = arr(a, b, col: ink, t: 1.1pt, scale: 0.45)
    // (a) Globally Bayesian: t -> y -> x with full connectivity
    txt(42, 40, [(一只)], size: 10pt); txt(176, 36, [Globally 贝叶斯], size: 10.5pt); txt(176, 56, [学习], size: 10.5pt)
    n(78, 104); n(174, 104) // t layer
    n(78, 222); n(174, 222) // y layer
    n(78, 350); n(174, 350) // x layer
    for (x1, x2) in ((78, 174), (78, 78), (174, 174), (174, 78)) { arrow((x1, 104 + 24), (x2, 222 - 24)) }
    for (x1, x2) in ((78, 174), (78, 78), (174, 174), (174, 78)) { arrow((x1, 222 + 24), (x2, 350 - 24)) }
    txt(228, 100, [$t$], size: 11pt); txt(228, 226, [$y$], size: 11pt); txt(228, 350, [$x$], size: 11pt)
    txt(278, 158, [$W_o$], size: 11pt); txt(278, 286, [$W_h$], size: 11pt)
    arrow((236, 350), (236, 250)); arrow((236, 222), (236, 130))
    // (b) Locally Bayesian
    txt(342, 40, [(b)], size: 10pt); txt(512, 36, [Locally 贝叶斯], size: 10.5pt); txt(512, 56, [学习], size: 10.5pt)
    n(460, 104); n(556, 104); n(460, 222); n(556, 222); n(460, 350); n(556, 350)
    // 只相邻连接 t<->y and y<->x
    for (x1, x2) in ((460, 556), (556, 460)) { arrow((x1 - 4, 128), (x2, 198)); arrow((x1 + 4, 128), (x2, 198)) }
    for (x1, x2) in ((460, 556),) { arrow((x1, 246), (x2, 326)); arrow((x2, 246), (x1, 326)) }
    txt(612, 100, [$t$], size: 11pt); txt(612, 226, [$y$], size: 11pt); txt(612, 350, [$x$], size: 11pt)
    txt(692, 158, [$W_o$], size: 11pt); txt(692, 286, [$W_h$], size: 11pt)
    arrow((620, 350), (620, 250)); arrow((620, 222), (620, 130))
    txt(512, 296, [前向: $E(y|x)$], size: 9pt); txt(512, 318, [反向: $hat(y)$], size: 9pt)
    // (c) Factorized Bayesian
    txt(738, 40, [(c)], size: 10pt); txt(898, 36, [Factorized 贝叶斯], size: 10.5pt); txt(898, 56, [学习], size: 10.5pt)
    n(840, 104); n(936, 104); n(840, 222); n(936, 222); n(840, 350); n(936, 350)
    arrow((840, 128), (936, 198)); arrow((936, 128), (840, 198))
    arrow((840, 246), (936, 326)); arrow((936, 246), (840, 326))
    txt(972, 100, [$t$], size: 11pt); txt(972, 226, [$y$], size: 11pt); txt(972, 350, [$x$], size: 11pt)
    txt(804, 158, [$W_o$], size: 11pt); txt(804, 286, [$W_h$], size: 11pt)
    txt(892, 296, [前向: $p(y|x)$], size: 9pt); txt(892, 318, [反向: $p(y|t)$], size: 9pt)
  })
}
