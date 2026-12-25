// HCMP 感受野示意：CA3CS、CA1CS、Entorhinal Cortex、Subiculum 四个径向示意图
#set page(width: 14cm, height: 14.09cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 760
#let H = 765
#let K = kit(W, H, wcm: 14.0)
#let (P, txt, ln, arr, circle) = (K.P, K.txt, K.ln, K.arr, K.circle)
// 放射状线条/小圆点组成的感受野
#let radial(cx, cy, n, r0, r1, dots: false, seed: 0) = {
  for i in range(n) {
    let a = 2 * calc.pi * i / n + seed
    let x0 = cx + r0 * calc.cos(a)
    let y0 = cy + r0 * calc.sin(a)
    let x1 = cx + r1 * calc.cos(a)
    let y1 = cy + r1 * calc.sin(a)
    if dots {
      for k in range(4) {
        let t = (k + 1) / 5
        circle(x0 + (x1 - x0) * t, y0 + (y1 - y0) * t, 2.2, fill: ink, stroke: none)
      }
    } else {
      ln((x0, y0), (x1, y1), stroke: st(ink, 1.4pt))
    }
  }
}
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 左上 CA3CS
  txt(150, 34, [CA3CS], size: 10pt)
  radial(150, 150, 12, 24, 72, seed: 0.1)
  arr((270, 130), (340, 130), scale: 0.45)
  arr((300, 190), (230, 190), scale: 0.45)
  // 右上 CA1CS
  txt(560, 34, [CA1CS], size: 10pt)
  for i in range(4) {
    let a = 2 * calc.pi * i / 4 + 0.2
    for k in range(12) {
      let r = 26 + k * 4
      circle(560 + r * calc.cos(a), 150 + r * calc.sin(a), 1.8, fill: ink, stroke: none)
    }
  }
  for i in range(4) {
    let a = 2 * calc.pi * (i + 0.5) / 4 + 0.2
    ln((560 + 24 * calc.cos(a), 150 + 24 * calc.sin(a)), (560 + 74 * calc.cos(a), 150 + 74 * calc.sin(a)), stroke: st(ink, 1.0pt))
  }
  arr((680, 130), (744, 130), scale: 0.45)
  arr((710, 190), (640, 190), scale: 0.45)
  // 左下 Entorhinal Cortex
  txt(170, 340, [内嗅皮层], size: 10pt)
  radial(150, 460, 12, 28, 78, seed: 0.4)
  for i in range(6) { circle(150 + 30 * calc.cos(i * 1.1), 460 + 30 * calc.sin(i * 1.1), 3, fill: ink) }
  arr((270, 440), (340, 440), scale: 0.45)
  arr((300, 500), (230, 500), scale: 0.45)
  // 右下 Subiculum
  txt(560, 340, [下托], size: 10pt)
  radial(560, 460, 8, 26, 82, dots: true, seed: 0.2)
  arr((680, 440), (744, 440), scale: 0.45)
  arr((710, 500), (640, 500), scale: 0.45)
})
