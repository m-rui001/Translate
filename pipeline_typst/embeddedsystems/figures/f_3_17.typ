// 图 3.17 电源状态机：run/idle/sleep 的功率与切换时间
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 281 / 421, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(421, 281, wcm: 12)
  bg()
  // 三个状态
  ell(210, 62, 58, 26, fill: white, lw: 0.9)
  txt(210, 62, [run], px: 22, style: "italic")
  ell(80, 210, 58, 26, fill: white, lw: 0.9)
  txt(80, 210, [idle], px: 22, style: "italic")
  ell(340, 210, 62, 26, fill: white, lw: 0.9)
  txt(340, 210, [sleep], px: 22, style: "italic")
  txt(210, 22, [400 mW], px: 22)
  txt(80, 272, [50 mW], px: 22)
  txt(340, 272, [160µW], px: 22)
  // 转移箭头
  arr(158, 88, 112, 176, lw: 0.9, scale: 0.35)
  arr(122, 96, 152, 166, lw: 0.9, scale: 0.35)
  txt(100, 130, [10µs], px: 20, angle: 120deg)
  txt(168, 130, [10µs], px: 20, angle: -65deg)
  arr(252, 84, 302, 176, lw: 0.9, scale: 0.35)
  arr(306, 96, 262, 166, lw: 0.9, scale: 0.35)
  txt(300, 120, [90µs], px: 20, angle: -60deg)
  txt(228, 126, [160ms], px: 20, angle: 60deg)
  // idle -> sleep
  arr(138, 210, 276, 210, lw: 0.9, scale: 0.35)
  txt(205, 240, [90 µs], px: 20)
})
