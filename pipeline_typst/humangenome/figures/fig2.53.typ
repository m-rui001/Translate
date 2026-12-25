// 图 2.53 —— 偏向基因转换（biased gene conversion）：带热点基序的等位基因被破坏基序的等位基因替换
// 原图 869×1037（含正文的页面截图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 869
#let H = 1037
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#2b4fd8")
  let rd = rgb("#e0503a")
  let hd = ("Segoe Print", "Arial")
  // A/B/C/D 示意（上半）
  let h = 9pt
  txt(4, 30, "A. 双链断裂", size: h, anchor: "west", font: hd)
  txt(500, 30, "C. 交叉伴基因转换", size: h, anchor: "west", font: hd)
  txt(4, 195, "B. 切除与链侵入", size: h, anchor: "west", font: hd)
  txt(500, 195, "D. 仅基因转换", size: h, anchor: "west", font: hd)
  let row(y, col, x0, x1) = ln((x0, y), (x1, y), stroke: st(col, 3pt))
  row(58, bl, 4, 240); row(72, bl, 4, 240); row(90, rd, 4, 240); row(104, rd, 4, 240)
  rect(150, 50, 175, 112, fill: white, stroke: none)
  arr((240, 120), (240, 172), col: ink, t: 1.6pt, scale: 0.5)
  row(215, bl, 4, 162); row(229, bl, 4, 110); row(243, bl, 4, 245)
  row(258, rd, 4, 245); row(272, rd, 4, 245)
  ln((100, 248), (230, 248), stroke: st(bl, 3pt))
  arr((300, 200), (430, 60), col: ink, t: 1.6pt, scale: 0.5)
  arr((300, 200), (430, 290), col: ink, t: 1.6pt, scale: 0.5)
  row(58, rd, 500, 840); row(72, rd, 500, 840); row(90, bl, 500, 840); row(104, bl, 500, 840)
  row(240, bl, 500, 840); row(254, bl, 500, 840); row(270, bl, 500, 840)
  // 正文
  let b1 = "关键在于：在基因转换区域内，由起始染色体（蓝色）被其伙伴（红色）\n拷贝覆盖，因此两条产物染色体在转换区内都变成红色序列。"
  txt(4, 330, b1, size: 7.6pt, anchor: "north-west")
  let b2 = "现在假设一条染色体携带热点基序而另一条不携带（例如某个 SNP 的\n一个等位基因破坏了基序）。那么携带基序的染色体可发起交叉，但其序列\n随后会被另一条无基序染色体经基因转换替换。这就是偏向性基因转换："
  txt(4, 470, b2, size: 7.6pt, anchor: "north-west")
  // 下方面板：MOTIF 与 X 破坏
  row(640, bl, 10, 380); row(655, bl, 10, 380)
  txt(180, 642, "基序", size: 8pt, font: hd, fill: bl)
  row(675, rd, 10, 380); row(690, rd, 10, 380)
  txt(170, 677, "基序", size: 8pt, font: hd, fill: rd)
  ln((155, 670), (225, 690), stroke: st(rd, 2pt)); ln((155, 690), (225, 670), stroke: st(rd, 2pt))
  arr((400, 680), (480, 680), col: ink, t: 1.8pt, scale: 0.5)
  row(640, rd, 510, 850); row(655, rd, 510, 850)
  txt(580, 642, "基序", size: 8pt, font: hd, fill: rd)
  ln((560, 625), (620, 648), stroke: st(rd, 1.6pt)); ln((560, 648), (620, 625), stroke: st(rd, 1.6pt))
  row(675, bl, 510, 850); row(690, bl, 510, 850)
  txt(580, 677, "基序", size: 8pt, font: hd, fill: bl)
  ln((560, 668), (620, 690), stroke: st(rd, 1.6pt)); ln((560, 690), (620, 668), stroke: st(rd, 1.6pt))
  txt(4, 760, "换言之，偏向性基因转换倾向于消除热点！", size: 7.6pt, anchor: "west")
})
