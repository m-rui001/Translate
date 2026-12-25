// ============================================================
//  图 23.2（原 ch23_fig2.png） 使用 NLSY79 母亲、儿童与青年成人数据的
//  跨代研究可能性：母亲背景与经历→儿童早期/中期→童年后期→成年期，
//  并有多条跨阶段弧线。
//  原图 930×324；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 930
#let H = 324
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let ink = rgb("#222222")
  let bs = st(ink, 1.4pt)

  rect(15, 65, 202, 235, fill: white, stroke: bs)
  mtext(108, 100, ([母亲背景], [与经历]), dy: 38, size: 10.4pt)
  rect(280, 63, 442, 235, fill: white, stroke: bs)
  mtext(361, 90, ([儿童早期], [与中期]), dy: 34, size: 10.2pt)
  rect(522, 63, 680, 235, fill: white, stroke: bs)
  mtext(601, 100, ([童年], [后期]), dy: 34, size: 10.2pt)
  rect(772, 63, 920, 235, fill: white, stroke: bs)
  txt(846, 100, [成年期], size: 10.4pt)

  arr((206, 165), (272, 130), ink: ink, t: 1.2pt, scale: 0.42)
  arr((446, 130), (516, 130), ink: ink, t: 1.2pt, scale: 0.42)
  arr((684, 130), (765, 165), ink: ink, t: 1.2pt, scale: 0.42)

  // 顶部弧线：童年后期 → 母亲背景（跨代）
  curve(((600, 63), (470, 5), (240, 5), (50, 42), (18, 95)), stroke: st(ink, 1.4pt))
  pl(((16, 108), (10, 80), (40, 86)), fill: ink, stroke: none, close: true)
  // 底部弧线 1：母亲背景 → 成年期
  curve(((115, 235), (250, 315), (560, 316), (800, 282), (868, 240)), stroke: st(ink, 1.4pt))
  pl(((876, 230), (880, 258), (852, 252)), fill: ink, stroke: none, close: true)
  // 底部弧线 2：儿童早期/中期 → 成年期
  curve(((390, 235), (500, 292), (690, 292), (838, 238)), stroke: st(ink, 1.4pt))
  pl(((846, 228), (850, 256), (822, 250)), fill: ink, stroke: none, close: true)
  // 底部弧线 3：童年后期 → 成年期
  curve(((585, 235), (700, 278), (840, 268), (884, 238)), stroke: st(ink, 1.4pt))
  pl(((890, 228), (894, 256), (866, 250)), fill: ink, stroke: none, close: true)
}, length: 1cm))
