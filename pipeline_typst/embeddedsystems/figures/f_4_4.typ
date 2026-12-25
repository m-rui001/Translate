// 图 4.4 PikoOS 分层：应用/OS、API、RTE 与硬件
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 212 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 212, wcm: 14)
  bg()
  // 三个应用列
  box(12, 18, 180, 56, [Application 1], px: 20)
  box(12, 56, 180, 94, [OS 1], px: 20)
  box(190, 18, 350, 56, [Application 2], px: 20)
  box(190, 56, 350, 94, [API 1], px: 20)
  box(360, 18, 526, 56, [Application 3], px: 20)
  box(360, 56, 526, 94, [RTE 1], px: 20)
  // PikoOS 与硬件
  box(12, 110, 526, 158, [PikoOS], px: 22)
  box(12, 168, 526, 206, [Hardware], px: 21)
})
