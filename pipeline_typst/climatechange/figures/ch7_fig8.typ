// =====================================================================
// 图 7-8 —— 生物活动对硅酸盐风化率的增强作用（“隆起”曲线）
// 原图：figures/ch7_fig8.png（1065×541）
// 红色实线：无增强时的风化率—温度关系；红色虚线：生物增强区间
// （最低温度→最佳增强→最高温度）。曲线为手绘示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1065
#let H = 541
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, ln, txt, pl, curve) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.curve)
#let u = kit.u

#set page(width: 14.2cm, height: 10.8cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "zh", region: "cn")

#let c-blue = rgb("#2c5fa8")
#let c-red = rgb("#d92b2b")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标轴（蓝色，无刻度数字）
  draw.line(P(82, 10), P(82, 660), stroke: st(c-blue, 4.5pt))
  draw.line(P(82, 720), P(965, 720), stroke: st(c-blue, 4.5pt))

  // 红色基线曲线：先缓慢上升，经生物增强区间后陡升
  curve(((85, 590), (150, 578), (220, 564), (290, 548), (320, 540)), stroke: st(c-red, 5pt))
  // 生物增强虚线弧（最低温度 → 峰值 → 最高温度）
  curve(((320, 540), (326, 500), (338, 420), (356, 350), (390, 300), (440, 268), (500, 262), (560, 280), (610, 315), (650, 360), (672, 392)), stroke: st(c-red, 5pt, dash: "dashed"))
  // 高温段继续陡升
  curve(((672, 392), (720, 355), (770, 322), (830, 272), (890, 205), (950, 130), (985, 90)), stroke: st(c-red, 5pt))

  // 标注与蓝色指示箭头
  txt(430, 105, [最佳生物增强], size: 14pt)
  ln((500, 128), (500, 258), stroke: st(c-blue, 1.4pt), mark: (end: "stealth", scale: 0.7, fill: c-blue))
  txt(250, 380, [变暖提高速率], size: 14pt, angle: 60deg)
  txt(700, 235, [变暖降低速率], size: 14pt, angle: -40deg)

  txt(480, 650, [最低温度], size: 14pt)
  txt(480, 685, [生物增强], size: 14pt)
  ln((450, 620), (330, 550), stroke: st(c-blue, 1.4pt), mark: (end: "stealth", scale: 0.7, fill: c-blue))

  txt(860, 500, [最高温度], size: 14pt)
  txt(860, 535, [生物增强], size: 14pt)
  ln((780, 470), (678, 405), stroke: st(c-blue, 1.4pt), mark: (end: "stealth", scale: 0.7, fill: c-blue))

  // 坐标轴文字
  txt(22, 320, [硅酸盐风化速率], size: 15pt, angle: 90deg)
  txt(545, 790, [全球温度 →], size: 16pt)
})
