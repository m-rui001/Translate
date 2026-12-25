// 图 8.9 4 位移位寄存器与 XOR 异或反馈（时钟、并行输出）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 290 / 348, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(348, 290, wcm: 12)
  bg()
  txt(90, 22, [4–bit shift register], px: 22)
  // clock 与时钟输入
  txt(160, 70, [clock], px: 20)
  arr(160, 82, 160, 116, lw: 0.8, scale: 0.3)
  pl(((160, 82), (240, 82)), lw: 0.8)
  // XOR 门
  rect(100, 118, 156, 156, fill: white, stroke: ink, lw: 0.9)
  txt(128, 137, [=1], px: 20)
  // 输入箭头
  arr(20, 124, 98, 124, lw: 0.8, scale: 0.3)
  arr(20, 140, 98, 140, lw: 0.8, scale: 0.3)
  // 四个寄存器级
  for i in range(4) {
    rect(220, 110 + i * 38, 300, 142 + i * 38, fill: white, stroke: ink, lw: 0.9)
    arr(300, 126 + i * 38, 360, 126 + i * 38, lw: 0.8, scale: 0.3)
  }
  // XOR -> 寄存器 与反馈
  arr(156, 126, 218, 126, lw: 0.8, scale: 0.3)
  arr(156, 148, 218, 148, lw: 0.8, scale: 0.3)
  pl(((360, 240), (380, 240), (380, 272), (80, 272), (80, 140), (98, 140)), lw: 0.8)
  arr(96, 140, 100, 140, lw: 0.8, scale: 0.25)
  // 输出箭头
  for i in range(4) {
    pl(((300, 126 + i * 38), (340, 126 + i * 38)), lw: 0.8)
  }
})
