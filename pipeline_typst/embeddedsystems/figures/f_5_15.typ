// 图 5.15 实时演算（RTC）网络：区间映射与级联
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 416 / 474, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(474, 416, wcm: 12)
  bg()
  // 上 RTC 方框
  rect(190, 104, 310, 180, fill: white, stroke: ink, lw: 0.9, radius: 0.15cm)
  txt(250, 142, [RTC], px: 23)
  // 输入/输出区间标注
  txt(70, 132, $[overline(alpha)^l, overline(alpha)^u]$, px: 21)
  arr(10, 150, 188, 150, lw: 0.9, scale: 0.35)
  txt(390, 132, $[tilde(alpha)^l, tilde(alpha)^u]$, px: 21)
  arr(312, 150, 450, 150, lw: 0.9, scale: 0.35)
  txt(462, 150, [...], px: 22)
  // 顶部 [βbar^l, βbar^u] 输入
  txt(250, 62, $[overline(beta)^l, overline(beta)^u]$, px: 21)
  pl(((250, 78), (250, 80), (250, 102)), lw: 0.9)
  arr(250, 80, 250, 102, lw: 0.9, scale: 0.3)
  // 底部输出 [βtilde^l, βtilde^u]
  arr(250, 180, 250, 214, lw: 0.9, scale: 0.35)
  txt(250, 234, $[tilde(beta)^l, tilde(beta)^u]$, px: 21)
  // 中间向下连线到 RTC'
  arr(250, 250, 250, 282, lw: 0.9, scale: 0.35)
  rect(190, 284, 310, 360, fill: white, stroke: ink, lw: 0.9, radius: 0.15cm)
  txt(250, 322, [RTC'], px: 23)
  // RTC' 输入与输出
  txt(70, 312, $[overline(alpha)^l, overline(alpha)^u]$, px: 21)
  arr(10, 330, 188, 330, lw: 0.9, scale: 0.35)
  txt(390, 312, $[tilde(alpha)^l, tilde(alpha)^u]$, px: 21)
  arr(312, 330, 450, 330, lw: 0.9, scale: 0.35)
  txt(462, 330, [...], px: 22)
  arr(250, 360, 250, 400, lw: 0.9, scale: 0.35)
})
