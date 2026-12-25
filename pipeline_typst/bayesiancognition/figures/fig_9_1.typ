// 图 9.1 —— 七个编号的“对象-特征”观测序列（原图 1040×235）
// 每个圆圈为一个对象，数字为观察到的特征编号；空圈为尚未观察的对象。
#import "_kit.typ": *
#let W = 1040
#let H = 235
#let K = kit(W, H, wcm: 14.0)
#let (txt, circle) = (K.txt, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let objs = (108, 304, 500, 696, 892)
    for x in objs { circle(x, 142, 60, fill: white, stroke: st(ink, 1.1pt)) }
    txt(44, 56, [1], size: 11pt); txt(160, 72, [4], size: 11pt)
    txt(28, 184, [3], size: 11pt); txt(160, 208, [8], size: 11pt)
    txt(290, 56, [2], size: 11pt); txt(352, 142, [10], size: 11pt); txt(250, 208, [5], size: 11pt)
    txt(492, 56, [6], size: 11pt); txt(632, 56, [7], size: 11pt); txt(738, 208, [9], size: 11pt)
    txt(1008, 142, [⋯], size: 13pt)
  })
}
