// =====================================================================
// 图 6.21 —— 丙酮酸进入线粒体：有氧氧化途径与无氧发酵的分流
// 原图：figures/fig_6.21.png（984×705）
// 丙酮酸进入线粒体（氧化途径）→ 乙酰-S-CoA → TCA 循环；或在胞质发酵。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 984
#let H = 705
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.8pt, lang: "zh", region: "cn")

#let purple = rgb("#4a4ad8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(490, 42, [第一步是丙酮酸的进入], size: 9.43pt, weight: "bold")
  txt(490, 100, [进入线粒体：], size: 9.43pt, weight: "bold")

  // 胞质丙酮酸与向上（向粉线）的分流
  txt(440, 168, [丙酮酸], size: 8.39pt, weight: "bold")
  // 无氧途径：紫色点线弧箭头 → 发酵
  poly(((545, 160), (660, 160), (760, 175), (785, 205)), stroke: st(purple, 2.2pt, dash: (3pt, 3pt)),
       mark: (end: "stealth", scale: 0.55, fill: purple))
  txt(660, 152, [厌氧途径], size: 6.99pt, weight: "bold", style: "italic", fill: purple, angle: 6deg)
  txt(820, 225, [发酵], size: 9.08pt, weight: "bold", fill: purple)

  // 进入线粒体的竖直箭头
  arr((470, 180), (470, 295), t: 3pt, scale: 0.75)
  txt(470, 305, [氧化途径], size: 6.99pt, weight: "bold", style: "italic")
  txt(470, 348, [丙酮酸], size: 8.39pt, weight: "bold")

  // 线粒体大圆角框
  rect(5, 268, 980, 690, fill: white, stroke: st(ink, 1.8pt), radius: 34pt)

  // 框内要点
  txt(35, 405, [•丙酮酸首先被氧化为乙酰-S-CoA。], size: 8.73pt, weight: "bold", anchor: "west")
  txt(35, 460, [•然后TCA（克雷布斯）循环氧化], size: 8.73pt, weight: "bold", anchor: "west")
  txt(35, 508, [acetyl-S-CoA, releasing CO#sub[2]], size: 8.73pt, weight: "bold", anchor: "west")
  txt(35, 565, [•葡萄糖的剩余自由能], size: 8.73pt, weight: "bold", anchor: "west")
  txt(35, 612, [氧化被还原的电子载体捕获……], size: 8.73pt, weight: "bold", anchor: "west")

  // 线粒体标签
  txt(860, 665, [线粒体], size: 7.69pt, weight: "bold")
})
