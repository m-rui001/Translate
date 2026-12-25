// 图 8.17  典型的闭环反馈控制器（输入—误差—控制器—执行器—输出—传感器—反馈）
// 原图 1063×434
#import "_kit.typ": *
#fig(1063, 434, wcm: 13, h => {
  let (P, rect, circle, txt, ln, pl, arr, lines) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr, h.lines)
  let bblue = rgb("#2f6db5")
  let dblue = rgb("#1f5fa8")
  let tblue = rgb("#2f6db5")
  let grayb = rgb("#b8b8b8")
  let arrow = rgb("#2f6db5")
  // 顶部说明文字
  txt(8, 28, [输入], size: 15pt, anchor: "west", fill: tblue)
  txt(8, 68, [目标位姿], size: 13pt, anchor: "west", fill: tblue)
  txt(898, 28, [输出], size: 15pt, anchor: "west", fill: tblue)
  txt(898, 68, [当前位姿], size: 13pt, anchor: "west", fill: tblue)
  // 反馈说明文字
  txt(300, 348, [反馈], size: 15pt, fill: tblue)
  txt(300, 386, [行驶距离], size: 12pt, fill: tblue)
  // 输入箭头
  arr((38, 104), (152, 104), col: arrow, t: 2.6pt, scale: 0.55)
  txt(172, 82, [+], size: 13pt, fill: tblue)
  // 求和点（蓝色实心圆 + 灰环）
  circle(192, 104, 26, fill: arrow, stroke: st(grayb, 4pt))
  txt(180, 128, [−], size: 12pt, fill: tblue)
  // Error 箭头
  arr((226, 104), (348, 104), col: arrow, t: 2.6pt, scale: 0.55)
  txt(246, 74, [误差], size: 12pt, fill: tblue, anchor: "west")
  // Controller 框
  rect(352, 70, 512, 138, fill: dblue, stroke: st(grayb, 2.6pt))
  txt(432, 104, [控制器], size: 14pt, fill: white)
  // Motor Command 箭头
  arr((514, 104), (692, 104), col: arrow, t: 2.6pt, scale: 0.55)
  lines(558, 26, ("电机", "指令"), size: 12pt, anchor: "west")
  // Actuators 框
  rect(696, 70, 860, 138, fill: dblue, stroke: st(grayb, 2.6pt))
  txt(778, 104, [执行器], size: 14pt, fill: white)
  // 输出箭头
  arr((862, 104), (976, 104), col: arrow, t: 2.6pt, scale: 0.55)
  // 反馈支路
  ln((930, 104), (930, 300), stroke: st(arrow, 2.6pt))
  arr((930, 300), (696, 300), col: arrow, t: 2.6pt, scale: 0.55)
  // Sensors 框
  rect(696, 268, 860, 328, fill: dblue, stroke: st(grayb, 2.6pt))
  txt(778, 298, [传感器], size: 14pt, fill: white)
  // 反馈回到求和点
  arr((696, 300), (192, 300), col: arrow, t: 2.6pt, scale: 0.55)
  ln((192, 300), (192, 132), stroke: st(arrow, 2.6pt))
  arr((192, 212), (192, 132), col: arrow, t: 2.6pt, scale: 0.55)
})
