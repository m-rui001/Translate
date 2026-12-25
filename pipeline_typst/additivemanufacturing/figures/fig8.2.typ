// =====================================================================
// 图 8.2 —— 功能梯度材料（FGM）的分类树
// 原图：figures/fig8.2.jpg（677×262）
// 结构：顶部 功能梯度材料（FGM） → 左右两支：
//       均质 FGM（密度梯度 / 微观组织梯度）
//       与 非均质 FGM（化学成分梯度）；
//       三支底部汇入 复合成分。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 262
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let box(x0, y0, x1, y1, body, sz: 9pt) = {
  rect(x0, y0, x1, y1, fill: white, stroke: 0.9pt + rgb("#555555"))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: sz, fill: black, body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 顶部
  box(256, 8, 468, 58, [功能梯度材料（FGM）], sz: 10pt)
  // 第二层
  box(82, 76, 286, 114, [均质 FGM], sz: 9.5pt)
  box(474, 76, 654, 114, [非均质 FGM], sz: 9.5pt)
  // 第三层
  box(2, 132, 146, 168, [密度梯度], sz: 8.6pt)
  box(178, 132, 396, 168, [微观组织梯度], sz: 8.6pt)
  box(442, 132, 654, 168, [化学成分梯度], sz: 8.6pt)
  // 底部
  box(212, 204, 424, 254, [复合成分], sz: 9.5pt)

  // 连线
  let lw = 0.8pt + rgb("#555555")
  ln((350, 58), (350, 68), stroke: lw)
  ln((194, 68), (570, 68), stroke: lw)
  ln((194, 68), (194, 76), stroke: lw)
  ln((570, 68), (570, 76), stroke: lw)
  // 均质 → 两个子项
  ln((164, 114), (164, 123), stroke: lw)
  ln((72, 123), (288, 123), stroke: lw)
  ln((72, 123), (72, 132), stroke: lw)
  ln((288, 123), (288, 132), stroke: lw)
  // 三个梯度 → Combined
  ln((72, 168), (72, 186), stroke: lw)
  ln((288, 168), (288, 186), stroke: lw)
  ln((540, 168), (540, 186), stroke: lw)
  ln((72, 186), (540, 186), stroke: lw)
  ln((310, 186), (310, 204), stroke: lw)
})
