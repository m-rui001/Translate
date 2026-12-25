// 图 1.34 —— ACAN 基因中的 VNTR：57 bp 重复单元出现 22–29 次
// 原图 667×560
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 667
#let H = 560
#let wcm = 10.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(10, 16, "d", size: 9.5pt, style: "italic", anchor: "west")
  txt(30, 16, "Because STRs are highly variable they are", size: 8.7pt, style: "italic", anchor: "west")
  txt(30, 42, "used in paternity testing and DNA", size: 8.7pt, style: "italic", anchor: "west")
  txt(30, 68, "fingerprinting for forensics.", size: 8.7pt, style: "italic", anchor: "west")
  // 坐标轴
  txt(75, 150, "ACAN", size: 7.5pt, style: "italic", weight: "bold", anchor: "west")
  txt(248, 140, "chr15", size: 6pt)
  let x0 = 45
  let x1 = 635
  ln((x0, 180), (x1, 180), stroke: st(ink, 0.8pt))
  let ticks = ((0, "88,810"), (90, "88,820"), (180, "88,830"), (270, "88,840"), (360, "88,850"), (450, "88,860"), (540, "88,870"))
  for (dx, lab) in ticks {
    ln((x0 + dx, 176), (x0 + dx, 184), stroke: st(ink, 0.7pt))
    txt(x0 + dx, 170, lab, size: 6pt)
  }
  txt(600, 158, "kb", size: 6pt)
  // 基因轨道
  ln((x0 + 10, 205), (x1, 205), stroke: st(rgb("#9a9a9a"), 0.6pt))
  arr((x1, 205), (x1 - 30, 205), col: rgb("#9a9a9a"), t: 0.6pt, scale: 0.4)
  for x in (320, 345, 370, 395, 425, 450, 480, 520, 560, 590) {
    rect(x, 196, x + 6, 212, fill: rgb("#333333"), stroke: none)
  }
  rect(375, 190, 395, 218, fill: rgb("#3d9bc7"), stroke: none)
  // 括号指示 VNTR 区域
  pl(((45, 240), (45, 225), (335, 225), (335, 240)), stroke: st(ink, 0.8pt))
  // 重复单元图例
  rect(130, 262, 145, 274, fill: rgb("#3d9bc7"), stroke: st(rgb("#245f7a"), 0.5pt))
  txt(155, 268, "ACAN VNTR repeat unit: 57 bp", size: 6.2pt, anchor: "west")
  txt(155, 286, "(encodes 19 aa in chondroitin sulfate domain)", size: 5.8pt, anchor: "west")
  // 三个等位基因
  let alleles = (
    ("Shortest common allele: 22 repeats (418 aa)", 22, 330),
    ("Median allele: 27 repeats (513 aa)", 27, 395),
    ("Longest common allele: 29 repeats (551 aa)", 29, 460),
  )
  for (lab, n, y) in alleles {
    txt(170, y - 20, lab, size: 6.4pt, anchor: "west")
    // 两端灰盒
    let gx = 25
    let gx2 = 610
    rect(gx, y, gx + 55, y + 24, fill: rgb("#7d7d7d"), stroke: st(rgb("#3a3a3a"), 0.6pt))
    // 重复单元蓝色小块
    rect(gx + 62, y, gx + 62 + n * 7.2, y + 24, fill: rgb("#3d9bc7"), stroke: st(rgb("#245f7a"), 0.5pt))
    for i in range(n) {
      let xx = gx + 62 + i * 7.2
      ln((xx, y), (xx, y + 24), stroke: st(rgb("#245f7a"), 0.35pt))
    }
    ln((gx + 62 + n * 7.2, y + 12), (gx2 - 60, y + 12), stroke: st(rgb("#8a8a8a"), 0.5pt, dash: "dotted"))
    rect(gx2 - 55, y, gx2, y + 24, fill: rgb("#7d7d7d"), stroke: st(rgb("#3a3a3a"), 0.6pt))
    // 两侧小三角
    pl(((gx - 8, y + 12), (gx - 2, y + 4), (gx, y + 12), (gx - 2, y + 20)), stroke: st(rgb("#555555"), 0.5pt), close: true)
  }
})
