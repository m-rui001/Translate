// 图 6.18 需求界函数 DBF 与密度 dens 的阶梯对比
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 238 / 539, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(539, 238, wcm: 14)
  bg()
  arr(40, 200, 500, 200, lw: 0.9, scale: 0.35)
  arr(40, 200, 40, 20, lw: 0.9, scale: 0.35)
  txt(504, 206, $t$, px: 20, style: "italic")
  txt(16, 28, [DBF, dens], px: 21)
  txt(300, 70, $"dens"_i$, px: 21, style: "italic")
  txt(250, 130, [DBF], px: 21)
  // 红色虚线 dens_i
  pl(((40, 200), (420, 40)), stroke: red, lw: 1.1, dash: (5pt, 3pt))
  // 蓝色 DBF 阶梯
  pl(((40, 200), (110, 200), (110, 170), (160, 170), (160, 140), (220, 140), (220, 110), (290, 110), (290, 80), (370, 80), (370, 60), (430, 60)), stroke: blue, lw: 1.1)
  // 时间刻度
  for (x, lab) in ((110, $D_i$), (220, $D_i+T_i$), (330, $D_i+2T_i$), (430, $D_i+3T_i$)) {
    ln(x, 196, x, 204, lw: 0.7)
    txt(x, 226, lab, px: 17, style: "italic")
  }
})
