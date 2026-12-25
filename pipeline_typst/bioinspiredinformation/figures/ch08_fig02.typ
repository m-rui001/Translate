// =====================================================================
//  图 ch08_fig02 —— 散射通道（de Dood 型）网络模型框图：
//  左网络 R̃（含端口 a_App/b_App、L/C 端口与 T 温度噪声源）、中间电压源 V、
//  右网络 R_out（含 W 与 G_Ca 的随机反射/发射路径）；左上绿框为等效电路
//  原图：figures/ch08_fig02.png（685×880），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 880, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 880 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let orange = rgb("#f08a24")
#let greenbox = rgb("#3f9a4a")

// 端口小箭头：竖直或水平，线 + 小箭头
#let varr(x, y0, y1) = {
  let up = y1 < y0
  if up { arr((x, y0), (x, y1), t: 1.0pt, scale: 0.28) }
  else { arr((x, y0), (x, y1), t: 1.0pt, scale: 0.28) }
}
#let harr(x0, x1, y) = { arr((x0, y), (x1, y), t: 1.0pt, scale: 0.28) }
// 端口小圆点
#let dot(x, y) = { circle(x, y, 2.4, fill: white, stroke: st(ink, 1.0pt)) }

// 半圆元件（朝上/朝下）
#let dome(cx, cy, r, up: true) = {
  if up {
    draw.arc(P(cx, cy), start: 0deg, stop: 180deg, radius: r * u, stroke: st(ink, 1.2pt))
    ln((cx - r, cy), (cx + r, cy), stroke: st(ink, 1.2pt))
  } else {
    draw.arc(P(cx, cy), start: 180deg, stop: 360deg, radius: r * u, stroke: st(ink, 1.2pt))
    ln((cx - r, cy), (cx + r, cy), stroke: st(ink, 1.2pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, 880), fill: white, stroke: none)

  // ================= 左上绿框：等效电路 =================
  rect(2, 2, 294, 246, stroke: st(greenbox, 2.0pt), fill: white)
  // 左侧电路
  let circuit(cx, mirror: false) = {
    // 外环
    let x0 = cx - 42
    let x1 = cx + 42
    // 顶部电源
    circle(cx, 22, 10, fill: white, stroke: st(ink, 0.9pt))
    ln((cx - 6, 22), (cx + 6, 22), stroke: st(ink, 0.8pt))
    ln((cx - 3, 19), (cx - 3, 25), stroke: st(ink, 0.8pt))
    ln((cx + 3, 19), (cx + 3, 25), stroke: st(ink, 0.8pt))
    // 电阻
    rect(cx + 22, 42, cx + 34, 78, fill: white, stroke: st(ink, 0.9pt))
    // 连线
    ln((cx, 32), (cx, 70), stroke: st(ink, 0.9pt))
    ln((cx, 70), (x0, 70), stroke: st(ink, 0.9pt))
    ln((x0, 70), (x0, 96), stroke: st(ink, 0.9pt))
    ln((cx, 70), (x1, 70), stroke: st(ink, 0.9pt))
    ln((x1, 70), (x1, 110), stroke: st(ink, 0.9pt))
    // 传输线（两段平行板，中央虚框）
    draw.line(P(x0, 96), P(x1, 96), stroke: st(ink, 0.9pt))
    draw.line(P(x0, 110), P(x1, 110), stroke: st(ink, 0.9pt))
    draw.rect(P(x0 - 34, 92), P(x0, 114), stroke: st(ink, 0.7pt, dash: "dashed"))
    draw.rect(P(x1, 92), P(x1 + 34, 114), stroke: st(ink, 0.7pt, dash: "dashed"))
    ln((x0 - 34, 92), (x0 - 34, 114), stroke: st(ink, 0.9pt))
    ln((x1 + 34, 92), (x1 + 34, 114), stroke: st(ink, 0.9pt))
    ln((x0 - 34, 103), (x0 - 60, 103), stroke: st(ink, 0.9pt))
    ln((x1 + 34, 103), (x1 + 60, 103), stroke: st(ink, 0.9pt))
    // 下方：电容 + 另一支路电阻
    ln((x0, 110), (x0, 152), stroke: st(ink, 0.9pt))
    ln((x0, 152), (x1, 152), stroke: st(ink, 0.9pt))
    // 电容
    ln((cx - 4, 138), (cx - 4, 152), stroke: st(ink, 0.9pt))
    ln((cx + 4, 138), (cx + 4, 152), stroke: st(ink, 0.9pt))
    ln((cx, 134), (cx, 138), stroke: st(ink, 0.9pt))
    // 右下支路电阻与电源
    ln((x1, 110), (x1, 152), stroke: st(ink, 0.9pt))
    ln((x1, 152), (x1, 190), stroke: st(ink, 0.9pt))
    rect(x1 - 6, 190, x1 + 6, 228, fill: white, stroke: st(ink, 0.9pt))
    ln((x1, 228), (x1, 240), stroke: st(ink, 0.9pt))
    circle(x1, 240, 9, fill: white, stroke: st(ink, 0.9pt))
    ln((x1, 240), (cx, 240), stroke: st(ink, 0.9pt))
    ln((cx, 240), (cx, 230), stroke: st(ink, 0.9pt))
    ln((cx, 222), (cx, 218), stroke: st(ink, 0.9pt))
    ln((cx - 6, 230), (cx + 6, 230), stroke: st(ink, 0.9pt))
    ln((cx - 6, 222), (cx + 6, 222), stroke: st(ink, 0.9pt))
  }
  circuit(82)
  circuit(208)

  // ================= 主框图 =================
  // ---- 左侧网络 R̃ ----
  rect(70, 386, 252, 532, stroke: st(ink, 2.6pt), fill: white)
  draw.line(P(112, 462), P(214, 462), stroke: st(ink, 1.2pt))
  draw.line(P(112, 472), P(214, 472), stroke: st(ink, 1.2pt))
  txt(26, 462, [$tilde(R)$], size: 17pt, style: "italic")
  txt(288, 462, [$tilde(R)'$], size: 17pt, style: "italic")

  // 左端口
  txt(4, 432, [$a_"App"$], size: 15pt)
  harr(44, 68, 440)
  txt(22, 502, [$b_"App"$], size: 15pt)
  harr(68, 46, 510)
  dot(44, 440)
  dot(44, 510)
  ln((58, 510), (70, 510), stroke: st(ink, 1.0pt))
  // 左端口内部短线（端口标记）
  ln((62, 510), (62, 502), stroke: st(ink, 1.0pt))

  // 顶部 L 端口
  txt(88, 406, [$a_L$], size: 15pt)
  varr(104, 384, 340)
  ln((104, 340), (104, 326), stroke: st(ink, 1.0pt))
  dome(104, 326, 18, up: true)
  txt(116, 350, [$R_L$], size: 15pt)
  // 顶部 E 端口
  txt(204, 280, [$E_L$], size: 17pt)
  dome(208, 328, 18, up: false)
  varr(208, 330, 384)
  txt(176, 350, [$R_L$], size: 15pt)
  txt(206, 408, [$b_L$], size: 15pt)

  // 底部 C 端口（含 T 温度源）
  txt(34, 572, [$b_C$], size: 15pt)
  varr(104, 586, 534)
  txt(172, 560, [$T/2C$], size: 15pt)
  rect(138, 578, 180, 620, stroke: st(ink, 1.6pt), fill: white)
  txt(159, 599, [$T$], size: 20pt, style: "italic")
  varr(208, 532, 580)
  txt(212, 572, [$a_C$], size: 15pt)
  pl(((104, 586), (104, 600), (138, 600)), stroke: st(ink, 1.0pt))
  pl(((180, 600), (208, 600), (208, 580)), stroke: st(ink, 1.0pt))

  // ---- 中间 V 盒 ----
  rect(308, 388, 372, 532, stroke: st(ink, 2.6pt), fill: white)
  txt(340, 462, [$V$], size: 20pt, style: "italic")
  // 左↔V 之间端口 b_P / a_P
  txt(266, 430, [$b_P$], size: 15pt)
  harr(254, 306, 440)
  dot(268, 440)
  txt(266, 500, [$a_P$], size: 15pt)
  harr(306, 256, 510)
  dot(284, 510)
  // V↔右之间端口 b_P / a_P
  txt(390, 430, [$b_P$], size: 15pt)
  harr(374, 426, 440)
  dot(392, 440)
  txt(390, 500, [$a_P$], size: 15pt)
  harr(426, 376, 510)
  dot(408, 510)

  // ---- 右侧网络 R_out ----
  rect(428, 386, 608, 532, stroke: st(ink, 2.6pt), fill: white)
  draw.line(P(456, 462), P(560, 462), stroke: st(ink, 1.2pt))
  draw.line(P(456, 472), P(560, 472), stroke: st(ink, 1.2pt))
  txt(410, 462, [$tilde(R)'$], size: 17pt, style: "italic")
  txt(610, 456, [$R_"out"$], size: 15pt)
  // 右端口
  harr(610, 656, 440)
  dot(636, 440)
  txt(644, 430, [$b_"out"$], size: 15pt)
  harr(656, 610, 510)
  dot(636, 510)
  txt(644, 500, [$a_"out"$], size: 15pt)
  ln((608, 510), (608, 502), stroke: st(ink, 1.0pt))

  // ---- 右网络上方 W 路径 ----
  txt(438, 324, [$a_"Wκ"$], size: 15pt)
  varr(452, 384, 256)
  circle(452, 236, 5, fill: white, stroke: st(ink, 1.2pt))
  arr((452, 230), (452, 214), t: 1.0pt, scale: 0.28)
  txt(490, 352, [$R_"Wκ"$], size: 15pt)
  dome(490, 214, 20, up: true)
  txt(484, 150, [[1 − $ρ_"Wκ"(z,u)$]$E_κ$], size: 15pt)
  // 节点 → 加法器 → τ → b'_Wk
  ln((452, 236), (490, 236), stroke: st(ink, 1.0pt))
  circle(490, 236, 10, fill: white, stroke: st(ink, 1.2pt))
  txt(490, 236, [+], size: 13pt)
  ln((490, 226), (490, 196), stroke: st(ink, 1.0pt))
  ln((490, 246), (510, 246), stroke: st(ink, 1.0pt))
  ln((510, 246), (510, 304), stroke: st(ink, 1.0pt))
  txt(508, 270, [$b_"Wκ"$], size: 15pt)
  rect(490, 310, 540, 346, fill: white, stroke: st(ink, 1.0pt))
  rect(490, 310, 540, 318, fill: ink, stroke: none)
  txt(514, 330, [$τ$], size: 20pt, style: "italic")
  arr((514, 346), (514, 384), t: 1.0pt, scale: 0.28)
  txt(500, 364, [$b'_"Wκ"$], size: 15pt)
  // 橙色虚线（顶部反馈）
  draw.line(P(322, 154), P(360, 154), P(360, 174), P(420, 174), stroke: st(orange, 1.6pt, dash: "dashed"))
  arr((360, 174), (420, 174), col: orange, t: 1.4pt, scale: 0.3)
  txt(432, 172, [$ρ_"Wκ"(z,u)$], size: 15pt, fill: orange)
  // 顶部橙色虚线：从 V 上方引出到 [1-ρ]E
  draw.line(P(340, 386), P(340, 160), P(356, 160), stroke: st(orange, 1.6pt, dash: "dashed"))
  arr((356, 160), (390, 154), col: orange, t: 1.4pt, scale: 0.3)
  txt(340, 378, [$u$], size: 15pt, fill: orange)

  // ---- 右网络下方 G_Ca 路径 ----
  varr(452, 534, 614)
  txt(438, 578, [$a_"GCa"$], size: 15pt)
  txt(496, 560, [$R_"GCa"$], size: 15pt)
  rect(452, 616, 500, 652, fill: white, stroke: st(ink, 1.0pt))
  rect(452, 644, 500, 652, fill: ink, stroke: none)
  txt(476, 636, [$τ$], size: 20pt, style: "italic")
  varr(452, 700, 654)
  txt(430, 730, [$b_"GCa"$], size: 15pt)
  // 底部加法器与节点
  ln((452, 700), (452, 712), stroke: st(ink, 1.0pt))
  circle(470, 712, 5, fill: white, stroke: st(ink, 1.2pt))
  ln((475, 712), (500, 712), stroke: st(ink, 1.0pt))
  circle(512, 712, 11, fill: white, stroke: st(ink, 1.2pt))
  txt(512, 712, [+], size: 13pt)
  arr((512, 701), (512, 650), t: 1.0pt, scale: 0.28)
  txt(536, 648, [$R_"GCa"$], size: 15pt)
  txt(552, 580, [$a_"GCa"$], size: 15pt)
  varr(560, 534, 690)
  ln((560, 690), (560, 704), stroke: st(ink, 1.0pt))
  circle(560, 710, 5, fill: white, stroke: st(ink, 1.2pt))
  ln((555, 712), (523, 712), stroke: st(ink, 1.0pt))
  // 底部反射/发射元件
  dome(512, 756, 22, up: false)
  ln((512, 756), (512, 723), stroke: st(ink, 1.0pt))
  txt(544, 728, [$ρ_"GCa"(u)$], size: 15pt)
  txt(512, 794, [[1 − $ρ_"GCa"(u)$]$E_"GCa"$], size: 15pt)
  // 橙色虚线（从 V 向下到 G_Ca）
  draw.line(P(346, 534), P(346, 756), P(490, 756), stroke: st(orange, 1.6pt, dash: "dashed"))
  arr((470, 756), (490, 756), col: orange, t: 1.4pt, scale: 0.3)
  draw.line(P(560, 716), P(630, 716), stroke: st(orange, 1.6pt, dash: "dashed"))
  txt(630, 716, [$u$], size: 15pt, fill: orange)
  txt(340, 540, [$u$], size: 15pt, fill: orange)
  txt(590, 690, [$ρ_"GCa"(u)$], size: 15pt)
  draw.line(P(512, 294), P(512, 286), stroke: st(orange, 0pt))
})
