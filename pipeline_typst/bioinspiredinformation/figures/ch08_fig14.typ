// =====================================================================
//  图 ch08_fig14 —— (左) 波数字源单元 N_μ：电流源 T_0 I_0 ω 与电容 C_0 并联；
//  (右) 耦合忆阻器 M_μν 及其端口电压/电流 u_μ, u_ν, v_μν, i_μ, j_μν
//  原图：figures/ch08_fig14.png（685×204），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 204, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 204 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 14pt, lang: "zh", region: "cn")

#let wc = rgb("#222222")

#context canvas({
  draw.rect(P(0, 0), P(W, 204), fill: white, stroke: none)

  // ================= 左：源单元 N_μ =================
  draw.rect(P(0, 40), P(262, 200), fill: rgb("#c9c9c9"), stroke: st(rgb("#6f6f6f"), 2.4pt, dash: "dashed"))
  txt(22, 186, [$script(N)_μ$], size: 30pt, style: "italic")

  // 电流源
  circle(100, 120, 27, fill: white, stroke: st(wc, 2.0pt))
  ln((73, 120), (127, 120), stroke: st(wc, 2.0pt))
  // 左侧向上箭头
  arr((78, 156), (78, 74), col: wc, t: 2.6pt, scale: 0.4)
  txt(2, 118, [$T_0 I_0 ω$], size: 13pt, style: "italic", anchor: "west")
  // 电容 C_0
  ln((100, 92), (100, 55), stroke: st(wc, 2.0pt))
  ln((100, 55), (210, 55), stroke: st(wc, 2.0pt))
  ln((210, 55), (210, 108), stroke: st(wc, 2.0pt))
  ln((186, 108), (234, 108), stroke: st(wc, 2.4pt))
  ln((186, 132), (234, 132), stroke: st(wc, 2.4pt))
  ln((210, 132), (210, 182), stroke: st(wc, 2.0pt))
  ln((100, 148), (100, 182), stroke: st(wc, 2.0pt))
  ln((100, 182), (210, 182), stroke: st(wc, 2.0pt))
  txt(172, 118, [$C_0$], size: 16pt, style: "italic")
  // 节点
  circle(210, 55, 4.5, fill: wc, stroke: none)
  circle(210, 182, 4.5, fill: wc, stroke: none)
  // 右出线
  ln((210, 55), (308, 55), stroke: st(wc, 2.0pt))
  ln((210, 182), (308, 182), stroke: st(wc, 2.0pt))
  circle(312, 55, 3.5, fill: white, stroke: st(wc, 1.6pt))
  circle(312, 182, 3.5, fill: white, stroke: st(wc, 1.6pt))
  arr((268, 55), (298, 55), col: wc, t: 2.0pt, scale: 0.35)
  txt(286, 32, [$i_μ$], size: 16pt, style: "italic")

  // ================= 中：端口电压 u_μ =================
  arr((334, 62), (334, 178), col: wc, t: 1.6pt, scale: 0.35, both: true)
  txt(364, 120, [$u_μ$], size: 15pt, style: "italic")

  // ================= 右：忆阻器 M_μν =================
  // 左端口
  circle(432, 55, 3.5, fill: white, stroke: st(wc, 1.6pt))
  circle(432, 182, 3.5, fill: white, stroke: st(wc, 1.6pt))
  ln((432, 55), (492, 55), stroke: st(wc, 1.8pt))
  ln((432, 182), (652, 182), stroke: st(wc, 1.8pt))
  arr((412, 62), (412, 178), col: wc, t: 1.6pt, scale: 0.35, both: true)
  txt(390, 120, [$u_μ$], size: 15pt, style: "italic")

  // 忆阻器
  rect(492, 42, 570, 68, fill: white, stroke: st(wc, 2.0pt))
  draw.rect(P(558, 42), P(570, 68), fill: wc, stroke: none)
  draw.line(P(498, 55), P(508, 55), P(508, 48), P(520, 48), P(520, 62), P(532, 62), P(532, 48), P(544, 48), P(544, 55), P(552, 55), stroke: st(wc, 1.6pt))
  txt(512, 86, [$M_("μν")$], size: 16pt, style: "italic")
  ln((570, 55), (648, 55), stroke: st(wc, 1.8pt))
  circle(652, 55, 3.5, fill: white, stroke: st(wc, 1.6pt))
  circle(652, 182, 3.5, fill: white, stroke: st(wc, 1.6pt))
  arr((644, 62), (644, 178), col: wc, t: 1.6pt, scale: 0.35, both: true)
  txt(670, 120, [$u_ν$], size: 15pt, style: "italic")

  // 上方电压箭头 v_μν
  arr((486, 22), (636, 22), col: wc, t: 1.8pt, scale: 0.4)
  txt(540, 8, [$v_("μν")$], size: 17pt, style: "italic")
  // 电流箭头 j_μν
  arr((580, 62), (636, 62), col: wc, t: 1.6pt, scale: 0.35)
  txt(600, 78, [$j_("μν")$], size: 16pt, style: "italic")
})
