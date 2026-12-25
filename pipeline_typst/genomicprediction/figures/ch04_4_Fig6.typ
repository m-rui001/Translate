// 图 4.6：自助法交叉验证示意图
#import "../fig_common.typ": *
#let W = 1384
#let H = 767
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let box(x1, y1, x2, y2, lines, size: 14pt, r: 0.0) = {
    rrect(P, x1, y1, x2, y2, fill: white, stroke: black, w: 1.4pt, r: r)
    ctext-lines(P, (x1 + x2) / 2, (y1 + y2) / 2 - (lines.len() - 1) * 12, lines, size: size, lh: 24, font: ("Arial",), )
  }
  box(0, 430, 185, 530, ("全部数据",))
  // 分叉线
  draw.line(P(185, 480), P(210, 480), P(210, 175), P(268, 175), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(210, 480), P(268, 480), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(210, 480), P(210, 715), P(268, 715), stroke: (paint: black, thickness: 1.4pt))
  for y in (168, 473, 708) { poly(P, ((258, y), (272, y + 7), (258, y + 14)), fill: black, stroke: none, close: true) }
  box(275, 135, 465, 215, ("训练",))
  box(275, 440, 465, 520, ("验证",))
  box(275, 675, 465, 755, ("测试",))
  box(535, 110, 770, 220, ("建立模型",), r: 0.12)
  box(535, 420, 770, 530, ("评估",), r: 0.12)
  box(850, 415, 1070, 535, ("最佳模型",), r: 0.12)
  box(1155, 420, 1380, 530, ("评估",), r: 0.12)
  // 箭头
  arrow(P, 465, 175, 530, 175, w: 1.4pt, size: 6pt)
  arrow(P, 465, 480, 530, 480, w: 1.4pt, size: 6pt)
  arrow(P, 652, 220, 652, 415, w: 1.4pt, size: 6pt)
  arrow(P, 770, 480, 845, 480, w: 1.4pt, size: 6pt)
  arrow(P, 1070, 480, 1150, 480, w: 1.4pt, size: 6pt)
  // testing 折线到右侧 Evaluate
  draw.line(P(465, 715), P(1285, 715), P(1285, 535), stroke: (paint: black, thickness: 1.4pt))
  poly(P, ((1278, 545), (1285, 530), (1292, 545)), fill: black, stroke: none, close: true)
  // Repeat until satisfied 花括号
  draw.line(P(560, 128), P(560, 100), P(640, 100), P(640, 25), P(660, 25), P(660, 95), P(760, 95), P(760, 128), stroke: (paint: black, thickness: 1.4pt))
  draw.content(P(665, 12), text(font: sans-font, size: 12pt, "重复至满意"), anchor: "center", padding: 0pt)
  // 括号（Best model 左侧的折角）
  draw.line(P(775, 385), P(830, 385), P(830, 545), P(775, 545), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(710, 380), P(715, 380), stroke: (paint: black, thickness: 1.4pt))
})
