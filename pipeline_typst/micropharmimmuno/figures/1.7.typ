// =====================================================================
// 图 1.7 —— 补体系统的三条激活途径与终末膜攻击复合物形成
// 原图：1.7.jpg（904×300）
// 布局：经典途径（左上）→ C1 → C2, C4 → C3 → C3b → C5 → C5b → MAC；
//       替代途径（中上）经 C3 自发活化汇入 C3b；
//       凝集素途径（左下）经甘露糖结合凝集素汇入 C2, C4 之前。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 904
#let H = 300
#let k = kit(W, H, wcm: 14.0)
#let (P, pl, rect, txt, arr) = (k.P, k.pl, k.rect, k.txt, k.arr)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let blue = rgb("#2b5fa8")
#let beige = rgb("#efe3c4")
#let beige-d = rgb("#b49a6a")
#let gray = rgb("#595959")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 经典途径及起始复合物 ----
  txt(44, 122, [经典], size: 8.6pt, fill: blue, weight: "bold")
  txt(44, 140, [途径], size: 8.6pt, fill: blue, weight: "bold")
  txt(170, 120, [抗体-抗原], size: 8.4pt)
  txt(170, 138, [复合物], size: 8.4pt)
  arr((192, 142), (250, 160), col: ink, t: 1.3pt, scale: 0.55)

  // ---- 主链：C1 → C2,C4 → C3 → C3b → C5 → C5b ----
  txt(266, 160, [C1], size: 9pt)
  arr((284, 160), (330, 160), t: 1.4pt, scale: 0.55)
  txt(356, 160, [C2, C4], size: 9pt)
  arr((388, 160), (432, 160), t: 1.4pt, scale: 0.55)
  txt(450, 160, [C3], size: 9pt)
  arr((470, 160), (512, 160), t: 1.4pt, scale: 0.55)
  txt(536, 160, [C3b], size: 9pt)
  arr((562, 160), (585, 160), t: 1.4pt, scale: 0.55)
  txt(603, 160, [C5], size: 9pt)
  arr((621, 160), (662, 160), t: 1.4pt, scale: 0.55)
  txt(690, 160, [C5b], size: 9pt)
  arr((720, 160), (752, 160), t: 1.4pt, scale: 0.55)

  // ---- 膜攻击复合物（米黄色方框：C6-C9）----
  rect(756, 138, 802, 238, fill: beige, stroke: st(beige-d, 0.8pt))
  for (i, c) in ([C6], [C7], [C8], [C9]).enumerate() {
    txt(779, 148 + i * 24, c, size: 9pt)
  }
  txt(822, 100, [膜攻击], size: 8.4pt)
  txt(822, 117, [复合物], size: 8.4pt)
  draw.line(P(818, 126), P(779, 138), stroke: st(ink, 0.9pt))

  // ---- 替代途径：C3 自发活化 → C3b，并分流出 C3a ----
  txt(602, 8, [旁路], size: 8.6pt, fill: blue, weight: "bold")
  txt(602, 24, [途径], size: 8.6pt, fill: blue, weight: "bold")
  txt(602, 50, [C3], size: 9pt)
  arr((602, 66), (602, 140), t: 1.2pt, scale: 0.55)
  txt(632, 100, [活化], size: 7.4pt, angle: 90deg)
  txt(568, 100, [自发], size: 7.4pt, angle: 90deg)
  arr((638, 108), (680, 108), t: 1.2pt, scale: 0.5)
  txt(706, 108, [C3a], size: 9pt)

  // ---- C3b / C5 裂解产物 C3a、C5a ----
  arr((538, 176), (538, 224), t: 1.2pt, scale: 0.5)
  txt(538, 242, [C3a], size: 9pt)
  arr((603, 176), (603, 224), t: 1.2pt, scale: 0.5)
  txt(603, 242, [C5a], size: 9pt)

  // ---- 凝集素途径：甘露糖结合凝集素 → C2, C4 ----
  txt(360, 256, [甘露糖结合], size: 8.4pt)
  txt(360, 274, [凝集素], size: 8.4pt)
  arr((360, 248), (360, 176), t: 1.2pt, scale: 0.5)
  txt(238, 266, [凝集素], size: 8.6pt, fill: blue, weight: "bold")
  txt(238, 284, [途径], size: 8.6pt, fill: blue, weight: "bold")
})
