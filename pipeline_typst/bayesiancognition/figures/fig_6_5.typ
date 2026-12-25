// 图 6.5 —— 混合模型的盘式记号：π、类别参数 μ^(j)/σ^(j) 与实例 z_i/x_i（原图 190×268）
#import "_kit.typ": *
#let W = 190
#let H = 268
#let K = kit(W, H, wcm: 4.4)
#let (rect, txt, arr, circle) = (K.rect, K.txt, K.arr, K.circle)
#set page(width: 4.4cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    circle(95, 30, 20, fill: white, stroke: st(ink, 1.1pt)); txt(95, 30, [$pi$], size: 10pt)
    // 左盘 k 个类别
    rect(16, 108, 98, 258, fill: white, stroke: st(ink, 1.1pt))
    circle(50, 136, 17, fill: white, stroke: st(ink, 1.1pt)); txt(50, 136, [$mu^((j))$], size: 8.5pt)
    circle(50, 190, 17, fill: white, stroke: st(ink, 1.1pt)); txt(50, 190, [$sigma^((j))$], size: 8.5pt)
    txt(86, 244, [$k$], size: 9pt)
    // 右盘 n 个实例
    rect(78, 68, 178, 258, fill: white, stroke: st(ink, 1.1pt))
    circle(128, 92, 17, fill: white, stroke: st(ink, 1.1pt)); txt(128, 92, [$z_i$], size: 9pt)
    arr((128, 110), (128, 138), col: ink, t: 0.9pt, scale: 0.45)
    circle(128, 164, 17, fill: white, stroke: st(ink, 1.1pt)); txt(128, 164, [$x_i$], size: 9pt)
    txt(160, 240, [$n$], size: 9pt)
    arr((67, 144), (112, 156), col: ink, t: 0.9pt, scale: 0.4)
    arr((67, 192), (112, 172), col: ink, t: 0.9pt, scale: 0.4)
    arr((80, 45), (78, 60), col: ink, t: 0.9pt, scale: 0.4)
  })
}
