// =====================================================================
// 图 10.1 —— 离散时间状态空间 ADRC 的 Simulink 实现框图
// 原图：figures/fig10.1.png（1376×395）
// 结构：参考 → 限速 → ADRC+Limiter（K(1)、1/b0、饱和、ESO）→ Plant → 反馈
// 说明：所有坐标按原图像素量取（左上原点），CeTZ 中翻转 y 轴绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1376
#let kit = kit(1376, 395, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: 395 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 4.8pt, lang: "zh", region: "cn")

#let beige = rgb("#eee6cd")
#let eso-bg = rgb("#c9c0ac")
#let frame = rgb("#4a4a3a")
#let fn = 0.8pt

#context canvas({
  draw.rect(P(0, 0), P(W, 395), fill: white, stroke: none)

  // ---------------- ADRC + Limiter 外框 ----------------
  rect(164, 4, 1117, 390, fill: beige, stroke: st(frame, 0.6pt), radius: 4pt)
  txt(175, 18, [ADRC + 限幅器], size: 5.4pt, anchor: "west")

  // ---------------- 左侧输入与限速 ----------------
  // 参考 阶跃信号源
  rect(14, 48, 52, 80, fill: white, stroke: st(ink, fn))
  draw.line(
    P(20, 72), P(28, 72), P(28, 55), P(44, 55), P(44, 72),
    stroke: st(ink, 0.7pt),
  )
  txt(14, 92, [参考], size: 4.8pt, anchor: "west")
  // 限速器
  rect(84, 48, 122, 80, fill: white, stroke: st(ink, fn))
  draw.line(
    P(89, 73), P(98, 73), P(98, 54), P(103, 54), P(103, 66), P(112, 66), P(112, 54), P(116, 54),
    stroke: st(ink, 0.7pt),
  )
  arr((52, 64), (84, 64), scale: 0.45)
  arr((122, 64), (196, 64), scale: 0.45)
  txt(185, 75, [$r$], size: 5.4pt)

  // ---------------- 控制器增益与求和 ----------------
  // 三角形增益 K(1)
  pl(((196, 48), (258, 64), (196, 80)), stroke: st(ink, fn), close: true, fill: white)
  txt(227, 64, [K(1)], size: 5.1pt)
  arr((258, 64), (328, 64), scale: 0.45)
  // 求和点（+，-）
  circle(338, 64, 10, fill: white, stroke: st(ink, fn))
  txt(334, 58, [+], size: 4.8pt)
  txt(334, 72, [-], size: 4.8pt)

  // 增益 1/b0
  arr((348, 64), (382, 64), scale: 0.45)
  pl(((382, 46), (446, 64), (382, 82)), stroke: st(ink, fn), close: true, fill: white)
  txt(412, 56, [$1/b_0$], size: 5.4pt)

  // 输出线与饱和块
  arr((446, 64), (512, 64), scale: 0.45)
  txt(483, 76, [$u$], size: 5.4pt)
  rect(512, 46, 544, 82, fill: white, stroke: st(ink, fn))
  // S 形饱和特性
  draw.line(P(517, 78), P(524, 78), P(530, 50), P(536, 50), stroke: st(ink, 0.9pt))
  arr((544, 64), (1158, 64), scale: 0.45)
  txt(850, 76, [$u_"lim"$], size: 5.4pt)

  // ---------------- 对象与示波器 ----------------
  rect(1158, 44, 1275, 86, fill: white, stroke: st(ink, fn))
  draw.line(P(1170, 68), P(1262, 68), stroke: st(ink, 0.7pt))
  txt(1216, 57, [$1$], size: 5.1pt)
  txt(1216, 79, [$s^2 + 2 s + 1$], size: 5.1pt)
  txt(1216, 102, [对象], size: 5.1pt)
  // 输出分支与示波器
  arr((1275, 64), (1334, 64), scale: 0.45)
  draw.circle(P(1298, 64), radius: 2.2 * u, fill: ink, stroke: none)
  rect(1334, 49, 1366, 79, fill: white, stroke: st(ink, fn))
  rect(1342, 56, 1358, 72, fill: none, stroke: st(ink, 0.7pt), radius: 1pt)
  // 反馈线：输出 → 采样块 → y
  draw.line(P(1298, 64), P(1298, 134), P(1130, 134), P(1130, 198), stroke: st(ink, fn))
  arr((1130, 198), (1158, 198), scale: 0.45)
  rect(1158, 185, 1198, 213, fill: white, stroke: st(ink, fn))
  draw.line(P(1164, 205), P(1174, 205), P(1174, 191), P(1182, 191), P(1182, 199), P(1188, 199), P(1188, 191), P(1192, 191), stroke: st(ink, 0.7pt))
  txt(1100, 206, [$y$], size: 5.4pt)

  // ---------------- ESO 子框 ----------------
  rect(598, 131, 1068, 330, fill: eso-bg, stroke: st(frame, 0.6pt))
  txt(606, 142, [ESO], size: 5.1pt, anchor: "west")

  // B_ESO 输入增益（指向右）
  arr((575, 64), (575, 196), scale: 0.45)
  draw.circle(P(575, 64), radius: 2.2 * u, fill: ink, stroke: none)
  arr((575, 196), (624, 196), scale: 0.45)
  pl(((624, 168), (712, 196), (624, 224)), stroke: st(ink, fn), close: true, fill: white)
  txt(658, 196, [B_ESO], size: 5.1pt)
  arr((712, 196), (740, 196), scale: 0.45)
  // 求和点 1
  circle(751, 196, 11, fill: white, stroke: st(ink, fn))
  txt(747, 190, [+], size: 4.8pt)
  txt(747, 204, [+], size: 4.8pt)
  arr((762, 196), (802, 196), scale: 0.45)
  // 单位延迟 1/z
  rect(802, 172, 848, 218, fill: white, stroke: st(ink, fn))
  draw.line(P(818, 196), P(832, 196), stroke: st(ink, 0.8pt))
  txt(825, 185, [$1$], size: 5.4pt)
  txt(825, 207, [$z$], size: 5.4pt)
  arr((848, 196), (891, 196), scale: 0.45)
  // 求和点 2
  circle(902, 196, 11, fill: white, stroke: st(ink, fn))
  txt(898, 190, [+], size: 4.8pt)
  txt(898, 204, [+], size: 4.8pt)
  // 观测器增益 L（指向左）
  pl(((1044, 170), (954, 196), (1044, 222)), stroke: st(ink, fn), close: true, fill: white)
  txt(1006, 196, [$L$], size: 5.4pt)
  arr((1158, 196), (1044, 196), scale: 0.45)
  arr((954, 196), (913, 196), scale: 0.45)
  // x_hat 节点与 A_ESO*u 反馈
  draw.circle(P(902, 280), radius: 2.2 * u, fill: ink, stroke: none)
  draw.line(P(902, 207), P(902, 280), stroke: st(ink, fn))
  txt(920, 268, [x_hat], size: 4.8pt, anchor: "west")
  // A_ESO*u 增益（指向左）
  pl(((876, 254), (786, 280), (876, 306)), stroke: st(ink, fn), close: true, fill: white)
  txt(832, 280, [A_ESO*u], size: 5.1pt)
  arr((902, 280), (876, 280), scale: 0.45)
  draw.line(P(786, 280), P(751, 280), P(751, 207), stroke: st(ink, fn))
  // 向下反馈到 K[1]*u
  draw.line(P(902, 280), P(902, 352), P(472, 352), stroke: st(ink, fn))
  // K[1]*u 增益（指向左）
  pl(((472, 326), (382, 352), (472, 378)), stroke: st(ink, fn), close: true, fill: white)
  txt(438, 352, [K\[1\] \*u], size: 5.1pt)
  arr((382, 352), (330, 352), scale: 0.45)
  draw.line(P(330, 352), P(330, 74), stroke: st(ink, fn))
  arr((330, 74), (338, 74), scale: 0.45)
})
