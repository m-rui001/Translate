// 图 2.27 —— 穿过瓶颈的合并：瓶颈内合并加快，少数古老谱系拥有大量后代
// 原图 877×1055（含正文的页面截图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 877
#let H = 1055
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#333333")
  let rd = rgb("#d9534f")
  let cols = (rgb("#2fa548"), rgb("#8e44ad"), rgb("#e04a2a"), rgb("#3050d8"), rgb("#e8c21e"))
  txt(4, 18, "ance in allele frequencies: some alleles increase dramatically, while others", size: 8.7pt, anchor: "west")
  txt(4, 50, "decrease:", size: 8.7pt, anchor: "west")
  // 四个烧瓶
  let centers = (125, 355, 565, 770)
  for (i, cx) in centers.enumerate() {
    let sc = if i == 2 { 0.62 } else { 1.0 }
    let w = 118 * sc
    let yb = 250
    let hh = 130 * sc
    curve(((cx - 10, 95), (cx - 10, 120), (cx - w / 2, 135), (cx - w / 2, yb - 30), (cx - w / 3, yb - 4), (cx, yb), (cx + w / 3, yb - 4), (cx + w / 2, yb - 30), (cx + w / 2, 135), (cx + 10, 120), (cx + 10, 95)), stroke: st(o, 1.8pt))
    let n = if i == 2 { 5 } else { 18 }
    for j in range(n) {
      let ang = calc.rem(j * 137 + i * 41, 360) * 1deg
      let rr = calc.sqrt(calc.rem(j * 61 + i * 29, 1000) / 1000.0)
      let x = cx + w * 0.34 * rr * calc.cos(ang)
      let y = yb - hh * 0.30 - hh * 0.30 * rr * calc.sin(ang)
      let ci = if i == 2 { if j < 2 { 0 } else { 1 } } else if i == 3 { if calc.rem(j, 7) == 0 { 4 } else if calc.rem(j, 2) == 0 { 0 } else { 1 } } else { calc.rem(j * 7 + i * 3, 5) }
      circle(x, y, 6, fill: cols.at(calc.rem(ci, 5)), stroke: none)
    }
    if i < 3 {
      curve(((cx + 70, 190), (cx + 80, 160), (cx + 100, 165), (cx + 110, 180)), stroke: st(o, 2pt), mark: (end: "stealth", scale: 0.5, fill: o))
    }
  }
  // 瓶颈阶梯
  ln((20, 280), (860, 280), stroke: st(o, 2.4pt))
  ln((440, 280), (440, 320), stroke: st(o, 2.4pt))
  ln((440, 320), (630, 320), stroke: st(o, 2.4pt))
  ln((630, 320), (630, 280), stroke: st(o, 2.4pt))
  let hand = ("Segoe Print", "Arial")
  txt(130, 305, "POPULATION SIZE", size: 6pt, anchor: "west", font: hand)
  txt(505, 302, "BOTTLENECK", size: 6pt, font: hand)
  ln((310, 290), (310, 350), stroke: st(o, 1.6pt), mark: (start: "stealth", end: "stealth", scale: 0.5, fill: o))
  // 正文
  let body1 = "Of course, we can also think of this in terms of the coalescent. Remember that the rate of coalescence is k(k − 1)/4N per generation. If our model allows N to vary with time then, when N decreases, the rate of coalescence will increase at an inverse rate."
  txt(4, 375, body1, size: 9.1pt, anchor: "north-west")
  let body2 = "This means that we will get an increased rate of coalescence within the bottleneck, and fewer ancient lineages. The few lineages that predate the bottleneck are likely to have many descendants:"
  txt(4, 490, body2, size: 9.1pt, anchor: "north-west")
  // 底部合并树
  txt(540, 580, "INCREASED", size: 6pt, font: hand)
  txt(560, 600, "溯祖", size: 6pt, font: hand)
  arr((520, 615), (520, 660), col: ink, t: 1.4pt, scale: 0.4)
  let tx = 120
  ln((tx, 790), (tx, 930), stroke: st(rd, 2.4pt))
  ln((tx, 790), (tx + 60, 790), stroke: st(rd, 2.4pt))
  ln((tx, 930), (tx + 60, 930), stroke: st(rd, 2.4pt))
  ln((tx + 60, 790), (tx + 360, 790), stroke: st(rd, 2.4pt))
  ln((tx + 60, 930), (tx + 360, 930), stroke: st(rd, 2.4pt))
  // 上支
  ln((tx + 360, 790), (tx + 360, 760), stroke: st(rd, 2.4pt)); ln((tx + 360, 760), (tx + 480, 760), stroke: st(rd, 2.4pt))
  ln((tx + 480, 760), (tx + 480, 700), stroke: st(rd, 2.4pt)); ln((tx + 480, 700), (tx + 660, 700), stroke: st(rd, 2.4pt))
  for (dy, y0) in ((30, 700), (60, 730), (30, 760)) {
    ln((tx + 660, y0), (tx + 700, y0), stroke: st(rd, 2.4pt))
  }
  ln((tx + 660, 715), (tx + 760, 715), stroke: st(rd, 2.4pt))
  // 下支
  ln((tx + 360, 930), (tx + 360, 890), stroke: st(rd, 2.4pt)); ln((tx + 360, 890), (tx + 480, 890), stroke: st(rd, 2.4pt))
  ln((tx + 480, 890), (tx + 480, 850), stroke: st(rd, 2.4pt)); ln((tx + 480, 850), (tx + 760, 850), stroke: st(rd, 2.4pt))
  // 彩点
  circle(tx + 150, 790, 4, fill: rgb("#8e44ad"))
  circle(tx + 360, 930, 4, fill: rgb("#2fa548"))
  circle(tx + 690, 700, 4, fill: rgb("#e8c21e"))
  // 末端叶点
  for y in (700, 715, 730, 760, 850, 880, 900, 930) {
    ln((tx + 740, y), (tx + 760, y), stroke: st(rd, 1.6pt))
    circle(tx + 765, y, 4, fill: rd)
  }
  // 底部群体大小
  ln((20, 1010), (860, 1010), stroke: st(o, 2.4pt))
  ln((440, 1010), (440, 1040), stroke: st(o, 2.4pt))
  ln((440, 1040), (630, 1040), stroke: st(o, 2.4pt))
  ln((630, 1040), (630, 1010), stroke: st(o, 2.4pt))
})
