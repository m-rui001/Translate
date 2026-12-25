// 图 2.13 —— WF 伪代码：基因型矩阵初始化、逐代添加突变、WF 抽样并复制回 G
// 原图 1567×3135（手绘竖版）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1567
#let H = 3135
#let wcm = 8.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#2b34c9")
  let rd = rgb("#d02a1e")
  let o = rgb("#444444")
  let ring(x, y) = circle(x, y, 9, stroke: st(o, 2.2pt))
  let dot(x, y) = circle(x, y, 7, fill: o)
  let bracket(x0, x1, y0, y1) = {
    pl(((x0 + 25, y0), (x0, y0), (x0, y1), (x0 + 25, y1)), stroke: st(o, 2.8pt))
    pl(((x1 - 25, y0), (x1, y0), (x1, y1), (x1 - 25, y1)), stroke: st(o, 2.8pt))
  }
  // 标题文字
  txt(60, 280, "基因型", size: 6.2pt, anchor: "west")
  txt(80, 380, "MATRIX", size: 6.2pt, anchor: "west")
  txt(150, 470, "G", size: 6.7pt, anchor: "west")
  txt(41, 60, "(SITES)", size: 6pt)
  txt(220, 130, "1 ... L", size: 6pt, anchor: "west")
  let dvd = (500, 560, 620)
  for i in range(3) { dot(360, dvd.at(i)) }
  txt(290, 700, "2N", size: 6pt, anchor: "west")
  txt(1470, 350, "(HAPLOTYPES)", size: 6pt, angle: 90deg)
  // 矩阵1
  bracket(780, 1280, 150, 660)
  // 初始化
  txt(150, 950, "INITIALIZE", size: 6.7pt, anchor: "west")
  bracket(780, 1280, 800, 1200)
  ring(830, 840); ring(905, 840); ring(1220, 840)
  ring(830, 1160); ring(905, 1160); ring(1220, 1160)
  for i in range(3) { dot(850, 890 + i * 60) }
  for i in range(3) { dot(1210, 890 + i * 60) }
  // ITERATE
  txt(45, 1420, "ITERATE:", size: 7.7pt, anchor: "west", fill: bl)
  txt(300, 1560, "ADD", size: 6.7pt, anchor: "west")
  txt(230, 1660, "突变", size: 6.7pt, anchor: "west")
  bracket(780, 1280, 1400, 1800)
  ring(830, 1440); ring(905, 1440); ring(1220, 1440)
  ring(830, 1760); ring(905, 1760); ring(1220, 1760)
  for i in range(3) { dot(850, 1490 + i * 60) }
  for i in range(3) { dot(1210, 1490 + i * 60) }
  // 红色突变竖线
  ln((950, 1530), (950, 1600), stroke: st(rd, 4pt))
  ln((1160, 1630), (1160, 1700), stroke: st(rd, 4pt))
  ln((1030, 1710), (1030, 1780), stroke: st(rd, 4pt))
  // WF SAMPLING
  txt(300, 1960, "WF SAMPLING", size: 7.2pt, anchor: "west")
  txt(380, 2070, "G", size: 7.7pt, anchor: "west")
  arr((530, 2070), (810, 2070), col: o, t: 3pt, scale: 0.8)
  txt(870, 2070, "G′", size: 7.7pt, anchor: "west")
  // 左下矩阵 G
  bracket(30, 520, 2270, 2700)
  ring(70, 2310); ring(145, 2310); ring(450, 2310)
  ring(70, 2660); ring(145, 2660); ring(450, 2660)
  for i in range(3) { dot(90, 2360 + i * 60) }
  for i in range(3) { dot(440, 2360 + i * 60) }
  ln((200, 2400), (200, 2480), stroke: st(rd, 4pt))
  ln((360, 2490), (360, 2570), stroke: st(rd, 4pt))
  ln((260, 2580), (260, 2660), stroke: st(rd, 4pt))
  // 抽样扇形箭头
  for (a, b) in (((530, 2400), (720, 2260)), ((530, 2440), (720, 2450)), ((530, 2500), (720, 2560))) {
    arr(a, b, col: o, t: 2.6pt, scale: 0.7)
  }
  // 右下矩阵 G'
  bracket(590, 1100, 2270, 2700)
  ring(640, 2310); ring(700, 2310); ring(800, 2310); ring(870, 2310); ring(1040, 2310)
  ring(640, 2380); ring(700, 2380); ring(1040, 2380)
  ring(640, 2460); ring(700, 2460); ring(770, 2460); ring(1040, 2460)
  for i in range(3) { dot(800, 2500 + i * 50) }
  ln((900, 2310), (900, 2380), stroke: st(rd, 4pt))
  ln((770, 2420), (770, 2490), stroke: st(rd, 4pt))
  // 回环箭头 COPY G' TO G
  curve(((1080, 2400), (1320, 2600), (1380, 2800), (900, 3050), (400, 3010), (140, 2820), (130, 2740)), stroke: st(o, 3.4pt), mark: (end: "stealth", scale: 0.8, fill: o))
  txt(300, 2820, "COPY G′ TO G", size: 6.2pt, anchor: "west")
})
