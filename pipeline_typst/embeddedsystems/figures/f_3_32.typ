// 图 3.32 SIMD 数据并行：线程块与线程的寄存器分组
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 724 / 788, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(788, 724, wcm: 14)
  bg()
  // 四个大框：Thread block 0/1 上；Grid 下
  rect(40, 30, 750, 190, fill: white, stroke: ink, lw: 0.9)
  txt(30, 90, [Thread], px: 21, anchor: "west")
  txt(30, 120, [Block 0], px: 21, anchor: "west")
  // 内部 SIMD group 框
  rect(130, 44, 730, 100, fill: white, stroke: ink, lw: 0.7)
  txt(60, 74, [SIMD Thread 0], px: 19)
  txt(360, 74, "A[ 0] = B[ 0] * C[ 0]", px: 19)
  txt(360, 94, "A[ 1] = B[ 1] * C[ 1]", px: 19)
  txt(60, 160, [SIMD Thread 15], px: 19)
  txt(360, 132, "A[31] = B[31] * C[31]", px: 19)

  rect(40, 220, 750, 380, fill: white, stroke: ink, lw: 0.9)
  txt(30, 280, [Thread], px: 21, anchor: "west")
  txt(30, 310, [Block 0], px: 21, anchor: "west")
  rect(130, 234, 730, 290, fill: white, stroke: ink, lw: 0.7)
  txt(60, 264, [SIMD Thread 0], px: 19)
  txt(360, 264, "A[480] = B[480] * C[480]", px: 19)
  txt(360, 284, "A[481] = B[481] * C[481]", px: 19)
  txt(60, 350, [SIMD Thread 15], px: 19)
  txt(360, 322, "A[511] = B[511] * C[511]", px: 19)

  // Grid 区域
  txt(30, 470, [Grid], px: 22, anchor: "west")
  rect(40, 420, 750, 580, fill: white, stroke: ink, lw: 0.9)
  txt(30, 470, [Thread], px: 21, anchor: "west")
  txt(30, 500, [Block 15], px: 21, anchor: "west")
  rect(130, 434, 730, 490, fill: white, stroke: ink, lw: 0.7)
  txt(60, 464, [SIMD Thread 0], px: 19)
  txt(360, 464, "A[7680] = B[7680] * C[7680]", px: 19)
  txt(360, 484, "A[7681] = B[7681] * C[7681]", px: 19)
  txt(60, 550, [SIMD Thread 15], px: 19)
  txt(360, 522, "A[7711] = B[7711] * C[7711]", px: 19)

  rect(40, 610, 750, 710, fill: white, stroke: ink, lw: 0.9)
  txt(30, 660, [Thread], px: 21, anchor: "west")
  txt(30, 690, [Block 15], px: 21, anchor: "west")
  rect(130, 624, 730, 680, fill: white, stroke: ink, lw: 0.7)
  txt(60, 654, [SIMD Thread 0], px: 19)
  txt(360, 654, "A[8160] = B[8160] * C[8160]", px: 19)
  txt(360, 674, "A[8161] = B[8161] * C[8161]", px: 19)
  txt(60, 706, [SIMD Thread 15], px: 19)
})
