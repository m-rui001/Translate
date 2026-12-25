// 图 3.42 寄存器堆大小对周期时间与功耗的影响（0.18 µm）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 304 / 633, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(633, 304, wcm: 14)
  bg()
  // 左图：Cycle time [ns]
  txt(120, 22, [Cycle time[ns]], px: 20)
  arr(38, 150, 250, 150, lw: 0.8, scale: 0.3)
  arr(38, 150, 38, 48, lw: 0.8, scale: 0.3)
  pl(((38, 140), (160, 70), (250, 48)), lw: 1.1)
  txt(170, 70, [0.18µ], px: 18, style: "italic")
  for (x, lab) in ((60, "16"), (110, "32"), (160, "64"), (220, "128")) {
    txt(x, 170, lab, px: 17)
  }
  txt(170, 204, [Register\nfile size], px: 19)
  // 右图：Power[W]
  txt(480, 22, [Power[W]], px: 20)
  arr(370, 150, 580, 150, lw: 0.8, scale: 0.3)
  arr(370, 150, 370, 48, lw: 0.8, scale: 0.3)
  pl(((370, 140), (480, 105), (580, 55)), lw: 1.1)
  txt(505, 75, [0.18µ], px: 18, style: "italic")
  for (x, lab) in ((392, "16"), (442, "32"), (492, "64"), (552, "128")) {
    txt(x, 170, lab, px: 17)
  }
  txt(500, 204, [Register\nfile size], px: 19)
  for (y, lab) in ((150, "2"), (120, "4"), (90, "6"), (60, "8"), (30, "10")) {
    txt(354, y, lab, px: 15)
  }
})
