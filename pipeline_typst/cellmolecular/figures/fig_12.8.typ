// =====================================================================
// 图 12.8 —— 诱导物排斥（inducer exclusion）与高葡萄糖（CeTZ 手工重绘）
// 原图：fig_12.8.png（961×974 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 961
#let H = 974
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#F00A0A")
#let blue = rgb("#1A1AE8")
#let purple = rgb("#8A4AB8")
// 双六边形
#let hex2(x, y, c) = {
  draw.line(P(x - 14, y - 8), P(x - 6, y - 16), P(x + 6, y - 16), P(x + 14, y - 8), P(x + 6, y), P(x - 6, y), close: true, fill: c, stroke: none)
  draw.line(P(x + 10, y - 5), P(x + 18, y - 13), P(x + 30, y - 13), P(x + 38, y - 5), P(x + 30, y + 3), P(x + 18, y + 3), close: true, fill: c, stroke: none)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(480, 32), text(size: 12.6pt, weight: "bold", style: "italic", fill: ink)[诱导剂排除], anchor: "center")
  draw.content(P(480, 78), text(size: 12.21pt, weight: "bold", fill: ink)[对高葡萄糖有反应], anchor: "center")
  draw.content(P(480, 124), text(size: 12.21pt, weight: "bold", fill: ink)[防止乳糖摄入的水平], anchor: "center")
  // 细胞膜圆角矩形
  draw.rect(P(20, 195), P(935, 740), radius: 55 * u, stroke: 3pt)
  draw.content(P(760, 215), text(size: 9.45pt, weight: "bold", style: "italic", fill: ink)[大肠杆菌细胞膜], anchor: "center")
  // 顶部：高糖 → 糖酵解
  draw.content(P(150, 265), text(size: 10.24pt, weight: "bold", fill: ink)[high [葡萄糖]], anchor: "center")
  draw.content(P(140, 300), text(size: 10.24pt, weight: "bold", fill: ink)[（+/- 乳糖）], anchor: "center")
  draw.line(P(265, 280), P(625, 280), stroke: 2.4pt)
  draw.line(P(610, 271), P(627, 280), P(610, 289), stroke: 2.4pt)
  draw.content(P(345, 240), text(size: 10.24pt, weight: "bold", fill: ink)[磷酸盐], anchor: "center")
  draw.line(P(345, 258), P(378, 260), P(378, 273), stroke: 2pt)
  draw.content(P(360, 285), text(size: 9.45pt, weight: "bold", fill: red)[(ATP], anchor: "center")
  draw.bezier(P(340, 255), P(370, 248), P(390, 265), P(378, 275), stroke: 2pt)
  draw.content(P(415, 290), text(size: 9.45pt, weight: "bold", fill: ink)[Pi)], anchor: "center")
  draw.content(P(430, 260), text(size: 10.24pt, weight: "bold", fill: ink)[1], anchor: "center")
  draw.content(P(420, 330), text(size: 10.24pt, weight: "bold", fill: ink)[快速糖酵解], anchor: "center")
  draw.content(P(790, 255), text(size: 10.24pt, weight: "bold", fill: ink)[磷酸化], anchor: "center")
  draw.content(P(790, 290), text(size: 10.24pt, weight: "bold", fill: ink)[糖酵解中间体、ATP], anchor: "center")
  // 低胞质磷酸
  draw.line(P(800, 345), P(812, 470), stroke: 2.4pt)
  draw.line(P(804, 456), P(812, 472), P(821, 456), stroke: 2.4pt)
  draw.content(P(828, 355), text(size: 10.24pt, weight: "bold", fill: ink)[2], anchor: "center")
  draw.content(P(780, 540), text(size: 10.24pt, weight: "bold", fill: ink)[低胞质], anchor: "center")
  draw.content(P(765, 580), text(size: 10.24pt, weight: "bold", fill: ink)[[磷酸盐]], anchor: "center")
  // 中央循环：EIIA_glc ↔ P-EIIA_glc
  draw.content(P(455, 405), text(size: 12.6pt, weight: "bold", fill: red)[EIIA#sub[glc]], anchor: "center")
  draw.line(P(455, 430), P(330, 625), stroke: 2.4pt)
  draw.line(P(320, 610), P(328, 628), P(342, 616), stroke: 2.4pt)
  draw.line(P(620, 570), P(480, 445), stroke: 2.4pt)
  draw.line(P(486, 460), P(478, 442), P(495, 444), stroke: 2.4pt)
  draw.content(P(470, 525), text(size: 10.24pt, weight: "bold", fill: ink, rotate(58deg, reflow: true)[去磷酸化]), anchor: "center")
  draw.content(P(540, 490), text(size: 10.24pt, weight: "bold", fill: ink)[3], anchor: "center")
  draw.bezier(P(660, 545), P(610, 545), P(570, 520), P(520, 465), stroke: 2.4pt)
  draw.content(P(730, 570), text(size: 12.6pt, weight: "bold", fill: blue)[P-EIIA#sub[glc]], anchor: "center")
  draw.content(P(690, 695), text(size: 12.6pt, weight: "bold", fill: red)[EIIA#sub[glc]], anchor: "center")
  // 左：乳糖通透酶（紫色块 + EIIA）
  draw.content(P(90, 460), text(size: 10.24pt, weight: "bold", fill: ink)[乳糖摄取], anchor: "center")
  draw.content(P(95, 495), text(size: 10.24pt, weight: "bold", fill: ink)[受抑制；无需], anchor: "center")
  draw.content(P(100, 530), text(size: 10.24pt, weight: "bold", fill: ink)[了解更多……], anchor: "center")
  draw.line(P(330, 645), P(165, 655), stroke: 2.4pt)
  draw.line(P(180, 646), P(162, 656), P(180, 666), stroke: 2.4pt)
  draw.content(P(250, 600), text(size: 10.24pt, weight: "bold", fill: ink)[4], anchor: "center")
  draw.content(P(120, 635), text(size: 10.24pt, weight: "bold", fill: purple)[非活性], anchor: "center")
  draw.content(P(140, 672), text(size: 10.24pt, weight: "bold", fill: purple)[乳糖], anchor: "center")
  draw.content(P(145, 710), text(size: 10.24pt, weight: "bold", fill: purple)[透性酶], anchor: "center")
  draw.line(P(90, 680), P(115, 660), P(150, 675), P(165, 705), P(140, 725), P(100, 715), close: true, fill: rgb("#B8A0D8"), stroke: 1pt)
  // 下方 4 条说明
  draw.content(P(20, 775), text(size: 10.24pt, weight: "bold", fill: ink)[1.  High [葡萄糖] leads to faster glycolysis;], anchor: "west")
  draw.content(P(20, 818), text(size: 10.24pt, weight: "bold", fill: ink)[2.  Rapid glycolysis reduces cellular [磷酸盐]], anchor: "west")
  draw.content(P(20, 860), text(size: 10.24pt, weight: "bold", fill: ink)[3.  Low cytoplasmic [磷酸盐] causes], anchor: "west")
  draw.content(P(60, 895), text(size: 10.24pt, weight: "bold", fill: ink)[dephosphorylation of #text(fill: blue)[P-EAII#sub[glc]] to #text(fill: red)[EIIA#sub[glc]]], anchor: "west")
  draw.content(P(20, 932), text(size: 10.24pt, weight: "bold", fill: ink)[4.  The #text(fill: red)[EIIA#sub[glc]] binds to and inhibits the #text(fill: purple)[乳糖]], anchor: "west")
  draw.content(P(60, 966), text(size: 10.24pt, weight: "bold", fill: ink)[#text(fill: purple)[透性酶] enzyme], anchor: "west")
})
