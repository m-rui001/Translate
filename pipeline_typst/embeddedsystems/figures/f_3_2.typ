// 图 3.2 嵌入式系统总体框图（传感器、处理、显示、执行器与能量/散热）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 219 / 886, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(886, 219, wcm: 14)
  bg()
  // 顶部一行：A/D + 采样保持 -> 信息处理 -> 显示
  box(18, 12, 152, 62, [A/D converter +\nsample-and-hold], px: 14)
  box(210, 12, 352, 62, [information\nprocessing], px: 14)
  box(462, 12, 560, 62, [display], px: 14)
  arr(152, 37, 208, 37, lw: 0.8, scale: 0.3)
  arr(352, 37, 460, 37, lw: 0.8, scale: 0.3)
  // 中间一行：传感器 -> 物理环境 -> 执行器
  box(20, 108, 120, 138, [sensors], px: 14)
  rect(170, 92, 380, 148, fill: white, stroke: ink, lw: 0.8, radius: 0.15cm)
  txt(275, 112, [(physical)], px: 14)
  txt(275, 134, [environment], px: 14)
  box(430, 108, 520, 138, [actuators], px: 14)
  arr(120, 123, 168, 123, lw: 0.8, scale: 0.3)
  arr(380, 123, 428, 123, lw: 0.8, scale: 0.3)
  // 右列：能量与散热
  let rboxes = (
    (610, 10, 760, 38, "energy source"),
    (610, 54, 760, 82, "energy storage"),
    (610, 112, 760, 140, "heat removal"),
  )
  for b in rboxes {
    box(b.at(0), b.at(1), b.at(2), b.at(3), b.at(4), px: 14)
  }
  // 右侧模块与系统内部的功率/散热箭头
  arr(760, 24, 810, 24, lw: 0.8, scale: 0.3)
  pl(((810, 24), (840, 24), (840, 200), (40, 200), (40, 110)), lw: 0.7)
  arr(40, 108, 40, 108, lw: 0.7, scale: 0.2)
  arr(760, 68, 810, 68, lw: 0.8, scale: 0.3)
  pl(((810, 68), (830, 68), (830, 190), (60, 190), (60, 110)), lw: 0.7)
  pl(((760, 126), (790, 126)), lw: 0.8)
  // A/D 与采样保持上方来自物理环境的信号
  arr(200, 62, 130, 90, lw: 0.7, scale: 0.3)
  arr(240, 62, 280, 90, lw: 0.7, scale: 0.3)
  // 信息处理到显示的输出
  arr(270, 90, 270, 64, lw: 0.7, scale: 0.3)
  arr(470, 90, 520, 64, lw: 0.7, scale: 0.3)
  // 能量/散热箭头
  arr(810, 44, 810, 54, lw: 0.7, scale: 0.3)
})
