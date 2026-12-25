// 图 5.4 —— 混合模型：类别级参数 μ^(j)、σ^(j) 与实例 z_i、x_i（原图 226×315）
#import "_kit.typ": *
#let W = 226
#let H = 315
#let K = kit(W, H, wcm: 4.6)
#let (rect, txt, arr, circle) = (K.rect, K.txt, K.arr, K.circle)
#set page(width: 4.6cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 左盘（k 个类别）
    rect(18, 140, 122, 300, fill: white, stroke: st(ink, 1.1pt))
    circle(50, 175, 21, fill: white, stroke: st(ink, 1.1pt)); txt(50, 175, [$mu^((j))$], size: 9pt)
    circle(50, 236, 21, fill: white, stroke: st(ink, 1.1pt)); txt(50, 236, [$sigma^((j))$], size: 9pt)
    txt(104, 286, [$k$], size: 10pt)
    // 右盘（n 个实例）
    rect(112, 88, 210, 300, fill: white, stroke: st(ink, 1.1pt))
    circle(158, 112, 20, fill: white, stroke: st(ink, 1.1pt)); txt(158, 112, [$pi$], size: 10pt)
    arr((158, 133), (158, 164), col: ink, t: 1.0pt, scale: 0.5)
    circle(158, 188, 21, fill: white, stroke: st(ink, 1.1pt)); txt(158, 188, [$z_i$], size: 10pt)
    arr((158, 210), (158, 246), col: ink, t: 1.0pt, scale: 0.5)
    circle(158, 272, 21, fill: white, stroke: st(ink, 1.1pt)); txt(158, 272, [$x_i$], size: 10pt)
    txt(190, 286, [$n$], size: 10pt)
    // 从 μ、σ 指向 x
    arr((70, 183), (140, 262), col: ink, t: 1.0pt, scale: 0.45)
    arr((71, 236), (137, 272), col: ink, t: 1.0pt, scale: 0.45)
  })
}
