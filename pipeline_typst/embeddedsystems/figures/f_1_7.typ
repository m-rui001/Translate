// 图 1.7 本书主题在课程体系中的定位
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 468 / 1025, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1025, 468, wcm: 14)
  bg()
  let fc = rgb("#f2f2f2")
  let sc = rgb("#444444")

  // 顶部基础课程小框
  let top = (
    (28, 24, 108, 58, "pro-\ngramming"),
    (132, 24, 212, 58, "algorithms"),
    (238, 24, 340, 58, "computer\norganization"),
    (366, 24, 470, 58, "OS &\nnetworks"),
    (496, 24, 598, 58, "math\neducation"),
    (624, 24, 760, 58, "EE funda-\nmentals"),
  )
  for b in top {
    rect(b.at(0), b.at(1), b.at(2), b.at(3), fill: white, stroke: sc, lw: 0.5)
    txt((b.at(0) + b.at(2)) / 2, (b.at(1) + b.at(3)) / 2, b.at(4), px: 13)
  }

  // 左右标注
  txt(28, 92, [courses for minor], px: 13, anchor: "west")
  txt(28, 168, [undergraduates], px: 13, anchor: "west")
  txt(28, 196, [graduates], px: 13, anchor: "west")

  // 中部核心虚线框
  rect(255, 148, 735, 222, fill: rgb("#fafafa"), stroke: sc, lw: 0.8, dash: (4pt, 2pt))
  txt(495, 184, [embedded system fundamentals of cyber-physical and IoT systems], px: 16)

  // 右侧实验/项目/论文小框
  let right = (
    (872, 116, 948, 148, "lab"),
    (872, 164, 948, 196, "project"),
    (872, 212, 948, 244, "thesis"),
  )
  for b in right {
    rect(b.at(0), b.at(1), b.at(2), b.at(3), fill: white, stroke: sc, lw: 0.5)
    txt((b.at(0) + b.at(2)) / 2, (b.at(1) + b.at(3)) / 2, b.at(4), px: 14)
  }
  arr(825, 180, 870, 180, lw: 0.6, dash: (3pt, 2pt))
  arr(255, 185, 220, 185, lw: 0.6, dash: (3pt, 2pt))

  // 由顶部基础课指向核心框的细箭头
  for x in (68, 172, 290, 418, 546, 690) {
    arr(x, 60, x, 146, lw: 0.5, dash: (3pt, 2pt), scale: 0.35)
  }

  // 底部专业方向框
  let bot = (
    (18, 300, 118, 336, "control\nsystems"),
    (132, 300, 252, 336, "digital signal\nprocessing"),
    (266, 300, 366, 336, "machine\nvision"),
    (380, 300, 486, 336, "real-time\nsystems"),
    (500, 300, 588, 336, "robotics"),
    (602, 300, 720, 336, "appli-\ncations"),
    (734, 300, 828, 336, "middle-\nware"),
  )
  for b in bot {
    rect(b.at(0), b.at(1), b.at(2), b.at(3), fill: white, stroke: sc, lw: 0.5)
    txt((b.at(0) + b.at(2)) / 2, (b.at(1) + b.at(3)) / 2, b.at(4), px: 13)
  }
  txt(850, 318, [...], px: 18)
  for x in (68, 192, 316, 433, 544, 661, 781) {
    arr(x, 224, x, 298, lw: 0.5, dash: (3pt, 2pt), scale: 0.35)
  }
})
