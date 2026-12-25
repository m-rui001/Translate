// 图 18.11  实验车间平面图（原图 1358×934）
// 语义：黑色墙线围合的车间：左上「offices and rest area」，四处「Exit」门；
//       三处「machining machines」灰块、两排「shelves」灰架；左下蓝色「Maintenance /
//       Charging stations」（含 4 个红色电池图标）与「Dingo+Gen3Lite」红块；
//       右下「treatment baths」隔间内含两个绿色水槽。
#import "_kit.typ": *

#fig(1358, 934, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, pl, txt) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.pl, h.txt)
  rect(0, 0, 1358, 934, fill: white)
  let wall = st(rgb("#0a0a0a"), 5pt)
  let serif = "Times New Roman"
  let greyc = rgb("#bfbfbf")

  // 外墙
  pl(((32, 34), (1354, 34), (1354, 902), (32, 902)), stroke: wall, close: true)
  // 左上办公室隔间
  pl(((32, 34), (428, 34), (428, 236), (32, 236)), stroke: wall, close: false)
  // 顶部出口斜线
  ln((598, 34), (654, 6), stroke: st(rgb("#0a0a0a"), 2pt))
  // 左侧出口
  ln((32, 520), (0, 530), stroke: st(rgb("#0a0a0a"), 2pt))
  // 底部出口（两处）
  ln((404, 902), (464, 930), stroke: st(rgb("#0a0a0a"), 2pt))
  ln((866, 902), (928, 930), stroke: st(rgb("#0a0a0a"), 2pt))
  // 右下处理槽隔间
  pl(((1034, 600), (1354, 600), (1354, 902), (1034, 902)), stroke: wall, close: false)
  ln((1034, 740), (1034, 760), stroke: st(rgb("#0a0a0a"), 2pt))
  ln((1034, 792), (1034, 776), stroke: st(rgb("#0a0a0a"), 2pt))

  // 灰块：加工机器
  rect(72, 278, 284, 446, fill: greyc, stroke: none)
  txt(178, 378, [机加工机床], size: 12pt, fill: rgb("#111111"), anchor: "center", font: serif)
  rect(1148, 72, 1316, 240, fill: greyc, stroke: none)
  txt(1232, 148, [机加工机床], size: 12pt, fill: rgb("#111111"), anchor: "center", font: serif)
  rect(1158, 392, 1326, 582, fill: greyc, stroke: none)
  txt(1242, 480, [机加工机床], size: 12pt, fill: rgb("#111111"), anchor: "center", font: serif)

  // 货架（灰，黑边）
  let shelf(x0, y0, x1, y1) = { rect(x0, y0, x1, y1, fill: rgb("#9e9e9e"), stroke: st(rgb("#0a0a0a"), 3pt)) }
  shelf(650, 40, 734, 322)
  shelf(816, 40, 902, 322)
  txt(780, 346, [货架], size: 12pt, fill: rgb("#111111"), font: serif)
  shelf(528, 528, 614, 900)
  shelf(694, 528, 780, 900)
  txt(646, 490, [货架], size: 12pt, fill: rgb("#111111"), font: serif)

  // 充电维护区（蓝底 + 4 个红色电池图标）
  rect(76, 696, 366, 856, fill: rgb("#9fd0e4"), stroke: none)
  for i in range(0, 4) {
    let x = 100 + i * 42
    rect(x, 714, x + 24, 758, fill: rgb("#d91e1e"), stroke: st(rgb("#0a0a0a"), 2.4pt))
    // 电池正极小凸起
    rect(x + 8, 710, x + 16, 714, fill: rgb("#d91e1e"), stroke: st(rgb("#0a0a0a"), 1.6pt))
  }
  txt(220, 792, [维护], size: 12pt, fill: rgb("#111111"), font: serif)
  txt(218, 832, [充电站], size: 12pt, fill: rgb("#111111"), font: serif)

  // Dingo+Gen3Lite
  txt(216, 540, [Dingo+Gen3Lite], size: 12pt, fill: rgb("#111111"), font: serif)
  rect(228, 566, 254, 610, fill: rgb("#d91e1e"), stroke: st(rgb("#0a0a0a"), 2.4pt))
  // 处理器槽隔间
  txt(1186, 746, [处理槽], size: 12pt, fill: rgb("#111111"), font: serif)
  rect(1064, 818, 1180, 876, fill: rgb("#3aa850"), stroke: st(rgb("#0a0a0a"), 3pt))
  rect(1208, 818, 1322, 876, fill: rgb("#3aa850"), stroke: st(rgb("#0a0a0a"), 3pt))

  // 房间与出口文字
  txt(228, 148, [办公室与休息区], size: 12pt, fill: rgb("#111111"), font: serif)
  txt(552, 64, [出口], size: 12pt, fill: rgb("#111111"), font: serif)
  txt(34, 548, [出口], size: 12pt, fill: rgb("#111111"), font: serif)
  txt(414, 886, [出口], size: 12pt, fill: rgb("#111111"), font: serif)
  txt(866, 886, [出口], size: 12pt, fill: rgb("#111111"), font: serif)
})
