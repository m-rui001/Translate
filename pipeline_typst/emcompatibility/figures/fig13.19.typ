// 图 13.19 屏蔽设计四步流程图（噪声源、材料、孔缝、可选的 SE 提升）
#import "./_kit.typ": *
#fig(469, 478, 11.5, u => {
  let dk = rgb("#3a3a3a")
  let box(x0, y0, x1, y1, title, body_lines, tsize: 8pt, bsize: 6.8pt) = {
    rect(u, x0, y0, x1, y1, fill: dk, stroke: none)
    txt(u, (x0 + x1) / 2, y0 + 14, title, size: tsize, fill: white, weight: "bold")
    for (i, l) in body_lines.enumerate() {
      txt(u, (x0 + x1) / 2, y0 + 32 + i * 11, l, size: bsize, fill: white)
    }
  }
  // (1)
  box(38, 22, 456, 88, "(1)了解噪声源。", (
    "屏蔽层是否应该防止电和/或",
    "磁近场和/或远场波？量化",
    "要屏蔽的波的波阻抗。",
  ))
  arr(u, (247, 88), (247, 112), col: dk, t: 2.2pt, scale: 0.7)
  // (2)
  box(38, 112, 456, 182, "(2)选择屏蔽材料。", (
    "选择高屏蔽材料和厚度",
    "固有屏蔽效能SE_dB。例如。 SE_dB > 100 dB。",
  ))
  arr(u, (247, 182), (247, 208), col: dk, t: 2.2pt, scale: 0.7)
  // (3)
  box(38, 208, 456, 286, "(3) 考虑孔径。", (
    "确保最大线性尺寸",
    "孔径和阵列的长度小于",
    "波的 lambda/2。计算孔径的 SE_dB。",
  ))
  arr(u, (247, 286), (247, 310), col: dk, t: 2.2pt, scale: 0.7)
  // (4)
  box(38, 310, 456, 392, "(4)可选增加SE_dB。", (
    "如有必要，增加 SE_dB，例如通过添加",
    "波导到孔径或通过分布",
    "外壳不同表面上的孔。",
  ))
  // 右侧回路：Back to (2) 竖框
  rect(u, 436, 196, 464, 380, fill: dk, stroke: none)
  txt(u, 450, 288, "如果 SE_dB 不够高，请返回 (2)。", size: 6.2pt, fill: white, angle: 90deg)
  // 回路折线
  pl(u, ((456, 380), (476, 380), (476, 176), (456, 176)), stroke: 2.2pt + dk)
  arr(u, (476, 190), (458, 162), col: dk, t: 2.2pt, scale: 0.6)
})
