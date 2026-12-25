// =====================================================================
// 图 8.16 —— DNase I 完全/部分消化染色质 → 核小体 DNA 电泳分离
// 原图：figures/fig_8.16.png（797×711）
// 染色质串珠 → 完全消化（单核小体）或部分消化（多聚核小体）
// → 抽提核小体 DNA → 电泳按大小分离。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 797
#let H = 711
#let k = kit(W, H, wcm: 13.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.82pt, lang: "zh", region: "cn")

// 核小体小团（一组小圆点）
#let nucleosome(x, y, s: 1.0) = {
  for (dx, dy) in ((-5, -5), (5, -4), (-4, 5), (6, 5), (0, 0)) {
    circle(x + dx * s, y + dy * s, 4.2 * s, fill: rgb("#1a1a1a"))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部黑色横条（原图截图残留）
  rect(0, 0, W, 48, fill: rgb("#050505"), stroke: none)

  // ---------------- 顶部：染色质串珠 ----------------
  let pts = ((195, 118), (220, 88), (250, 84), (285, 100), (320, 120), (365, 132),
             (410, 126), (450, 112), (490, 108), (530, 100), (565, 76))
  poly(pts, stroke: st(ink, 2pt))
  for p in pts { circle(p.at(0), p.at(1), 8, fill: rgb("#0a0a0a")) }

  // 酶名与分支线
  txt(370, 180, [脱氧核糖核酸酶 I], size: 8.11pt, weight: "bold", anchor: "west")
  ln((350, 152), (350, 242), stroke: st(ink, 2.4pt))
  ln((35, 242), (658, 242), stroke: st(ink, 2.4pt))
  arr((35, 242), (35, 380), t: 2.4pt, scale: 0.6)
  arr((658, 242), (658, 380), t: 2.4pt, scale: 0.6)

  // ---------------- 左侧：完全消化 ----------------
  txt(40, 272, [完全\DNase I\消化], size: 8.11pt, weight: "bold")
  for (x, y) in ((20, 405), (55, 430), (28, 462), (62, 482), (90, 418), (115, 450), (42, 505), (92, 500)) {
    nucleosome(x, y, s: 1.0)
  }

  // ---------------- 右侧：部分消化 ----------------
  txt(530, 280, [部分\DNase I\消化], size: 8.11pt, weight: "bold")
  // 多聚核小体/染色质片段（斜向排列的串珠）
  for i in range(5) {
    let y = 420 + i * 28
    let n = if calc.even(i) { 6 } else { 5 }
    for j in range(n) {
      let x = 470 + j * 54 + (if calc.even(i) { 0 } else { 26 })
      nucleosome(x, y, s: 0.9)
      if j < n - 1 { ln((x + 8, y), (x + 46, y), stroke: st(ink, 1.6pt)) }
    }
  }

  // ---------------- 抽提与电泳 ----------------
  draw.content(P(400, 558), anchor: "center", text(size: 8.11pt, weight: "bold")[
    extract nucleosomal DNA \ from digestion products
  ])
  // 大括号（左右下折，底部中央尖角）
  curve(((35, 505), (35, 610), (70, 622), (350, 630), (398, 645), (440, 632),
         (700, 622), (755, 610), (755, 510)), stroke: st(ink, 3pt))
  txt(400, 678, [通过电泳进行大小分离], size: 8.46pt, weight: "bold")
})
