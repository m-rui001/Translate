// 图 2.44 带四则/选择功能的进程网络（teta_com_select、air_speed_net、pitch_net）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 539 / 786, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(786, 539, wcm: 14)
  bg()
  let yel = rgb("#fdf3c8")
  let grn = rgb("#eaf3d2")
  let sc = rgb("#777777")
  // 输入小圆与标签
  let inp(x, y, n, lab) = {
    circ(x, y, 20, fill: grn, stroke: sc, lw: 0.7)
    txt(x, y, n, px: 20)
    txt(x, y + 42, lab, px: 19)
  }
  inp(52, 44, [3], [teta10])
  inp(52, 137, [5], [teta0])
  inp(52, 303, [2], [speed_com])
  inp(52, 365, [6], [Vc_sens])
  inp(635, 92, [1], [stick_com])
  inp(635, 214, [4], [sticks])

  // 左上：teta_com_select 进程框
  rect(126, 8, 345, 212, fill: yel, stroke: sc, lw: 0.7)
  txt(146, 32, [teta10], px: 19, anchor: "west")
  txt(146, 90, [teta0], px: 19, anchor: "west")
  txt(265, 35, [teta_in], px: 19, anchor: "west")
  txt(265, 78, [pitch_mode], px: 19, anchor: "west")
  txt(265, 150, [not_teta], px: 19, anchor: "west")
  txt(205, 235, [teta_com_select], px: 20)
  arr(73, 44, 124, 44, lw: 0.7, scale: 0.3)
  arr(73, 137, 124, 137, lw: 0.7, scale: 0.3)

  // goto 五边形标签 [A]
  pl(((345, 150), (385, 150), (402, 170), (385, 190), (345, 190)), close: true, fill: grn, stroke: sc, lw: 0.7)
  txt(371, 170, [[A]], px: 19)
  txt(378, 218, [goto], px: 19)
  arr(345, 166, 372, 166, lw: 0.7, scale: 0.25)

  // 左下：air_speed_net 进程框
  rect(126, 268, 318, 466, fill: yel, stroke: sc, lw: 0.7)
  txt(142, 298, [vc_cmd], px: 19, anchor: "west")
  txt(180, 330, [Speed_com], px: 19, anchor: "west")
  txt(142, 362, [Vc_sens], px: 19, anchor: "west")
  txt(142, 420, [ineg_rst], px: 19, anchor: "west")
  txt(175, 490, [air_speed_net], px: 20)
  arr(73, 303, 124, 303, lw: 0.7, scale: 0.3)
  arr(73, 365, 124, 365, lw: 0.7, scale: 0.3)

  // 下方 From 五边形 [A]
  pl(((20, 430), (62, 430), (80, 452), (62, 475), (20, 475)), close: true, fill: grn, stroke: sc, lw: 0.7)
  txt(44, 452, [[A]], px: 19)
  txt(36, 505, [From], px: 19)
  arr(80, 452, 124, 448, lw: 0.7, scale: 0.25)

  // 中部：选择器/多路框
  rect(482, 292, 588, 435, fill: yel, stroke: sc, lw: 0.7)
  // 内部开关与小方框
  rect(512, 300, 532, 318, fill: white, stroke: sc, lw: 0.6)
  rect(512, 394, 532, 412, fill: white, stroke: sc, lw: 0.6)
  pl(((505, 372), (560, 372), (560, 338), (578, 338)), lw: 0.7)
  ln(515, 355, 540, 355, lw: 0.7)

  // 右侧：pitch_net 进程框
  rect(628, 42, 780, 430, fill: yel, stroke: sc, lw: 0.7)
  txt(644, 76, [stick_cmd], px: 19, anchor: "west")
  txt(644, 200, [sticks], px: 19, anchor: "west")
  txt(690, 290, [elev_com], px: 19, anchor: "west")
  txt(644, 348, [teta_com], px: 19, anchor: "west")
  txt(690, 462, [pitch_net], px: 20)
  arr(655, 92, 626, 92, lw: 0.7, scale: 0.3)
  arr(655, 214, 626, 214, lw: 0.7, scale: 0.3)

  // 连线：teta_in / pitch_mode 绕到选择器
  pl(((345, 35), (450, 35), (450, 335), (482, 335)), lw: 0.7)
  arr(478, 335, 484, 335, lw: 0.7, scale: 0.3)
  pl(((345, 78), (432, 78), (432, 370), (482, 370)), lw: 0.7)
  arr(478, 370, 486, 370, lw: 0.7, scale: 0.3)
  // Speed_com 与 air_speed_net 输出
  pl(((318, 340), (420, 340), (420, 400), (482, 400)), lw: 0.7)
  arr(478, 400, 484, 400, lw: 0.7, scale: 0.3)
  pl(((318, 448), (450, 448), (450, 420), (482, 420)), lw: 0.7)
  arr(478, 420, 484, 420, lw: 0.7, scale: 0.3)
  // 选择器 -> pitch_net teta_com
  arr(588, 368, 626, 368, lw: 0.7, scale: 0.3)
  // 右侧 elev_com 输出
  arr(780, 290, 820, 290, lw: 0.7, scale: 0.3)
})
