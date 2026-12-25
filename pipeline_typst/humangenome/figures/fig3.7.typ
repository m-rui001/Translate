// 图 3.7 —— 群体水平数据视角：矩阵 P 的行=群体 k，列=SNP 位点 l，元素 p_kl
// 原图 1568×424 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 424
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#2a2ad0")
  let rd = rgb("#f0503a")
  let gy = rgb("#c8c8c8")
  let w = 6pt
  txt(40, 80, "P", size: 12.7pt)
  rect(300, 150, 1310, 770, fill: gy, stroke: none)
  // 方括号
  ln((290, 130), (290, 790), stroke: st(o, w)); ln((290, 130), (320, 130), stroke: st(o, w)); ln((290, 790), (320, 790), stroke: st(o, w))
  ln((1320, 130), (1320, 790), stroke: st(o, w)); ln((1290, 130), (1320, 130), stroke: st(o, w)); ln((1290, 790), (1320, 790), stroke: st(o, w))
  txt(790, 40, "SNP 位点", size: 9.9pt)
  let cols = (("1", 350), ("2", 440), ("•", 520), ("•", 620), ("•", 720), ("•", 820), ("•", 920), ("•", 1020), ("•", 1120), ("L", 1250))
  for (s, x) in cols { txt(x, 110, s, size: 7.7pt) }
  txt(720, 330, "群体", size: 8.8pt)
  let rows = (("1", 180), ("2", 240), ("•", 310), ("•", 340), ("•", 370), ("K", 700))
  for (s, y) in rows { txt(250, y, s, size: 8.3pt) }
  // 橙色列
  for (s, y) in (("p", 160), ("p", 250), ("p", 600)) {
    txt(870, y, "p", size: 7.7pt, fill: rd)
    txt(910, y + 8, "1l", size: 6pt, fill: rd)
  }
  ln((900, 290), (900, 570), stroke: st(rd, 4pt), dash: "dashed")
  // 蓝色行
  for (s, x) in (("p", 430), ("p", 480), ("p", 1220)) {
    txt(x, 455, "p", size: 7.7pt, fill: blue)
  }
  txt(510, 462, "k1", size: 6pt, fill: blue); txt(1240, 462, "kL", size: 6pt, fill: blue)
  ln((470, 440), (1240, 440), stroke: st(blue, 4pt), dash: "dashed")
  // 说明箭头
  curve(((1340, 430), (1390, 430), (1420, 420)), stroke: st(blue, 4pt), mark: (end: "stealth", scale: 0.8, fill: blue))
  txt(1360, 480, "群体中所有", size: 8.3pt, fill: blue)
  txt(1360, 540, "SNP 的", size: 8.3pt, fill: blue)
  txt(1360, 600, "频率", size: 8.3pt, fill: blue)
  txt(1480, 660, "k", size: 8.3pt, fill: blue)
  curve(((900, 660), (880, 700), (860, 720)), stroke: st(rd, 4pt), mark: (end: "stealth", scale: 0.8, fill: rd))
  txt(880, 760, "SNP l 的", size: 8.3pt, fill: rd)
  txt(880, 820, "频率", size: 8.3pt, fill: rd)
})
