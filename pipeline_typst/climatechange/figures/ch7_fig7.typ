// =====================================================================
// 图 7-7 —— 含生物活动的硅酸盐风化—气候反馈
// 原图：figures/ch7_fig7.png（1200×829）
// 在 7-5 基础上增加 Biological Activity 方框：气温/降水对生物活动
// 为 +/− 双向影响，生物活动增强又促进硅酸盐风化（+）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 829
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.56cm, height: 10.43cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh", region: "cn")

#let c-box = rgb("#4472b8")
#let c-line = rgb("#2f5fa8")

#let box(x0, y0, x1, y1, label, sz: 13pt) = {
  rect(x0, y0, x1, y1, fill: c-box, stroke: none)
  txt((x0 + x1) / 2, (y0 + y1) / 2, label, size: sz, fill: white)
}
#let arrow(a, b, t: 6pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(c-line, t), mark: (end: "stealth", scale: 1.0, fill: c-line))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  box(4, 4, 455, 130, [全球平均温度], sz: 15pt)
  box(742, 4, 1198, 130, [全球平均降水量], sz: 15pt)
  box(372, 150, 828, 278, [生物活动], sz: 15pt)
  box(372, 342, 828, 468, [硅酸盐风化速率], sz: 15pt)
  box(372, 532, 828, 658, [大气 CO₂], sz: 15pt)
  box(372, 710, 828, 829, [温室效应], sz: 15pt)

  // 水平与级联箭头
  arrow((455, 64), (742, 64))
  txt(600, 102, [+], size: 22pt)
  // 气温 → 生物活动（+/-）
  arrow((338, 130), (370, 224))
  txt(310, 204, [+/−], size: 20pt)
  // 降水 → 生物活动（+/-）
  arrow((980, 130), (836, 214))
  txt(875, 204, [+/−], size: 20pt)
  // 气温 → 硅酸盐风化（+）
  arrow((224, 130), (358, 400))
  txt(282, 312, [+], size: 22pt)
  // 降水 → 硅酸盐风化（+）
  arrow((972, 130), (836, 400))
  txt(914, 298, [+], size: 22pt)
  // 生物活动 → 硅酸盐风化（+）
  arrow((600, 278), (600, 342))
  txt(628, 312, [+], size: 22pt)
  // 硅酸盐风化 → CO2（−）
  arrow((600, 468), (600, 532))
  txt(628, 500, [−], size: 22pt)
  // CO2 → 温室效应（+）
  arrow((600, 658), (600, 710))
  txt(628, 684, [+], size: 22pt)
  // 温室效应 → 气温（长斜线，+）
  arrow((372, 770), (158, 134))
  txt(190, 314, [+], size: 22pt)
})
