// 图 2.34 Process S：五列状态转移与定时器 Z 的 SET/RESET
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 495 / 1024, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1024, 495, wcm: 14)
  bg()
  rect(8, 8, 1016, 488, fill: white, stroke: ink, lw: 0.9)
  txt(360, 42, [Process S], px: 28)
  // 左上初始状态椭圆
  ell(82, 48, 66, 26, fill: white, lw: 0.8)
  // 右上 Timer Z 便笺（折角）
  pl(((852, 32), (992, 32), (992, 86), (1006, 100), (1006, 112), (852, 112)), close: true, stroke: ink, lw: 0.8)
  pl(((992, 86), (1006, 100), (992, 100)), close: true, stroke: ink, lw: 0.7)
  txt(875, 74, [Timer Z], px: 24)

  // 列状态：x 坐标，状态名，输入，输出，目标
  let col(x, s, inp, outp, tgt, outw: 90) = {
    // 状态圆角框
    rect(x, 108, x + 120, 150, fill: white, stroke: ink, lw: 0.8, radius: 0.35cm)
    txt(x + 60, 130, s, px: 22, style: "italic")
    arr(x + 60, 150, x + 60, 176, lw: 0.7, scale: 0.3)
    // 输入符号（左侧内凹五边形）
    pl(((x, 184), (x + 120, 184), (x + 120, 226), (x, 226), (x + 18, 205)), close: true, stroke: ink, lw: 0.8)
    txt(x + 55, 205, inp, px: 21, style: "italic")
    arr(x + 60, 226, x + 60, 252, lw: 0.7, scale: 0.3)
    // 输出符号（右指向）
    pl(((x, 264), (x + outw, 264), (x + outw + 18, 286), (x + outw, 308), (x, 308)), close: true, stroke: ink, lw: 0.8)
    txt(x + 50, 286, outp, px: 21, style: "italic")
    arr(x + 60, 308, x + 60, 334, lw: 0.7, scale: 0.3)
    // 目标状态
    rect(x, 346, x + 120, 390, fill: white, stroke: ink, lw: 0.8, radius: 0.35cm)
    txt(x + 60, 368, tgt, px: 22, style: "italic")
  }
  col(22, "A", "g", "w", "B")
  col(158, "B", "h", "x", "E")
  col(298, "C", "i", "y", "D")
  col(456, "D", "j", "SET(now+T,Z)", "E")
  col(782, "E", "f", "v", "A")

  // 初始椭圆 -> A
  arr(82, 76, 82, 106, lw: 0.7, scale: 0.3)

  // 第五列右侧：Timer Z 的输入输出与 RESET
  pl(((902, 150), (902, 142), (844, 142), (844, 160)), lw: 0.7)
  arr(844, 158, 844, 186, lw: 0.7, scale: 0.3)
  pl(((844, 226), (844, 250), (938, 250), (938, 184)), lw: 0.7)
  arr(938, 188, 938, 182, lw: 0.7, scale: 0.3)
  txt(902, 142, [Z], px: 0)
  // Timer Z 输出符号
  pl(((838, 184), (960, 184), (960, 226), (838, 226), (856, 205)), close: true, stroke: ink, lw: 0.8)
  txt(905, 205, [Z], px: 21, style: "italic")
  // Z 输入向下 -> RESET(Z) -> A
  let zx = 892
  ln(zx, 226, zx, 342, lw: 0.7)
  // 与 E 列连接
  pl(((902, 150), (902, 160)), lw: 0.7)
  // RESET(Z) 方框
  rect(700, 342, 862, 390, fill: white, stroke: ink, lw: 0.8)
  txt(781, 366, [RESET(Z)], px: 21)
  arr(781, 390, 781, 412, lw: 0.7, scale: 0.3)
  rect(700, 424, 820, 470, fill: white, stroke: ink, lw: 0.8, radius: 0.35cm)
  txt(760, 447, [A], px: 22, style: "italic")
  arr(844, 226, 844, 422, lw: 0.7, scale: 0.3)
  rect(850, 424, 970, 470, fill: white, stroke: ink, lw: 0.8, radius: 0.35cm)
  txt(910, 447, [A], px: 22, style: "italic")
  // E -> RESET 路径
  pl(((902, 308), (902, 318), (781, 318), (781, 340)), lw: 0.7)
  arr(781, 338, 781, 342, lw: 0.7, scale: 0.3)
})
