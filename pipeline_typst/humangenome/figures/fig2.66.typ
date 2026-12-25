// 图 2.66 —— 分裂后等位基因频率的后验密度：T/2N=0.05(窄) 与 T/2N=0.15(宽)，峰值在祖先频率 0.55
// 原图 683×407
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 683
#let H = 407
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(340, 30, "Allele frequencies after split", size: 11pt, weight: "bold")
  let ox = 75
  let oy = 330
  let pw = 560
  let ph = 270
  rect(ox, 60, ox + pw, oy, stroke: st(ink, 1pt))
  let tx(v) = ox + v * pw
  let mu = 0.55
  for (i, lab) in ("0.0", "0.2", "0.4", "0.6", "0.8", "1.0").enumerate() {
    ln((tx(i * 0.2), oy), (tx(i * 0.2), oy + 7), stroke: st(ink, 1pt))
    txt(tx(i * 0.2), oy + 24, lab, size: 10pt)
  }
  ln((tx(mu), 60), (tx(mu), oy), stroke: st(ink, 1pt))
  // 高斯密度曲线
  let gauss(x, sd, amp) = amp * calc.exp(-calc.pow((x - mu) / sd, 2) / 2)
  let ptsblue = ()
  let ptsred = ()
  for i in range(0, 121) {
    let x = i / 120
    ptsblue.push((tx(x), oy - gauss(x, 0.085, 205)))
    ptsred.push((tx(x), oy - gauss(x, 0.21, 140)))
  }
  curve(ptsred, stroke: st(rgb("#e02020"), 1.4pt), fill: none)
  curve(ptsblue, stroke: st(rgb("#2030e0"), 1.4pt), fill: none)
  txt(ox + 180, 80, "Ancestral\nfrequency", size: 10pt)
  txt(tx(mu) + 15, 150, "T/2N=0.05", size: 11pt, fill: rgb("#2030e0"), anchor: "west")
  txt(tx(0.8), 230, "T/2N=0.15", size: 11pt, fill: rgb("#e02020"), anchor: "west")
})
