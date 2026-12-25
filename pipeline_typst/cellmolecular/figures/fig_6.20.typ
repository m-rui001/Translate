// =====================================================================
// 图 6.20 —— 糖异生的激素调控（Hormonal Control of Gluconeogenesis）
// 原图：figures/fig_6.20.jpeg（856×688）
// 下丘脑 → 垂体 → 肾上腺 → 糖皮质激素 → 多组织中脂肪分解/肌蛋白分解/
// 肝内旁路酶诱导，为糖异生提供底物与酶。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 856
#let H = 688
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.33pt, lang: "zh", region: "cn")

#let mag = rgb("#e020a0")
#let purple = rgb("#7a3fa0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(430, 30, [糖原异生作用的激素控制], size: 10.4pt, weight: "bold")

  // ---------------- 神经内分泌轴 ----------------
  txt(350, 88, [下丘脑], size: 9.15pt, weight: "bold")
  arr((400, 112), (400, 165), t: 2.4pt, scale: 0.55)
  txt(417, 145, [神经分泌（神经）激素], size: 7.49pt, weight: "bold", anchor: "west")

  txt(355, 195, [垂体], size: 9.15pt, weight: "bold")
  arr((400, 222), (400, 270), t: 2.4pt, scale: 0.55)
  txt(417, 253, [ACTH], size: 7.49pt, weight: "bold", anchor: "west")

  txt(350, 298, [肾上腺], size: 9.15pt, weight: "bold")
  txt(417, 328, [糖皮质激素（例如，可的松）], size: 7.9pt, weight: "bold", anchor: "west")
  arr((400, 340), (400, 400), t: 2.4pt, scale: 0.55)
  // 分支到三个组织框
  poly(((400, 388), (130, 388), (130, 408)), stroke: st(ink, 2.4pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))
  poly(((400, 388), (690, 388), (690, 408)), stroke: st(ink, 2.4pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))

  // ---------------- 三个组织框 ----------------
  rect(15, 405, 250, 650, fill: white, stroke: st(purple, 1.8pt), radius: 12pt)
  rect(270, 405, 540, 650, fill: white, stroke: st(purple, 1.8pt), radius: 12pt)
  rect(560, 405, 840, 650, fill: white, stroke: st(purple, 1.8pt), radius: 12pt)

  // 框 1：many tissues
  txt(130, 438, [许多组织], size: 9.15pt, weight: "bold", fill: mag)
  arr((130, 468), (130, 495), t: 2.2pt, scale: 0.5)
  txt(140, 520, [↑ 脂肪酶], size: 8.73pt, weight: "bold")
  poly(((45, 555), (100, 545), (160, 550)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(55, 575, [脂肪], size: 8.32pt, weight: "bold")
  txt(150, 590, [脂肪酸\+ 甘油], size: 8.32pt, weight: "bold")

  // 框 2：skeletal muscle
  txt(400, 438, [骨骼肌], size: 9.15pt, weight: "bold", fill: mag)
  arr((400, 468), (400, 495), t: 2.2pt, scale: 0.5)
  txt(410, 520, [↑蛋白酶], size: 8.73pt, weight: "bold")
  poly(((295, 555), (360, 545), (430, 552)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(305, 575, [蛋白质], size: 8.32pt, weight: "bold")
  txt(455, 590, [氨基酸], size: 8.32pt, weight: "bold")

  // 框 3：liver
  txt(705, 438, [肝脏], size: 9.15pt, weight: "bold", fill: mag)
  arr((720, 468), (720, 495), t: 2.2pt, scale: 0.5)
  txt(730, 520, [↑“旁路”酶], size: 8.73pt, weight: "bold")
  poly(((600, 555), (690, 545), (760, 552)), stroke: st(ink, 2.2pt),
       mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(605, 580, [non-CHOs], size: 8.32pt, weight: "bold")
  txt(792, 580, [葡萄糖], size: 8.32pt, weight: "bold")

  // ---------------- 底物汇入肝内糖异生 ----------------
  txt(350, 632, [生酮的\氨基酸], size: 7.9pt, weight: "bold")
  txt(545, 632, [糖原异生\氨基酸], size: 7.9pt, weight: "bold")
  // amino acids → 两类氨基酸
  poly(((455, 605), (420, 618)), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  poly(((480, 605), (505, 618)), stroke: st(ink, 1.8pt), mark: (end: "stealth", scale: 0.45, fill: ink))
  // ketogenic → 肝
  poly(((350, 655), (350, 672), (650, 672), (650, 655)), stroke: st(ink, 1.8pt))
  // fatty acids → 肝（底部大弧线）
  poly(((160, 630), (160, 668), (430, 668)), stroke: st(ink, 1.8pt))
  // 点线箭头：non-CHOs ← 生糖氨基酸，以及 → glucose
  poly(((635, 600), (600, 625), (565, 640)), stroke: st(ink, 1.6pt, dash: (3pt, 3pt)),
       mark: (end: "stealth", scale: 0.45, fill: ink))
  poly(((612, 642), (650, 620), (700, 598)), stroke: st(ink, 1.6pt, dash: (3pt, 3pt)),
       mark: (end: "stealth", scale: 0.45, fill: ink))
})
