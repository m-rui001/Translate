// 图 3.5 闭环系统原状态响应（原图 886×620 px，LaTeX 风格单幅折线图）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 13cm, height: (13 * 620 / 886) * 1cm, margin: 0pt)
#set text(font: ("New Computer Modern", "Times New Roman"), size: 10pt, fill: black, lang: "en")

#let PW = 886
#let PH = 620
#let u = 13 / PW
#let P(x, y) = (x * u, -y * u)
#let c-red = rgb("#e02018")
#let c-blue = rgb("#1f3fa8")
#let c-green = rgb("#2eaa30")
#let c-magenta = rgb("#b02ca0")
#let ink = rgb("#111111")

#let path(pts, color, thick: 1.2pt) = {
  let xy = ()
  for p in pts { xy.push(P(p.at(0), p.at(1))) }
  draw.line(..xy, stroke: (paint: color, thickness: thick, cap: "round", join: "round"))
}
#let frame(x0, y0, x1, y1) = draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 0.9pt + ink)
#let yticks(x0, pairs) = {
  for (py, lab) in pairs {
    draw.line(P(x0, py), P(x0 + 9, py), stroke: 0.9pt + ink)
    draw.content(P(x0 - 8, py), text(size: 11pt, lab), anchor: "east")
  }
}
#let xticks(y1, pairs) = {
  for (px, lab) in pairs {
    draw.line(P(px, y1), P(px, y1 - 9), stroke: 0.9pt + ink)
    draw.content(P(px, y1 + 14), text(size: 11pt, lab), anchor: "north")
  }
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let x0 = 108
  let y0 = 11
  let x1 = 870
  let y1 = 530
  frame(x0, y0, x1, y1)
  yticks(x0, ((y0, [0.4]), (114.5, [0.2]), (218.5, [0]), (321.5, [-0.2]), (425.5, [-0.4]), (529.5, [-0.6])))
  xticks(y1, ((108.5, [0]), (260.5, [2]), (412.5, [4]), (564.5, [6]), (717.5, [8]), (869.5, [10])))

  // x1（红）
  path(((108, 478), (118, 395), (128, 322), (138, 258), (148, 204), (158, 167), (168, 134), (178, 119), (188, 109), (198, 105), (208, 106), (218, 110), (228, 118), (238, 127), (248, 138), (258, 147), (268, 156), (278, 166), (288, 176), (298, 182), (308, 190), (318, 196), (328, 202), (338, 206), (348, 210), (358, 214), (368, 216), (378, 218), (438, 224), (458, 224), (478, 222), (508, 222), (538, 221), (700, 221), (871, 221)), c-red)
  // x2（蓝）
  path(((108, 121), (118, 142), (128, 169), (138, 194), (148, 218), (158, 236), (168, 252), (178, 262), (188, 270), (198, 274), (208, 276), (218, 275), (228, 274), (238, 270), (248, 266), (258, 262), (268, 258), (278, 254), (288, 249), (298, 244), (308, 240), (318, 237), (328, 233), (348, 226), (358, 225), (368, 224), (388, 219), (408, 218), (428, 216), (460, 216), (548, 216), (700, 216), (871, 216)), c-blue)
  // x3（绿）
  path(((108, 166), (118, 155), (128, 146), (138, 139), (148, 136), (158, 135), (168, 137), (178, 139), (188, 144), (198, 152), (208, 158), (218, 164), (228, 172), (238, 178), (248, 184), (258, 190), (268, 195), (278, 200), (288, 204), (298, 208), (308, 211), (318, 214), (328, 216), (338, 218), (348, 219), (368, 221), (398, 222), (418, 221), (438, 220), (520, 220), (700, 220), (871, 220)), c-green)
  // x4（品红）
  path(((108, 328), (118, 264), (128, 212), (138, 177), (148, 154), (158, 144), (168, 140), (178, 142), (188, 148), (198, 156), (208, 166), (218, 176), (228, 185), (238, 194), (248, 202), (258, 208), (268, 214), (278, 219), (288, 223), (298, 226), (308, 228), (318, 229), (328, 230), (348, 230), (368, 228), (388, 226), (408, 224), (428, 223), (448, 221), (478, 220), (508, 218), (548, 218), (700, 218), (871, 218)), c-magenta)

  // 图例框
  draw.rect(P(740, 28), P(852, 184), stroke: 0.8pt + ink, fill: white)
  let items = ((c-red, [$x_1$]), (c-blue, [$x_2$]), (c-green, [$x_3$]), (c-magenta, [$x_4$]))
  for (i, it) in items.enumerate() {
    let cy = 47 + i * 39
    draw.line(P(748, cy), P(790, cy), stroke: (paint: it.at(0), thickness: 1.2pt))
    draw.content(P(797, cy), text(size: 11pt, it.at(1)), anchor: "west")
  }

  // 轴标题
  draw.content(P(32, 270), text(size: 12pt, rotate(-90deg, reflow: true)[原系统状态]), anchor: "center")
  draw.content(P(489, 590), text(size: 12pt)[时间（秒）], anchor: "center")
})
