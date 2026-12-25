// 图 3.12 —— 给定 G_i 与 P 计算个体来自 Pop1/Pop2 的似然与后验概率
// 原图 1568×466 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 466
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let yel = rgb("#eef0c8")
  let hd = ("Segoe Print", "Comic Sans MS")
  let snp = ("0", "2", "1", "2", "0")
  let p1 = (".3", ".8", ".6", ".6", ".2")
  let p2 = (".6", ".5", ".3", ".8", ".6")
  let t1 = (".49", ".64", ".48", ".36", ".64")
  let t2 = (".16", ".25", ".42", ".64", ".16")
  let xs = (230, 380, 530, 680, 830)
  // 顶部 SNPs 线
  ln((230, 40), (860, 40), stroke: st(o, 4pt))
  txt(520, 20, "SNP 位点", size: 6pt, font: hd)
  // 列高亮
  for x in xs { rect(x - 20, 85, x + 45, 560, fill: yel, stroke: none) }
  // G_i 行
  txt(110, 100, "G", size: 6.3pt); txt(140, 112, "i", size: 6.5pt); txt(170, 100, "=", size: 6.3pt)
  txt(185, 90, "[", size: 8.4pt)
  for (i, v) in snp.enumerate() { txt(xs.at(i), 100, v, size: 6.3pt) }
  txt(880, 90, "]", size: 8.4pt)
  // P 行
  txt(100, 200, "P", size: 6.3pt); txt(160, 200, "=", size: 6.3pt)
  txt(185, 160, "[", size: 12.7pt)
  for (i, v) in p1.enumerate() { txt(xs.at(i), 190, v, size: 6.3pt) }
  for (i, v) in p2.enumerate() { txt(xs.at(i), 250, v, size: 6.3pt) }
  txt(880, 160, "]", size: 12.7pt)
  // 似然行
  txt(15, 330, "Pr[G", size: 6pt); txt(110, 342, "i", size: 6.5pt); txt(135, 330, "|k=1] =", size: 6pt)
  for (i, v) in t1.enumerate() { txt(xs.at(i), 330, v, size: 6pt) }
  for i in range(4) { txt(xs.at(i + 1) - 65, 315, "*", size: 6pt) }
  txt(950, 330, "= 0.0347", size: 6pt, anchor: "west")
  txt(15, 430, "Pr[G", size: 6pt); txt(110, 442, "i", size: 6.5pt); txt(135, 430, "|k=2] =", size: 6pt)
  for (i, v) in t2.enumerate() { txt(xs.at(i), 430, v, size: 6pt) }
  for i in range(4) { txt(xs.at(i + 1) - 65, 415, "*", size: 6pt) }
  txt(950, 430, "= 0.0017", size: 6pt, anchor: "west")
  // 右侧后验
  txt(1180, 180, "P(k=1|G", size: 7.2pt); txt(1330, 194, "i", size: 6.5pt); txt(1355, 180, ")", size: 7.2pt)
  txt(1200, 240, "=", size: 7.2pt)
  ln((1260, 270), (1450, 270), stroke: st(o, 4pt))
  txt(1340, 250, "0.0347", size: 6.7pt)
  txt(1340, 310, "0.0347 + 0.0017", size: 6.7pt)
  txt(1200, 400, "= 0.95", size: 7.6pt)
  rect(1330, 360, 1470, 430, stroke: st(o, 5pt))
})
