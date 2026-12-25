// =====================================================================
// 图 12.21  参考系及纯 E 场（红点）、纯 B 场（蓝虚线）中的电子运动
//            在 E_Y = v B_Z 时电子沿 X 轴（绿色）直线运动
// 原图：fig_12_20.png（174×126 px）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(174, 126, wcm: 7.5)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "en")

#context canvas({
  rect(0, 0, 174, 126, fill: white, stroke: none)
  // 坐标轴
  ln((20, 100), (160, 100), stroke: 0.8pt, mark: (end: "stealth", scale: 0.4, fill: ink))
  ln((20, 100), (20, 14), stroke: 0.8pt, mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(162, 108, [X], size: 8pt)
  txt(12, 12, [Y], size: 8pt)
  txt(26, 108, [Z], size: 7pt)
  // E 场（红点，沿 +Y）
  for i in range(0, 6) {
    circle(50 + i * 18, 88, 1.6, fill: rgb("#d02020"), stroke: none)
    ln((50 + i * 18, 88), (50 + i * 18, 76), stroke: st(rgb("#d02020"), 0.5pt))
  }
  txt(56, 66, [E], size: 8pt, fill: rgb("#d02020"))
  // B 场（蓝虚线，沿 +Z 指向纸内）
  for i in range(0, 5) {
    let xx = 52 + i * 22
    circle(xx, 42, 4.5, fill: none, stroke: st(rgb("#1f4fa8"), 0.7pt, dash: "dashed"))
    ln((xx - 3, 42), (xx + 3, 42), stroke: st(rgb("#1f4fa8"), 0.6pt))
  }
  txt(60, 28, [B], size: 8pt, fill: rgb("#1f4fa8"))
  // 电子轨迹（绿色，沿 X 轴直线）
  ln((22, 100), (150, 100), stroke: st(rgb("#1a8a3a"), 1.6pt))
  circle(92, 100, 3.2, fill: rgb("#1a8a3a"), stroke: none)
  txt(100, 88, [e⁻], size: 7pt, fill: rgb("#1a8a3a"))
  // 标题
  txt(86, 8, [E_Y = v B_Z], size: 7pt)
})
