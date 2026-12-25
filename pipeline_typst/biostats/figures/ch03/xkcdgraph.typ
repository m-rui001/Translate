// 图 3.34 —— xkcd 风格示意图：走回家路上情绪随位置的变化（原图 458×307）
// 三条曲线（蓝=fear、灰=forward speed、红=embarrassment）沿 YARD→STEPS→DOOR→INSIDE 展开。
#import "/figures/_vec_common.typ": *
#let W = 458
#let H = 307
#let u = 9 / W

#fig(W, H, u, P => {
  // 外框
  box(P, 8, 8, 450, 299, fill: white, paint: black, sw: 2pt)
  // 路面基线
  seg(P, 24, 238, 436, 238, paint: black, sw: 1.4pt)
  // 左上角标题方框
  box(P, 38, 24, 144, 86, fill: white, paint: black, sw: 1.2pt)
  t(P, 46, 42, "WALKING BACK TO MY", size: 7pt, anchor: "start", weight: "bold")
  t(P, 46, 58, "FRONT DOOR AT NIGHT:", size: 7pt, anchor: "start", weight: "bold")
  seg(P, 46, 66, 136, 66, paint: black, sw: 1pt)
  // x 轴分区与箭头
  seg(P, 40, 258, 128, 258, paint: black, sw: 1.4pt)
  head(P, 40, 258, -1, 0, size: 9)
  seg(P, 300, 258, 424, 258, paint: black, sw: 1.4pt)
  head(P, 424, 258, 1, 0, size: 9)
  t(P, 192, 262, "YARD", size: 8pt, anchor: "center")
  t(P, 286, 260, "STEPS", size: 7.4pt, anchor: "center")
  t(P, 334, 260, "DOOR", size: 7.4pt, anchor: "center")
  t(P, 394, 262, "INSIDE", size: 8pt, anchor: "center")
  seg(P, 160, 258, 196, 258, paint: black, sw: 1.4pt)
  seg(P, 222, 258, 270, 258, paint: black, sw: 1.4pt)
  seg(P, 304, 258, 318, 258, paint: black, sw: 1.4pt)
  seg(P, 350, 258, 370, 258, paint: black, sw: 1.4pt)
  // 三条曲线：路径点（屏幕坐标）
  // 蓝色 fear：缓慢抬升后在 STEPS 达到峰值，DOOR 处下降
  let blue = ((40, 222), (80, 212), (120, 204), (155, 198), (185, 190), (212, 150), (230, 96), (244, 78), (258, 110), (275, 160), (292, 196), (315, 212), (360, 216), (430, 218))
  ln(P, blue, paint: rgb("#2E7FD0"), sw: 2.2pt)
  // 灰色 forward speed：在 STEPS 稍后略微隆起
  let grey = ((40, 206), (90, 204), (140, 204), (180, 200), (215, 188), (240, 150), (258, 92), (272, 80), (290, 120), (310, 170), (335, 200), (375, 212), (430, 214))
  ln(P, grey, paint: rgb("#9A9A9A"), sw: 2.2pt)
  // 红色 embarrassment：门附近陡升到最高，随后缓慢下降
  let red = ((40, 232), (100, 230), (160, 228), (215, 224), (255, 214), (285, 190), (305, 140), (318, 78), (330, 44), (346, 36), (370, 40), (400, 52), (430, 62))
  ln(P, red, paint: rgb("#D9482F"), sw: 2.2pt)
  // 注释文字与指示线
  t(P, 62, 104, "FEAR", size: 8pt, anchor: "start")
  t(P, 62, 116, "THAT THERE'S", size: 7pt, anchor: "start")
  t(P, 62, 128, "SOMETHING", size: 7pt, anchor: "start")
  t(P, 62, 140, "BEHIND ME", size: 7pt, anchor: "start")
  seg(P, 120, 146, 158, 186, paint: black, sw: 1pt)
  t(P, 165, 160, "FORWARD", size: 7pt, anchor: "start")
  t(P, 165, 172, "SPEED", size: 7pt, anchor: "start")
  seg(P, 190, 178, 212, 192, paint: black, sw: 1pt)
  t(P, 344, 156, "EMBARASSMENT", size: 7.4pt, anchor: "start")
  seg(P, 340, 150, 322, 118, paint: black, sw: 1pt)
}, size: 8pt, font: ("Comic Sans MS", "Noto Sans SC"))
