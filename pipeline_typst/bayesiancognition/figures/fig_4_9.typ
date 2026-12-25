// 图 4.9 —— 由共同类别 c 生成两种图结构（C=1 与 C=2）（原图 573×361）
#import "_kit.typ": *
#let W = 573
#let H = 361
#let K = kit(W, H, wcm: 11.5)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 11.5cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let node(x, y, s) = { circle(x, y, 20, fill: white, stroke: st(ink, 1.0pt)); txt(x, y, s, size: 9pt) }
    // 顶层 c
    node(286, 30, [c])
    arr((270, 45), (236, 100), col: ink, t: 0.9pt, scale: 0.4)
    arr((302, 45), (322, 100), col: ink, t: 0.9pt, scale: 0.4)
    // 左框 C=1
    rect(22, 130, 268, 330, fill: white, stroke: st(ink, 1.0pt))
    txt(150, 118, [$C = 1$], size: 11pt)
    node(150, 168, [$S$]); node(100, 278, [$X_A$]); node(200, 278, [$X_V$])
    arr((138, 185), (108, 252), col: ink, t: 0.9pt, scale: 0.4)
    arr((162, 185), (192, 252), col: ink, t: 0.9pt, scale: 0.4)
    // 右框 C=2
    rect(300, 130, 548, 330, fill: white, stroke: st(ink, 1.0pt))
    txt(424, 118, [$C = 2$], size: 11pt)
    node(360, 168, [$S_A$]); node(448, 168, [$S_V$]); node(360, 278, [$X_A$]); node(448, 278, [$X_V$])
    arr((360, 188), (360, 258), col: ink, t: 0.9pt, scale: 0.4)
    arr((448, 188), (448, 258), col: ink, t: 0.9pt, scale: 0.4)
    // 小头像与气泡示意
    circle(62, 178, 12, fill: rgb("#e8c8a0"), stroke: st(rgb("#8a6a50"), 0.7pt))
    (K.ellipse)(55, 165, 18, 10, fill: white, stroke: st(ink, 1.0pt))
    circle(312, 165, 12, fill: rgb("#e8c8a0"), stroke: st(rgb("#8a6a50"), 0.7pt))
    (K.ellipse)(305, 152, 18, 10, fill: white, stroke: st(ink, 1.0pt))
    circle(510, 172, 12, fill: rgb("#e8c8a0"), stroke: st(rgb("#8a6a50"), 0.7pt))
  })
}
