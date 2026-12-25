// 图 2.37 —— 合并过程产生单倍型结构（A. 带突变的树 B. 9 条单倍型）
// 原图 2623×1547，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2623
#let H = 1547
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e0403a")
  let o = rgb("#333333")
  let bl = rgb("#5b7fa5")
  let h = 12pt
  txt(10, 60, "A. GENEALOGY WITH MUTATIONS", size: h, anchor: "west")
  txt(1220, 60, "B. RESULTING HAPLOTYPES", size: h, anchor: "west")
  // 树
  let tx = 250
  // 根
  ln((tx, 150), (tx, 370), stroke: st(o, 3pt)); ln((tx, 150), (tx + 300, 150), stroke: st(o, 3pt))
  ln((tx + 700, 150), (tx + 700, 370), stroke: st(o, 3pt)); ln((tx, 150), (tx + 700, 150), stroke: st(o, 3pt))
  // 左支
  ln((tx, 370), (tx, 560), stroke: st(o, 3pt)); ln((tx, 560), (tx + 110, 560), stroke: st(o, 3pt)); ln((tx, 560), (tx + 110, 690), stroke: st(o, 3pt))
  ln((tx + 110, 690), (tx + 180, 690), stroke: st(o, 3pt)); ln((tx + 110, 690), (tx + 180, 790), stroke: st(o, 3pt))
  ln((tx + 110, 690), (tx + 70, 790), stroke: st(o, 3pt))
  // 叶片
  for (x, lab) in ((tx + 180, "C"), (tx + 70, "A"), (tx + 140, "B"), (tx + 180, "D")) {
    ln((x, 790), (x, 900), stroke: st(o, 3pt))
  }
  // 右支
  ln((tx + 700, 370), (tx + 700, 460), stroke: st(o, 3pt)); ln((tx + 700, 460), (tx + 460, 460), stroke: st(o, 3pt)); ln((tx + 700, 460), (tx + 700, 560), stroke: st(o, 3pt))
  ln((tx + 460, 460), (tx + 460, 620), stroke: st(o, 3pt)); ln((tx + 460, 620), (tx + 390, 620), stroke: st(o, 3pt)); ln((tx + 460, 620), (tx + 460, 720), stroke: st(o, 3pt))
  ln((tx + 390, 620), (tx + 390, 740), stroke: st(o, 3pt)); ln((tx + 390, 620), (tx + 420, 740), stroke: st(o, 3pt))
  ln((tx + 700, 560), (tx + 640, 560), stroke: st(o, 3pt)); ln((tx + 640, 560), (tx + 640, 740), stroke: st(o, 3pt))
  // 叶标签 A-I
  for (i, lab) in ("A", "B", "C", "D", "E", "F", "G", "H", "I").enumerate() {
    txt(tx - 20 + i * 95, 950, lab, size: 14pt)
    ln((tx + i * 95, 790), (tx + i * 95, 900), stroke: st(o, 3pt))
  }
  // 突变点（红）
  let mut(x, y, n) = { circle(x, y, 10, fill: rd); txt(x - 40, y, str(n), size: 14pt, fill: rd) }
  mut(tx, 240, 1); mut(tx, 350, 2); mut(tx + 700, 260, 3); mut(tx + 100, 770, 4); mut(tx + 120, 640, 5); mut(tx + 420, 660, 6); mut(tx + 700, 700, 7)
  // 右图
  let hx = 1200
  let hx2 = 2450
  let cols = (1120, 1230, 1340, 1450, 1680, 1760, 2150, 2250)
  let hy = (150, 240, 330, 420, 510, 600, 690, 780, 870)
  let labs = ("A", "B", "C", "D", "E", "F", "G", "H", "I")
  for (i, lab) in labs.enumerate() {
    let y = hy.at(i)
    txt(1150, y, lab, size: 14pt)
    ln((hx, y), (hx2, y), stroke: st(bl, 3.4pt))
  }
  let dots = (
    (1120, 1380, 0, 1, 2), (1120, 1380, 0, 1, 2), (1120, 1380, 0, 1, 2), (1120, 1380, 0, 1, 2),
    (1600, 2050), (1600, 2050), (1600, 2050), (2050, 2250), (2050,),
  )
  for (i, d) in dots.enumerate() {
    let y = hy.at(i)
    for x in d { circle(x, y, 10, fill: rd) }
  }
  // 顶部数字
  let topnums = ((1300, "1"), (1380, "4"), (1450, "5"), (1680, "2"), (1760, "6"), (2150, "3"), (2250, "7"))
  for (x, t) in topnums { txt(x, 110, t, size: 14pt, fill: rd) }
  // 箭头
  curve(((950, 600), (1000, 560), (1040, 580), (1060, 620)), stroke: st(o, 3pt), mark: (end: "stealth", scale: 0.8, fill: o))
  arr((2140, 980), (2210, 910), col: o, t: 2.4pt, scale: 0.6)
  txt(2140, 1010, "DERIVED", size: h)
  txt(2140, 1080, "ALLELES", size: h)
})
