// 图 2.41 —— 重组混合单倍型，创造新的等位基因组合
// 原图 2171×769，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2171
#let H = 769
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#2b34d8")
  let rd = rgb("#e04040")
  let o = rgb("#333333")
  let h = 6.5pt
  txt(40, 60, "PARENTAL", size: h, anchor: "west")
  txt(130, 140, "染色体", size: h, anchor: "west")
  txt(1140, 60, "RECOMBINANT", size: h, anchor: "west")
  txt(1260, 140, "GAMETES", size: h, anchor: "west")
  // 亲本1（蓝）
  let alleles1 = ("A", "B", "C", "D", "E")
  for (i, a) in alleles1.enumerate() {
    let x = 180 + i * 250
    txt(x, 330, a, size: 11.8pt, fill: bl)
    circle(x, 440, 12, fill: bl)
  }
  ln((60, 440), (1300, 440), stroke: st(bl, 6pt))
  // 亲本2（红）
  let alleles2 = ("a", "b", "c", "d", "e")
  for (i, a) in alleles2.enumerate() {
    let x = 180 + i * 250
    circle(x, 580, 12, fill: rd)
    txt(x, 700, a, size: 11.8pt, fill: rd)
  }
  ln((60, 580), (1300, 580), stroke: st(rd, 6pt))
  // 箭头
  arr((1380, 480), (1620, 480), col: o, t: 4pt, scale: 0.9)
  // 重组产物1
  let x0 = 1700
  for (i, a) in ("A", "B", "c", "d", "e").enumerate() {
    let x = x0 + i * 200
    txt(x, 330, a, size: 11.8pt, fill: if i < 2 { bl } else { rd })
  }
  for (i, c) in (bl, bl, rd, rd, rd).enumerate() { circle(x0 + i * 200, 440, 12, fill: c) }
  ln((x0 - 80, 440), (x0 + 2 * 200, 440), stroke: st(bl, 6pt))
  ln((x0 + 2 * 200, 440), (x0 + 4 * 200 + 60, 440), stroke: st(rd, 6pt))
  // 重组产物2
  for (i, a) in ("a", "b", "C", "D", "E").enumerate() {
    let x = x0 + i * 200
    txt(x, 700, a, size: 11.8pt, fill: if i < 2 { rd } else { bl })
  }
  for (i, c) in (rd, rd, bl, bl, bl).enumerate() { circle(x0 + i * 200, 580, 12, fill: c) }
  ln((x0 - 80, 580), (x0 + 2 * 200, 580), stroke: st(rd, 6pt))
  ln((x0 + 2 * 200, 580), (x0 + 4 * 200 + 60, 580), stroke: st(bl, 6pt))
})
