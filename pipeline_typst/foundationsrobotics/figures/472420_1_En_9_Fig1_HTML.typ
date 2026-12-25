// 图 9.1  移动机器人系统高层概览：感知（Sense）—思考（Think）—行动（Act）
// 原图 1356×890（下方照片以矢量示意近似）
#import "_kit.typ": *
#fig(1356, 890, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr, curve) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr, h.curve)
  let blue = rgb("#4278c4")
  let lblue = rgb("#94a9bf")
  let dark = rgb("#1a1a1a")
  let ar = rgb("#4278c4")
  let fs = 9pt
  // 顶部三大标题
  txt(46, 22, [感知], size: 16pt, anchor: "west", fill: dark)
  txt(648, 22, [思考], size: 16pt, anchor: "west", fill: dark)
  txt(1282, 22, [行动], size: 16pt, anchor: "west", fill: dark)
  // 虚线圆角大框（Think）
  draw-rounded(h, 148, 36, 1190, 520, radius: 70, stroke: st(blue, 2.4pt, dash: "dashed"))
  // Sense / Act 竖框
  draw-rounded(h, 2, 66, 120, 438, radius: 14, fill: lblue, stroke: st(lblue, 1pt))
  txt(61, 268, [传感器], size: 9pt, fill: white)
  draw-rounded(h, 1240, 52, 1354, 436, radius: 14, fill: lblue, stroke: st(lblue, 1pt))
  txt(1297, 240, [执行器], size: 8.5pt, fill: white)
  // 内部蓝色模块
  let box(x0, y0, x1, y1, label, size: 9pt) = {
    draw-rounded(h, x0, y0, x1, y1, radius: 16, fill: blue, stroke: st(blue, 1pt))
    let rows = if label.contains("\n") { label.split("\n") } else { (label,) }
    let yy = (y0 + y1) / 2 - (rows.len() - 1) * 11
    for (i, r) in rows.enumerate() {
      txt((x0 + x1) / 2, yy + i * 22, r, size: size, fill: white)
    }
  }
  box(206, 130, 384, 206, "Vehicle\nModel")
  box(206, 252, 388, 328, "Observation\nModel")
  box(686, 58, 878, 132, "Feedback")
  box(682, 208, 864, 288, "Path Planning")
  box(930, 208, 1172, 288, "Robot Control")
  box(682, 364, 878, 442, "Obstacle\nAvoidance")
  // State Estimate 圆
  circle(548, 218, 86, fill: blue, stroke: st(blue, 1pt))
  txt(548, 198, [状态], size: 10pt, fill: white)
  txt(548, 224, [估计], size: 10pt, fill: white)
  // 连接箭头
  let a = (col: ar, t: 2pt, scale: 0.5)
  arr((120, 132), (204, 166), ..a)
  arr((120, 290), (204, 290), ..a)
  arr((384, 132), (428, 132), ..a)
  ln((428, 132), (428, 192), stroke: st(ar, 2pt))
  arr((428, 192), (486, 214), ..a)
  arr((388, 290), (430, 290), ..a)
  ln((430, 290), (430, 318), stroke: st(ar, 2pt))
  arr((430, 318), (486, 244), ..a)
  arr((120, 132), (686, 96), ..a)
  arr((634, 218), (680, 240), ..a)
  arr((864, 248), (928, 248), ..a)
  arr((878, 96), (1050, 96), ..a)
  ln((1050, 96), (1050, 190), stroke: st(ar, 2pt))
  arr((1050, 190), (1050, 206), ..a)
  arr((120, 368), (680, 394), ..a)
  arr((780, 362), (780, 292), ..a)
  arr((1172, 248), (1238, 248), ..a)
  // 底部括号与分组标注
  txt(410, 480, [定位与建图], size: 9pt)
  txt(894, 480, [规划与控制], size: 9pt)
  // 底部机器人示意（原图为照片）
  // 背景墙
  rect(510, 550, 830, 890, fill: rgb("#d9cfc4"), stroke: st(rgb("#bbb3a8"), 1pt))
  // 移动底座（黄黑配色）
  draw-rounded(h, 536, 770, 806, 862, radius: 10, fill: rgb("#e8b52a"), stroke: st(ink, 1.5pt))
  rect(536, 806, 806, 850, fill: rgb("#222222"), stroke: none)
  // 机械臂
  ln((664, 770), (660, 660), stroke: st(rgb("#eff0f1"), 34pt))
  ln((660, 660), (684, 620), stroke: st(rgb("#eff0f1"), 30pt))
  circle(686, 618, 18, fill: rgb("#e9eaec"), stroke: st(rgb("#c8c8c8"), 1pt))
  rect(660, 676, 700, 704, fill: rgb("#2f4f9e"), stroke: none)
  // 底部左右反馈线
  arr((60, 440), (60, 720), ..a)
  ln((60, 720), (510, 720), stroke: st(ar, 2pt))
  arr((830, 720), (1298, 720), ..a)
  ln((1298, 720), (1298, 438), stroke: st(ar, 2pt))
})
