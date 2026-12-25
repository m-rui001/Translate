// 图 4.18 客户端/服务端 ORB 与 IIOP 协议
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 145 / 495, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(495, 145, wcm: 12)
  bg()
  // 左客户端
  box(10, 10, 210, 48, [Client], px: 21, fill: white, radius: 0.2cm)
  box(10, 48, 210, 86, [Stub], px: 21, fill: white)
  box(10, 86, 210, 128, [ORB1], px: 21, fill: white)
  // 右服务端
  box(285, 10, 485, 48, [Object], px: 21, fill: white, radius: 0.2cm)
  box(285, 48, 485, 86, [Skeleton], px: 21, fill: white)
  box(285, 86, 485, 128, [ORB2], px: 21, fill: white)
  // 协议连线
  arr(210, 67, 283, 67, lw: 0.9, both: true, scale: 0.3)
  txt(247, 108, [IIOP–protocol], px: 19)
})
