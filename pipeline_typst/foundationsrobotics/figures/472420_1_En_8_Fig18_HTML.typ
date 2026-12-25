// 图 8.18  PID 控制器（k_p、k_i、k_d 三路并行）
// 原图 1358×335
#import "_kit.typ": *
#fig(1358, 335, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr, lines) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr, h.lines)
  let blue = rgb("#2b6fd6")
  let lblue = rgb("#cfe3fb")
  let purple = rgb("#7b4ea3")
  let green = rgb("#3a9a5b")
  let lgreen = rgb("#d6eedd")
  let orange = rgb("#e08a2b")
  let lorange = rgb("#fbe3c4")
  let fs = 10pt
  // 输入 r(t) → 求和点
  arr((0, 168), (112, 168), col: ink, t: 2pt, scale: 0.55)
  txt(30, 140, [$r(t)$], size: 11pt)
  circle(150, 168, 34, fill: white, stroke: st(ink, 1.8pt))
  txt(130, 168, [+], size: 13pt)
  txt(174, 194, [−], size: 13pt)
  // 误差分配：三条支路
  ln((184, 168), (420, 168), stroke: st(ink, 1.8pt))
  ln((236, 168), (236, 48), stroke: st(ink, 1.8pt))
  ln((236, 288), (236, 168), stroke: st(ink, 1.8pt))
  arr((236, 48), (424, 48), col: ink, t: 1.8pt, scale: 0.55)
  arr((236, 288), (424, 288), col: ink, t: 1.8pt, scale: 0.55)
  arr((236, 168), (424, 168), col: ink, t: 1.8pt, scale: 0.55)
  txt(350, 140, [$e(t)$], size: 11pt)
  // P 支路
  rect(430, 6, 676, 92, fill: lblue, stroke: st(blue, 1.8pt), radius: 10pt)
  txt(553, 30, [比例], size: fs, weight: "bold", fill: blue)
  txt(553, 66, [$K_p e(t)$], size: fs)
  // I 支路
  rect(430, 126, 676, 212, fill: lgreen, stroke: st(green, 1.8pt), radius: 10pt)
  txt(553, 150, [积分], size: fs, weight: "bold", fill: green)
  txt(553, 186, [$K_i integral e(t) dif t$], size: fs)
  // D 支路
  rect(430, 246, 676, 332, fill: lorange, stroke: st(orange, 1.8pt), radius: 10pt)
  txt(553, 270, [微分], size: fs, weight: "bold", fill: orange)
  txt(553, 306, [$K_d (dif e(t)) / (dif t)$], size: fs)
  // 三路汇总
  arr((680, 48), (836, 48), col: ink, t: 1.8pt, scale: 0.55)
  ln((836, 48), (836, 288), stroke: st(ink, 1.8pt))
  arr((680, 168), (836, 168), col: ink, t: 1.8pt, scale: 0.55)
  arr((680, 288), (836, 288), col: ink, t: 1.8pt, scale: 0.55)
  circle(836, 168, 34, fill: white, stroke: st(ink, 1.8pt))
  txt(816, 168, [+], size: 13pt)
  txt(860, 150, [+], size: 12pt)
  txt(860, 194, [+], size: 12pt)
  // 输出到对象
  arr((870, 168), (960, 168), col: ink, t: 1.8pt, scale: 0.55)
  txt(914, 140, [$u(t)$], size: 11pt)
  rect(966, 96, 1150, 240, fill: rgb("#eeeeee"), stroke: st(ink, 1.8pt), radius: 6pt)
  lines(1058, 138, ("TurtleBot", "进程"), size: 11pt, anchor: "center")
  arr((1150, 168), (1290, 168), col: ink, t: 2pt, scale: 0.55)
  txt(1298, 168, [$y(t)$], size: 11pt)
})
