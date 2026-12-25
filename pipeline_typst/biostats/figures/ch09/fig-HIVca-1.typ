#import "../_vec_common.typ": *
// HIV 突变数据对应分析：Dim1 vs Dim2，紫色样本标签群
#fig(720, 480, 11 / 720, P => {
  draw.rect(P(100, 30), P(670, 370), fill: white, stroke: (paint: black, thickness: 0.9pt))
  draw.line(P(380, 60), P(380, 345), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  draw.line(P(120, 220), P(660, 220), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  let purple = rgb("#8a2be2")
  // 主要样本点云（集中在原点左下方）
  for k in range(190) {
    let x = 300 + 75 * calc.sin(k * 0.71) * calc.sin(k * 0.11) + 55 * calc.cos(k * 0.37)
    let y = 190 - 35 * calc.sin(k * 0.53) - 25 * calc.cos(k * 0.23)
    draw.circle(P(x, y), radius: 2.0pt, fill: purple, stroke: none)
  }
  // 少量离群点
  for (x, y) in ((160, 235), (500, 105), (540, 130), (250, 100), (420, 270)) {
    draw.circle(P(x, y), radius: 2.0pt, fill: purple, stroke: none)
  }
  // 标签（重叠的小号字，选取可辨识的编号）
  let labs = (("68G", 175, 210), ("190S", 245, 85), ("227L", 445, 90), ("17B", 465, 120),
    ("18C", 370, 100), ("19D", 270, 125), ("21F", 310, 105), ("22F", 305, 140),
    ("23A", 280, 160), ("24L", 400, 170), ("33E", 440, 135), ("35D", 430, 200),
    ("10J", 240, 155), ("14N", 360, 185), ("15S", 370, 215), ("178V", 240, 285),
    ("215I", 295, 250), ("211M", 195, 255))
  for (s, x, y) in labs { t(P, x, y, s, size: 8pt, fill: purple) }
  t(P, 385, 400, [Dim1 (20.2%)], size: 9pt, anchor: "center")
  t(P, 45, 200, [Dim2 (12.2%)], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((140, [-0.5]), (258, [0.0]), (378, [0.5]), (500, [1.0]), (620, [1.5])) {
    t(P, x, 380, s, size: 8pt, anchor: "center")
  }
  for (y, s) in ((65, [1.0]), (125, [0.5]), (215, [0.0]), (315, [-0.5])) {
    t(P, 90, y, s, size: 8pt, anchor: "end")
  }
})
