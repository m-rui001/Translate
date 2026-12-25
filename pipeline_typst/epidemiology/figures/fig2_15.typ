// 图 2.15 按发展水平划分的人口增长率（1950—2099 年历史值与联合国中方案预测）
// 三条曲线： Least Developed Countries（红棕）、Less Developed Regions（青绿）、
// More Developed Regions（深灰）；2020 年后以点线表示预测。
#import "@preview/cetz:0.5.3"
#set page(width: 15.000cm, height: 7.742cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#cetz.canvas({
  import cetz.draw: *
  let U = 15.0cm / 930
  let P(x, y) = (x * U, -y * U)
  let lw(px) = px * U

  rect(P(0, 0), P(930, 480), fill: white, stroke: none)

  let c-red = rgb("#9c4128")
  let c-teal = rgb("#1f7d6c")
  let c-dark = rgb("#3c3c3c")

  // 水平网格线与纵轴百分比刻度
  for v in (0, 0.5, 1.0, 1.5, 2.0, 2.5) {
    let y = 419 - 148 * v
    let col = if v == 0 { rgb("#b0b0b0") } else { rgb("#ececec") }
    line(P(64, y), P(852, y), stroke: (paint: col, thickness: lw(1.3)))
    let lab = if v == 0 { "0%" } else if v == 0.5 { "0.5%" } else if v == 1.0 { "1%" } else if v == 1.5 { "1.5%" } else if v == 2.0 { "2%" } else { "2.5%" }
    content(P(54, y), anchor: "east", text(size: 7.2pt, fill: rgb("#555555"), lab))
  }
  // 横轴年份刻度（1980 位于 x=191，比例 4.2 像素/年）
  for (yr, x) in ((1950, 65), (1980, 191), (2000, 275), (2020, 359), (2040, 443), (2060, 527), (2080, 611), (2099, 691)) {
    content(P(x, 438), anchor: "north", text(size: 7.2pt, fill: rgb("#555555"), str(yr)))
  }

  // 曲线数据（像素坐标，由原图逐列量取并简化）
  let red = ((66, 138), (77, 127), (95, 91), (114, 73), (129, 47), (133, 44), (140, 47), (154, 73), (161, 75), (171, 60), (181, 51), (183, 52), (200, 45), (231, 20), (246, 20), (257, 42), (265, 52), (270, 52), (277, 48), (285, 48), (304, 74), (311, 76), (325, 70), (335, 70), (348, 73), (360, 80), (487, 194), (509, 211), (512, 216), (568, 259), (571, 264), (577, 266), (593, 280), (642, 314), (695, 344))
  let teal = ((66, 101), (74, 122), (80, 124), (84, 122), (95, 108), (106, 100), (107, 96), (111, 95), (130, 50), (137, 41), (140, 42), (142, 45), (145, 45), (146, 51), (149, 52), (161, 71), (168, 88), (180, 105), (197, 105), (208, 100), (214, 94), (221, 96), (229, 114), (240, 150), (248, 166), (260, 178), (261, 182), (263, 181), (269, 190), (286, 204), (323, 216), (340, 225), (353, 235), (354, 238), (357, 238), (359, 242), (393, 272), (412, 284), (419, 291), (479, 330), (531, 359), (597, 387), (693, 414))
  let dark = ((66, 250), (73, 242), (81, 241), (85, 242), (87, 246), (89, 243), (96, 250), (102, 250), (110, 254), (118, 263), (129, 286), (138, 299), (157, 303), (180, 326), (187, 328), (197, 335), (217, 336), (224, 339), (244, 361), (261, 373), (271, 374), (280, 372), (289, 368), (303, 357), (311, 357), (329, 370), (344, 376), (368, 400), (377, 406), (429, 421), (467, 429), (604, 429), (657, 420), (695, 418))

  // 绘制曲线：x<=360 为实线，之后为点线预测
  let draw-split(pts, col) = {
    let solid = pts.filter(p => p.at(0) <= 360)
    let dotted = pts.filter(p => p.at(0) >= 360)
    line(..solid.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: lw(2.2)))
    line(..dotted.map(p => P(p.at(0), p.at(1))),
      stroke: (paint: col, thickness: lw(2.0), dash: (1.6pt, 3.0pt)))
  }
  draw-split(red, c-red)
  draw-split(teal, c-teal)
  draw-split(dark, c-dark)

  // 右端曲线说明
  content(P(700, 344), anchor: "west", text(size: 6.8pt, weight: "bold", fill: c-red, [最不发达国家]))
  content(P(700, 414), anchor: "west", text(size: 6.8pt, weight: "bold", fill: c-teal, [欠发达地区]))
  content(P(700, 434), anchor: "west", text(size: 6.8pt, weight: "bold", fill: rgb("#666666"), [发达地区]))
})
