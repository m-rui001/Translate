// ============================================================
// 图 4.1：能源终端消费（交通燃料与居民/商业/工业用能）示意
// 原图 795×357 px；照片式图标简化为矢量示意，保留全部文字
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 7.19cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 795
#let H = 357

#canvas(length: 16cm / 795, {
  rect(0, 0, W, H, fill: rgb("#e9eaeb"))
  // 左侧深蓝竖条与白色竖排标题
  draw.line((0, 0), (0, -H), (78, -H), (78, -140), (64, -180), (78, -220), (78, 0), close: true, fill: rgb("#0c4f6b"), stroke: (paint: rgb("#0c4f6b"), thickness: 0.1pt))
  rtxt(38, 176, "消费", size: 14pt, fill: white, weight: "bold")

  // 两张白色圆角卡片
  rect(180, 8, 226, 295, fill: white, radius: 0.06)
  rect(459, 8, 275, 295, fill: white, radius: 0.06)

  // 左卡片：交通燃料图标（卡车、飞机、轮船，深蓝剪影）
  let ic = rgb("#125a78")
  // 卡车（顶部）
  rect(228, 28, 60, 36, fill: ic, radius: 2pt)
  rect(288, 36, 26, 28, fill: ic, radius: 2pt)
  circ(242, 68, 9, fill: ic)
  circ(300, 68, 9, fill: ic)
  // 飞机（中部，斜向左上）
  draw.line((255, -110), (315, -132), (300, -148), (268, -140), (244, -160), (232, -156), (248, -134), (230, -120), close: true, fill: ic, stroke: (paint: ic, thickness: 0.1pt))
  draw.line((275, -118), (310, -110), (318, -122), close: true, fill: ic, stroke: (paint: ic, thickness: 0.1pt))
  // 轮船（下部）
  draw.line((228, -232), (330, -232), (316, -262), (244, -262), close: true, fill: ic, stroke: (paint: ic, thickness: 0.1pt))
  rect(248, 208, 62, 24, fill: ic, radius: 1pt)
  rect(258, 194, 28, 14, fill: ic, radius: 1pt)

  // 左卡片竖排文字
  rtxt(310, 150, "运输燃料", size: 11pt, fill: rgb("#1a1a1a"), weight: "bold")

  // 右卡片：住房、工业与化工图标
  // 房屋
  draw.line((530, -92), (562, -58), (594, -92), close: true, fill: ic, stroke: (paint: ic, thickness: 0.1pt))
  rect(538, 92, 48, 36, fill: ic)
  rect(554, 104, 16, 24, fill: white)
  // 工厂
  rect(520, 158, 72, 44, fill: ic)
  draw.line((520, -158), (540, -138), (540, -158), (560, -138), (560, -158), (580, -138), (580, -158), close: true, fill: ic, stroke: (paint: ic, thickness: 0.1pt))
  rect(604, 136, 12, 66, fill: ic)
  // 燃料/化工装置
  rect(522, 214, 26, 52, fill: ic, radius: 3pt)
  rect(552, 226, 42, 40, fill: ic, radius: 2pt)
  circ(540, 214, 8, fill: ic)

  // 右卡片竖排文字（两列）
  rtxt(652, 142, "居民 | 商业 | 工业", size: 10.5pt, fill: rgb("#1a1a1a"), weight: "bold")
  rtxt(696, 142, "能源与化工", size: 10.5pt, fill: rgb("#1a1a1a"), weight: "bold")

  // 蓝色弯曲流箭头与编号圆点
  draw.line((74, -340), (120, -280), (160, -210), (190, -140), stroke: (paint: rgb("#2a9fd0"), thickness: 3pt), mark: (end: "stealth", scale: 0.5, fill: rgb("#2a9fd0")))
  circ(191, 138, 11, fill: rgb("#2a9fd0"))
  txt(191, 138, "1", size: 8pt, fill: white, weight: "bold")

  // 底部截断的连接线与编号圆点（原图下缘延续部分）
  seg(152, 300, 200, 300, col: rgb("#6fc3e8"), w: 1.5pt)
  seg(200, 300, 200, 260, col: rgb("#6fc3e8"), w: 1.5pt)
  seg(380, 300, 456, 300, col: rgb("#6fc3e8"), w: 1.5pt)
  seg(380, 280, 380, 340, col: rgb("#8e3a59"), w: 1.5pt)
  arrow(380, 300, 452, 286, col: rgb("#8e3a59"), w: 1.2pt)
  seg(735, 295, 795, 295, col: rgb("#e07a6a"), w: 1.5pt)
  circ(285, 308, 10, fill: rgb("#4c9a2a"))
  txt(285, 308, "2", size: 7.5pt, fill: white, weight: "bold")
  circ(600, 316, 10, fill: rgb("#2b2b2b"))
  txt(600, 316, "3", size: 7.5pt, fill: white, weight: "bold")
  // 底缘彩色小三角与箭头
  let cols = (rgb("#c00000"), rgb("#4c9a2a"), rgb("#ed7d31"), rgb("#ffc000"), rgb("#843c0c"), rgb("#ed7d31"), rgb("#ffc000"), rgb("#a6a6a6"), rgb("#c00000"), rgb("#ed7d31"))
  let cx = (205, 250, 320, 355, 420, 480, 515, 570, 635, 680)
  for i in range(10) {
    let x = cx.at(i)
    draw.line((x, -348), (x + 7, -330), (x - 7, -330), close: true, fill: cols.at(i), stroke: (paint: cols.at(i), thickness: 0.2pt))
  }
  arrow(495, 348, 495, 310, col: rgb("#ed7d31"), w: 1.2pt)
  arrow(692, 348, 692, 312, col: rgb("#ed7d31"), w: 1.2pt)
})
