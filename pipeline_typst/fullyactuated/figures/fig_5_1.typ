// 图 5.1 仿真结果（原图 887×885 px，LaTeX 风格上中下三幅子图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 885 / 887) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 887
#let PH = 885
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
  let x0 = 75
  let x1 = 880
  let xts = ((75, [0]), (190, [1]), (305, [2]), (420, [3]), (535, [4]), (650, [5]), (765, [6]), (880, [7]))

  // ============ (a) 状态变量 x1,x2,x3 ============
  frame(x0, 10, x1, 196)
  yticks(x0, ((10, [10]), (72, [0]), (134, [-10]), (196, [-20])))
  xticks(196, xts)
  // x2（绿点线，先画）
  path(((75, 105), (87, 113), (110, 125), (130, 133), (147, 135), (180, 133), (220, 130), (260, 125), (303, 116), (350, 104), (417, 88), (480, 80), (550, 76), (615, 74), (700, 73), (880, 73)), c-green, dash: d-dot)
  // x3（红虚线）
  path(((75, 92), (81, 94), (93, 110), (117, 115), (147, 114), (153, 112), (165, 85), (183, 64), (189, 61), (255, 46), (297, 41), (357, 44), (459, 60), (549, 68), (729, 71), (880, 72)), c-red, dash: d-dash)
  // x1（蓝实线）
  path(((75, 54), (79, 54), (139, 50), (191, 50), (259, 53), (431, 65), (531, 69), (717, 71), (880, 72)), c-blue)
  // 图例
  draw.rect(P(748, 119), P(872, 177), stroke: 0.8pt + ink, fill: white)
  draw.line(P(756, 130), P(800, 130), stroke: (paint: c-blue, thickness: 1.15pt))
  draw.content(P(808, 130), text(size: 11pt)[$x_1$], anchor: "west")
  draw.line(..(P(756, 149), P(800, 149)), stroke: (paint: c-green, thickness: 1.15pt, dash: d-dot))
  draw.content(P(808, 149), text(size: 11pt)[$x_2$], anchor: "west")
  draw.line(..(P(756, 167), P(800, 167)), stroke: (paint: c-red, thickness: 1.15pt, dash: d-dash))
  draw.content(P(808, 167), text(size: 11pt)[$x_3$], anchor: "west")
  draw.content(P(480, 242), text(size: 11pt)[$t$], anchor: "center")
  draw.content(P(480, 283), text(size: 12.5pt)[(a) 状态变量 $x_1$、$x_2$ 与 $x_3$], anchor: "center")
  draw.content(P(40, 104), text(size: 11pt, rotate(-90deg, reflow: true)[$x$]), anchor: "center")

  // ============ (b) 估计值 \hat θ 与参数 θ ============
  frame(x0, 301, x1, 486)
  yticks(x0, ((301, [4]), (362.7, [2]), (424.3, [0]), (486, [-2])))
  xticks(486, xts)
  // θ（绿虚线，常数 0.8）
  path(((75, 400), (875, 400)), c-green, dash: d-dash)
  // \hat θ（蓝实线）
  path(((75, 454), (87, 374), (91, 362), (99, 358), (103, 360), (111, 368), (123, 388), (139, 422), (147, 429), (151, 422), (159, 382), (163, 371), (171, 369), (187, 380), (211, 392), (235, 398), (315, 399), (379, 406), (407, 406), (491, 401), (875, 400)), c-blue)
  // 图例
  draw.rect(P(748, 311), P(872, 369), stroke: 0.8pt + ink, fill: white)
  draw.line(P(756, 329), P(800, 329), stroke: (paint: c-blue, thickness: 1.15pt))
  draw.content(P(808, 329), text(size: 11pt)[$hat(theta)$], anchor: "west")
  draw.line(..(P(756, 356), P(800, 356)), stroke: (paint: c-green, thickness: 1.15pt, dash: d-dash))
  draw.content(P(808, 356), text(size: 11pt)[$theta$], anchor: "west")
  draw.content(P(480, 530), text(size: 11pt)[$t$], anchor: "center")
  draw.content(P(480, 573), text(size: 12.5pt)[(b) 变量 $hat(theta)$ 与参数 $theta$], anchor: "center")
  draw.content(P(38, 394), text(size: 11pt, rotate(-90deg, reflow: true)[$hat(theta), theta$]), anchor: "center")

  // ============ (c) 控制输入 u ============
  frame(x0, 592, x1, 777)
  yticks(x0, ((592, [100]), (653.5, [50]), (715, [0]), (777, [-50])))
  xticks(777, xts)
  path(((75, 736), (83, 750), (87, 750), (99, 724), (107, 716), (119, 712), (127, 712), (135, 714), (143, 719), (147, 718), (151, 704), (159, 655), (163, 658), (171, 684), (179, 698), (183, 703), (191, 707), (203, 710), (263, 711), (315, 716), (371, 719), (459, 719), (543, 716), (880, 716)), c-blue)
  draw.content(P(480, 824), text(size: 11pt)[$t$], anchor: "center")
  draw.content(P(480, 864), text(size: 12.5pt)[(c) 控制输入 $u$], anchor: "center")
  draw.content(P(38, 685), text(size: 11pt, rotate(-90deg, reflow: true)[$u$]), anchor: "center")
})
