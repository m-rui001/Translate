// =====================================================================
// 图 6.19 —— 科里循环：连接糖酵解与糖异生（The Cori Cycle）
// 原图：figures/fig_6.19.jpeg（881×581）
// 左：肝细胞（糖异生，消耗 6 ATP）；右：肌细胞（糖酵解，生成 2 ATP）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 881
#let H = 581
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.13pt, lang: "zh", region: "cn")

#let red = rgb("#e01010")
#let bgc = rgb("#e6e6e6")

// 带颗粒纹理的细胞框
#let cellbox(x0, y0, x1, y1, seed) = {
  rect(x0, y0, x1, y1, fill: bgc, stroke: st(ink, 1.4pt), radius: 22pt)
  for i in range(160) {
    let px = x0 + 22 + calc.rem(i * 73 + seed * 37, 1000) / 1000 * (x1 - x0 - 44)
    let py = y0 + 22 + calc.rem(i * 137 + seed * 53, 1000) / 1000 * (y1 - y0 - 44)
    circle(px, py, 1.3, fill: rgb("#c4c4c4"))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(440, 28, [科里循环], size: 9.38pt, weight: "bold")
  txt(440, 80, [糖酵解和糖原异生之间的联系], size: 9.38pt, weight: "bold")

  // 两个细胞框
  cellbox(20, 112, 430, 480, 1)
  cellbox(450, 112, 865, 480, 2)

  // ---------------- 左：肝细胞 ----------------
  txt(305, 140, [葡萄糖], size: 7.81pt, weight: "bold")
  arr((305, 160), (305, 250), t: 2.6pt, scale: 0.55)
  arr((305, 360), (305, 270), t: 2.6pt, scale: 0.55)
  arr((305, 430), (305, 392), t: 2.6pt, scale: 0.55)
  txt(145, 258, [糖原异生], size: 7.81pt, weight: "bold")
  // 6 ATP 弯箭头
  poly(((308, 245), (340, 252), (360, 270)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(368, 282, [6], size: 8.21pt, weight: "bold")
  txt(398, 282, [ATP], size: 8.21pt, weight: "bold", fill: red)
  txt(290, 358, [2个丙酮酸], size: 7.81pt, weight: "bold")
  txt(285, 468, [2 乳酸盐], size: 7.81pt, weight: "bold")
  txt(215, 530, [肝细胞], size: 8.99pt, weight: "bold")

  // ---------------- 右：肌细胞 ----------------
  txt(690, 140, [葡萄糖], size: 7.81pt, weight: "bold")
  arr((690, 158), (690, 255), t: 2.6pt, scale: 0.55)
  arr((690, 350), (690, 375), t: 2.6pt, scale: 0.55)
  arr((690, 430), (690, 392), t: 2.6pt, scale: 0.55)
  txt(560, 258, [糖酵解], size: 7.81pt, weight: "bold")
  // 2 ATP 弯箭头
  poly(((692, 245), (725, 250), (748, 268)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(760, 282, [2], size: 8.21pt, weight: "bold")
  txt(788, 282, [ATP], size: 8.21pt, weight: "bold", fill: red)
  txt(705, 358, [2个丙酮酸], size: 7.81pt, weight: "bold")
  txt(700, 468, [2 乳酸盐], size: 7.81pt, weight: "bold")
  txt(675, 530, [肌细胞], size: 8.99pt, weight: "bold")
})
