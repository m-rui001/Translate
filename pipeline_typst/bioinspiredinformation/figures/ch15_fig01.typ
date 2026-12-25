// =====================================================================
//  图 ch15_fig01 —— 基于 NbO2/Nb2O5 的阈值开关忆阻器件
//  (a) 材料叠层：Au / Nb2O5 / Al2O3 / NbO2 / Nb；
//  (b) 半对数 |I|–V 滞回曲线（V 从 −2 到 3 V，箭头标示扫描方向）
//  原图：figures/ch15_fig01.png（685×301）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 301, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, curve, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.curve, kit.u)
#set page(width: 14.0cm, height: 301 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let rf(k) = calc.rem((k + 1) * 1103515245 + 12345, 2147483647) / 2147483647

#context canvas({
  draw.rect(P(0, 0), P(685, 301), fill: white, stroke: none)

  // ================= (a) 叠层结构 =================
  txt(4, 18, [(a)], size: 11pt)
  // 各层矩形（自下而上）
  rect(18, 46, 150, 62, fill: rgb("#f0d020"), stroke: st(rgb("#a08010"), 0.6pt))
  rect(18, 62, 150, 92, fill: rgb("#4a8a3a"), stroke: st(rgb("#2a5a1a"), 0.6pt))
  rect(18, 92, 150, 112, fill: rgb("#6a9a4a"), stroke: st(rgb("#3a6a2a"), 0.6pt))
  rect(18, 112, 150, 146, fill: rgb("#2f5a6a"), stroke: st(rgb("#1a3a4a"), 0.6pt))
  rect(18, 146, 150, 190, fill: rgb("#d0d0d0"), stroke: st(rgb("#999999"), 0.6pt))
  // 层标签
  txt(76, 54, [Au], size: 10pt)
  txt(76, 77, [Nb₂O₅], size: 10pt)
  txt(76, 102, [Al₂O₃], size: 10pt)
  txt(76, 129, [NbO₂], size: 10pt)
  txt(76, 168, [Nb], size: 10pt)
  // 右侧标注线
  draw.line(P(152, 54), P(166, 54), stroke: st(ink, 0.7pt))
  draw.line(P(152, 77), P(166, 77), stroke: st(ink, 0.7pt))
  draw.line(P(152, 129), P(166, 129), stroke: st(ink, 0.7pt))

  // ================= (b) 半对数 I-V 曲线 =================
  txt(196, 18, [(b)], size: 11pt)
  let x0 = 230
  let x1 = 408
  let y0 = 28
  let y1 = 198
  let X(v) = x0 + (v + 2) / 5 * (x1 - x0)
  let Y(lg) = y1 - (lg + 16) / 14 * (y1 - y0) // log10 |I| 从 -16 到 -2
  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  for v in (-2, -1, 0, 1, 2, 3) {
    let x = X(v)
    draw.line(P(x, y1), P(x, y1 + 4), stroke: st(ink, 0.6pt))
    txt(x, y1 + 14, [#v], size: 7.5pt)
  }
  for lg in (-16, -14, -12, -10, -8, -6, -4, -2) {
    let y = Y(lg)
    draw.line(P(x0, y), P(x0 - 4, y), stroke: st(ink, 0.6pt))
    txt(x0 - 5, y, [10#super[#(lg)]], size: 6.5pt, anchor: "east")
  }
  txt((x0 + x1) / 2, y1 + 32, [电压（V）], size: 8pt)
  txt(x0 - 52, 110, [|I| (A/μm²)], size: 8pt, angle: 90deg)

  // 滞回曲线（正负偏压支路）
  let c1 = ((-2, -10.2), (-1, -10.8), (-0.6, -10.5), (-0.3, -11.5), (-0.1, -13.0), (0, -12.6), (0.2, -10.5), (0.6, -9.2), (1.0, -8.2), (1.5, -6.8), (2.0, -5.6), (2.5, -4.4), (3.0, -3.0))
  let c2 = ((-1.8, -10.5), (-0.6, -9.8), (-0.4, -9.0), (-0.2, -10.5), (0.0, -11.6), (0.2, -11.2), (0.5, -10.5), (1.0, -9.2), (1.5, -7.8), (2.0, -6.4), (2.5, -5.0), (3.0, -3.0))
  pl(c1.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(ink, 1.0pt))
  pl(c2.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(ink, 1.0pt))
  // 转向箭头与 i / i1 标注
  arr((268, 120), (262, 108), col: ink, t: 0.7pt, scale: 0.35)
  arr((300, 150), (306, 122), col: ink, t: 0.7pt, scale: 0.35)
  txt(330, 166, [i₁], size: 8pt, style: "italic")
  txt(392, 70, [i], size: 8pt, style: "italic")
})