// 图 2.19 状态 Lproc 内部：4 s 等待、留言录制与静音超时
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 246 / 686, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(686, 246, wcm: 14)
  bg()
  // Lproc 外层状态框与标签
  rect(12, 32, 674, 240, fill: white, stroke: ink, lw: 0.9, radius: 0.25cm)
  rect(38, 8, 118, 34, fill: white, stroke: ink, lw: 0.8)
  txt(78, 21, [Lproc], px: 17, style: "italic")
  // 初始点
  circ(38, 78, 5, fill: black, stroke: none)
  arr(42, 80, 80, 92, lw: 0.7, scale: 0.35)

  // 4 s 等待圆角框（带锯齿表示定时）
  rect(82, 74, 232, 130, fill: white, stroke: ink, lw: 0.8, radius: 0.15cm)
  pl(((90, 74), (105, 62), (120, 74), (135, 62), (150, 74), (165, 62), (180, 74)), lw: 0.7)
  txt(158, 102, [4 s], px: 20)

  // talk 与 dead 圆形状态
  circ(380, 92, 34, fill: white, lw: 0.8)
  txt(380, 92, [talk], px: 19, style: "italic")
  circ(610, 92, 34, fill: white, lw: 0.8)
  txt(610, 92, [dead], px: 19, style: "italic")

  // 4 s -> talk (lift off)
  arr(232, 92, 340, 92, lw: 0.8, scale: 0.35)
  txt(288, 72, [lift off], px: 17, style: "italic")
  // talk -> dead (return (callee))
  arr(414, 92, 570, 92, lw: 0.8, scale: 0.35)
  txt(488, 68, [return], px: 17, style: "italic")
  txt(488, 88, [(callee)], px: 16)

  // 下方：play text -> beep -> 8 s record -> beep
  circ(105, 190, 34, fill: white, lw: 0.8)
  txt(105, 190, [play\ntext], px: 17, style: "italic")
  circ(245, 190, 32, fill: white, lw: 0.8)
  txt(245, 190, [beep], px: 18, style: "italic")
  rect(305, 160, 455, 222, fill: white, stroke: ink, lw: 0.8, radius: 0.15cm)
  pl(((320, 160), (335, 148), (350, 160), (365, 148), (380, 160), (395, 148), (410, 160), (425, 148), (440, 160)), lw: 0.7)
  txt(380, 178, [8 s], px: 20)
  txt(380, 204, [record], px: 18, style: "italic")
  circ(510, 190, 32, fill: white, lw: 0.8)
  txt(510, 190, [beep], px: 18, style: "italic")

  // 4 s -> play text (timeout)
  arr(150, 130, 140, 154, lw: 0.8, scale: 0.35)
  txt(185, 142, [timeout], px: 16, style: "italic")
  // play text -> beep
  arr(139, 190, 208, 190, lw: 0.8, scale: 0.35)
  // beep -> record
  arr(277, 190, 302, 190, lw: 0.8, scale: 0.35)
  // record -> beep (timeout) 与 silent 双线
  arr(455, 180, 477, 180, lw: 0.8, scale: 0.3)
  txt(468, 162, [timeout], px: 15, style: "italic")
  arr(455, 200, 477, 200, lw: 0.8, scale: 0.3)
  txt(455, 218, [silent], px: 15, style: "italic")
  // beep -> dead（向上箭头）
  arr(528, 158, 592, 126, lw: 0.8, scale: 0.35)
})
