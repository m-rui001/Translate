// 图 1.57 —— C→T 点突变（另一条链上 G→A）
// 原图 1372×952，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1372
#let H = 952
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let red = rgb("#d02a1e")
  // 上方双链
  txt(265, 85, "ATCCGATCCA", size: 10pt, anchor: "west")
  txt(265, 215, "TAGGCTAGGT", size: 10pt, anchor: "west")
  // 两端螺旋
  let helix(x, y) = {
    let p1 = ()
    let p2 = ()
    for i in range(18) {
      let t = i / 17
      p1.push((x + t * 200, y + 28 * calc.sin(t * 9)))
      p2.push((x + t * 200, y - 28 * calc.sin(t * 9)))
    }
    curve(p1, stroke: st(ink, 1.8pt))
    curve(p2, stroke: st(ink, 1.8pt))
  }
  helix(10, 160)
  helix(1010, 150)
  // 箭头
  arr((460, 300), (460, 430), col: ink, t: 2pt, scale: 0.8)
  // 下方突变
  txt(260, 540, "ATC", size: 10pt, anchor: "west")
  txt(390, 540, "T", size: 10pt, fill: red, anchor: "west")
  txt(455, 540, "GATCCA", size: 10pt, anchor: "west")
  txt(260, 675, "TAG", size: 10pt, anchor: "west")
  txt(400, 675, "A", size: 10pt, fill: red, anchor: "west")
  txt(455, 675, "CTAGGT", size: 10pt, anchor: "west")
  helix(10, 630)
  helix(1010, 620)
})
