// =====================================================================
// 图 3.4 —— 波在边界上的入射、反射与叠加（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_3_4.png（1120×476 px）
//
// 左：入射（实线，箭头向右）与反射（实线，箭头向左）；
// 中：边界 x=0（阴影墙）处的叠加（实线 + 点线大脉冲）；
// 右：继续离开边界的反射脉冲（虚线，分别向右/向左）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1120
#let H = 476
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.5pt)

#let pulse(cx, ybase, amp, sig, stroke-obj) = {
  let pts = ()
  for i in range(0, 381) {
    let x = i * 3.0
    let y = ybase - amp * calc.exp(-calc.pow((x - cx) / sig, 2))
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: stroke-obj)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 基线 ----------
  draw.line(P(8, 448), P(1105, 448), stroke: st)
  for k in range(0, 8) {
    let x = 12 + k * 148
    draw.line(P(x, 440), P(x, 456), stroke: st)
  }

  // ---------- 中央边界墙 ----------
  draw.rect(P(558, 0), P(570, 460), fill: white, stroke: st)
  for i in range(0, 46) {
    let y = i * 10
    draw.line(P(558, y + 8), P(570, y), stroke: stroke(paint: ink, thickness: 0.75pt))
  }

  // ---------- 左侧：入射与反射实线脉冲 ----------
  pulse(148, 448, 318, 52, st)
  draw.line(P(104, 112), P(184, 112), stroke: st, mark: (end: "stealth", scale: 0.9))
  pulse(266, 448, 318, 52, st)
  draw.line(P(302, 112), P(222, 112), stroke: st, mark: (end: "stealth", scale: 0.9))

  // ---------- 中央：叠加（实线 + 点线） ----------
  pulse(522, 448, 308, 50, st)
  pulse(556, 448, 384, 50, (paint: ink, thickness: 1.3pt, dash: (1.6pt, 2.6pt)))

  // ---------- 右侧：离开的反射虚线脉冲 ----------
  pulse(840, 448, 322, 52, (paint: ink, thickness: 1.8pt, dash: (7pt, 4pt)))
  draw.line(P(792, 112), P(872, 112), stroke: (paint: ink, thickness: 1.6pt, dash: (6pt, 4pt)), mark: (end: "stealth", scale: 0.9))
  pulse(958, 448, 322, 52, (paint: ink, thickness: 1.8pt, dash: (7pt, 4pt)))
  draw.line(P(992, 112), P(912, 112), stroke: (paint: ink, thickness: 1.6pt, dash: (6pt, 4pt)), mark: (end: "stealth", scale: 0.9))
})
