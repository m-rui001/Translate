// 图 2.43 —— 对于大重组率，D 在几代内衰减：D = D0(1−c)^t，D0=0.25
// 原图 764×460
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 764
#let H = 460
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ox = 135
  let oy = 340
  let pw = 600
  let ph = 290
  // 框
  rect(ox, 40, ox + pw, oy, stroke: st(ink, 1pt))
  // y 轴刻度
  for (v, lab) in ((0, "0.00"), (0.05, "0.05"), (0.10, "0.10"), (0.15, "0.15"), (0.20, "0.20")) {
    let y = oy - v / 0.20 * ph * 0.95
    ln((ox - 8, y), (ox, y), stroke: st(ink, 1pt))
    if v == 0 or v == 0.10 or v == 0.20 {
      txt(ox - 16, y, lab, size: 7.5pt, anchor: "east", angle: 90deg)
    }
  }
  txt(40, 190, "D", size: 10pt)
  // x 轴
  for (v, lab) in ((0, "0"), (20, "20"), (40, "40"), (60, "60"), (80, "80"), (100, "100")) {
    let x = ox + v / 100 * pw
    ln((x, oy), (x, oy + 8), stroke: st(ink, 1pt))
    txt(x, oy + 26, lab, size: 8.1pt)
  }
  txt(435, 420, "Generation", size: 10pt)
  // 三条曲线 D0=0.25 [scaled to axis 0.2? actual y max 0.25]
  let yv(d) = oy - d / 0.25 * ph * 0.95 * 0.83
  let curveD(c, col, w) = {
    let pts = ()
    for i in range(101) {
      let t = i
      let d = 0.25 * calc.pow(1 - c, t)
      pts.push((ox + t / 100 * pw, yv(d)))
    }
    curve(pts, stroke: st(col, w))
  }
  curveD(0.05, rgb("#111111"), 1.4pt)
  curveD(0.1, rgb("#1f3fd8"), 1.4pt)
  curveD(0.5, rgb("#e02a2a"), 1.4pt)
  txt(300, 200, "c = 0.05", size: 7.5pt)
  txt(235, 260, "c = 0.1", size: 7.5pt, fill: rgb("#1f3fd8"))
  txt(180, 300, "c = 0.5", size: 7.5pt, fill: rgb("#e02a2a"))
})
