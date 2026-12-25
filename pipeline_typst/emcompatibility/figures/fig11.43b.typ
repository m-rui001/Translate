// 图 11.43b TVS 二极管电路符号：(左) 单向 TVS；(右) 双向 TVS
#import "./_kit.typ": *
#fig(251, 32, 9.0, u => {
  let y = 16.0
  let gc = rgb("#777777")
  let t = 1.0pt
  // ---------- 左：单向 ----------
  ln(u, (14, y), (60, y), stroke: t + gc)
  // 三角形
  pl(u, ((60, y - 11), (60, y + 11), (82, y)), close: true, fill: white, stroke: t + gc)
  // 阴极竖线 + Z 形（TVS 特征）
  ln(u, (82, y - 11), (82, y + 11), stroke: t + gc)
  ln(u, (82, y - 11), (90, y - 11), stroke: t + gc)
  ln(u, (90, y - 11), (90, y - 5), stroke: t + gc)
  ln(u, (82, y + 11), (82, y + 11), stroke: t + gc)
  ln(u, (60, y), (50, y), stroke: t + gc)
  ln(u, (82, y), (124, y), stroke: t + gc)
  // ---------- 右：双向 ----------
  ln(u, (140, y), (162, y), stroke: t + gc)
  // 两个背对三角形
  pl(u, ((162, y - 11), (162, y + 11), (184, y)), close: true, fill: white, stroke: t + gc)
  pl(u, ((212, y - 11), (212, y + 11), (190, y)), close: true, fill: white, stroke: t + gc)
  // 中间 Z 形
  ln(u, (184, y - 11), (184, y + 11), stroke: t + gc)
  ln(u, (184, y - 11), (192, y - 11), stroke: t + gc)
  ln(u, (184, y + 11), (176, y + 11), stroke: t + gc)
  ln(u, (212, y), (232, y), stroke: t + gc)
})
