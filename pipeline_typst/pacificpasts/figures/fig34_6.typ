// 图 34.6　石杵四视图（原图 454×680，照片矢量示意近似）
// 语义：白底上石杵（钟形）的端视、正视、侧视与底视，右下比例尺。
#import "_kit_pp.typ": *

#fig(454, 680, wcm: 9.0, h => {
  let (rect, ellipse, pl, ln, txt, curve) = (h.rect, h.ellipse, h.pl, h.ln, h.txt, h.curve)
  rect(0, 0, 454, 680, fill: white)
  let stone = rgb("#7d7663")
  let stone-d = rgb("#5a5445")
  let stone-l = rgb("#a29a82")
  let dark = rgb("#3c382c")

  // 顶部端视（近圆形，中央凹窝）
  ellipse(132, 86, 86, 78, fill: stone, stroke: st(dark, 1.1pt))
  ellipse(126, 92, 52, 46, fill: rgb("#4a4034"), stroke: st(dark, 1pt))
  ellipse(126, 90, 40, 34, fill: rgb("#6a5a44"), stroke: none)
  curve(((62, 64), (104, 26), (166, 24), (206, 58)), stroke: st(stone-l, 2.4pt))
  curve(((66, 128), (118, 152), (176, 146)), stroke: st(dark, 1.6pt))

  // 中左：正视（钟形）
  let a = ((68, 240), (108, 196), (146, 190), (166, 238), (186, 320), (206, 400), (200, 440),
           (158, 462), (104, 458), (56, 432), (50, 392), (66, 310))
  curve(a, fill: stone, stroke: st(dark, 1.1pt), close: true)
  // 石材斑驳
  for (x, y, rx, ry) in ((110, 250, 20, 26), (150, 330, 22, 30), (88, 380, 24, 28), (160, 420, 26, 18)) {
    ellipse(x, y, rx, ry, fill: stone-l, stroke: st(stone-d, 0.5pt))
  }
  curve(((78, 260), (100, 220), (140, 214)), stroke: st(stone-l, 2pt))
  curve(((70, 430), (120, 452), (168, 448)), stroke: st(dark, 1.8pt))

  // 中右：侧视
  let b = ((254, 246), (292, 198), (330, 192), (352, 244), (374, 330), (396, 404), (390, 444),
           (346, 462), (292, 458), (246, 432), (242, 392), (254, 320))
  curve(b, fill: stone, stroke: st(dark, 1.1pt), close: true)
  for (x, y, rx, ry) in ((300, 260, 18, 28), (336, 340, 22, 30), (282, 390, 24, 26), (350, 422, 24, 16)) {
    ellipse(x, y, rx, ry, fill: stone-l, stroke: st(stone-d, 0.5pt))
  }
  curve(((268, 260), (308, 212)), stroke: st(stone-l, 2pt))

  // 左下：底视（近圆，带缺口）
  let base = (
    (48, 560), (66, 522), (114, 502), (166, 512), (194, 546), (202, 590),
    (184, 630), (146, 650), (112, 642), (108, 610), (92, 600), (66, 602), (52, 584),
  )
  curve(base, fill: stone, stroke: st(dark, 1.1pt), close: true)
  ellipse(128, 574, 56, 42, fill: stone-l, stroke: st(stone-d, 0.5pt))
  curve(((70, 540), (116, 516), (168, 526)), stroke: st(stone-l, 2pt))

  // 比例尺
  for i in range(0, 5) {
    rect(250 + i * 34, 634, 250 + (i + 1) * 34, 646,
         fill: if calc.rem(i, 2) == 0 { rgb("#141414") } else { white }, stroke: st(rgb("#141414"), 0.5pt))
  }
})
