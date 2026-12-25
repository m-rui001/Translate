// 图 3.2 —— 基因型矩阵 G：行=个体 i，列=SNP 位点 l，元素 g_il
// 原图 1568×581 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 581
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let rd = rgb("#f0503a")
  let w = 6pt
  txt(20, 80, "G", size: 12.7pt)
  // 矩阵框
  rect(470, 170, 1130, 1130, fill: rgb("#d0d0d0"), stroke: st(o, w))
  // 顶部 SNP 编号
  txt(700, 60, "SNP 位点", size: 11pt)
  let snp = ("1", "2", "•", "•", "•", "•", "•", "•", "•", "•", "•", "•", "•", "L")
  for (i, s) in snp.enumerate() {
    txt(485 + i * 47, 140, s, size: 7.1pt, anchor: "west")
  }
  ln((470, 165), (465, 165), stroke: st(o, w))
  // 左侧个体编号
  txt(20, 380, "个体", size: 11pt, anchor: "west")
  txt(50, 220, "1", size: 7.1pt)
  txt(62, 280, "2", size: 7.1pt)
  for i in range(7) { circle(80, 330 + i * 55, 4, fill: o, stroke: none) }
  txt(62, 690, "I", size: 7.1pt)
  // 红虚线行
  let dash = (465, 480) // 行 y
  let y = 480
  txt(420, y, "g", size: 8.3pt, fill: rd); txt(440, y + 12, "i1", size: 6pt, fill: rd)
  ln((470, y), (1125, y), stroke: st(rd, 5pt), dash: "dashed")
  txt(1128, y, "g", size: 8.3pt, fill: rd); txt(1150, y + 12, "iL", size: 6pt, fill: rd)
  // 右侧标注与箭头
  curve(((1175, 460), (1210, 430), (1250, 420)), stroke: st(rd, 5pt), mark: (end: "stealth", scale: 0.7, fill: rd))
  txt(1230, 390, "基因型", size: 11.5pt, fill: rd, anchor: "west")
  txt(1235, 470, "个体", size: 11.5pt, fill: rd, anchor: "west")
  txt(1470, 470, "i", size: 11.5pt, fill: rd, anchor: "west")
})
