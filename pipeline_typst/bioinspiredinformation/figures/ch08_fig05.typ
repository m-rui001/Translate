// =====================================================================
//  图 ch08_fig05 —— 波数字突触（左：a_pre→θ1→b_post 与 b_pre→θ2→a_post）
//  与忆阻神经元（右：环形 R + R1/R2 端接，端口 u_pre/i_pre、u_post/i_post）
//  原图：figures/ch08_fig05.png（685×384），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 384, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 384 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#let th(cx, cy, label) = {
  circle(cx, cy, 11, fill: white, stroke: st(ink, 1.8pt))
  txt(cx, cy, label, size: 15pt, style: "italic")
}
#let port(x, y) = { circle(x, y, 3, fill: white, stroke: st(ink, 1.4pt)) }
#let node(x, y) = { circle(x, y, 3, fill: white, stroke: st(ink, 1.4pt)) }

#context canvas({
  draw.rect(P(0, 0), P(W, 384), fill: white, stroke: none)

  // ================= 左上：a_pre → θ1 → b_post =================
  port(10, 128)
  txt(4, 150, [$a_"前"$], size: 16pt)
  pl(((13, 128), (92, 128), (92, 22), (150, 22)), stroke: st(ink, 1.8pt))
  arr((102, 22), (144, 22), col: ink, t: 1.8pt, scale: 0.35)
  circle(162, 22, 11, fill: white, stroke: st(ink, 1.8pt))
  txt(162, 22, [$θ_1$], size: 15pt, style: "italic")
  pl(((173, 22), (224, 22), (224, 128), (284, 128)), stroke: st(ink, 1.8pt))
  arr((224, 36), (224, 118), col: ink, t: 1.8pt, scale: 0.35)
  port(296, 128)
  txt(292, 150, [$b_"后"$], size: 16pt)
  node(92, 86)
  arr((92, 100), (92, 40), col: ink, t: 1.4pt, scale: 0.32)
  node(224, 86)
  txt(164, 66, [$R$], size: 17pt, style: "italic")
  txt(30, 196, [$R$], size: 17pt, style: "italic")
  txt(278, 196, [$R$], size: 17pt, style: "italic")

  // ================= 左下：b_pre → θ2 → a_post =================
  port(12, 240)
  txt(2, 262, [$b_"前"$], size: 16pt)
  pl(((15, 240), (72, 240), (72, 338), (150, 338)), stroke: st(ink, 1.8pt))
  arr((72, 326), (72, 252), col: ink, t: 1.8pt, scale: 0.35)
  th(162, 338, [$θ_2$])
  pl(((173, 338), (232, 338), (232, 240), (284, 240)), stroke: st(ink, 1.8pt))
  arr((222, 338), (182, 338), col: ink, t: 1.8pt, scale: 0.35)
  arr((232, 326), (232, 252), col: ink, t: 1.8pt, scale: 0.35)
  port(296, 240)
  txt(292, 262, [$a_"后"$], size: 16pt)
  node(72, 290)
  node(232, 290)
  txt(162, 286, [$R$], size: 17pt, style: "italic")

  // ================= 右侧：忆阻神经元 =================
  let cx = 486
  let cy = 192
  circle(cx, cy, 82, fill: white, stroke: st(ink, 1.8pt))
  draw.arc(P(cx, cy), start: 100deg, stop: -70deg, radius: 44 * u, stroke: st(ink, 1.6pt),
    mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(cx - 6, cy + 18, [$R$], size: 17pt, style: "italic")

  pl(((432, 112), (432, 64), (458, 64)), stroke: st(ink, 1.8pt))
  pl(((432, 286), (432, 314), (458, 314)), stroke: st(ink, 1.8pt))
  rect(458, 8, 514, 26, fill: white, stroke: st(ink, 1.8pt))
  txt(486, 0, [$R_1$], size: 17pt, style: "italic")
  pl(((514, 18), (536, 18), (536, 64), (536, 112)), stroke: st(ink, 1.8pt))
  rect(458, 300, 514, 318, fill: white, stroke: st(ink, 1.8pt))
  txt(486, 334, [$R_2$], size: 17pt, style: "italic")
  pl(((536, 286), (536, 300)), stroke: st(ink, 1.8pt))
  pl(((432, 64), (432, 112)), stroke: st(ink, 1.8pt))
  pl(((432, 112), (410, 112)), stroke: st(ink, 1.8pt))
  pl(((432, 216), (442, 216)), stroke: st(ink, 1.8pt))
  pl(((432, 286), (432, 270)), stroke: st(ink, 1.8pt))
  pl(((536, 112), (566, 112)), stroke: st(ink, 1.8pt))
  pl(((536, 216), (546, 216)), stroke: st(ink, 1.8pt))
  pl(((536, 286), (536, 300)), stroke: st(ink, 1.8pt))
  for (x, y) in ((432, 64), (432, 112), (432, 216), (432, 286), (536, 64), (536, 112), (536, 216), (536, 286)) { node(x, y) }

  port(410, 120)
  txt(392, 138, [$R$], size: 17pt, style: "italic")
  arr((392, 124), (392, 222), col: ink, t: 1.4pt, scale: 0.32, both: true)
  txt(378, 176, [$u_"前"$], size: 17pt, style: "italic", angle: 90deg)
  pl(((432, 228), (406, 228)), stroke: st(ink, 1.8pt))
  arr((416, 228), (448, 228), col: ink, t: 1.4pt, scale: 0.32)
  txt(424, 264, [$i_"前"$], size: 17pt, style: "italic")
  port(406, 228)
  txt(402, 300, [$R$], size: 16pt, style: "italic")
  txt(440, 276, [$R$], size: 16pt, style: "italic")
  txt(494, 44, [$r_1$], size: 14pt, style: "italic")
  txt(494, 286, [$r_2$], size: 14pt, style: "italic")

  port(566, 112)
  txt(544, 84, [$R$], size: 17pt, style: "italic")
  pl(((566, 112), (632, 112)), stroke: st(ink, 1.8pt))
  arr((644, 132), (566, 132), col: ink, t: 1.4pt, scale: 0.32)
  port(658, 132)
  txt(598, 122, [$i_"后"$], size: 17pt, style: "italic")
  arr((624, 136), (624, 258), col: ink, t: 1.4pt, scale: 0.32, both: true)
  txt(642, 196, [$u_"后"$], size: 17pt, style: "italic", angle: 90deg)
  pl(((536, 228), (662, 228)), stroke: st(ink, 1.8pt))
  port(660, 228)
  txt(634, 258, [$R$], size: 16pt, style: "italic")
  txt(552, 246, [$R$], size: 16pt, style: "italic")
})
