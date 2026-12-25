// =====================================================================
// 图 4.1 —— 替代的收益分布
// 原图：figures/fig-4-1.png（578×408）
// 横轴 Reward、纵轴 Density；三条收益分布曲线：左侧无标签的小分布、
// 分布 A（深灰，居中）与分布 B（浅灰，偏右）。填充半透明叠加处更深。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 578
#let H = 408
#let WCM = 11.0
#let (P, rect, ln, arr, pl, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.arr, k.pl, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

// 三条分布曲线的轮廓采样点（像素坐标，由原图逐点量取）
// 左侧小分布
#let p0 = ((62, 355), (80, 308), (90, 274), (100, 230), (107, 214), (115, 222), (125, 246), (135, 270), (145, 299), (155, 325), (165, 345), (176, 355))
// 分布 A（深灰，居中偏左）
#let pA = ((170, 355), (180, 304), (190, 267), (200, 231), (210, 189), (220, 148), (230, 124), (240, 101), (248, 58), (253, 60), (260, 75), (270, 114), (280, 149), (290, 183), (300, 227), (310, 260), (320, 291), (330, 311), (340, 325), (350, 332), (360, 336), (370, 346), (390, 351), (410, 355))
// 分布 B（浅灰，右侧；左坡平缓、右坡陡降）
#let pB = ((160, 355), (200, 353), (250, 348), (290, 340), (320, 322), (330, 312), (350, 297), (370, 281), (390, 255), (410, 208), (430, 119), (444, 54), (451, 54), (457, 85), (460, 109), (470, 120), (480, 151), (485, 210), (490, 290), (495, 317), (500, 332), (505, 341), (510, 348), (520, 353), (535, 355))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 把曲线点闭合成填充多边形（两端落到基线）
  let fill-poly(pts) = {
    let out = pts.map(p => P(p.at(0), p.at(1)))
    out.push(P(pts.last().at(0), 355))
    out.push(P(pts.first().at(0), 355))
    out
  }

  // 左侧小分布（浅灰填充）
  draw.catmull(..fill-poly(p0), fill: rgb("#c3c3c3"), stroke: none, close: true)
  draw.catmull(..p0.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.6pt))

  // 分布 A（中灰填充）
  draw.catmull(..fill-poly(pA), fill: rgb("#8c8c8c"), stroke: none, close: true)

  // 分布 B（浅灰半透明填充，与 A 叠加处变深）
  draw.catmull(..fill-poly(pB), fill: rgb(0, 0, 0).transparentize(76%), stroke: none, close: true)

  // 曲线轮廓（A 的轮廓在交叠区被 B 的填充盖住一部分，与手绘效果一致）
  draw.catmull(..pA.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.7pt))
  draw.catmull(..pB.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.7pt))

  // 坐标轴（带箭头）
  draw.line(P(65, 356), P(65, 32), stroke: st(ink, 1.8pt))
  draw.line(P(49, 46), P(65, 24), P(80, 46), fill: ink, stroke: none, close: true)
  draw.line(P(65, 356), P(565, 356), stroke: st(ink, 1.8pt))
  draw.line(P(550, 340), P(570, 356), P(550, 371), fill: ink, stroke: none, close: true)

  // 轴标签
  txt(42, 190, [密度], size: 12.5pt, weight: "bold", angle: -90deg)
  txt(300, 390, [奖励], size: 12.5pt, weight: "bold")
  txt(251, 76, [A], size: 13pt, weight: "bold")
  txt(448, 78, [B], size: 13pt, weight: "bold")
})
