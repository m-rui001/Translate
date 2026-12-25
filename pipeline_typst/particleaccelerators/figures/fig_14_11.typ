// =====================================================================
// 图 14.12  对称点对点聚焦：60° 或 180° 扇形偶极子的情况
// 原图：fig_14_11.png（326×70 px，两栏示意图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(326, 70, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.5pt, lang: "en")

#context canvas({
  rect(0, 0, 326, 70, fill: white, stroke: none)
  // ---- 左：楔形扇区 60° ----
  let c1 = (70, 56)
  let R = 46
  // 扇区边界
  ln(c1, (c1.at(0) + R * calc.cos(-70deg), c1.at(1) - R * calc.sin(-70deg)), stroke: st(ink, 0.7pt))
  // 用曲线近似两条极边：从左下进入、向右上弯折
  pl(((14, 52), (58, 52), (98, 44), (108, 22)), stroke: st(ink, 0.8pt))
  pl(((14, 62), (62, 62), (104, 54), (114, 32)), stroke: st(ink, 0.8pt))
  // 三条轨迹：中轨 +(Y0) 从入口到出口，经两条边向焦点会聚（蓝色）
  for j in range(0, 3) {
    let off = (j - 1) * 5
    curve(((6, 57 + off), (56, 57 + off), (78, 50 + off), (108, 30 + off * 0.4)), stroke: st(mblue, 0.55pt))
  }
  txt(64, 10, [60°], size: 6pt)
  txt(120, 50, [焦点], size: 4.5pt)
  txt(8, 46, [(cible)], size: 4.5pt)
  txt(8, 67, [焦点], size: 4.5pt)
  // ---- 右：180° 扇区 ----
  // 半圆极面
  let pts = ()
  for i in range(0, 25) {
    let a = 180 + i * 180 / 24
    pts.push((238 + 40 * calc.cos(a * 1deg), 40 + 34 * calc.sin(a * 1deg)))
  }
  curve(pts, stroke: st(ink, 0.9pt))
  // 三条轨迹：从左侧进入，半圆内转弯，右侧出射并会聚到焦点
  for j in range(0, 3) {
    let off = (j - 1) * 6
    curve(((190, 40 + off), (208, 40 + off), (224, 34 + off * 0.8), (238, 28 + off * 0.5), (254, 34 + off * 0.8),
           (268, 40 + off), (300, 40)), stroke: st(mblue, 0.55pt))
  }
  txt(238, 10, [180°], size: 6pt)
  txt(304, 48, [焦点], size: 4.5pt)
})
