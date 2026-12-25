// 图 6.2 任务时序参数：计算时间、松弛与执行窗口
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 171 / 596, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(596, 171, wcm: 14)
  bg()
  // 左侧：到达至截止时间
  arr(20, 100, 280, 100, lw: 0.9, scale: 0.35)
  arr(20, 100, 20, 20, lw: 0.9, scale: 0.3)
  arr(280, 100, 280, 20, lw: 0.9, scale: 0.3)
  arr(20, 40, 130, 40, lw: 0.9, both: true, scale: 0.25)
  txt(75, 26, $C_i$, px: 20, style: "italic")
  arr(130, 40, 280, 40, lw: 0.9, both: true, scale: 0.25)
  txt(205, 26, $l_i$, px: 20, style: "italic")
  txt(8, 120, $r_i$, px: 19, style: "italic")
  txt(262, 120, $d_i$, px: 19, style: "italic")
  // 右侧：执行窗口
  arr(330, 100, 590, 100, lw: 0.9, scale: 0.35)
  arr(350, 100, 350, 20, lw: 0.9, scale: 0.3)
  arr(380, 100, 380, 50, lw: 0.9, scale: 0.3)
  arr(520, 100, 520, 50, lw: 0.9, scale: 0.3)
  arr(590, 100, 590, 20, lw: 0.9, scale: 0.3)
  rect(380, 40, 520, 72, fill: white, stroke: ink, lw: 0.9)
  txt(450, 56, [execute], px: 20)
  txt(340, 120, $r_i$, px: 19, style: "italic")
  txt(372, 120, $s_i$, px: 19, style: "italic")
  txt(508, 120, $f_i$, px: 19, style: "italic")
  txt(578, 120, $d_i$, px: 19, style: "italic")
  txt(450, 100, $C_i$, px: 20, style: "italic")
})
