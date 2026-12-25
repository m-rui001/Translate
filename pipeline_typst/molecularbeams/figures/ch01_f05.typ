// 图 1.5：Norman F. Ramsey《Molecular Beams》（牛津大学出版社，1956）扉页
// 原图 586×1144 px；版面为居中排版的扉页文字，背景为略带灰度的纸张。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 586
#let H = 1144
#let w-cm = 9
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#context canvas({
  // 纸张底色（略带暖灰的扫描页）
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f6f5f2"), stroke: none)
  // 左侧装订阴影
  draw.rect(P(0, 0), P(28, H), fill: rgb("#efeee9"), stroke: none)
  draw.line(P(28, 0), P(28, H), stroke: 0.5pt + rgb("#d8d6d0"))

  // ---- 书名（大号衬线体，两行） ----
  draw.content(P(293, 160), text(size: 28pt, font: "Times New Roman")[MOLECULAR])
  draw.content(P(293, 245), text(size: 28pt, font: "Times New Roman")[BEAMS])

  // ---- 作者与头衔 ----
  draw.content(P(293, 345), text(size: 7pt, font: "Times New Roman")[BY])
  draw.content(P(293, 395), text(size: 13pt, font: "Times New Roman")[NORMAN F. RAMSEY])
  draw.content(P(293, 440), text(size: 6pt, font: "Times New Roman")[PROFESSOR OF PHYSICS AND])
  draw.content(P(293, 462), text(size: 6pt, font: "Times New Roman")[JOHN SIMON GUGGENHEIM FELLOW])
  draw.content(P(293, 484), text(size: 6pt, font: "Times New Roman")[HARVARD UNIVERSITY])

  // ---- 出版信息（页面下部） ----
  draw.content(P(293, 1000), text(size: 7pt, font: "Times New Roman")[OXFORD])
  draw.content(P(293, 1030), text(size: 10pt, font: "Times New Roman")[AT THE CLARENDON PRESS])
  draw.content(P(293, 1078), text(size: 9pt, font: "Times New Roman")[1956])
})
