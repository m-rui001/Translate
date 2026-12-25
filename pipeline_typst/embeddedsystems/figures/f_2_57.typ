// 图 2.57 两个门级进程 gate1/gate2 的硬件描述通信
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 255 / 865, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(865, 255, wcm: 14)
  bg()
  // 左侧输入信号 S 与 R
  txt(35, 48, [S], px: 20, style: "italic")
  arr(50, 62, 105, 62, lw: 0.8, scale: 0.35)
  txt(35, 202, [R], px: 20, style: "italic")
  arr(50, 195, 330, 195, lw: 0.8, scale: 0.35)
  // gate1
  rect(108, 38, 375, 168, fill: white, stroke: ink, lw: 0.8, radius: 0.15cm)
  txt(245, 62, [gate1:], px: 20)
  txt(200, 90, [process(a,b)], px: 19, anchor: "west")
  txt(200, 117, [begin], px: 19, anchor: "west")
  txt(220, 143, [c <= a nor b;], px: 19, anchor: "west")
  txt(200, 162, [end;], px: 19, anchor: "west")
  txt(112, 90, [a], px: 20, style: "italic")
  txt(112, 148, [b], px: 20, style: "italic")
  arr(28, 90, 104, 90, lw: 0.8, scale: 0.3)
  arr(28, 148, 104, 148, lw: 0.8, scale: 0.3)
  txt(382, 96, [c], px: 20, style: "italic")
  arr(375, 96, 432, 96, lw: 0.8, scale: 0.35)
  txt(405, 78, [q], px: 18, style: "italic")
  // gate2
  rect(434, 34, 705, 164, fill: white, stroke: ink, lw: 0.8, radius: 0.15cm)
  txt(570, 58, [gate2:], px: 20)
  txt(520, 86, [process (a,b)], px: 19, anchor: "west")
  txt(520, 113, [begin], px: 19, anchor: "west")
  txt(540, 139, [c <= a nor b;], px: 19, anchor: "west")
  txt(520, 158, [end;], px: 19, anchor: "west")
  txt(440, 86, [a], px: 20, style: "italic")
  txt(440, 144, [b], px: 20, style: "italic")
  arr(434, 86, 388, 86, lw: 0.8, scale: 0.3)
  arr(434, 144, 388, 144, lw: 0.8, scale: 0.3)
  txt(712, 92, [c], px: 20, style: "italic")
  arr(705, 92, 760, 92, lw: 0.8, scale: 0.35)
  txt(735, 74, [q], px: 18, style: "italic")
})
