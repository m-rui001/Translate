#import "../_vec_common.typ": *
// 细胞体二值掩膜（白色前景、黑色背景）：大团块组织区域
#fig(362, 522, 7 / 362, P => {
  draw.rect(P(0, 0), P(362, 522), fill: black, stroke: none)
  let white = rgb("#ffffff")
  // 上部大细胞团（由多个圆并成的不规则区域）
  let big = ((75, 30, 22), (120, 70, 26), (70, 90, 24), (145, 115, 26), (95, 130, 28), (60, 150, 24),
    (130, 165, 26), (100, 190, 24), (150, 200, 22), (75, 220, 22), (40, 250, 20), (160, 240, 18), (110, 255, 18))
  for (x, y, r) in big { draw.circle(P(x, y), radius: r * 1pt, fill: white, stroke: none) }
  // 右下孤立的细胞团
  for (x, y, r) in ((300, 60, 20), (320, 120, 22), (295, 165, 20), (330, 200, 18), (295, 215, 16), (300, 260, 16)) {
    draw.circle(P(x, y), radius: r * 1pt, fill: white, stroke: none)
  }
  // 下部小团块
  for (x, y, r) in ((60, 300, 18), (95, 320, 16), (50, 335, 15), (110, 345, 14), (65, 360, 13), (100, 400, 15), (130, 420, 14), (80, 440, 12)) {
    draw.circle(P(x, y), radius: r * 1pt, fill: white, stroke: none)
  }
  draw.circle(P(250, 400), radius: 18pt, fill: white, stroke: none)
  draw.circle(P(190, 390), radius: 20pt, fill: white, stroke: none)
  draw.circle(P(230, 360), radius: 14pt, fill: white, stroke: none)
})
