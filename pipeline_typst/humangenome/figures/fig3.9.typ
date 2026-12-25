// 图 3.9 —— 页面截图：Q 矩阵、无混合模型下基因型抽样示意与 Hardy-Weinberg 概率公式
// 原图 885×1189
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 885
#let H = 1189
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let rd = rgb("#f0503a")
  let gy = rgb("#c8c8c8")
  let hd = ("Segoe Print", "Comic Sans MS")
  // 顶部残行
  txt(2, 8, "topic k. I'll give another example of this shortly.", size: 6.7pt, anchor: "west")
  // Q 矩阵
  txt(120, 60, "Q", size: 8.9pt, font: hd)
  rect(250, 70, 395, 235, fill: gy, stroke: st(o, 2.5pt))
  txt(320, 50, "群体", size: 6.1pt, font: hd)
  for (s, x) in (("1", 260), ("2", 290), ("•", 320), ("•", 340), ("K", 360)) { txt(x, 88, s, size: 6.1pt, font: hd) }
  for (s, y) in (("1", 100), ("2", 122), ("•", 140), ("•", 158), ("•", 176), ("•", 194), ("•", 212), ("I", 228)) { txt(240, y, s, size: 6pt, font: hd) }
  txt(190, 145, "个体", size: 6.1pt, font: hd)
  txt(257, 165, "q", size: 6pt, font: hd, fill: rd); txt(270, 168, "i1", size: 6pt, font: hd, fill: rd)
  for i in range(4) { circle(300 + i * 9, 165, 1.8, fill: rd, stroke: none) }
  txt(360, 165, "q", size: 6pt, font: hd, fill: rd); txt(375, 168, "iK", size: 6pt, font: hd, fill: rd)
  curve(((380, 155), (420, 145), (445, 135)), stroke: st(rd, 1.5pt), mark: (end: "stealth", scale: 0.5, fill: rd))
  txt(455, 135, "ANCESTRY OF", size: 6.1pt, font: hd, fill: rd)
  txt(450, 165, "INDIVIDUAL i", size: 6.1pt, font: hd, fill: rd)
  // 正文
  txt(2, 290, "We'll use $Q_i$ to indicate a single row of $Q$ – the ancestry vector for indi-", size: 6.7pt, anchor: "west")
  txt(2, 312, "vidual $i$.", size: 6.7pt, anchor: "west")
  txt(2, 355, "A generative model ³⁷¹. Now consider an individual $i$. Suppose I tell you", size: 6.7pt, anchor: "west")
  txt(2, 377, "their ancestry, $Q_i$, and the allele frequencies, $P$. How do we model their", size: 6.7pt, anchor: "west")
  txt(2, 399, "genotype $G_i$?", size: 6.7pt, anchor: "west")
  txt(2, 440, "To start, we'll assume that an individual's genome comes entirely from a", size: 6.7pt, anchor: "west")
  txt(2, 462, "single population – this is known as a no-admixture model. Suppose that", size: 6.7pt, anchor: "west")
  txt(2, 484, "individual $i$ comes from population $k$. Then $Q_i$ will have a single entry of", size: 6.7pt, anchor: "west")
  txt(2, 506, "1 in population $k$, and 0 for the other populations: e.g., {0, 0, 0, 1, 0}.", size: 6.7pt, anchor: "west")
  txt(2, 548, "The genotype at SNP $l$ results from a random sampling process like this:", size: 6.7pt, anchor: "west")
  // 中间示意
  let mx = 130
  let my = 600
  txt(mx + 60, my, "Q:", size: 6.7pt, font: hd)
  for i in range(5) {
    let x = mx + 110 + i * 28
    rect(x, my - 18, x + 28, my + 18, fill: if i == 3 { rgb("#333333") } else { white }, stroke: st(o, 1.2pt))
  }
  // P_l 列
  txt(430, my - 35, "P", size: 6.7pt, font: hd); txt(443, my - 27, "l", size: 6pt, font: hd)
  for i in range(5) {
    let y = my - 50 + i * 28
    rect(430, y, 462, y + 28, fill: if i == 3 { rgb("#333333") } else { white }, stroke: st(o, 1.2pt))
  }
  txt(500, my - 35, "RANDOM", size: 6.7pt, font: hd); txt(505, my - 10, "基因型", size: 6.7pt, font: hd)
  // 箭头
  curve(((338, my + 10), (370, my + 40), (420, my + 20)), stroke: st(o, 1.2pt), mark: (end: "stealth", scale: 0.5, fill: o))
  curve(((462, my + 40), (490, my + 10), (520, my - 20)), stroke: st(o, 1.2pt), mark: (end: "stealth", scale: 0.5, fill: o))
  curve(((462, my + 70), (500, my + 80), (540, my + 70)), stroke: st(o, 1.2pt), mark: (end: "stealth", scale: 0.5, fill: o))
  txt(545, my - 30, "O", size: 10pt, font: hd)
  txt(550, my + 5, "+", size: 7.8pt, font: hd)
  txt(550, my + 45, "i", size: 8.9pt, font: hd)
  txt(585, my + 5, "] → g", size: 7.8pt, font: hd); txt(680, my + 12, "il", size: 6pt); txt(700, my + 5, "= 1", size: 7.8pt, font: hd)
  // 公式段
  txt(2, 740, "More formally, the genotype probabilities for SNP $l$ are:", size: 6.7pt, anchor: "west")
  let fx = 300
  txt(fx, 780, "$Pr(g_(i,l) = 0) = (1 - p_(k,l))^2$", size: 7.2pt, anchor: "west")
  txt(fx + 5, 815, "$Pr(g_(i,l) = 1) = 2 p_(k,l) (1 - p_(k,l))$", size: 7.2pt, anchor: "west")
  txt(fx + 5, 850, "$Pr(g_(i,l) = 2) = p_(k,l)^2$", size: 7.2pt, anchor: "west")
  txt(845, 850, "(3.1)", size: 6.1pt, anchor: "east")
  txt(2, 895, "where $p_(k,l)$ is the relevant allele frequency for the population and SNP.", size: 6.7pt, anchor: "west")
  txt(2, 917, "These are simply the Hardy Weinberg proportions for population $k$.", size: 6.7pt, anchor: "west")
})
