// ============================================================
//  图 18.4（原 ch18_fig4.png） 膳食参考摄入量（DRI）与风险关系：
//  左侧为摄入不足风险随摄入量升高而下降，右侧为不良效应风险
//  随摄入量升高而上升；标出 EAR、RDA 与 UL。
//  原图 1050×520；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1050
#let H = 520
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let ink = rgb("#111111")

  // ---------- 坐标轴 ----------
  ln((98, 5), (98, 468), stroke: st(ink, 1.4pt))
  ln((948, 5), (948, 468), stroke: st(ink, 1.4pt))
  ln((98, 468), (948, 468), stroke: st(ink, 1.4pt))
  // 纵轴刻度与标签（两侧）
  for (yy, lab) in ((105, [1.0]), (290, [0.5]), (468, [0])) {
    ln((88, yy), (98, yy), stroke: st(ink, 1.2pt))
    txt(72, yy, lab, size: 10.4pt, anchor: "east")
    ln((948, yy), (958, yy), stroke: st(ink, 1.2pt))
    txt(972, yy, lab, size: 10.4pt, anchor: "west")
  }
  txt(42, 280, [营养素不足风险], size: 10.8pt, angle: -90deg)
  txt(1025, 280, [不良效应风险], size: 10.8pt, angle: -90deg)
  txt(560, 505, [观察到的摄入水平], size: 11.4pt)

  // ---------- 左曲线（不足风险下降）----------
  curve(((98, 105), (150, 110), (182, 150), (202, 220), (220, 290), (245, 355), (285, 410), (320, 440), (356, 466), (356, 468)),
        stroke: st(ink, 1.4pt))
  // ---------- 右曲线（不良效应风险上升）----------
  curve(((675, 468), (710, 452), (752, 410), (790, 360), (822, 290), (855, 225), (890, 160), (922, 125), (948, 108)),
        stroke: st(ink, 1.4pt))

  // ---------- 三条参考竖线 ----------
  ln((205, 152), (205, 468), stroke: st(luma(60), 1.4pt))
  ln((305, 152), (305, 468), stroke: st(luma(60), 1.4pt))
  ln((675, 152), (675, 468), stroke: st(luma(60), 1.4pt))
  txt(205, 115, [EAR], size: 11.0pt)
  txt(305, 132, [RDA], size: 11.0pt)
  txt(675, 115, [UL], size: 11.0pt)
}, length: 1cm))
