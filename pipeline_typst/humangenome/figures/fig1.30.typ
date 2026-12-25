// 图 1.30 —— 基因型矩阵：每格为次要等位基因的拷贝数（0/1/2）
// 原图 1422×816，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1422
#let H = 816
#let wcm = 10.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let m = 11pt
  // 列标题：次要等位基因
  txt(350, 65, "MINOR:", size: 9pt, anchor: "west")
  let heads = ("G", "A", "C", "A", "T", "A")
  let xs = (745, 865, 1000, 1120, 1240, 1360)
  for j in range(6) {
    txt(xs.at(j), 60, heads.at(j), size: m)
  }
  txt(1000, 240, "SNP 位点", size: 11pt)
  // 矩阵括号
  pl(((660, 300), (650, 300), (650, 780), (660, 780)), stroke: st(ink, 2pt))
  pl(((1400, 300), (1410, 300), (1410, 780), (1400, 780)), stroke: st(ink, 2pt))
  // 4×6 矩阵
  let mat = (
    ("0", "1", "1", "0", "0", "1"),
    ("1", "1", "0", "0", "1", "0"),
    ("1", "0", "0", "2", "1", "0"),
    ("1", "0", "0", "1", "0", "2"),
  )
  for (i, row) in mat.enumerate() {
    let y = 365 + i * 120
    for j in range(6) {
      txt(xs.at(j), y, row.at(j), size: 11pt)
    }
  }
  txt(40, 600, "个体", size: 11pt, anchor: "west")
})
