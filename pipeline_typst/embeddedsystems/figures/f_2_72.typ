// 图 2.72 事件驱动仿真的 delta 周期流程
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 226 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 226, wcm: 14)
  bg()
  txt(30, 34, [Start of simulation], px: 21, anchor: "west")
  arr(100, 50, 100, 98, lw: 0.9, scale: 0.35)
  // 两个椭圆过程
  ell(185, 110, 135, 22, fill: white, lw: 0.9)
  txt(185, 110, [Assign new values to signals], px: 20)
  ell(480, 110, 135, 22, fill: white, lw: 0.9)
  txt(480, 110, [Evaluate processes], px: 20)
  // 上方弧：未来值
  curve(((300, 78), (360, 40), (470, 40), (555, 78)), lw: 0.9)
  arr(552, 76, 557, 80, lw: 0.9, scale: 0.3)
  txt(430, 20, [Future values for signal drivers], px: 21)
  // 下方弧：激活敏感进程
  curve(((560, 142), (490, 196), (330, 196), (250, 148)), lw: 0.9)
  arr(253, 150, 248, 146, lw: 0.9, scale: 0.3)
  txt(410, 216, [Activate all processes sensitive to signal changes], px: 21)
})
