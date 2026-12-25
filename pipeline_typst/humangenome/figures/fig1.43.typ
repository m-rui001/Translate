// 图 1.43 —— 大型猿类的部分核型：人类 1–5 号染色体与黑猩猩/大猩猩/猩猩并列
// 原图 606×222（显微带纹染色体，重绘为带纹示意）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 606
#let H = 222
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bands = ("l", "d", "l", "m", "d", "l", "d", "m", "l", "d", "l", "m", "d", "l", "m", "d", "l")
  let chrom(cx, y0, y1, w, bend) = {
    let n = bands.len()
    for i in range(n) {
      let ya = y0 + (y1 - y0) * i / (n - 1)
      let yb = y0 + (y1 - y0) * (i + 1) / n
      let off = bend * calc.sin(i / n * 3.14)
      let col = if bands.at(i) == "d" { rgb("#3a3a3a") } else if bands.at(i) == "m" { rgb("#666666") } else { rgb("#9e9e9e") }
      let ww = w * (0.9 + 0.12 * calc.sin(i * 1.7))
      pl(((cx - ww / 2 + off, ya), (cx + ww / 2 + off, ya), (cx + ww / 2 + off, yb), (cx - ww / 2 + off, yb)), fill: col, stroke: st(rgb("#555555"), 0.25pt), close: true)
    }
  }
  let groups = ((1, 50, 195, 30, 18), (2, 190, 195, 32, 16), (3, 345, 195, 30, 15), (4, 465, 190, 28, 13), (5, 540, 185, 30, 12))
  for (idx, x0, h, w, sp) in groups {
    let cnt = if idx == 5 { 4 } else { 4 }
    for c in range(cnt) {
      let x = x0 + c * sp
      let yb = 16 + 8 * calc.rem(c + idx, 3)
      let bend = 5 + 5 * calc.rem(c + idx, 2)
      chrom(x, yb, yb + h * (0.85 + 0.08 * calc.rem(c + idx, 3)), w, bend)
    }
    txt(x0 + 1.5 * sp, 214, str(idx), size: 9pt)
  }
})
