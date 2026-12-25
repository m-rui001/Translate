// =====================================================================
// 图 14.1  长度为 L 的漂移段（巷道）在 ZGOUBI (O;X,Y,Z) 坐标系中的定义：
//           粒子从 A(Y_i,Z_i) 飞到 B(Y_f,Z_f)，轨迹 AB 长 d，与 (X,Y) 面成角 P，
//           其在 (X,Y) 面投影 W 与 X 轴成角 T
// 原图：fig_14_0.png（213×172 px，三维线图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(213, 172, wcm: 8)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 213, 172, fill: white, stroke: none)
  // 三维盒子：前面、顶面、侧面（用轴测投影手工定位像素）
  let O = (38, 128)
  let X = (190, 140)
  let Y = (196, 78)
  let Z = (38, 20)
  // 底面
  ln(O, X, stroke: 0.6pt)
  ln(O, (60, 72), stroke: 0.6pt)
  ln((60, 72), Y, stroke: 0.6pt)
  ln(X, (200, 86), stroke: 0.6pt)
  // 竖直边
  ln(O, Z, stroke: 0.6pt)
  ln((60, 72), (60, 14), stroke: 0.6pt)
  ln(Y, (196, 14), stroke: 0.6pt)
  ln(X, (190, 78), stroke: 0.6pt)
  // 顶面边
  ln(Z, (60, 14), stroke: 0.6pt)
  ln((60, 14), (196, 14), stroke: 0.6pt)
  ln((196, 14), (190, 78), stroke: 0.6pt)
  ln(Z, (38, 70), stroke: 0.6pt)
  ln((38, 70), (60, 72), stroke: 0.6pt)
  // 轨迹 A→B（蓝色）
  let A = (40, 56)
  let B = (188, 88)
  ln(A, B, stroke: st(mblue, 0.9pt))
  txt(36, 50, [A], size: 6.5pt, fill: mblue)
  txt(192, 86, [B], size: 6.5pt, fill: mblue)
  // 投影 W（虚线）与角 T
  ln((40, 128), B, stroke: st(ink, 0.4pt, dash: "dashed"))
  ln((40, 56), (40, 128), stroke: st(gray, 0.4pt, dash: "dotted"))
  curve(((58, 124), (66, 118), (70, 112)), stroke: st(ink, 0.4pt))
  txt(70, 124, [T], size: 6pt)
  // 角度 P（轨迹与水平投影面夹角）
  ln((120, 70), B, stroke: st(gray, 0.4pt, dash: "dotted"))
  curve(((118, 72), (128, 70), (140, 72)), stroke: st(ink, 0.4pt))
  txt(116, 62, [P], size: 6pt)
  txt(150, 100, [d], size: 6pt, fill: mblue)
  // 长度 L 与宽度标注
  arr((40, 140), (190, 152), col: ink, t: 0.5pt, both: true)
  txt(110, 160, [L], size: 6.5pt)
  // 坐标轴标注
  txt(24, 28, [Z], size: 6.5pt)
  txt(200, 74, [Y], size: 6.5pt)
  txt(196, 150, [X], size: 6.5pt)
  txt(32, 62, [Z_i], size: 4.8pt)
  txt(20, 30, [Z_f], size: 4.8pt)
  txt(98, 84, [Y_f], size: 4.8pt)
  txt(58, 102, [W], size: 6pt)
})
