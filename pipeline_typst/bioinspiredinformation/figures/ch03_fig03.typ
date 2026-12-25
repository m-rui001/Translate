// =====================================================================
//  图 ch03_fig03 —— (a) 自整流忆阻器的等效电路（二极管 + C_NbO + C_AlO、
//  可变电阻 R_NbO(x)、电流源 I_t(d_eff(x), V_NbO)）与 Au/Al2O3/Nb_xO_y 器件结构；
//  (b) 能带图：HRS/LRS 下的肖特基势垒与隧穿
//  原图：figures/ch03_fig03.png（685×590），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 590, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 590 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let blue = rgb("#2f6fb5")
#let red = rgb("#d02020")

#context canvas({
  draw.rect(P(0, 0), P(W, 590), fill: white, stroke: none)

  // ================= (a) 等效电路 =================
  txt(8, 26, [(a)], size: 15pt)
  let xb = 96
  circle(xb, 46, 7, fill: white, stroke: st(ink, 1.4pt))
  ln((xb, 53), (xb, 100), stroke: st(ink, 1.4pt))
  pl(((xb - 16, 100), (xb + 16, 100)), stroke: st(ink, 1.4pt))
  pl(((xb - 13, 100), (xb + 13, 130), (xb - 13, 130)), close: true, stroke: st(ink, 1.4pt), fill: white)
  ln((xb - 16, 130), (xb + 16, 130), stroke: st(ink, 1.4pt))
  ln((xb, 130), (xb, 186), stroke: st(ink, 1.4pt))
  txt(0, 150, [$D_S(φ_B(x))$], size: 10pt)
  circle(xb, 186, 4.5, fill: ink)
  ln((xb, 186), (xb, 218), stroke: st(ink, 1.4pt))
  ln((xb - 24, 218), (xb + 24, 218), stroke: st(ink, 1.4pt))
  ln((xb - 24, 236), (xb + 24, 236), stroke: st(ink, 1.4pt))
  ln((xb, 236), (xb, 270), stroke: st(ink, 1.4pt))
  txt(24, 228, [$C_"NbO"$], size: 10pt)
  circle(xb, 270, 4.5, fill: ink)
  txt(24, 276, [$V_"NbO"$], size: 10pt)
  ln((xb, 270), (xb, 296), stroke: st(ink, 1.4pt))
  ln((xb - 24, 296), (xb + 24, 296), stroke: st(ink, 1.4pt))
  ln((xb - 24, 314), (xb + 24, 314), stroke: st(ink, 1.4pt))
  ln((xb, 314), (xb, 405), stroke: st(ink, 1.4pt))
  txt(24, 306, [$C_"AlO"$], size: 10pt)
  circle(xb, 412, 7, fill: white, stroke: st(ink, 1.4pt))

  ln((xb, 186), (200, 186), stroke: st(ink, 1.4pt))
  ln((200, 186), (200, 205), stroke: st(ink, 1.4pt))
  rect(200, 205, 222, 252, fill: white, stroke: st(ink, 1.4pt))
  ln((200, 252), (200, 320), stroke: st(ink, 1.4pt))
  txt(240, 224, [$R_"NbO"(x)$], size: 10pt)
  circle(200, 320, 20, fill: white, stroke: st(ink, 1.4pt))
  ln((184, 320), (216, 320), stroke: st(ink, 1.4pt))
  txt(230, 318, [$I_t(d_"eff"(x), V_"NbO")$], size: 9.5pt)
  ln((200, 340), (200, 366), stroke: st(ink, 1.4pt))
  pl(((200, 366), (96, 366)), stroke: st(ink, 1.4pt))

  // 器件结构插图
  rect(190, 72, 392, 92, fill: rgb("#f2c230"), stroke: none)
  rect(190, 92, 392, 112, fill: rgb("#5a8fc0"), stroke: none)
  rect(190, 112, 392, 126, fill: rgb("#8a8a8a"), stroke: none)
  txt(200, 84, [Au], size: 8.5pt)
  txt(300, 104, [$O^(2-)$], size: 9pt, fill: rgb("#1f3a7a"))
  txt(352, 102, [$"Nb"_x "O"_y$], size: 8.5pt, fill: rgb("#1f3a7a"))
  txt(200, 122, [Al₂O₃], size: 8.5pt)
  txt(346, 78, [+], size: 12pt, weight: "bold")
  txt(346, 134, [−], size: 12pt, weight: "bold")
  for (x, y) in ((222, 100), (240, 96), (256, 104), (278, 98), (296, 108), (316, 96), (332, 106)) { circle(x, y, 3.2, fill: rgb("#e07b39")) }
  arr((286, 100), (286, 88), col: rgb("#1f3a7a"), t: 0.9pt, scale: 0.35)
  draw.line(P(196, 126), P(190, 205), stroke: st(rgb("#777777"), 0.7pt, dash: "dashed"))
  draw.line(P(388, 126), P(232, 205), stroke: st(rgb("#777777"), 0.7pt, dash: "dashed"))

  // ================= (b) 能带图 =================
  txt(404, 26, [(b)], size: 15pt)
  draw.line(P(430, 28), P(470, 28), stroke: st(blue, 2.6pt))
  txt(478, 28, [HRS], size: 10pt, fill: blue)
  draw.line(P(530, 28), P(568, 28), stroke: st(red, 2.6pt))
  txt(576, 28, [LRS], size: 10pt, fill: red)

  draw.line(P(490, 40), P(490, 432), stroke: st(ink, 1.0pt, dash: "dashed"))
  let hrs-schottky = ((476, 58), (478, 130), (480, 170), (486, 196), (498, 212), (512, 222), (530, 228), (560, 230), (640, 230))
  draw.catmull(..hrs-schottky.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 2.4pt))
  let hrs-tunnel = ((492, 330), (630, 330), (648, 300), (500, 300))
  draw.line(..hrs-tunnel.map(p => P(p.at(0), p.at(1))), stroke: st(blue, 2.4pt))
  let lrs-schottky = ((480, 180), (486, 186), (500, 196), (516, 206), (534, 214), (556, 220), (580, 222), (600, 223))
  draw.catmull(..lrs-schottky.map(p => P(p.at(0), p.at(1))), stroke: st(red, 2.4pt))
  let lrs-tunnel = ((500, 300), (604, 300), (630, 330), (500, 330))
  draw.line(..lrs-tunnel.map(p => P(p.at(0), p.at(1))), stroke: st(red, 2.4pt))

  draw.line(P(456, 424), P(630, 424), stroke: st(ink, 2.0pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  txt(490, 442, [$E_F$], size: 11pt)
  txt(600, 458, [能量], size: 12pt)

  arr((516, 118), (604, 118), col: ink, t: 1.4pt, scale: 0.4, both: true)
  txt(540, 104, [$e φ_B$], size: 12pt)
  txt(576, 172, [肖特基], size: 11pt)
  arr((514, 146), (514, 330), col: ink, t: 1.4pt, scale: 0.4, both: true)
  txt(530, 238, [$d_"eff"$], size: 12pt)
  arr((462, 226), (520, 226), col: ink, t: 1.4pt, scale: 0.4, both: true)
  txt(442, 250, [$e V_"NbO"$], size: 12pt)
  txt(596, 358, [隧穿], size: 11pt)
})
