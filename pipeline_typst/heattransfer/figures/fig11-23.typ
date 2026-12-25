// =====================================================================
// 图 11.23 —— 竖管外壁水膜与空气间的传热传质（温度、质量分数与速度分布）
// 原图：figures/fig11-23.png（947×1259）
// 说明：管壁（tube）、水膜（water）与空气（air）三层；界面 s 与边界层
//       外缘 e 之间绘制 m_H2O、T、m_air 分布及 j、n 通量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 947
#let H = 1259
#let wcm = 10.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt, lang: "zh", region: "cn")

#let blue = rgb("#cfe8ef")
#let red = rgb("#8c1c1c")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 管壁与阴影 =================
  draw.line(P(190, 35), P(190, 1200), stroke: st(ink, 3.2pt))
  for i in range(0, 48) {
    let yy = 45 + i * 24
    pl(((190, yy), (160, yy - 12)), stroke: st(ink, 1.4pt))
  }
  txt(85, 115, [管], size: 11pt)

  // ================= 水膜（浅蓝） =================
  rect(192, 35, 400, 1200, fill: blue, stroke: none)
  txt(280, 115, [水], size: 11pt)

  // 界面 s 与边界层外缘 e
  draw.line(P(400, 35), P(400, 1220), stroke: st(ink, 2.2pt, dash: (14pt, 9pt)))
  draw.line(P(875, 35), P(875, 1220), stroke: st(ink, 2.2pt, dash: (14pt, 9pt)))
  txt(385, 50, [$s$], size: 9pt)
  txt(890, 50, [$e$], size: 9pt)
  txt(385, 1205, [$s$], size: 9pt)
  txt(890, 1205, [$e$], size: 9pt)

  // ================= 温度曲线 =================
  curve(((190, 800), (260, 760), (330, 700), (400, 660)), stroke: st(ink, 2.6pt))
  curve(((400, 660), (500, 590), (600, 545), (720, 520), (875, 508)), stroke: st(ink, 2.6pt))
  draw.circle(P(190, 800), radius: 8 * u, fill: ink, stroke: none)
  draw.circle(P(400, 660), radius: 8 * u, fill: ink, stroke: none)
  draw.circle(P(875, 508), radius: 8 * u, fill: ink, stroke: none)
  txt(145, 810, [$T_c$], size: 10pt)
  txt(370, 645, [$T_s$], size: 10pt)
  txt(830, 510, [$T_e$], size: 10pt)

  // ================= 水蒸气质量分数 m_H2O =================
  curve(((875, 90), (700, 110), (560, 150), (470, 200), (400, 240)), stroke: st(red, 2.6pt))
  draw.circle(P(875, 90), radius: 8 * u, fill: red, stroke: none)
  draw.circle(P(400, 240), radius: 8 * u, fill: red, stroke: none)
  txt(430, 260, [$m_("H"_2"O,s")$], size: 10pt)
  // j_H2O 向左
  arr((600, 150), (510, 150), t: 1.8pt, scale: 0.6)
  txt(555, 185, [$j_("H"_2"O")$], size: 10pt)
  // n_H2O,s 向左
  arr((690, 360), (410, 360), t: 1.8pt, scale: 0.6)
  txt(695, 370, [$n_("H"_2"O,s")$], size: 10pt)

  // ================= 空气质量分数 m_air =================
  curve(((400, 885), (500, 1010), (620, 1085), (760, 1130), (875, 1145)), stroke: st(red, 2.6pt))
  draw.circle(P(400, 885), radius: 8 * u, fill: red, stroke: none)
  draw.circle(P(875, 1145), radius: 8 * u, fill: red, stroke: none)
  txt(440, 905, [$m_("air,s")$], size: 10pt)
  arr((745, 1055), (855, 1055), t: 1.8pt, scale: 0.6)
  txt(785, 1090, [$j_"air"$], size: 10pt)

  // ================= 重力 g =================
  arr((60, 935), (60, 1185), t: 2.0pt, scale: 0.65)
  txt(30, 1080, [$g$], size: 11pt)

  // ================= 底部水膜速度分布 =================
  draw.line(P(190, 950), P(390, 950), stroke: st(ink, 1.6pt))
  for i in range(0, 5) {
    let xx = 215 + i * 40
    let yy = 990 + i * 18
    arr((xx, 955), (xx, yy + 25), t: 1.4pt, scale: 0.45)
  }
  let vel = ()
  for i in range(0, 20) {
    let t = i / 19
    vel.push((192 + 206 * t, 955 + 185 * calc.pow(t, 2.2)))
  }
  curve(vel, stroke: st(ink, 2.8pt))
})
