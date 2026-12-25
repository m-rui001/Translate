// ============================================================
//  图 23.1（原 ch23_fig1.png） 使用 NLSY79 儿童与青年成人数据的研究
//  可能性：童年早期/中期→童年后期→成年期，以及童年早期到成年期的
//  长期弧线关联。
//  原图 706×220；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 706
#let H = 220
#let wcm = 14
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let ink = rgb("#222222")
  let bs = st(ink, 1.4pt)

  rect(10, 8, 132, 130, fill: white, stroke: bs)
  mtext(71, 45, ([童年早期与], [中期]), dy: 30, size: 9.6pt)
  rect(277, 8, 399, 130, fill: white, stroke: bs)
  mtext(338, 54, ([童年], [后期]), dy: 30, size: 9.6pt)
  rect(572, 8, 696, 130, fill: white, stroke: bs)
  txt(634, 55, [成年期], size: 9.6pt)

  arr((136, 82), (268, 55), ink: ink, t: 1.2pt, scale: 0.42)
  arr((403, 55), (562, 88), ink: ink, t: 1.2pt, scale: 0.42)

  curve(((75, 130), (145, 208), (350, 222), (540, 208), (635, 130)), stroke: st(ink, 1.4pt))
  pl(((640, 120), (648, 146), (620, 142)), fill: ink, stroke: none, close: true)
}, length: 1cm))
