// =====================================================================
// 图 7-6 —— 稳定与不稳定平衡态（温度—反馈曲线）
// 原图：figures/ch7_fig6.png（1065×541）
// 左：负反馈形成凹谷（稳定平衡）；右：正反馈形成峰（不稳定平衡）。
// 曲线为手绘示意，标签与说明文字逐项对应原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1065
#let H = 541
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, ln, txt, pl, curve) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.curve)
#let u = kit.u

#set page(width: 14.69cm, height: 7.21cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let c-blue = rgb("#2c5fa8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 左：稳定平衡（凹谷）
  let lpts = ((2, 92), (40, 86), (80, 82), (115, 78), (140, 90), (160, 130), (175, 175), (188, 205), (205, 228), (228, 245), (255, 254), (280, 246), (300, 220), (312, 170), (320, 115), (332, 72), (350, 50), (390, 44), (440, 42), (452, 38))
  curve(lpts, stroke: st(c-blue, 3.2pt))
  draw.circle(P(236, 248), radius: 27 * u, fill: c-blue, stroke: none)
  txt(236, 248, "#", size: 17pt, fill: white)
  txt(225, 345, [温度 →], size: 18pt)
  txt(228, 415, [稳定平衡状态], size: 16pt)
  txt(228, 455, [以负], size: 16pt)
  txt(228, 495, [反馈], size: 16pt)

  // 右：不稳定平衡（凸峰）
  let rpts = ((618, 215), (660, 214), (700, 218), (735, 210), (760, 185), (778, 140), (790, 95), (806, 55), (830, 32), (860, 28), (888, 45), (906, 90), (915, 140), (925, 195), (945, 230), (985, 250), (1025, 255), (1060, 256))
  curve(rpts, stroke: st(c-blue, 3.2pt))
  draw.circle(P(850, 25), radius: 27 * u, fill: c-blue, stroke: none)
  txt(850, 25, "#", size: 17pt, fill: white)
  txt(850, 345, [温度 →], size: 18pt)
  txt(850, 415, [不稳定平衡状态], size: 16pt)
  txt(850, 455, [以正], size: 16pt)
  txt(850, 495, [反馈], size: 16pt)
})
