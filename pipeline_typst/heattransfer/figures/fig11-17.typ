// =====================================================================
// 图 11.17 —— 竖直水膜（板–水–湿空气）中的温度、质量分数与速度分布
// 原图：figures/fig11-17.png（1250×1236）
// 说明：左侧为竖直平板（Tc），水膜内温度升至 Ts；界面 s 处水蒸气
//       向湿空气扩散（m_H2O,s → m_H2O,e），空气向界面扩散（m_air,s → m_air,e），
//       同时有水膜内向下流动的速度分布。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1250
#let H = 1236
#let wcm = 11.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.6pt, lang: "zh", region: "cn")

#let blue = rgb("#cfe8ef")
#let red = rgb("#8c1c1c")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧竖直平板 =================
  draw.line(P(168, 35), P(168, 1210), stroke: st(ink, 3.0pt))
  for i in range(0, 46) {
    let yy = 45 + i * 25
    pl(((168, yy), (146, yy - 14)), stroke: st(ink, 1.2pt))
  }
  txt(60, 110, [平板], size: 10pt)

  // ================= 水膜区域（浅蓝） =================
  rect(170, 35, 405, 1195, fill: blue, stroke: none)
  txt(295, 115, [水], size: 11pt)

  // 界面 s 与边界层外缘 e（竖直虚线）
  draw.line(P(405, 35), P(405, 1210), stroke: st(ink, 2.0pt, dash: (12pt, 8pt)))
  draw.line(P(890, 35), P(890, 1210), stroke: st(ink, 2.0pt, dash: (12pt, 8pt)))
  txt(415, 55, [$s$], size: 9pt)
  txt(900, 55, [$e$], size: 9pt)
  txt(415, 1200, [$s$], size: 9pt)
  txt(900, 1200, [$e$], size: 9pt)
  txt(1060, 130, [空气，], size: 11pt)
  txt(1030, 180, [湿度], size: 11pt)

  // ================= 曲线 =================
  // 空气质量分数 m_air（红线，从界面 s 到 e）
  curve(((405, 150), (500, 175), (620, 225), (760, 260), (890, 275)), stroke: st(red, 2.6pt))
  draw.circle(P(405, 150), radius: 8 * u, fill: red, stroke: none)
  draw.circle(P(890, 275), radius: 8 * u, fill: red, stroke: none)
  txt(470, 125, [$m_("air,s")$], size: 10pt)
  txt(940, 290, [$m_("air,e")$], size: 10pt)
  arr((620, 215), (700, 215), t: 1.6pt, scale: 0.55)
  txt(665, 190, [$j_"air"$], size: 9pt)

  // 温度曲线（黑线）
  curve(((170, 690), (230, 660), (300, 620), (350, 575), (405, 545)), stroke: st(ink, 2.6pt))
  curve(((405, 545), (500, 480), (580, 425), (700, 390), (800, 380), (890, 372)), stroke: st(ink, 2.6pt))
  draw.circle(P(170, 690), radius: 8 * u, fill: ink, stroke: none)
  draw.circle(P(405, 545), radius: 8 * u, fill: ink, stroke: none)
  draw.circle(P(890, 372), radius: 8 * u, fill: ink, stroke: none)
  txt(110, 700, [$T_c$], size: 10pt)
  txt(360, 525, [$T_s$], size: 10pt)
  txt(920, 385, [$T_e$], size: 10pt)

  // 水蒸气质量分数 m_H2O（红线）
  curve(((405, 810), (500, 760), (600, 725), (760, 705), (890, 700)), stroke: st(red, 2.6pt))
  draw.circle(P(405, 810), radius: 8 * u, fill: red, stroke: none)
  draw.circle(P(890, 700), radius: 8 * u, fill: red, stroke: none)
  txt(470, 850, [$m_("H"_2"O,s")$], size: 10pt)
  txt(925, 715, [$m_("H"_2"O,e")$], size: 10pt)
  // 通量箭头
  arr((585, 665), (480, 665), t: 1.8pt, scale: 0.6)
  txt(525, 695, [$n_("H"_2"O,s")$], size: 10pt)
  arr((650, 790), (575, 790), t: 1.8pt, scale: 0.6)
  txt(650, 825, [$j_("H"_2"O")$], size: 9pt)

  // 重力 g
  arr((90, 880), (90, 1090), t: 1.8pt, scale: 0.6)
  txt(65, 985, [$g$], size: 10pt)

  // ================= 底部：水膜下降速度分布 =================
  draw.line(P(168, 955), P(395, 955), stroke: st(ink, 1.4pt))
  for i in range(0, 5) {
    let xx = 195 + i * 45
    let yy = 955 + i * 28
    arr((xx, 958), (xx, yy + 48), t: 1.3pt, scale: 0.45)
  }
  let vel = ()
  for i in range(0, 20) {
    let t = i / 19
    vel.push((170 + 228 * t, 960 + 190 * calc.pow(t, 2.2)))
  }
  curve(vel, stroke: st(ink, 2.6pt))
})
