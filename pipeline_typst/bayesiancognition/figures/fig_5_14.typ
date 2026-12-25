// 图 5.14 —— 主题模型生成文本的示意：结合 LDA 与 HMM 的语法/语义（原图 1334×368）
#import "_kit.typ": *
#let W = 1334
#let H = 368
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // (a) 左：HMM 链 + topic 混合
    txt(18, 42, [(一只)], size: 10pt)
    circle(120, 36, 16, fill: white, stroke: st(ink, 1.0pt)); txt(120, 36, [$theta$], size: 8pt)
    let zx = (42, 84, 138, 200)
    for (i, x) in zx.enumerate() {
      txt(x, 96, [$z_#(i+1)$], size: 7pt)
      ln((120, 52), (x, 82), stroke: st(ink, 0.8pt))
    }
    // 小圆节点 z, w, c
    let zy = 110; let wy = 182; let cy = 254
    for (i, x) in zx.enumerate() {
      circle(x, zy, 13, fill: white, stroke: st(ink, 0.9pt)); txt(x, zy, [$z_#(i+1)$], size: 6.5pt)
      circle(x, wy, 13, fill: white, stroke: st(ink, 0.9pt)); txt(x, wy, [$w_#(i+1)$], size: 6.5pt)
      circle(x, cy, 13, fill: white, stroke: st(ink, 0.9pt)); txt(x, cy, [$c_#(i+1)$], size: 6.5pt)
      arr((x, 124), (x, 168), col: ink, t: 0.8pt, scale: 0.35)
      arr((x, 196), (x, 240), col: ink, t: 0.8pt, scale: 0.35)
    }
    for i in range(3) { arr((zx.at(i) + 14, cy), (zx.at(i + 1) - 14, cy), col: ink, t: 0.8pt, scale: 0.35) }
    // (b) 右：词表与权重
    txt(256, 42, [(b)], size: 10pt)
    rect(380, 62, 610, 194, fill: white, stroke: st(ink, 1.0pt), radius: 8pt)
    let cols = (
      ([网络; 神经; 网络; output; …], "0.5"),
      ([图像; 图像; 物体; 物体; …], "0.4"),
      ([核; 支持; vector; 支持向量机; …], "0.1")
    )
    for (i, (words, wt)) in cols.enumerate() {
      let x = 390 + i * 74
      rect(x, 88, x + 68, 188, fill: white, stroke: st(ink, 0.8pt), radius: 6pt)
      txt(x + 34, 74, wt, size: 8pt)
      txt(x + 34, 138, words, size: 6.5pt)
    }
    // 左侧词表
    rect(292, 202, 360, 300, fill: white, stroke: st(ink, 0.9pt), radius: 6pt)
    txt(326, 252, [在; 带有; 用于; 在; …], size: 6.8pt)
    arr((360, 212), (382, 144), col: ink, t: 0.8pt, scale: 0.4)
    txt(358, 176, [0.8], size: 7.5pt)
    // 右上自环
    draw.line((K.P)(610, 62), (K.P)(628, 28), (K.P)(664, 30), (K.P)(668, 66), (K.P)(634, 72), stroke: st(ink, 0.8pt), mark: (end: "stealth", scale: 0.4))
    txt(678, 44, [0.2], size: 7.5pt)
    // 右下词表
    rect(636, 196, 724, 306, fill: white, stroke: st(ink, 0.9pt), radius: 6pt)
    txt(680, 252, [used; 训练; obtained; described; …], size: 6.4pt)
    arr((678, 188), (678, 196), col: ink, t: 0.8pt, scale: 0.4)
    txt(700, 182, [0.7], size: 7.5pt)
    // 0.9 连接
    ln((636, 252), (360, 252), stroke: st(ink, 0.8pt), mark: (end: "stealth", scale: 0.4))
    txt(500, 262, [0.9], size: 7.5pt)
    // 粗灰箭头
    (K.polygon)(((760, 152), (860, 152), (860, 132), (900, 168), (860, 204), (860, 184), (760, 184)), fill: rgb("#9a9a9a"), stroke: st(rgb("#555555"), 0.8pt))
    // 右侧生成句子
    let sentence = ([网络 used 用于图像], [图像 obtained 带有核], [output described 带有物体], [神经网络训练带有支持向量机图像])
    for (i, s) in sentence.enumerate() {
      txt(930, 120 + i * 30, s, size: 8.5pt, anchor: "west")
    }
  })
}
