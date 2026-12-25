// 图 2.21 —— 家系中分支长度的例子：b_i 与 T_k 的关系及突变数期望
// 原图 3081×1170，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3081
#let H = 1170
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e0403a")
  let o = rgb("#333333")
  let leaf(x, y) = circle(x, y, 16, stroke: st(rd, 4pt))
  // 左树
  let lx = (40, 140, 280, 390, 500, 640)
  for x in lx { leaf(x, 1080) }
  ln((40, 1064), (40, 730), stroke: st(rd, 4pt)); ln((140, 1064), (140, 730), stroke: st(rd, 4pt)); ln((40, 730), (140, 730), stroke: st(rd, 4pt))
  ln((90, 730), (90, 170), stroke: st(rd, 4pt)); ln((90, 170), (640, 170), stroke: st(rd, 4pt))
  ln((640, 1064), (640, 170), stroke: st(rd, 4pt))
  ln((280, 1064), (280, 460), stroke: st(rd, 4pt)); ln((280, 460), (390, 460), stroke: st(rd, 4pt))
  ln((390, 1064), (390, 820), stroke: st(rd, 4pt)); ln((500, 1064), (500, 820), stroke: st(rd, 4pt)); ln((390, 820), (500, 820), stroke: st(rd, 4pt))
  ln((452, 820), (452, 460), stroke: st(rd, 4pt))
  // 右树
  let rx = (820, 920, 1000, 1100, 1210, 1320)
  for x in rx { leaf(x, 1080) }
  ln((820, 1064), (820, 220), stroke: st(rd, 4pt)); ln((820, 220), (1210, 220), stroke: st(rd, 4pt))
  ln((1210, 1064), (1210, 580), stroke: st(rd, 4pt)); ln((1210, 580), (1100, 580), stroke: st(rd, 4pt))
  ln((1000, 1064), (1000, 580), stroke: st(rd, 4pt))
  ln((1000, 1064), (1000, 790), stroke: st(rd, 4pt))
  ln((1000, 790), (1100, 790), stroke: st(rd, 4pt)); ln((1100, 1064), (1100, 790), stroke: st(rd, 4pt))
  ln((1050, 790), (1050, 580), stroke: st(rd, 4pt)); ln((1050, 580), (1100, 580), stroke: st(rd, 4pt))
  ln((1320, 1064), (1320, 580), stroke: st(rd, 4pt)); ln((1100, 580), (1320, 580), stroke: st(rd, 4pt))
  ln((920, 1064), (920, 220), stroke: st(rd, 4pt))
  // 分支长度标签
  txt(750, 380, "b₁", size: 13pt)
  txt(1270, 380, "b₂", size: 13pt)
  txt(930, 650, "b₃", size: 13pt)
  txt(1160, 650, "b₄", size: 13pt)
  txt(1048, 880, "b₅", size: 13pt)
  txt(1155, 880, "b₆", size: 13pt)
  // T 括号
  let bracket(x, y0, y1, lab) = {
    ln((x, y0), (x, y1), stroke: st(o, 2pt))
    ln((x - 14, y0), (x + 14, y0), stroke: st(o, 2pt))
    ln((x - 14, y1), (x + 14, y1), stroke: st(o, 2pt))
    txt(x + 120, (y0 + y1) / 2, lab, size: 15pt)
  }
  bracket(1440, 170, 580, "T₂")
  bracket(1440, 580, 790, "T₃")
  bracket(1440, 790, 1080, "T₄")
  // 方程
  txt(1760, 80, "b₁ = T₂ + T₃ + T₄", size: 14pt, anchor: "west")
  txt(1760, 250, "b₂ = T₄", size: 14pt, anchor: "west")
  txt(1760, 420, "b₃ = T₃ + T₄", size: 14pt, anchor: "west")
  txt(1760, 590, "b₄ = T₃", size: 14pt, anchor: "west")
  txt(1760, 760, "b₅ = b₆ = T₄", size: 14pt, anchor: "west")
  txt(1760, 900, "nᵢ ~ Pois(μbᵢL)", size: 14pt, anchor: "west")
  txt(1760, 1060, "E(nᵢ) = μbᵢL", size: 14pt, anchor: "west")
})
