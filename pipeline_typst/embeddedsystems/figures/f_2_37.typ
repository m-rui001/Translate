// 图 2.37 视频点播系统体系结构（客户列表、准入控制、调度器、存储与网络接口）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 441 / 1025, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1025, 441, wcm: 14)
  bg()
  let cBlue = rgb("#dbe8f7")
  let cGreen = rgb("#dff0d8")
  let cYellow = rgb("#fff6d5")
  let cGray = rgb("#eeeeee")
  let lnc = rgb("#4472c4")

  // 圆角功能块
  let mod(x0, y0, x1, y1, lab, fill: cYellow) = {
    rect(x0, y0, x1, y1, fill: fill, stroke: rgb("#777777"), lw: 0.6, radius: 0.2cm)
    txt((x0 + x1) / 2, (y0 + y1) / 2, lab, px: 21)
  }
  mod(32, 24, 275, 102, [Customer List], fill: cBlue)
  mod(290, 16, 555, 96, [Admission\nControl], fill: cYellow)
  mod(680, 24, 920, 102, [Customer\nQueue], fill: cBlue)
  mod(290, 138, 555, 190, [Scheduler], fill: cYellow)
  mod(290, 204, 555, 256, [File System], fill: cBlue)
  mod(620, 224, 795, 276, [Storage Control], fill: cYellow)
  mod(30, 224, 260, 276, [Storage\nSubsystem], fill: cBlue)
  mod(850, 208, 1030, 272, [Network\nInterface], fill: cGreen)

  // 蓝色连接线与箭头
  arr(555, 55, 678, 55, col: lnc, lw: 0.9, scale: 0.35)
  arr(290, 55, 278, 55, col: lnc, lw: 0.9, scale: 0.35)
  // Customer List -> Scheduler
  pl(((145, 102), (145, 120), (290, 120), (290, 160)), stroke: lnc, lw: 0.9)
  arr(288, 156, 290, 162, col: lnc, lw: 0.9, scale: 0.35)
  // Customer Queue <-> Scheduler
  pl(((700, 102), (700, 162), (558, 162)), stroke: lnc, lw: 0.9)
  arr(562, 162, 556, 162, col: lnc, lw: 0.9, scale: 0.35)
  // Admission Control <-> Scheduler
  arr(330, 96, 330, 136, col: lnc, lw: 0.9, scale: 0.35)
  arr(480, 136, 480, 98, col: lnc, lw: 0.9, scale: 0.35)
  // Customer Queue -> Scheduler (viewer commands)
  pl(((920, 75), (655, 75), (655, 155), (558, 155)), stroke: lnc, lw: 0.9)
  arr(562, 155, 556, 155, col: lnc, lw: 0.9, scale: 0.35)
  txt(600, 120, [Viewer Commands], px: 19)
  // Scheduler <-> File System
  arr(330, 190, 330, 202, col: lnc, lw: 0.9, scale: 0.35)
  arr(480, 202, 480, 192, col: lnc, lw: 0.9, scale: 0.35)
  // File System <-> Storage Control
  pl(((330, 256), (330, 282), (480, 282), (480, 214)), stroke: lnc, lw: 0.9)
  arr(480, 218, 480, 212, col: lnc, lw: 0.9, scale: 0.35)
  arr(330, 256, 330, 268, col: lnc, lw: 0.9, scale: 0.35)
  pl(((330, 268), (330, 282)), stroke: lnc, lw: 0.9)
  // Storage Subsystem <-> Storage Control
  arr(262, 250, 616, 250, col: lnc, lw: 0.9, scale: 0.35, both: true, start: "stealth")
  // Storage Control <-> Network Interface
  arr(795, 240, 848, 240, col: lnc, lw: 0.9, scale: 0.35)
  txt(815, 284, [Video], px: 20)
  txt(815, 314, [Data], px: 20)
  // Scheduler -> Network Interface (Network Address)
  pl(((555, 175), (840, 175), (840, 206)), stroke: lnc, lw: 0.9)
  arr(840, 202, 840, 208, col: lnc, lw: 0.9, scale: 0.35)
  txt(790, 150, [Network], px: 17, angle: 90deg)
  txt(770, 192, [Address], px: 17, angle: 90deg)
  // Network Interface -> Customer Queue (Net Viewers)
  pl(((920, 208), (920, 104)), stroke: lnc, lw: 0.9)
  arr(920, 108, 920, 102, col: lnc, lw: 0.9, scale: 0.35)
  txt(945, 160, [Net Viewers], px: 17, angle: 90deg)
  // 右侧输入/输出
  arr(1024, 226, 852, 226, col: lnc, lw: 0.9, scale: 0.35)
  txt(960, 210, [Viewers], px: 19)
  arr(1002, 288, 1024, 288, col: lnc, lw: 0.9, scale: 0.35)
  txt(970, 310, [Video Data], px: 19)
})
