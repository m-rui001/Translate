// 图 2.59 —— 基因型数据、参考单倍型面板、重组率与推断出的单倍型
// 原图 3536×1457，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3536
#let H = 1457
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let gr = rgb("#22a03a")
  let bl = rgb("#2834c8")
  let rd = rgb("#e04a3a")
  let o = rgb("#222222")
  // 标题
  txt(20, 40, "基因型", size: 12.7pt, anchor: "west", fill: gr)
  txt(70, 100, "数据", size: 12.7pt, anchor: "west", fill: gr)
  txt(540, 55, "AG——CC————TT——AG————AG—AA—TT", size: 11.2pt, anchor: "west", fill: gr)
  // 参考面板大括号
  pl(((460, 170), (420, 260), (420, 830), (460, 920)), stroke: st(o, 5pt))
  txt(10, 420, "REFERENCE", size: 11.2pt, anchor: "west")
  txt(80, 510, "PANEL", size: 11.2pt, anchor: "west")
  let rows = (
    "A—C—C———G———A—T———G——C———G———A—A—T",
    "A—C—C———G———A—T———G——T———G———A—T—T",
    "A—C—C———G———A—T———G——T———G———A—T—T",
    "A—C—C———G———A—T———G——T———A———A—T—T",
    "G—T—A———A———T—A———G——T———A———G—T—G",
    "G—T—A———A———T—A———G——T———A———G—T—G",
    "G—T—C———G———T—A———A——C———G———A—A—T",
    "A—C—C———G———T—A———A——C———G———A—A—T",
  )
  for (i, r) in rows.enumerate() {
    txt(560, 205 + i * 90, r, size: 10.1pt, anchor: "west", fill: o)
  }
  // 重组率
  txt(15, 990, "重组", size: 12pt, anchor: "west")
  txt(100, 1080, "RATE", size: 12pt, anchor: "west")
  let bx0 = 560
  let bx1 = 3000
  let by = 1130
  ln((bx0, by), (bx1, by), stroke: st(o, 5pt))
  ln((bx0, by + 16), (bx1, by + 16), stroke: st(o, 5pt))
  // 四个尖峰
  for (x, hgt, w) in ((840, 40, 12), (1350, 230, 20), (2180, 140, 14), (2560, 70, 14)) {
    rect(x, by - hgt, x + w, by, stroke: st(o, 4pt))
  }
  // 单倍型
  txt(15, 1290, "单倍型", size: 12pt, anchor: "west")
  txt(560, 1250, "A—C—C———G———T—A——G——T——A———A—T—T", size: 10.5pt, anchor: "west", fill: bl)
  txt(560, 1340, "G—T—C———G———T—A——A——T——G———A—T—T", size: 10.5pt, anchor: "west", fill: rd)
})
