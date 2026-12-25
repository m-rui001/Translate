// 图 3.32 —— 软件公司收入结构瀑布图（销售→软件收入→总收入→营业收入→净收入→利润）
// 原图：figures/3.32.png（638×594）
#import "hug13_kit.typ": *

#fig(638, 594, wcm: 10.0, (u, P) => {
  // 各色块与白色文字标签
  let redf = rgb("#e03030")
  let yelf = rgb("#f0e040")
  let grnf = rgb("#40d040")
  let cyanf = rgb("#30d0d0")
  let bluf = rgb("#4060e0")
  let purp = rgb("#8040c0")
  let magf = rgb("#e040a0")

  rect(u, 12, 12, 626, 96, fill: redf, color: ink, w: 1.8pt)
  txt(u, 319, 55, [销售额 = 销售数量 × 单价], size: 10.17pt, color: white)

  rect(u, 12, 98, 92, 582, fill: redf, color: ink, w: 1.8pt)
  txt(u, 52, 340, [分销商加价], size: 9.33pt, color: white, rot: -90deg)

  rect(u, 94, 98, 622, 192, fill: yelf, color: ink, w: 1.8pt)
  txt(u, 358, 146, [软件公司收入], size: 11pt, color: ink)

  rect(u, 94, 194, 190, 582, fill: yelf, color: ink, w: 1.8pt)
  txt(u, 142, 390, [生产成本], size: 10.17pt, color: ink, rot: -90deg)

  rect(u, 192, 194, 620, 264, fill: grnf, color: ink, w: 1.8pt)
  txt(u, 406, 230, [总收入], size: 11pt, color: ink)

  rect(u, 192, 266, 286, 582, fill: grnf, color: ink, w: 1.8pt)
  txt(u, 239, 425, [管理开销], size: 10.17pt, color: ink, rot: -90deg)

  rect(u, 288, 266, 618, 356, fill: cyanf, color: ink, w: 1.8pt)
  txt(u, 453, 312, [营业收入], size: 11pt, color: ink)

  rect(u, 288, 358, 378, 582, fill: cyanf, color: ink, w: 1.8pt)
  txt(u, 333, 470, [研究], size: 10.17pt, color: ink, rot: -90deg)

  rect(u, 380, 358, 616, 398, fill: bluf, color: ink, w: 1.8pt)
  txt(u, 498, 378, [净收入], size: 9.33pt, color: white)

  rect(u, 402, 402, 616, 468, fill: purp, color: ink, w: 1.8pt)
  txt(u, 509, 436, [收益], size: 10.17pt, color: white)

  rect(u, 380, 402, 400, 582, fill: bluf, color: ink, w: 1.8pt)
  txt(u, 390, 492, [资本成本], size: 8.5pt, color: white, rot: -90deg)

  rect(u, 402, 470, 472, 582, fill: purp, color: ink, w: 1.8pt)
  txt(u, 437, 527, [税收], size: 10.17pt, color: white, rot: -90deg)

  rect(u, 474, 472, 616, 582, fill: magf, color: ink, w: 1.8pt)
  txt(u, 545, 528, [利润], size: 11pt, color: white)
})
