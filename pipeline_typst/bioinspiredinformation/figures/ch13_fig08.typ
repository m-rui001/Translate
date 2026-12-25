// =====================================================================
//  图 ch13_fig08 —— 双栅/多端晶体管结构 (a) 与输出 I–V 特性族 (b)
//  (a) 阳极 Anode、栅极 Gate、阴极 Cathode，偏置 V_A、V_K、V_G 与电阻 R；
//  (b) 不同阳极电压 V_A=1..7 V 下 I_A 随 I_K 的变化，出现负微分电阻与平台
//  原图：figures/ch13_fig08.png（685×404）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 404, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, curve, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.curve, kit.u)
#set page(width: 14.0cm, height: 404 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cols = (rgb("#c04040"), rgb("#e08020"), rgb("#c0c020"), rgb("#40a040"), rgb("#2080c0"), rgb("#6040a0"), rgb("#802080"))

#context canvas({
  draw.rect(P(0, 0), P(685, 404), fill: white, stroke: none)

  // ================= (a) 器件结构 =================
  txt(8, 18, [(a)], size: 11pt)
  // 橙色电极：Anode 顶部、Gate 左侧两级、Cathode 底部
  rect(112, 46, 146, 58, fill: rgb("#f0a020"), stroke: st(rgb("#a06010"), 0.8pt))
  txt(129, 36, [阳极], size: 8pt)
  rect(72, 82, 86, 116, fill: rgb("#f0a020"), stroke: st(rgb("#a06010"), 0.8pt))
  txt(38, 100, [栅极], size: 8pt)
  rect(112, 110, 146, 124, fill: rgb("#f0a020"), stroke: st(rgb("#a06010"), 0.8pt))
  rect(142, 150, 156, 186, fill: rgb("#f0a020"), stroke: st(rgb("#a06010"), 0.8pt))
  rect(112, 196, 146, 210, fill: rgb("#f0a020"), stroke: st(rgb("#a06010"), 0.8pt))
  txt(129, 232, [阴极], size: 8pt)
  // 绿色沟道段
  rect(112, 58, 146, 110, fill: rgb("#3aa050"), stroke: none)
  rect(112, 124, 146, 150, fill: rgb("#3aa050"), stroke: none)
  rect(112, 150, 142, 196, fill: rgb("#3aa050"), stroke: none)
  // 电流箭头
  arr((164, 68), (164, 100), col: ink, t: 0.8pt, scale: 0.4)
  txt(174, 82, [I_A], size: 8pt)
  arr((164, 214), (164, 186), col: ink, t: 0.8pt, scale: 0.4)
  txt(174, 204, [I_K], size: 8pt)
  // 电路符号与偏置
  draw.line(P(129, 58), P(129, 46), stroke: st(ink, 0.8pt))
  draw.line(P(129, 210), P(129, 248), stroke: st(ink, 0.8pt))
  txt(66, 270, [V], size: 9pt, style: "italic")
  txt(74, 280, [A], size: 7pt, style: "italic")
  txt(150, 270, [V], size: 9pt, style: "italic")
  txt(158, 280, [K], size: 7pt, style: "italic")
  txt(108, 270, [V], size: 9pt, style: "italic")
  txt(116, 280, [G], size: 7pt, style: "italic")
  txt(195, 282, [R], size: 9pt, style: "italic")
  // 底部小等效电路
  draw.line(P(90, 300), P(90, 380), stroke: st(ink, 0.8pt))
  draw.line(P(90, 316), P(140, 316), stroke: st(ink, 0.8pt))
  rect(110, 306, 126, 326, fill: white, stroke: st(ink, 0.8pt))
  txt(118, 316, [R], size: 8pt)
  draw.line(P(140, 330), P(220, 330), stroke: st(ink, 0.8pt))
  txt(160, 318, [A], size: 8pt)
  txt(160, 342, [K], size: 8pt)
  txt(64, 330, [V], size: 8pt)
  txt(70, 340, [输入], size: 6pt)
  txt(230, 330, [V], size: 8pt)
  txt(236, 340, [输出], size: 6pt)
  // 引脚符号
  for x in (90, 220) { circle(x, 330, 3, fill: white, stroke: st(ink, 0.8pt)) }
  draw.line(P(110, 316), P(110, 308), stroke: st(ink, 0.8pt))
  txt(118, 298, [G], size: 8pt)

  // ================= (b) I-V 特性族 =================
  txt(280, 18, [(b)], size: 11pt)
  let x0 = 310
  let x1 = 650
  let y0 = 28
  let y1 = 340
  let X(v) = x0 + v * (x1 - x0)
  let Y(v) = y1 - v / 6 * (y1 - y0)
  draw.line(P(x0, y0), P(x0, y1), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(x0, y1), P(x1, y1), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  for i in range(6) {
    let x = X(i * 0.2)
    draw.line(P(x, y1), P(x, y1 + 4), stroke: st(ink, 0.6pt))
    txt(x, y1 + 15, [#(calc.round(i * 0.2, digits: 1))], size: 8pt)
  }
  for i in range(7) {
    let y = Y(i)
    draw.line(P(x0, y), P(x0 - 4, y), stroke: st(ink, 0.6pt))
    txt(x0 - 7, y, [#i], size: 8pt, anchor: "east")
  }
  txt(x0 - 30, 180, [I], size: 9pt, style: "italic")
  txt(x0 - 24, 190, [A], size: 7pt, style: "italic")
  txt(320, 190, [[μA]], size: 9pt)
  txt(450, 372, [I], size: 9pt, style: "italic")
  txt(458, 382, [K], size: 7pt, style: "italic")
  txt(480, 372, [[μA]], size: 9pt)

  // 7 条曲线（V_A = 1..7 V），按原图大致特征绘制
  let curves = (
    ((0, 0), (0.02, 2.4), (0.08, 2.2), (0.25, 0.8), (0.3, 0.6), (1.0, 0.6)),
    ((0, 0), (0.05, 1.2), (0.15, 1.6), (0.4, 1.0), (0.5, 0.7), (1.0, 0.7)),
    ((0, 0), (0.04, 1.6), (0.12, 2.1), (0.3, 2.4), (0.48, 2.35), (0.55, 1.0), (0.62, 0.75), (1.0, 0.75)),
    ((0, 0), (0.03, 2.6), (0.1, 3.2), (0.22, 3.6), (0.32, 3.75), (0.55, 3.7), (0.68, 0.8), (1.0, 0.85)),
    ((0, 0), (0.03, 3.0), (0.12, 3.8), (0.28, 4.3), (0.38, 4.45), (0.62, 4.35), (0.72, 0.95), (1.0, 0.95)),
    ((0, 0), (0.04, 3.4), (0.15, 4.4), (0.3, 4.75), (0.42, 4.8), (0.66, 4.65), (0.82, 1.15), (1.0, 1.15)),
    ((0, 0), (0.05, 3.8), (0.2, 4.8), (0.35, 5.1), (0.45, 5.0), (0.7, 4.95), (0.9, 2.2), (1.0, 2.0)),
  )
  for (i, cs) in curves.enumerate() {
    pl(cs.map(p => (X(p.at(0)), Y(p.at(1)))), stroke: st(cols.at(i), 1.1pt))
  }
  // 图例
  for i in range(7) {
    let yy = 44 + i * 13
    draw.line(P(560, yy), P(580, yy), stroke: st(cols.at(i), 1.2pt))
    txt(586, yy, [V#sub[A] = #(i + 1) V], size: 6.5pt)
  }
})