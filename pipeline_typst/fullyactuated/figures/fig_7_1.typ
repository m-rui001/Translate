// 图 7.1 例 1 的仿真结果（由原图 631×1139 px 底部两幅子图裁出，y 范围 765–1139 px）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 10cm, height: (10 * 374 / 631) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 7.5pt, fill: black, lang: "en")

#let PW = 631
#let Y0 = 765   // 裁剪起点：去掉上方正文/公式
#let PH = 374   // 裁剪后高度（px）
#let u = 10 / PW
#let P(x, y) = (x * u, -(y - Y0) * u)
#let c-blue = rgb("#3b64b0")
#let c-red = rgb("#e02018")
#let ink = rgb("#111111")
#let d-dash = (array: (4pt, 3pt))
#let d-dotdash = (array: (4.5pt, 2.5pt, 1pt, 2.5pt))

#let path(pts, color, thick: 1.0pt, dash: none) = {
  let xy = ()
  for p in pts { xy.push(P(p.at(0), p.at(1))) }
  let st = if dash == none { (paint: color, thickness: thick, cap: "round", join: "round") } else { (paint: color, thickness: thick, cap: "round", join: "round", dash: dash) }
  draw.line(..xy, stroke: st)
}
#let frame(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 0.8pt + ink)
#let ticks(x0, y0, x1, y1, ys, xs, ylabs, xlabs) = {
  for (i, py) in ys.enumerate() {
    draw.line(P(x0, py), P(x0 + 8, py), stroke: 0.8pt + ink)
    if i < ylabs.len() { draw.content(P(x0 - 6, py), text(size: 8pt, ylabs.at(i)), anchor: "east") }
  }
  for (i, px) in xs.enumerate() {
    draw.line(P(px, y1), P(px, y1 - 8), stroke: 0.8pt + ink)
    if i < xlabs.len() { draw.content(P(px, y1 + 11), text(size: 8pt, xlabs.at(i)), anchor: "north") }
  }
}

#canvas({
  draw.rect(P(0, Y0), P(PW, Y0 + PH), fill: white, stroke: none)
  let x0 = 54
  let x1 = 607
  let xs = (54, 123, 192, 261, 331, 400, 469, 538, 607)
  let xlabs = ([0], [1], [2], [3], [4], [5], [6], [7], [8])

  // ============ 上子图：状态响应 ============
  frame(x0, 783, x1, 891)
  ticks(x0, 783, x1, 891, (783, 819, 855, 891), xs, ([4], [2], [0], [-2]), xlabs)
  // x2b（黑实线，初值 4）
  path(((54, 788), (57, 789), (65, 793), (74, 801), (95, 815), (125, 829), (155, 838), (200, 846), (257, 851), (308, 853), (400, 854.5), (500, 855), (607, 855)), ink, thick: 1.1pt)
  // x1（蓝实线，初值 -2）
  path(((54, 890), (60, 888), (69, 884), (93, 876), (123, 869), (183, 861), (288, 856), (400, 855), (607, 855)), c-blue)
  // x2a（红虚线，初值 -2）
  path(((54, 889), (60, 887), (75, 880), (114, 868), (180, 859), (285, 855), (423, 855), (607, 855)), c-red, dash: d-dash)
  // 图例
  draw.rect(P(538, 785), P(603, 838), stroke: 0.8pt + ink, fill: white)
  draw.line(P(542, 797), P(560, 797), stroke: (paint: c-blue, thickness: 1.0pt))
  draw.content(P(562, 797), text(size: 8.5pt)[$x_1$], anchor: "west")
  draw.line(..(P(542, 816), P(560, 816)), stroke: (paint: c-red, thickness: 1.0pt, dash: d-dash))
  draw.content(P(562, 816), text(size: 8.5pt)[$x_(2a)$], anchor: "west")
  draw.line(P(542, 834), P(560, 834), stroke: (paint: ink, thickness: 1.0pt))
  draw.content(P(562, 834), text(size: 8.5pt)[$x_(2b)$], anchor: "west")
  draw.content(P(330, 924), text(size: 9pt)[$t \/ "s"$], anchor: "center")
  draw.content(P(24, 837), text(size: 9pt, rotate(-90deg, reflow: true)[$x_1, x_2$]), anchor: "center")

  // ============ 下子图：控制输入 ============
  frame(x0, 953, x1, 1061)
  ticks(x0, 953, x1, 1061, (953, 974.6, 996.2, 1017.8, 1039.4, 1061), xs, ([8], [6], [4], [2], [0], [-2]), xlabs)
  // u_c（黑点划线，恒为 0）
  path(((54, 1039.4), (607, 1039.4)), ink, thick: 1.0pt, dash: d-dotdash)
  // u_a（蓝实线，初值 8）
  path(((54, 953), (57, 967), (60, 976), (66, 992), (72, 1005), (78, 1015), (84, 1023), (96, 1035), (108, 1042), (120, 1046), (138, 1049), (156, 1049), (180, 1048), (210, 1046), (240, 1044), (282, 1042), (312, 1041), (360, 1040), (444, 1040), (607, 1040)), c-blue)
  // u_b（红虚线，初值 -2）
  path(((54, 1061), (60, 1054), (72, 1047), (78, 1045), (84, 1043), (96, 1040), (108, 1038), (126, 1037), (162, 1037), (186, 1038), (210, 1038), (240, 1038.5), (300, 1039), (400, 1039.4), (607, 1039.4)), c-red, dash: d-dash)
  // 图例
  draw.rect(P(560, 955), P(603, 1007), stroke: 0.8pt + ink, fill: white)
  draw.line(P(564, 967), P(580, 967), stroke: (paint: c-blue, thickness: 1.0pt))
  draw.content(P(582, 967), text(size: 8.5pt)[$u_a$], anchor: "west")
  draw.line(..(P(564, 986), P(580, 986)), stroke: (paint: c-red, thickness: 1.0pt, dash: d-dash))
  draw.content(P(582, 986), text(size: 8.5pt)[$u_b$], anchor: "west")
  draw.line(..(P(564, 1003), P(580, 1003)), stroke: (paint: ink, thickness: 1.0pt, dash: d-dotdash))
  draw.content(P(582, 1003), text(size: 8.5pt)[$u_c$], anchor: "west")
  draw.content(P(330, 1096), text(size: 9pt)[$t \/ "s"$], anchor: "center")
  draw.content(P(24, 1007), text(size: 9pt, rotate(-90deg, reflow: true)[$u$]), anchor: "center")
})
