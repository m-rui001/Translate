// 图 1.25 —— 哈迪–温伯格平衡：父母群体随机抽取两个等位基因构成子代
// 原图 3907×1287，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3907
#let H = 1287
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#d6281f")
  let blue = rgb("#2446c7")
  let green = rgb("#39a845")
  let m = 9.5pt
  // 标题
  txt(380, 65, "亲本", size: m, anchor: "west")
  ln((270, 95), (740, 95), stroke: st(ink, 1.6pt))
  txt(1930, 65, "KIDS", size: m, anchor: "west")
  ln((1780, 95), (2200, 95), stroke: st(ink, 1.6pt))
  txt(2650, 65, "PROBABILITIES", size: m, anchor: "west")
  ln((2540, 95), (3400, 95), stroke: st(ink, 1.6pt))
  // 父母群体基因型（约 30 个）
  let genos = (
    (180, 240, "GG"), (320, 200, "AG"), (440, 240, "GG"), (570, 200, "AG"), (720, 240, "AG"),
    (110, 310, "AG"), (280, 300, "AG"), (390, 350, "GG"), (520, 320, "AG"), (650, 300, "GG"),
    (40, 400, "AG"), (200, 390, "AG"), (330, 420, "AG"), (470, 440, "AA"), (620, 420, "AA"),
    (740, 430, "AG"), (160, 490, "GG"), (290, 500, "AG"), (430, 490, "GG"), (590, 500, "AA"),
    (340, 570, "GG"), (200, 580, "AG"), (390, 650, "AG"), (470, 600, "AG"),
  )
  for (x, y, g) in genos {
    let c1 = if g == "GG" { blue } else { red }
    let c2 = if g == "AA" { red } else if g == "GG" { blue } else { blue }
    txt(x, y, g, size: 9pt, fill: c1)
  }
  // 概率框
  rect(950, 820, 1370, 1090, stroke: st(green, 1.8pt))
  txt(980, 890, "PROB(A)=p", size: 9pt, anchor: "west")
  txt(980, 1010, "PROB(G)=q", size: 9pt, anchor: "west")
  // 上方弧形箭头 MOM / DAD
  arr((990, 240), (1540, 160), col: ink, t: 2pt, scale: 0.8)
  txt(1350, 130, "MOM", size: 8.5pt)
  arr((990, 260), (1410, 500), col: ink, t: 2pt, scale: 0.8)
  txt(1150, 330, "DAD", size: 8.5pt)
  // 2×2 方格
  let bx = (1540, 1900, 2140, 2400)
  rect(1540, 240, 2400, 800, stroke: st(ink, 1.8pt))
  ln((1900, 240), (1900, 800), stroke: st(ink, 1.4pt))
  ln((1540, 500), (2400, 500), stroke: st(ink, 1.4pt))
  // 行列表头
  txt(1670, 200, "A", size: 10pt, fill: red)
  txt(2320, 200, "G", size: 10pt, fill: blue)
  txt(1400, 390, "A", size: 10pt, fill: red)
  txt(1400, 650, "G", size: 10pt, fill: blue)
  // 四格
  txt(1680, 360, "AA", size: 9pt, fill: red)
  txt(2070, 370, "AG", size: 9pt)
  txt(1680, 620, "AG", size: 9pt)
  txt(2090, 620, "GG", size: 9pt, fill: blue)
  txt(1790, 445, "p²", size: 9pt)
  txt(2220, 445, "pq", size: 9pt)
  txt(1790, 705, "pq", size: 9pt)
  txt(2220, 705, "q²", size: 9pt)
  // 等号概率框
  rect(2470, 180, 3040, 850, stroke: st(green, 1.8pt))
  txt(2560, 340, "AA", size: 10pt, fill: red, anchor: "west")
  txt(2760, 340, "= p²", size: 10pt, anchor: "west")
  txt(2560, 520, "AG", size: 10pt, anchor: "west")
  txt(2760, 520, "= 2pq", size: 10pt, anchor: "west")
  txt(2560, 710, "GG", size: 10pt, fill: blue, anchor: "west")
  txt(2760, 710, "= q²", size: 10pt, anchor: "west")
  // 右侧说明
  txt(3130, 360, "HARDY-", size: 9pt, anchor: "west")
  txt(3130, 500, "WEINBERG", size: 9pt, anchor: "west")
  txt(3130, 630, "EQUILIBRIUM", size: 9pt, anchor: "west")
  txt(3130, 760, "(HWE)", size: 9pt, anchor: "west")
  arr((2330, 480), (2460, 480), col: ink, t: 1.8pt, scale: 0.7)
})
