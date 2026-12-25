// 图 15.3  早停：利用验证损失确定训练停止时机
// 原图 883×588
#import "_kit.typ": *
#fig(883, 588, wcm: 13, h => {
  let (P, rect, circle, txt, ln, pl, curve) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.curve)
  let blk = rgb("#111111")
  // 坐标框
  rect(36, 14, 872, 530, fill: white, stroke: st(blk, 2pt))
  txt(16, 272, "损失", size: 25pt, angle: -90deg)
  txt(452, 566, "训练迭代", size: 25pt)
  // 训练损失（实线，快速下降后趋平）
  let train = ((70, 16), (74, 70), (80, 130), (90, 190), (104, 245), (120, 292), (140, 338), (165, 378),
    (195, 412), (230, 440), (270, 462), (315, 480), (365, 493), (420, 502), (480, 509), (550, 514),
    (625, 518), (700, 520), (780, 522), (856, 524))
  curve(train, stroke: st(blk, 3.6pt))
  // 验证损失（点线，先降后微升）
  let val = ((70, 20), (74, 82), (80, 148), (90, 210), (106, 270), (124, 320), (146, 360), (172, 394),
    (200, 422), (235, 444), (270, 460), (310, 470), (350, 476), (390, 478), (440, 478), (500, 477),
    (570, 474), (640, 472), (710, 470), (780, 468), (856, 462))
  pl(val, stroke: st(blk, 3.6pt, dash: "dotted"))
  // 早停点（验证曲线最低处附近）
  circle(382, 478, 12, fill: blk, stroke: none)
  // 图例框
  rect(596, 14, 862, 140, fill: white, stroke: st(rgb("#cccccc"), 2pt), radius: 8pt)
  ln((612, 42), (686, 42), stroke: st(blk, 3.6pt))
  txt(702, 42, "训练损失", size: 23pt, anchor: "west")
  ln((612, 82), (686, 82), stroke: st(blk, 3.6pt, dash: "dotted"))
  txt(702, 82, "验证损失", size: 23pt, anchor: "west")
  circle(648, 120, 10, fill: blk, stroke: none)
  txt(702, 120, "早停", size: 23pt, anchor: "west")
})
