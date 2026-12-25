// 图 11.40 常用压敏电阻实物（贴片与圆片型，矢量示意近似照片）
#import "./_kit.typ": *
#fig(311, 89, 11.0, u => {
  let dark = rgb("#3a3a3a")
  let g1 = rgb("#8a8a8a")
  // 左侧贴片压敏电阻群
  let smd(x, y, w, h, rot) = {
    // 白色本体 + 两端银灰电极
    rect(u, x, y, x + w, y + h, fill: rgb("#e8e8e8"), stroke: 0.4pt + g1)
    rect(u, x, y, x + w * 0.22, y + h, fill: rgb("#777777"), stroke: 0.3pt + g1)
    rect(u, x + w * 0.78, y, x + w, y + h, fill: rgb("#777777"), stroke: 0.3pt + g1)
  }
  smd(46, 40, 16, 9, 0)
  smd(68, 36, 16, 9, 0)
  smd(88, 48, 16, 9, 0)
  smd(58, 56, 14, 8, 0)
  smd(80, 68, 14, 8, 0)
  smd(104, 52, 18, 10, 0)
  smd(118, 40, 18, 10, 0)
  smd(126, 66, 18, 10, 0)
  smd(38, 62, 14, 8, 0)
  smd(100, 36, 12, 7, 0)
  smd(142, 50, 20, 11, 0)
  smd(150, 34, 20, 11, 0)
  smd(160, 70, 16, 9, 0)
  // 右侧圆片压敏电阻（橙黄色圆片 + 引脚）
  let disc(cx, cy, r, lab) = {
    // 引脚
    ln(u, (cx + r * 0.4, cy + r * 0.7), (cx + r * 0.4 + 34, cy + r * 0.7 + 26), stroke: 1.4pt + rgb("#c0c0c0"))
    ln(u, (cx + r * 0.7, cy + r * 0.5), (cx + r * 0.7 + 38, cy + r * 0.5 + 26), stroke: 1.4pt + rgb("#c0c0c0"))
    circ(u, cx, cy, r, fill: rgb("#e8a93a"), stroke: 0.7pt + rgb("#b07a20"))
    circ(u, cx, cy, r * 0.82, fill: rgb("#f0b84a"), stroke: 0.4pt + rgb("#c08a28"))
    txt(u, cx, cy - r * 0.2, lab, size: 5pt, fill: rgb("#333333"))
  }
  disc(216, 42, 24, "WE")
  disc(244, 66, 17, "WE")
  disc(228, 78, 11, "WE")
})
