// =====================================================================
// 图 7-5 —— 硅酸盐风化—气候负反馈（无生物活动情形）
// 原图：figures/ch7_fig5.png（1200×829）
// 五个蓝色方框构成反馈环：气温↑ → 降水↑（+）→ 硅酸盐风化率↑（+）
// → 大气 CO₂↓（−）→ 温室效应↓（+）→ 气温↓（负反馈）。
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

  // 方框
  box(4, 4, 455, 130, [全球平均温度], sz: 15pt)
  box(742, 4, 1198, 130, [全球平均降水量], sz: 15pt)
  box(372, 332, 828, 458, [硅酸盐风化速率], sz: 15pt)
  box(372, 522, 828, 648, [大气 CO₂], sz: 15pt)
  box(372, 710, 828, 829, [温室效应], sz: 15pt)

  // 箭头
  arrow((455, 64), (742, 64))
  txt(600, 102, [+], size: 22pt)
  arrow((236, 130), (358, 392), t: 6pt)
  txt(340, 298, [+], size: 22pt)
  arrow((970, 130), (838, 392), t: 6pt)
  txt(912, 298, [+], size: 22pt)
  arrow((600, 458), (600, 522), t: 6pt)
  txt(628, 486, [−], size: 22pt)
  arrow((600, 648), (600, 710), t: 6pt)
  txt(628, 678, [+], size: 22pt)
  arrow((372, 770), (160, 134), t: 6pt)
  txt(180, 298, [+], size: 22pt)
})
