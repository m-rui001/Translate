// 图 1.33 —— 变异类型总览：SNP、INDEL、STR、VNTR/CNV、缺失、重复、倒位、复杂结构变异
// 原图 851×621，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 851
#let H = 621
#let wcm = 10.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2b34c9")
  let red = rgb("#d02a1e")
  txt(425, 42, "A BESTIARY OF VARIATION", size: 9.5pt)
  curve(((230, 28), (400, 12), (520, 20), (610, 34)), stroke: st(ink, 1.2pt))
  // ============ A. 小尺度 ============
  txt(25, 105, "A.", size: 9pt, anchor: "west")
  txt(135, 100, "SMALL SCALE", size: 6.5pt, anchor: "west")
  txt(120, 118, "(1bp — ~100 bp)", size: 5.5pt, anchor: "west")
  let s(x, y, t, fill: blue) = txt(x, y, t, size: 6.8pt, anchor: "west", fill: fill)
  // SNP
  txt(25, 185, "SNP 位点", size: 7pt, anchor: "west")
  pl(((80, 160), (70, 165), (70, 220), (80, 225)), stroke: st(ink, 1.2pt))
  s(90, 175, "ACGTCA")
  s(155, 175, "G", fill: red)
  s(168, 175, "TGTTCCA···")
  txt(145, 200, "vs", size: 5.5pt)
  s(90, 220, "ACGTCA")
  s(155, 220, "A", fill: red)
  s(168, 220, "TGTTCCA···")
  // INDEL
  txt(25, 285, "INDEL", size: 7pt, anchor: "west")
  pl(((80, 260), (70, 265), (70, 320), (80, 325)), stroke: st(ink, 1.2pt))
  s(90, 275, "ACGTCA")
  s(155, 275, "G", fill: red)
  s(168, 275, "TGTTCCA···")
  txt(145, 300, "vs", size: 5.5pt)
  s(90, 320, "ACGTCA")
  s(168, 320, "TGTTCCA···")
  ln((156, 318), (168, 318), stroke: st(red, 1.6pt))
  // STR
  txt(25, 395, "STR", size: 7pt, anchor: "west")
  pl(((80, 370), (70, 375), (70, 430), (80, 435)), stroke: st(ink, 1.2pt))
  s(90, 385, "ACGCACACACACAG···")
  txt(145, 410, "vs", size: 5.5pt)
  s(90, 430, "ACGCACACA")
  ln((156, 428), (186, 428), stroke: st(red, 1.6pt))
  s(190, 430, "G···", fill: red)
  // 波浪分隔线
  let wv = ()
  for i in range(30) { wv.push((60 + i * 10, 465 + 6 * calc.sin(i * 1.4))) }
  curve(wv, stroke: st(ink, 1pt))
  // ============ B. 中等偏大 ============
  txt(25, 500, "B.", size: 9pt, anchor: "west")
  txt(80, 495, "INTERMEDIATE-LARGE", size: 6pt, anchor: "west")
  txt(25, 560, "VNTR/", size: 7pt, anchor: "west")
  txt(25, 578, "CNV", size: 7pt, anchor: "west")
  // 三行重复单元串
  for (i, n) in (3, 5, 7).enumerate() {
    let y = 520 + i * 24
    s(90, y, "ABCDE",)
    let x = 132
    for r in range(n) {
      s(x + r * 22, y, "ABCDE")
    }
  }
  // ============ C. 大尺度 ============
  txt(430, 105, "C.", size: 9pt, anchor: "west")
  txt(510, 100, "LARGE SCALE", size: 6.5pt, anchor: "west")
  txt(500, 118, "(~100 bp — ~1 MB)", size: 5.5pt, anchor: "west")
  let seg(y, letters, col: ink) = {
    txt(470, y, letters, size: 6.8pt, anchor: "west", fill: col)
  }
  // DELETION
  txt(435, 185, "缺失", size: 6.5pt, anchor: "west")
  seg(175, "A B C D E F G")
  txt(495, 198, "vs", size: 5.5pt)
  seg(215, "A B C     F G")
  ln((520, 205), (552, 205), stroke: st(red, 2pt))
  // DUPLICATION
  txt(435, 285, "重复", size: 6.5pt, anchor: "west")
  seg(275, "A B C D E")
  txt(495, 298, "vs", size: 5.5pt)
  seg(315, "A B C D C D E")
  // INVERSION
  txt(435, 385, "倒位", size: 6.5pt, anchor: "west")
  seg(375, "A B C D E F G")
  txt(495, 398, "vs", size: 5.5pt)
  seg(415, "A B E D C F G")
  // COMPLEX
  txt(435, 500, "COMPLEX", size: 6.5pt, anchor: "west")
  txt(435, 520, "STRUCTURAL", size: 6.5pt, anchor: "west")
  txt(435, 540, "VARIATION", size: 6.5pt, anchor: "west")
  seg(490, "A B C C* D E")
  txt(495, 512, "vs", size: 5.5pt)
  seg(545, "A B C C* C* D E")
  // 重复/缺失的箭头标记
  arr((395, 545), (415, 545), col: red, t: 1.2pt, scale: 0.5)
})
