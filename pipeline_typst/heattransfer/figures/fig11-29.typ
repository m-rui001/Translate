// =====================================================================
// 图 11.29 —— 防热罩（Heat Shield）烧蚀表面的边界与坐标
// 原图：figures/fig11-29.png（773×811）
// 说明：表面位置在 t < t_a 与 t > t_a 时不同；q_aero 为气动加热热流，
//       V_a 为烧蚀后退速度，η 与 x 分别为随表面移动/固定的法向坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 773
#let H = 811
#let wcm = 9.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9.6pt, lang: "zh", region: "cn")

#let red = rgb("#a01c1c")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 防热罩（灰色区域） =================
  rect(288, 0, 770, 790, fill: rgb("#ececec"), stroke: none)
  // 初始表面（虚线，x=25）
  draw.line(P(25, 0), P(25, 790), stroke: st(ink, 3.4pt, dash: (16pt, 9pt)))
  // 烧蚀后表面（斜线阴影带 + 实线）
  draw.line(P(282, 0), P(282, 790), stroke: st(ink, 3.0pt))
  for i in range(0, 40) {
    let yy = 10 + i * 20
    pl(((282, yy), (302, yy + 20)), stroke: st(ink, 1.2pt))
  }

  // ================= 文字标注 =================
  txt(500, 100, [防热罩], size: 15pt)
  txt(120, 135, [表面，], size: 14pt)
  txt(120, 185, [$t < t_a$], size: 14pt)
  draw.circle(P(25, 185), radius: 8 * u, fill: ink, stroke: none)
  pl(((25, 185), (70, 160), (105, 160)), stroke: st(ink, 2.2pt))
  txt(385, 220, [表面，$t > t_a$], size: 14pt)
  draw.circle(P(282, 253), radius: 8 * u, fill: ink, stroke: none)
  pl(((282, 253), (325, 228), (355, 228)), stroke: st(ink, 2.2pt))

  // ================= 气动热流 q_aero =================
  arr((130, 405), (280, 405), t: 4.4pt, scale: 1.0)
  txt(120, 370, [$q_"aero"$], size: 14pt)

  // ================= 烧蚀速度 V_a =================
  arr((290, 490), (455, 490), t: 4.0pt, scale: 1.0)
  txt(415, 530, [$V_a$], size: 14pt)

  // ================= 坐标轴 =================
  // η 轴（随表面移动）
  arr((290, 638), (655, 638), t: 3.0pt, scale: 0.8)
  txt(290, 675, [0], size: 14pt)
  txt(625, 665, [$eta$], size: 15pt)
  // x 轴（固定坐标）
  arr((0, 722), (655, 722), t: 3.0pt, scale: 0.8)
  txt(10, 755, [0], size: 14pt)
  txt(630, 760, [$x$], size: 15pt)
})
