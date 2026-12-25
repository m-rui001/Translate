// 图 9.3　灰黑色石锛两视图（原图 454×573，照片矢量示意近似）
// 语义：白底上同一件石锛的正视（左）与侧视（右，顶部有凹口）。
#import "_kit_pp.typ": *

#fig(454, 573, wcm: 8.0, h => {
  let (rect, ellipse, circle, pl, ln, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.curve)
  rect(0, 0, 454, 573, fill: white)
  let stone = rgb("#6a675e")
  let stone-d = rgb("#49463f")
  let stone-l = rgb("#8b8779")

  // 左：正视
  let a = ((86, 50), (150, 44), (194, 58), (208, 110), (214, 250), (222, 420), (230, 510),
           (208, 528), (150, 534), (96, 520), (74, 496), (76, 300), (82, 120))
  curve(a, fill: stone, stroke: st(stone-d, 1.2pt), close: true)
  curve(((92, 66), (150, 56), (190, 70), (198, 190)), stroke: st(stone-l, 2.5pt))
  pl(((98, 172), (204, 168), (216, 490), (86, 500)), fill: rgb("#777468"), stroke: none, close: true)
  curve(((94, 176), (206, 172)), stroke: st(stone-d, 1.6pt))
  // 风化斑
  for (x, y, r) in ((120, 250, 5), (170, 360, 4), (110, 430, 4)) {
    circle(x, y, r, fill: rgb("#9c8a66"), stroke: none)
  }
  // 底部暗缘
  curve(((84, 508), (150, 526), (216, 506)), stroke: st(rgb("#33312c"), 2pt))

  // 右：侧视（背弧，刃端收尖，顶部凹口）
  let b = ((320, 62), (366, 52), (404, 58), (422, 92), (414, 170), (430, 310), (444, 420),
           (428, 470), (400, 500), (380, 524), (360, 520), (350, 430), (336, 300), (320, 180))
  curve(b, fill: stone, stroke: st(stone-d, 1.2pt), close: true)
  curve(((330, 78), (370, 66), (402, 74), (412, 110), (406, 220), (426, 420)), stroke: st(stone-l, 2.5pt))
  // 顶部凹口/缺口
  curve(((404, 62), (410, 80), (416, 62)), stroke: st(rgb("#2f2d29"), 2pt))
  // 侧刃斜面
  curve(((360, 500), (392, 488), (424, 452)), stroke: st(rgb("#3b3933"), 1.8pt))
})
