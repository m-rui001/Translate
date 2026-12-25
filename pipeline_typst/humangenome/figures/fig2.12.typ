// 图 2.12 —— 单倍型的 Wright-Fisher 模型：突变（蓝色）与新突变（红色）进入基因库，再抽样到下一代
// 原图 2948×1383，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2948
#let H = 1383
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#2b34c9")
  let rd = rgb("#d02a1e")
  let xm(x, y, col) = {
    ln((x - 12, y - 12), (x + 12, y + 12), stroke: st(col, 2.6pt))
    ln((x - 12, y + 12), (x + 12, y - 12), stroke: st(col, 2.6pt))
  }
  txt(900, 110, "突变", size: 15pt)
  txt(1900, 110, "SAMPLING", size: 15pt)
  // 第一组染色体（左）
  for (i, y) in ((0, 250), (1, 330), (2, 410), (3, 490), (4, 660)) {
    ln((20, y), (720, y), stroke: st(rgb("#444444"), 2pt))
  }
  // 蓝叉位置
  let xs1 = ((60, 260), (420, 260), (140, 340), (620, 340), (300, 420), (500, 420), (570, 500))
  for (x, y) in xs1 { xm(x, y, bl) }
  for i in range(4) { circle(290, 520 + i * 26, 5, fill: rgb("#444444")) }
  xm(560, 670, bl)
  // 箭头
  arr((760, 420), (1010, 420), col: rgb("#444444"), t: 3pt, scale: 0.8)
  // 第二组染色体（中）
  for i in range(5) {
    let y = 250 + i * 80
    ln((1060, y), (1710, y), stroke: st(rgb("#444444"), 2pt))
  }
  ln((1060, 660), (1710, 660), stroke: st(rgb("#444444"), 2pt))
  let xs2 = ((1200, 260), (1450, 260), (1550, 280), (1650, 320), (1350, 350), (1500, 400), (1640, 470), (1200, 420), (1400, 420), (1590, 500), (1600, 520), (1230, 680), (1650, 650))
  for (j, (x, y)) in xs2.enumerate() { xm(x, y, if j == 2 or j == 10 or j == 11 { rd } else { bl }) }
  for i in range(4) { circle(1400, 520 + i * 26, 5, fill: rgb("#444444")) }
  // 抽样箭头（扇形）
  for (a, b) in (((1750, 300), (2040, 260)), ((1750, 330), (2040, 360)), ((1750, 350), (2040, 300)), ((1750, 430), (2040, 540)), ((1750, 460), (2040, 440)), ((1750, 660), (2040, 370))) {
    arr(a, b, col: rgb("#444444"), t: 2.4pt, scale: 0.6)
  }
  // 第三组染色体（右）
  for i in range(5) {
    let y = 250 + i * 80
    ln((2090, y), (2800, y), stroke: st(rgb("#444444"), 2pt))
  }
  ln((2090, 660), (2800, 660), stroke: st(rgb("#444444"), 2pt))
  for (j, (x, y)) in ((2230, 260), (2340, 260), (2650, 260), (2430, 320), (2750, 320), (2160, 350), (2380, 350), (2610, 350), (2700, 410), (2240, 430), (2730, 470), (2750, 500), (2720, 660)).enumerate() {
    xm(x, y, if j == 2 or j == 3 or j == 8 or j == 10 or j == 11 { rd } else { bl })
  }
  for i in range(4) { circle(2430, 520 + i * 26, 5, fill: rgb("#444444")) }
  // 底部回环箭头 COPY G' TO G
  curve(((2740, 760), (2700, 1180), (1700, 1320), (700, 1260), (280, 1080), (200, 820)), stroke: st(rgb("#444444"), 3.2pt), mark: (end: "stealth", scale: 0.8, fill: rgb("#444444")))
})
