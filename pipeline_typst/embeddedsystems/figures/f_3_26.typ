// 图 3.26 五级流水线阶段与时间方向
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 10cm, height: 10cm * 224 / 316, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(316, 224, wcm: 10)
  bg()
  txt(10, 32, [instruction fetch], px: 32, anchor: "west")
  txt(10, 84, [instruction decode], px: 32, anchor: "west")
  txt(10, 136, [instruction execute], px: 32, anchor: "west")
  txt(10, 190, [register writeback], px: 32, anchor: "west")
  // 时间向下箭头
  arr(272, 6, 272, 210, lw: 1.1, scale: 0.4)
  txt(298, 212, $t$, px: 30, style: "italic")
})
