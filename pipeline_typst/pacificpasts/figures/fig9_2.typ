// 图 9.2　黑色石锛两视图（原图 455×839，照片矢量示意近似）
// 语义：白底上同一件深灰玄武岩锛的正视（左，长梯形）与侧视（右，弧形）。
#import "_kit_pp.typ": *

#fig(455, 839, wcm: 8.0, h => {
  let (rect, ellipse, circle, pl, ln, curve) = (h.rect, h.ellipse, h.circle, h.pl, h.ln, h.curve)
  rect(0, 0, 455, 839, fill: white)
  let st1 = rgb("#50500f")
  let stone = rgb("#4c4b45")
  let stone-d = rgb("#33322e")
  let stone-l = rgb("#6c6a61")

  // 左：正视
  let a = ((86, 50), (122, 62), (174, 58), (190, 80), (204, 130), (218, 214), (220, 400), (224, 590), (228, 716),
           (206, 732), (150, 734), (90, 724), (72, 706), (68, 420), (74, 190), (80, 90))
  curve(a, fill: stone, stroke: st(stone-d, 1.2pt), close: true)
  curve(((90, 64), (112, 78), (170, 72), (186, 96), (196, 200)), stroke: st(stone-l, 2.5pt))
  pl(((92, 220), (188, 220), (196, 700), (80, 700)), fill: rgb("#57564f"), stroke: none, close: true)
  curve(((84, 232), (190, 230)), stroke: st(stone-d, 1.6pt))
  // 风化小斑
  for (x, y, r) in ((120, 320, 5), (160, 470, 4), (104, 560, 4), (150, 640, 5)) {
    circle(x, y, r, fill: rgb("#8a7a5a"), stroke: none)
  }

  // 右：侧视（背略弓，刃端收尖）
  let b = ((330, 66), (360, 58), (394, 66), (414, 90), (414, 140), (430, 250), (444, 420),
           (444, 520), (436, 640), (432, 740), (414, 786), (390, 790), (366, 760), (356, 660),
           (346, 540), (334, 420), (322, 300), (318, 180), (320, 110))
  curve(b, fill: stone, stroke: st(stone-d, 1.2pt), close: true)
  curve(((338, 80), (356, 70), (384, 78), (404, 104), (406, 240), (424, 500), (420, 700)), stroke: st(stone-l, 2.5pt))
  // 顶部小缺口/圆孔
  circle(408, 98, 8, fill: rgb("#2b2a27"), stroke: none)
  // 中下部小孔/凹痕
  circle(366, 690, 8, fill: rgb("#33322e"), stroke: none)
  // 刃端斜线
  curve(((360, 746), (390, 772), (420, 760)), stroke: st(rgb("#2b2a27"), 1.6pt))
})
