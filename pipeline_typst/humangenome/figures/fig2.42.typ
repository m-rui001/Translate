// 图 2.42 —— 两位点等位基因/单倍型频率记号与连锁不平衡 D = pAB − pA·pB
// 原图 3373×963，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3373
#let H = 963
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#2b34d8")
  let h = 7.3pt
  // 标题
  txt(180, 100, "SNP 位点", size: h)
  ln((60, 135), (700, 135), stroke: st(bl, 2.4pt))
  txt(1080, 100, "单倍型", size: h)
  ln((820, 135), (1550, 135), stroke: st(bl, 2.4pt))
  // 左侧 SNP 示意
  let snp(x, y, lab, pos) = {
    txt(x + 60, y - 60, lab, size: 8.8pt, fill: bl)
    ln((x, y), (x + 320, y), stroke: st(bl, 4pt))
    circle(x + pos, y, 12, fill: bl)
  }
  snp(50, 260, "A", 80); txt(390, 300, "pA", size: 9.8pt, fill: bl)
  snp(50, 390, "a", 80); txt(390, 430, "pa", size: 9.8pt, fill: bl)
  snp(50, 570, "B", 260); txt(390, 610, "pB", size: 9.8pt, fill: bl)
  snp(50, 700, "b", 260); txt(390, 740, "pb", size: 9.8pt, fill: bl)
  // 单倍型
  let hap(y, a1, a2, lab) = {
    ln((820, y), (1130, y), stroke: st(bl, 4pt))
    circle(890, y, 11, fill: bl)
    circle(1060, y, 11, fill: bl)
    txt(865, y - 55, a1, size: 8.3pt, fill: bl)
    txt(1035, y - 55, a2, size: 8.3pt, fill: bl)
    txt(1300, y, lab, size: 9.8pt, fill: bl)
  }
  hap(230, "A", "B", "pAB")
  hap(370, "A", "b", "pAb")
  hap(510, "a", "B", "paB")
  hap(650, "a", "b", "pab")
  // 公式
  txt(1700, 520, "D = pAB − pA pB", size: 12.7pt, fill: bl)
  txt(2050, 750, "= 0 IF NO LD", size: 12.7pt, fill: bl)
  // 注释引线
  ln((1750, 300), (1830, 470), stroke: st(bl, 3pt))
  txt(1900, 90, "ACTUAL FREQUENCY OF A−B", size: 6.8pt, fill: bl, anchor: "west")
  ln((2350, 230), (2250, 470), stroke: st(bl, 3pt))
  txt(2300, 190, "− PREDICTED FREQUENCY", size: 6.8pt, fill: bl, anchor: "west")
})
