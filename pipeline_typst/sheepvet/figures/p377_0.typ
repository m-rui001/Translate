// =====================================================================
// p377_0 —— 丙酸代谢生成琥珀酰 CoA 及维生素 B12 缺乏时的甲基丙二酸旁路
// 原图：p377_0.jpg（952×322）
// 内容：Propionyl CoA →（丙酰 CoA 羧化酶，生物素依赖，+CO2/H2O）→ Methylmalonyl CoA
//       →（甲基丙二酰 CoA 变位酶，维生素 B12 依赖）→ Succinyl CoA → TCA 循环/葡萄糖；
//       维生素 B12 缺乏时 Methylmalonyl CoA 经虚线旁路生成 Methylmalonic acid (MMA) 随尿排出。
// 说明：方框、箭头与文字位置按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 952
#let H = 322
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-boxline = rgb("#a02030")
#let c-boxfill = rgb("#d8ecfb")
#let c-enzyme = rgb("#5aa02a")
#let c-envfill = rgb("#eef7e8")
#let c-orange = rgb("#c06020")

// 主代谢物框
#let mainbox(x0, y0, x1, y1, label) = {
  rect(x0, y0, x1, y1, fill: c-boxfill, stroke: st(c-boxline, 1.8pt))
  txt((x0 + x1) / 2, (y0 + y1) / 2, label, size: 10pt)
}
#let arrow(a, b, col: c-boxline, t: 1.8pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t), mark: (end: "stealth", scale: 0.8, fill: col))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 主链代谢物框 ----------------
  mainbox(15, 48, 180, 78, [丙酰辅酶 A])
  mainbox(378, 48, 598, 78, [甲基丙二酰辅酶 A])
  mainbox(795, 48, 940, 78, [琥珀酰辅酶 A])
  // CO2 & H2O
  rect(185, 22, 280, 42, fill: white, stroke: st(rgb("#7aa8cc"), 1.2pt))
  txt(232, 32, [CO#sub[2] 与 H#sub[2]O], size: 9pt)
  draw.line(P(232, 42), P(240, 55), stroke: st(rgb("#7aa8cc"), 1.2pt))

  // 主链箭头
  arrow((185, 63), (378, 63))
  arrow((602, 63), (795, 63))

  // ---------------- 酶框（绿色）与绿色小箭头 ----------------
  rect(190, 105, 350, 135, fill: c-envfill, stroke: st(c-enzyme, 1.6pt))
  txt(270, 113, [丙酰辅酶 A 羧化酶], size: 8pt, weight: "bold")
  txt(270, 128, [生物素依赖性酶], size: 8pt)
  draw.line(P(250, 100), P(295, 88), stroke: st(c-enzyme, 2.4pt), mark: (end: "stealth", scale: 0.8, fill: c-enzyme))

  rect(610, 105, 800, 135, fill: c-envfill, stroke: st(c-enzyme, 1.6pt))
  txt(705, 113, [甲基丙二酰辅酶 A 变位酶], size: 8pt)
  txt(705, 128, [维生素 B#sub[12] 依赖性酶], size: 8pt)
  draw.line(P(680, 100), P(715, 88), stroke: st(c-enzyme, 2.4pt), mark: (end: "stealth", scale: 0.8, fill: c-enzyme))

  // ---------------- 维生素 B12 缺乏旁路 ----------------
  draw.line(P(490, 80), P(490, 105), P(560, 160), P(590, 235), stroke: st(c-boxline, 1.8pt, dash: (array: (5pt, 3pt))), mark: (end: "stealth", scale: 0.8, fill: c-boxline))
  rect(455, 185, 575, 205, fill: c-envfill, stroke: st(c-enzyme, 1.4pt))
  txt(515, 195, [维生素 B#sub[12] 缺乏], size: 8pt)
  rect(505, 245, 685, 278, fill: rgb("#fdf0e6"), stroke: st(c-orange, 1.8pt))
  txt(595, 255, [甲基丙二酸（MMA）], size: 8.6pt)
  txt(595, 270, [随尿排出], size: 8.6pt)

  // ---------------- 右侧：TCA 循环与葡萄糖 ----------------
  draw.line(P(868, 78), P(868, 160), stroke: st(c-boxline, 1.8pt), mark: (end: "stealth", scale: 0.8, fill: c-boxline))
  rect(800, 160, 935, 190, fill: rgb("#fdf0e6"), stroke: st(c-orange, 1.8pt))
  txt(868, 175, [进入 TCA 循环], size: 9.5pt)
  draw.line(P(868, 190), P(868, 245), stroke: st(c-boxline, 1.8pt), mark: (end: "stealth", scale: 0.8, fill: c-boxline))
  rect(825, 245, 910, 275, fill: rgb("#fdf0e6"), stroke: st(c-boxline, 1.8pt))
  txt(868, 260, [葡萄糖], size: 9.5pt)
})
