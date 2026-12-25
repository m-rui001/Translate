// 图 6.22 τ1…τm…τm+1 的分层调度块
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 218 / 356, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(356, 218, wcm: 12)
  bg()
  // τ1 行
  txt(20, 50, $tau_1$, px: 22, style: "italic")
  rect(60, 30, 90, 56, fill: rgb("#f2e21a"), stroke: ink, lw: 0.8)
  ln(50, 60, 330, 60, lw: 0.9)
  pl(((100, 60), (330, 60)), lw: 0.9)
  // 省略号
  txt(50, 104, [....], px: 20)
  txt(180, 104, [.........], px: 20)
  // τm 行
  txt(20, 146, $tau_m$, px: 22, style: "italic")
  rect(60, 124, 90, 150, fill: rgb("#f2e21a"), stroke: ink, lw: 0.8)
  ln(50, 154, 330, 154, lw: 0.9)
  // τm+1 行（红色长块）
  txt(20, 200, $tau_(m+1)$, px: 22, style: "italic")
  rect(95, 176, 320, 204, fill: rgb("#e03030"), stroke: ink, lw: 0.8)
  // 箭头：释放和截止
  arr(110, 60, 110, 20, lw: 0.8, scale: 0.3)
  arr(110, 100, 110, 70, lw: 0.8, scale: 0.3)
  arr(300, 60, 300, 20, lw: 0.8, scale: 0.3)
  arr(110, 154, 110, 114, lw: 0.8, scale: 0.3)
  arr(300, 154, 300, 114, lw: 0.8, scale: 0.3)
  arr(110, 204, 110, 166, lw: 0.8, scale: 0.3)
  arr(300, 204, 300, 166, lw: 0.8, scale: 0.3)
})
