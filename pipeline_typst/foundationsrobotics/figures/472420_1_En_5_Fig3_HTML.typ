// 图 5.3  ROS Core：连接各节点话题与服务的“图书管理员”
// 原图 886×509
#import "_kit.typ": *
#fig(886, 509, wcm: 13, h => {
  let (P, rect, circle, ellipse, txt, arr, curve, pl) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.arr, h.curve, h.pl)
  let blue = rgb("#1a3f9e")
  let green = rgb("#3d9a4f")
  let red = rgb("#e02b2b")
  let fs = 12.5pt
  // ROS Core
  rect(379, 2, 511, 96, fill: white, stroke: st(blue, 2pt))
  txt(445, 35, [ROS], size: fs)
  txt(445, 68, [核心], size: fs)
  // Node 1 / Node 2
  ellipse(86, 370, 76, 132, fill: white, stroke: st(red, 2.5pt))
  ellipse(798, 370, 76, 132, fill: white, stroke: st(red, 2.5pt))
  txt(86, 370, [节点 1], size: fs)
  txt(798, 370, [节点 2], size: fs)
  // Topic / Service 虚线框
  rect(378, 246, 506, 336, fill: white, stroke: st(green, 2pt, dash: "dashed"))
  txt(442, 291, [话题], size: fs)
  rect(378, 384, 506, 462, fill: white, stroke: st(green, 2pt, dash: "dashed"))
  txt(442, 423, [服务], size: fs)
  // 顶部弧形箭头（Advertising / Subscribing）
  curve(((132, 240), (160, 170), (240, 110), (348, 64)), stroke: st(ink, 1.3pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  curve(((752, 240), (724, 170), (644, 110), (536, 64)), stroke: st(ink, 1.3pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(72, 116, [发布], size: fs)
  txt(790, 116, [订阅], size: fs)
  // Publishing / Callback
  arr((170, 298), (374, 298), col: ink, t: 1.4pt, scale: 0.5)
  txt(262, 272, [发布], size: fs)
  arr((510, 298), (734, 298), col: ink, t: 1.4pt, scale: 0.5)
  txt(644, 272, [回调], size: fs)
  // Request（Node1 → Node2）
  arr((166, 378), (732, 378), col: ink, t: 1.4pt, scale: 0.5)
  txt(622, 408, [请求], size: fs)
  // Response（Service ← 右端？原图长线自右向左）
  arr((734, 478), (160, 478), col: ink, t: 1.4pt, scale: 0.5)
  txt(264, 452, [响应], size: fs)
})
