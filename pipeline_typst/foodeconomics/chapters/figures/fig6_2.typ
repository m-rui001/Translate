// 图 6.2 私人土地与公共土地的需求加总：水平相加 vs 垂直相加
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1024
#let H = 584
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#8a8a8a")
#let fillg = rgb("#b5b5b5")
#let filld = rgb("#7f7f7f")

// 在 x0..x1 内画网格：nx 列、ny 行
#let grid(x0, y0, x1, y1, nx, ny) = {
  for k in range(0, nx + 1) { ln((x0 + k * (x1 - x0) / nx, y0), (x0 + k * (x1 - x0) / nx, y1), col: gridc, t: 1.0pt) }
  for k in range(0, ny + 1) { ln((x0, y0 + k * (y1 - y0) / ny), (x1, y0 + k * (y1 - y0) / ny), col: gridc, t: 1.0pt) }
  ln((x0, y0), (x0, y1), col: ink, t: 2.0pt)
  ln((x0, y1), (x1, y1), col: ink, t: 2.0pt)
}
// 阶梯需求（填充）：hs 为各列高度，每列宽 (x1-x0)/nx；base 为基线 y1，scale 为每单位像素
#let steps(x0, y1, scale, hs, fill: fillg, outline: true) = {
  let w = (x1 - x0) / 1
}
#let stepshape(x0, y1, colw, scale, hs, fill: fillg, hatched: false) = {
  // 先填满区域，再描阶梯轮廓
  let pts = ((x0, y1),)
  let x = x0
  for h in hs {
    pts.push((x, y1 - h * scale))
    pts.push((x + colw, y1 - h * scale))
    x += colw
  }
  pts.push((x, y1))
  pl(pts, fill: fill, close: true, stroke: (paint: fill, thickness: 0.6pt))
  // 阶梯轮廓（黑实线 + 点线）
  let outs = ((x0, y1),)
  x = x0
  for h in hs {
    outs.push((x, y1 - h * scale))
    outs.push((x + colw, y1 - h * scale))
    x += colw
  }
  outs.push((x, y1))
  pl(outs, stroke: (paint: rgb("#9a9a9a"), thickness: 1.4pt))
  // 小方块标记
  x = x0
  for h in hs {
    rect(x - 2.5, y1 - h * scale - 2.5, x + 2.5, y1 - h * scale + 2.5, fill: white, stroke: (paint: gray, thickness: 1.2pt))
    rect(x + colw - 2.5, y1 - h * scale - 2.5, x + colw + 2.5, y1 - h * scale + 2.5, fill: white, stroke: (paint: gray, thickness: 1.2pt))
    x += colw
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(20, 14, [Where use is non-rival, each person can use the same thing at once so willingness to pay is added vertically. \ Congestion effects introduce rivalry, and in the case of private goods and services all demands are added horizontally.], size: fs(21), anchor: "north-west")
  txt(105, 92, [土地价格], size: fs(23))

  // ============ 左列：三个人的个体需求 ============
  // Ana
  grid(240, 120, 415, 232, 6, 6)
  stepshape(240, 232, 29.2, 18.7, (5, 4, 3, 2, 1))
  for k in range(0, 6) { txt(240 + k * 29.2, 242, str(k), size: fs(14)) }
  for k in range(0, 6) { txt(232, 232 - k * 18.7, str(k), size: fs(14)) }
  txt(330, 106, [安娜的 \ D=WTP], size: fs(21), anchor: "north-west")
  // Bob
  grid(240, 260, 415, 360, 6, 6)
  stepshape(240, 360, 29.2, 16.7, (4, 3, 2, 1))
  for k in range(0, 6) { txt(240 + k * 29.2, 370, str(k), size: fs(14)) }
  for k in range(0, 6) { txt(232, 360 - k * 16.7, str(k), size: fs(14)) }
  txt(330, 252, [鲍勃的 \ D=WTP], size: fs(21), anchor: "north-west")
  // Cat
  grid(240, 386, 415, 486, 6, 6)
  stepshape(240, 486, 29.2, 16.7, (3, 2, 1), fill: filld)
  for k in range(0, 6) { txt(240 + k * 29.2, 496, str(k), size: fs(14)) }
  for k in range(0, 6) { txt(232, 486 - k * 16.7, str(k), size: fs(14)) }
  txt(330, 372, [凯特的 \ D=WTP], size: fs(21), anchor: "north-west")
  txt(320, 520, [土地面积], size: fs(21))

  // ============ 右上：私人土地需求（水平相加） ============
  txt(500, 98, [对于住房等私人用地， \ 每块土地只能使用一次， \ 因此需求水平相加], size: fs(19), fill: soft, anchor: "north-west")
  grid(490, 105, 755, 210, 12, 6)
  // 各价格下的总需求量（水平相加）：价格 5→1，4→2，3→3，2→6，1→9? 采用分段
  let hs = (5, 5, 5, 2, 2, 2, 1, 1, 1, 1, 1, 1)
  stepshape(490, 210, 22.1, 17.5, hs)
  for k in range(0, 13) { txt(490 + k * 22.1, 220, str(k), size: fs(14)) }
  for k in range(0, 7) { txt(482, 210 - k * 17.5, str(k), size: fs(14)) }
  txt(500, 240, [对私人土地的需求], size: fs(21))

  // ============ 右下：公共土地需求（垂直相加） ============
  txt(500, 280, [对于非竞争性公共用地， \ 每块土地可供所有人使用， \ 因此需求垂直相加], size: fs(19), fill: soft, anchor: "north-west")
  grid(490, 305, 660, 510, 6, 12)
  let hs2 = (12, 9, 6, 3, 1.5)
  stepshape(490, 510, 28.3, 17.1, hs2)
  for k in range(0, 7) { txt(490 + k * 28.3, 520, str(k), size: fs(14)) }
  for k in (0, 2, 4, 6, 8, 10, 12) { txt(482, 510 - k * 17.1, str(k), size: fs(14)) }
  txt(600, 530, [对公共土地的需求], size: fs(21))
})
