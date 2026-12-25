// 图 1.50 —— 双端读段（paired-end read, 2×150 bp）示意
// 原图 1005×545，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1005
#let H = 545
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let m = 12pt
  txt(115, 75, "A \"PAIRED-END\" READ", size: m, anchor: "west")
  txt(780, 120, "(2x150)", size: m, anchor: "west")
  // 虚线拱
  let arc = ()
  for i in range(21) {
    let t = i / 20
    let x = 320 + t * 370
    let y = 320 - 82 * calc.sin(t * 3.14)
    arc.push((x, y))
  }
  curve(arc, stroke: st(ink, 1.8pt, dash: "dashed"))
  txt(465, 228, "~ 300 bp", size: m, anchor: "west")
  // 两条读段实线
  ln((10, 322), (315, 322), stroke: st(ink, 2.4pt))
  ln((685, 322), (995, 322), stroke: st(ink, 2.4pt))
  // 读数长度
  txt(100, 410, "150 bp", size: m, anchor: "west")
  txt(795, 410, "150 bp", size: m, anchor: "west")
})
