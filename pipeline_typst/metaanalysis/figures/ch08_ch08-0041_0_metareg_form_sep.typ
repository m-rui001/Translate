// ============================================================
// 图 8.3 元回归公式与变量关系示意图
// 原图：ch08_ch08-0041_0_metareg_form_sep.png（1060×724）
// 固定部分 θ+β 标注为 invariable，随研究变化的部分 x_k+ε_k+ζ_k 标注为 variable。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1060
#let H = 724
#let k = kit(W, H, wcm: 11.5, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let arr = k.arr

#set page(width: 11.5cm, height: 11.5cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 公式主体 ----
  txt(120, 355, [$hat(theta)_k =$], size: 26pt)
  txt(372, 355, [$theta + beta$], size: 26pt)
  txt(750, 355, [$x_k + epsilon_k + zeta_k$], size: 26pt)

  // ---- 虚线方框 ----
  draw.rect(P(258, 290), P(488, 422), fill: none, stroke: st(ink, 1.0pt), radius: 3pt)
  draw.rect(P(507, 290), P(1000, 422), fill: none, stroke: st(ink, 1.0pt), radius: 3pt)

  // ---- invariable 标注与箭头 ----
  txt(385, 95, [固定部分], size: 14pt, weight: "bold")
  arr((305, 288), (305, 128), t: 1.1pt, scale: 0.55)
  arr((455, 288), (455, 128), t: 1.1pt, scale: 0.55)

  // ---- variable 标注与箭头 ----
  txt(760, 655, [可变部分], size: 16pt, weight: "bold")
  draw.line(P(570, 420), P(570, 650), P(645, 650), stroke: st(ink, 1.1pt), mark: (end: "stealth", scale: 0.55, fill: ink))
  draw.line(P(765, 420), P(765, 608), stroke: st(ink, 1.1pt), mark: (end: "stealth", scale: 0.55, fill: ink))
  draw.line(P(945, 420), P(945, 650), P(872, 650), stroke: st(ink, 1.1pt), mark: (end: "stealth", scale: 0.55, fill: ink))
})
