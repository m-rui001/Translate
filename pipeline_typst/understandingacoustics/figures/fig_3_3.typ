// =====================================================================
// 图 3.3 —— 波在固定端 x=0 处的入射、反射与透射脉冲（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_3_3.png（1120×534 px）
//
// 基线为水平轴；左：入射向上脉冲（实线，向右）与反射向下脉冲（实线，向左）；
// 中：脉冲与 x=0 边界（阴影墙）相互作用时的叠加（实线、点线、虚线）；
// 右：透射/反射后的虚线脉冲（向上向右、向下向左）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1120
#let H = 534
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.5pt)

// 高斯脉冲（可指定基线、幅值正负、线型）
#let pulse(cx, ybase, amp, sig, stroke-obj) = {
  let pts = ()
  for i in range(0, 381) {
    let x = i * 3.0
    let y = ybase - amp * calc.exp(-calc.pow((x - cx) / sig, 2))
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: stroke-obj)
}

// 斜线阴影墙
#let wall(x0, x1, y0, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st)
  for i in range(0, int((y1 - y0) / 10) + 1) {
    let y = y0 + i * 10
    draw.line(P(x0, y + 8), P(x1, y), stroke: stroke(paint: ink, thickness: 0.8pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 水平基线 ----------
  draw.line(P(8, 255), P(1092, 255), stroke: st)
  for k in range(0, 8) {
    let x = 12 + k * 148
    draw.line(P(x, 246), P(x, 264), stroke: st)
  }
  draw.line(P(1084, 246), P(1084, 264), stroke: st)

  // ---------- 中央固定端（阴影墙，x=0 位置） ----------
  wall(546, 562, 68, 450)
  draw.content(P(554, 508), text(size: 13pt, fill: ink, $x = 0$), anchor: "center")

  // 实线入射上脉冲（左）
  pulse(140, 255, 218, 48, st)
  draw.line(P(75, 14), P(212, 14), stroke: st, mark: (end: "stealth", scale: 0.9))
  // 实线反射下脉冲（左）
  pulse(280, 255, -224, 48, st)
  draw.line(P(206, 502), P(340, 502), stroke: st, mark: (end: "stealth", scale: 0.9))

  // 中央叠加区：实线上脉冲、点线上脉冲、点线下脉冲、虚线下脉冲
  pulse(520, 255, 210, 48, st)
  pulse(560, 255, 180, 48, (paint: ink, thickness: 1.2pt, dash: (1.5pt, 2.5pt)))
  pulse(545, 255, -200, 48, (paint: ink, thickness: 1.2pt, dash: (1.5pt, 2.5pt)))
  pulse(572, 255, -222, 46, (paint: ink, thickness: 1.6pt, dash: (6pt, 4pt)))

  // 右侧：透射/离开的虚线脉冲
  pulse(840, 255, 218, 48, (paint: ink, thickness: 1.7pt, dash: (7pt, 4pt)))
  draw.line(P(762, 14), P(900, 14), stroke: (paint: ink, thickness: 1.5pt, dash: (6pt, 4pt)), mark: (end: "stealth", scale: 0.9))
  pulse(962, 255, -224, 48, (paint: ink, thickness: 1.7pt, dash: (7pt, 4pt)))
  draw.line(P(902, 502), P(1036, 502), stroke: (paint: ink, thickness: 1.5pt, dash: (6pt, 4pt)), mark: (end: "stealth", scale: 0.9))
})
