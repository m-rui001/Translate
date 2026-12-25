// 图 4.5 用线性曲线比较出口与进口的贸易净收益（三角形）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1160
#let H = 640
#let wcm = 16.0
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#9a9a9a")
#let gr = rgb("#a8a8a8")
#let lt = rgb("#d9d9d9")
#let hatch(x0, x1, y0, y1) = {
  for k in range(-25, 35) {
    let xs = x0 + k * 16
    let xa = calc.max(x0, xs)
    let xb = calc.min(x1, xs + (y1 - y0))
    if xa < xb { ln((xa, y1 - (xa - xs)), (xb, y0), col: ink, t: 1.5pt) }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(18, 10, [在现实中，我们只知道需求向下倾斜、供给向上倾斜，其他信息有限], size: fs(22), anchor: "north-west")
  txt(42, 60, [使用线性曲线最便于比较不同情景的定性分析], size: fs(23), weight: "bold", anchor: "north-west")
  txt(82, 108, [Welfare effects are seen as change from one scenario to the next, and net effects for our community as a whole. \ All prices, quantities and areas of economic surplus are for our community of interest, not the rest of the world.], size: fs(22), fill: soft, anchor: "north-west")

  // ============ 左：出口 ============
  txt(65, 174, [出口], size: fs(21), weight: "bold", anchor: "north-west")
  txt(65, 196, [（外国人以高于无贸易时本国价格的价格向我们购买）], size: fs(20), fill: soft, anchor: "north-west")
  txt(35, 278, [每条鱼 \ 价格], size: fs(20), anchor: "north-west")
  txt(300, 588, [食用鱼数量], size: fs(20))
  ln((108, 345), (108, 580), col: ink, t: 3pt)
  ln((108, 580), (435, 580), col: ink, t: 3pt)
  // 需求、供给
  ln((108, 290), (345, 530), col: ink, t: 3pt)
  ln((135, 598), (450, 380), col: gr, t: 3pt)
  // 阴影：CS（灰三角）、PS（浅灰）、贸易变化带
  pl(((108, 290), (240, 400), (108, 400)), fill: gr, stroke: (paint: gr, thickness: 0.8pt), close: true)
  pl(((108, 400), (450, 380), (108, 598)), fill: lt, stroke: (paint: lt, thickness: 0.8pt), close: true)
  rect(108, 400, 372, 468, fill: rgb("#eeeeee"))
  hatch(108, 372, 400, 468)
  ln((95, 400), (445, 400), col: ink, t: 2.6pt)
  ln((108, 468), (360, 468), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((325, 445), (325, 580), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((415, 390), (415, 580), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  dot(240, 400, r: 10, fill: ink)
  dot(415, 382, r: 12, fill: gr)
  dot(345, 465, r: 0, fill: ink)
  txt(355, 436, [贸易 \ 净收益 \ （三角形）], size: fs(20), weight: "bold", style: "italic", anchor: "north-west")
  arr((365, 455), (335, 425), col: ink, t: 2.2pt, scale: 0.4)
  // 图例
  pl(((240, 185), (310, 185), (275, 210)), fill: gr, stroke: (paint: gr, thickness: 0.6pt), close: true)
  dot(275, 195, r: 9, fill: ink)
  txt(320, 182, [消费者剩余], size: fs(19), weight: "bold", style: "italic", anchor: "north-west")
  pl(((240, 230), (310, 230), (275, 255)), fill: lt, stroke: (paint: lt, thickness: 0.6pt), close: true)
  dot(275, 240, r: 9, fill: gr)
  txt(320, 227, [生产者剩余], size: fs(19), weight: "bold", style: "italic", fill: soft, anchor: "north-west")
  rect(245, 275, 310, 300, fill: rgb("#eeecec"))
  hatch(245, 310, 275, 300)
  txt(320, 272, [贸易带来的变化], size: fs(20), weight: "bold", style: "italic", anchor: "north-west")

  // ============ 右：进口 ============
  txt(610, 174, [进口], size: fs(21), weight: "bold", anchor: "north-west")
  txt(610, 196, [（外国人以低于无贸易时本国价格的价格向我们出售）], size: fs(20), fill: soft, anchor: "north-west")
  txt(575, 278, [每条鱼 \ 价格], size: fs(20), anchor: "north-west")
  txt(850, 588, [食用鱼数量], size: fs(20))
  ln((648, 280), (648, 600), col: ink, t: 3pt)
  ln((648, 600), (975, 600), col: ink, t: 3pt)
  ln((648, 280), (900, 510), col: ink, t: 3pt)
  ln((670, 598), (1025, 360), col: gr, t: 3pt)
  pl(((648, 280), (875, 470), (648, 470)), fill: gr, stroke: (paint: gr, thickness: 0.8pt), close: true)
  pl(((648, 470), (670, 598), (648, 598)), fill: lt, stroke: (paint: lt, thickness: 0.8pt), close: true)
  rect(648, 430, 880, 470, fill: rgb("#eeeeee"))
  hatch(648, 880, 430, 470)
  ln((635, 470), (1020, 470), col: ink, t: 2.6pt)
  ln((648, 430), (890, 430), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((735, 470), (735, 600), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((875, 470), (875, 600), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  ln((905, 505), (905, 600), col: ink, t: 2.2pt, dash: (2pt, 4pt))
  dot(875, 470, r: 10, fill: ink)
  dot(735, 470, r: 12, fill: gr)
  circle(880, 430, 11, fill: white, stroke: (paint: ink, thickness: 2.6pt))
  dot(905, 505, r: 10, fill: ink)
  txt(965, 432, [贸易 \ 净收益 \ （三角形）], size: fs(20), weight: "bold", style: "italic", anchor: "north-west")
  arr((960, 452), (900, 445), col: ink, t: 2.2pt, scale: 0.4)
  // 图例
  pl(((770, 185), (840, 185), (805, 210)), fill: gr, stroke: (paint: gr, thickness: 0.6pt), close: true)
  dot(805, 195, r: 9, fill: ink)
  txt(850, 182, [消费者剩余], size: fs(19), weight: "bold", style: "italic", anchor: "north-west")
  pl(((770, 230), (840, 230), (805, 255)), fill: lt, stroke: (paint: lt, thickness: 0.6pt), close: true)
  dot(805, 240, r: 9, fill: gr)
  txt(850, 227, [生产者剩余], size: fs(19), weight: "bold", style: "italic", fill: soft, anchor: "north-west")
  rect(775, 275, 840, 300, fill: rgb("#eeecec"))
  hatch(775, 840, 275, 300)
  txt(850, 272, [贸易带来的变化], size: fs(20), weight: "bold", style: "italic", anchor: "north-west")
})
