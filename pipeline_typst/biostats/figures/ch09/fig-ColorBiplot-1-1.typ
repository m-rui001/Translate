#import "../_vec_common.typ": *
// 颜色词对应分析双标图：单词标签按颜色分类放置
#fig(720, 800, 10.5 / 720, P => {
  draw.rect(P(70, 60), P(620, 700), fill: white, stroke: (paint: black, thickness: 1pt))
  // 虚线零轴
  draw.line(P(305, 60), P(305, 700), stroke: (paint: black, thickness: 0.7pt, dash: "dotted"))
  draw.line(P(70, 410), P(620, 410), stroke: (paint: black, thickness: 0.7pt, dash: "dotted"))
  // 标签块：txt 文本，fill 底色，w 近似宽
  let lab(x, y, s, bg, tc: black, w: 70) = {
    draw.rect(P(x - w / 2, y - 15), P(x + w / 2, y + 15), fill: bg, stroke: none)
    t(P, x, y, s, size: 12pt, anchor: "center", fill: tc)
  }
  lab(200, 555, [dil], rgb("#f0e68c"))
  lab(255, 600, [virtuous], rgb("#f0e68c"), w: 100)
  lab(255, 525, [perplexed], rgb("#f0e68c"), w: 110)
  lab(300, 490, [white], rgb("#111111"), tc: white, w: 85)
  lab(255, 430, [clever], rgb("#f0e68c"), w: 80)
  lab(240, 455, [confused], rgb("#f0e68c"), w: 92)
  lab(270, 415, [lively], rgb("#f0e68c"), w: 82)
  lab(340, 400, [green], rgb("#1f6f3f"), tc: white, w: 85)
  lab(365, 435, [hot], rgb("#f0e68c"), w: 62)
  lab(460, 455, [dull], rgb("#111111"), tc: white, w: 72)
  lab(190, 390, [grey], rgb("#444444"), tc: white, w: 82)
  lab(330, 510-70, [orange], rgb("#111111"), tc: white, w: 96)
  lab(320, 365, [juicy], rgb("#f0e68c"), w: 72)
  lab(305, 330, [purple], rgb("#4b1e6b"), tc: white, w: 100)
  // 坐标轴刻度
  for (x, s) in ((130, [-1.0]), (240, [-0.5]), (350, [0.0]), (470, [0.5])) {
    t(P, x, 728, s, size: 9pt, anchor: "center")
  }
  for (y, s) in ((95, [1.0]), (245, [0.5]), (410, [0.0]), (560, [-0.5])) {
    t(P, 62, y, s, size: 9pt, anchor: "end", rot: -90deg)
  }
  t(P, 345, 775, [CA1], size: 10pt, anchor: "center")
  t(P, 30, 390, [CA2], size: 10pt, anchor: "center", rot: -90deg)
})
