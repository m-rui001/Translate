// 图 11.29 各种铁氧体磁环/磁珠实物（矢量示意近似照片）与剖分/穿线示意
#import "./_kit.typ": *
#fig(659, 223, 13.0, u => {
  let g1 = rgb("#8a8a8a")
  let g2 = rgb("#d4d4d4")
  let dark = rgb("#4a4a4a")
  // 左侧散落的小磁珠（深灰色小方块）
  let pos = ((56, 78), (78, 72), (100, 84), (124, 76), (146, 80), (60, 104), (84, 108), (110, 102), (132, 112), (154, 104), (172, 92))
  for p in pos {
    let x = p.at(0)
    let y = p.at(1)
    pl(u, ((x, y), (x + 14, y - 4), (x + 22, y + 4), (x + 8, y + 9)), close: true, fill: rgb("#6e6e6e"), stroke: 0.4pt + ink)
    ln(u, (x, y), (x + 8, y + 9), stroke: 0.4pt + rgb("#333333"))
  }
  // 中间偏右：一对剖分磁芯（银灰色半环）
  // 左半
  pl(u, ((252, 86), (268, 68), (296, 66), (300, 82), (280, 96), (256, 102)), close: true, fill: g2, stroke: 0.5pt + g1)
  pl(u, ((298, 72), (326, 76), (334, 94), (318, 102), (300, 92)), close: true, fill: rgb("#bcbcbc"), stroke: 0.5pt + g1)
  // 右半（带绕线）
  pl(u, ((360, 72), (390, 62), (416, 74), (410, 94), (380, 100), (360, 88)), close: true, fill: g2, stroke: 0.5pt + g1)
  // 绕线线圈
  for i in range(0, 14) {
    let x = 392 + i * 5.5
    curve(u, ((x, 68), (x + 4, 60), (x + 8, 70), (x + 8, 92)), stroke: 0.5pt + g1)
    curve(u, ((x, 86), (x + 4, 94), (x + 8, 86)), stroke: 0.5pt + g1)
  }
  // 下方：剖分磁芯示意（灰线）
  for i in range(0, 5) {
    ln(u, (258, 120 + i * 8), (300, 120 + i * 8), stroke: 0.6pt + rgb("#9a9a9a"))
    ln(u, (258, 120 + i * 8), (258, 128 + i * 8), stroke: 0.6pt + rgb("#9a9a9a"))
  }
  // 蓝红箭头指示线
  for i in range(0, 3) {
    arr(u, (230, 160 + i * 12), (300, 160 + i * 12), col: rgb("#2f6fa8"), t: 0.6pt, scale: 0.35)
  }
  // 右侧线图（带红蓝点）
  ln(u, (356, 156), (444, 156), stroke: 0.6pt + g1)
  ln(u, (444, 156), (462, 146), stroke: 0.6pt + g1)
  ln(u, (444, 156), (462, 166), stroke: 0.6pt + g1)
  for i in range(0, 10) {
    let x = 400 + i * 9
    circ(u, x, 156, 1.6, fill: if calc.even(i) { rgb("#c0392b") } else { rgb("#2f6fa8") })
  }
  for i in range(0, 9) {
    let x = 404 + i * 9
    circ(u, x, 144, 1.5, fill: rgb("#c0392b"))
    circ(u, x, 168, 1.5, fill: rgb("#2f6fa8"))
  }
  // 底部磁芯断面（灰色）与线圈（灰色）
  for i in range(0, 6) {
    rect(u, 392 + i * 8, 190 + calc.rem(i, 2) * 4, 400 + i * 8, 204 + calc.rem(i, 2) * 4, fill: rgb("#9a9a9a"), stroke: none)
  }
})
