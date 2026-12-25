// 图 5.2 仿真结果（原图 887×894 px，LaTeX 风格上中下三幅子图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 894 / 887) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 887
#let PH = 894
#let u = 13 / PW
#let P(x, y) = (x * u, -y * u)
#let c-blue = rgb("#2c3fa0")
#let c-green = rgb("#1f7a2a")
#let c-red = rgb("#e02018")
#let ink = rgb("#111111")
#let d-dot = (array: (1.2pt, 2.6pt))
#let d-dash = (array: (5pt, 4pt))

#let path(pts, color, thick: 1.15pt, dash: none) = {
  let xy = ()
  for p in pts { xy.push(P(p.at(0), p.at(1))) }
  let st = if dash == none { (paint: color, thickness: thick, cap: "round", join: "round") } else { (paint: color, thickness: thick, cap: "round", join: "round", dash: dash) }
  draw.line(..xy, stroke: st)
}
#let frame(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 0.9pt + ink)
#let yticks(x0, pairs) = {
  for (py, lab) in pairs {
    draw.line(P(x0, py), P(x0 + 10, py), stroke: 0.9pt + ink)
    draw.content(P(x0 - 8, py), text(size: 11pt, lab), anchor: "east")
  }
}
#let xticks(y1, pairs) = {
  for (px, lab) in pairs {
    draw.line(P(px, y1), P(px, y1 - 10), stroke: 0.9pt + ink)
    draw.content(P(px, y1 + 14), text(size: 11pt, lab), anchor: "north")
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 82
  let x1 = 880
  let xts = ((82, [0]), (196, [1]), (310, [2]), (424, [3]), (538, [4]), (652, [5]), (767, [6]), (880, [7]))

  // ============ (a) 状态变量 x1,x2,x3 ============
  frame(x0, 12, x1, 199)
  yticks(x0, ((12, [10]), (74.3, [0]), (136.7, [-10]), (199, [-20])))
  xticks(199, xts)
  // x2（绿点线）
  path(((82, 140), (94, 137), (154, 126), (206, 113), (256, 101), (328, 88), (400, 80), (500, 77), (574, 76), (700, 74), (880, 74)), c-green, dash: d-dot)
  // x3（红虚线）
  path(((82, 60), (88, 60), (154, 48), (214, 45), (274, 50), (388, 66), (460, 71), (580, 74), (862, 74), (880, 74)), c-red, dash: d-dash)
  // x1（蓝实线）
  path(((82, 53), (90, 53), (170, 56), (334, 68), (442, 72), (594, 74), (880, 74)), c-blue)
  // 图例
  draw.rect(P(754, 122), P(873, 180), stroke: 0.8pt + ink, fill: white)
  draw.line(P(762, 133), P(806, 133), stroke: (paint: c-blue, thickness: 1.15pt))
  draw.content(P(814, 133), text(size: 11pt)[$x_1$], anchor: "west")
  draw.line(..(P(762, 152), P(806, 152)), stroke: (paint: c-green, thickness: 1.15pt, dash: d-dot))
  draw.content(P(814, 152), text(size: 11pt)[$x_2$], anchor: "west")
  draw.line(..(P(762, 170), P(806, 170)), stroke: (paint: c-red, thickness: 1.15pt, dash: d-dash))
  draw.content(P(814, 170), text(size: 11pt)[$x_3$], anchor: "west")
  draw.content(P(480, 245), text(size: 11pt)[$t$], anchor: "center")
  draw.content(P(480, 287), text(size: 12.5pt)[(a) 状态变量 $x_1$、$x_2$ 与 $x_3$], anchor: "center")
  draw.content(P(42, 105), text(size: 11pt, rotate(-90deg, reflow: true)[$x$]), anchor: "center")

  // ============ (b) 估计值 \hat θ 与参数 θ ============
  frame(x0, 306, x1, 493)
  yticks(x0, ((306, [1.5]), (399.5, [1]), (493, [0.5])))
  xticks(493, xts)
  // θ（绿虚线）
  path(((82, 438), (878, 438)), c-green, dash: d-dash)
  // \hat θ（蓝实线）
  path(((82, 308), (98, 352), (110, 376), (122, 393), (134, 404), (142, 408), (154, 411), (194, 411), (210, 414), (234, 425), (278, 456), (290, 462), (302, 465), (318, 466), (334, 464), (366, 456), (402, 450), (462, 446), (878, 445)), c-blue)
  // 图例
  draw.rect(P(754, 314), P(873, 372), stroke: 0.8pt + ink, fill: white)
  draw.line(P(762, 332), P(806, 332), stroke: (paint: c-blue, thickness: 1.15pt))
  draw.content(P(814, 332), text(size: 11pt)[$hat(theta)$], anchor: "west")
  draw.line(..(P(762, 358), P(806, 358)), stroke: (paint: c-green, thickness: 1.15pt, dash: d-dash))
  draw.content(P(814, 358), text(size: 11pt)[$theta$], anchor: "west")
  draw.content(P(480, 538), text(size: 11pt)[$t$], anchor: "center")
  draw.content(P(480, 580), text(size: 12.5pt)[(b) 变量 $hat(theta)$ 与参数 $theta$], anchor: "center")
  draw.content(P(42, 400), text(size: 11pt, rotate(-90deg, reflow: true)[$hat(theta), theta$]), anchor: "center")

  // ============ (c) 控制输入 u ============
  frame(x0, 600, x1, 788)
  yticks(x0, ((600, [10]), (662.7, [5]), (725.3, [0]), (788, [-5])))
  xticks(788, xts)
  path(((82, 632), (90, 658), (98, 672), (106, 679), (114, 683), (142, 690), (154, 695), (170, 704), (210, 731), (234, 743), (266, 753), (302, 759), (322, 760), (350, 757), (414, 742), (442, 737), (514, 730), (654, 726), (880, 726)), c-blue)
  draw.content(P(480, 830), text(size: 11pt)[$t$], anchor: "center")
  draw.content(P(480, 872), text(size: 12.5pt)[(c) 控制输入 $u$], anchor: "center")
  draw.content(P(42, 694), text(size: 11pt, rotate(-90deg, reflow: true)[$u$]), anchor: "center")
})
