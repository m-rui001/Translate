// =====================================================================
// 图 11.44 —— 某遗址发掘区与古代土丘平面示意图
// 原图：figures/fig_11.44.jpg（410×382）
// 说明：灰色斑点为古代土丘（Ancient mound），黑色圆点为探方/遗迹点，
//       灰色矩形为现代扰动区，虚线为田界与道路，顶部标有铁路与伊斯兰堡；
//       右上为指北针，底部为 0–100 m 比例尺。坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 410
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.0pt, lang: "zh", region: "cn")

#let ink = rgb("#222222")
#let gray = rgb("#8c8c8c")
#let pale = rgb("#ededed")

// 多边形闭合线（自动加首点闭合）
#let poly(pts, fill: none, st: (paint: gray, thickness: 0.5pt)) = {
  let pp = pts.map(p => P(p.at(0), p.at(1)))
  draw.line(..pp, close: true, fill: fill, stroke: st)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 遗址范围外轮廓 ----------------
  let outline = (
    (10, 118), (28, 80), (52, 42), (88, 22), (120, 8), (170, 2), (220, 4), (270, 16),
    (300, 38), (305, 74), (300, 98), (330, 102), (346, 112), (388, 110), (400, 148),
    (372, 170), (342, 188), (348, 232), (332, 262), (310, 276), (262, 284),
    (230, 312), (205, 336), (168, 360), (120, 382), (58, 382), (46, 330), (36, 270),
    (24, 210), (10, 160),
  )
  poly(outline, fill: rgb("#fafafa"), st: (paint: rgb("#555555"), thickness: 0.7pt))

  // ---------------- 古代土丘（灰色密集斑点区） ----------------
  let mound = (
    (132, 122), (156, 104), (196, 96), (244, 98), (286, 110), (308, 128),
    (312, 154), (294, 172), (262, 180), (228, 174), (200, 168), (172, 158),
    (148, 144),
  )
  poly(mound, fill: rgb("#e2e2e2"), st: (paint: rgb("#888888"), thickness: 0.45pt))
  // 土丘内的密集小点（土丘堆积/遗迹密集区）
  for row in range(0, 10) {
    for col in range(0, 22) {
      let x = 140 + col * 8 + (if calc.rem(row, 2) == 1 { 4 } else { 0 })
      let y = 106 + row * 7.2
      // 简单限定在土丘多边形附近
      if x > 132 and x < 308 and y > 98 and y < 176 and not (x > 290 and y < 110) and not (x < 155 and y > 145) {
        draw.circle(P(x, y), radius: 0.8 * u, fill: rgb("#555555"), stroke: none)
      }
    }
  }

  // ---------------- 铁路与道路（虚线/双线） ----------------
  // 铁路（横穿顶部偏右）
  draw.line(P(112, 110), P(330, 100), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(112, 114), P(330, 104), stroke: (paint: ink, thickness: 0.4pt))
  // 田间虚线与小路
  for (a, b, c, d) in (
    (12, 130, 128, 122), (128, 122, 132, 160), (304, 100, 310, 190),
    (310, 190, 250, 286), (250, 286, 200, 340), (200, 340, 120, 380),
    (40, 260, 120, 250), (120, 250, 110, 330), (350, 150, 300, 190),
    (60, 60, 118, 48), (118, 48, 116, 92),
  ) {
    draw.line(P(a, b), P(c, d), stroke: (paint: rgb("#8d8d8d"), thickness: 0.4pt, dash: (3pt, 2pt)))
  }
  // 东侧田野分界线（细实线）
  draw.line(P(300, 190), P(346, 232), stroke: (paint: gray, thickness: 0.45pt))
  draw.line(P(346, 188), P(348, 232), stroke: (paint: gray, thickness: 0.45pt))

  // ---------------- 现代扰动灰色矩形 ----------------
  for (a, b, c, d) in ((252, 214, 276, 262), (288, 198, 312, 250), (316, 194, 338, 244)) {
    draw.rect(P(a, b), P(c, d), fill: pale, stroke: (paint: rgb("#777777"), thickness: 0.5pt))
  }
  // 其内网格细线
  for k in range(1, 4) {
    draw.line(P(252 + k * 6, 214), P(252 + k * 6, 262), stroke: (paint: rgb("#aaaaaa"), thickness: 0.3pt))
  }
  for k in range(1, 4) {
    draw.line(P(288 + k * 6, 198), P(288 + k * 6, 250), stroke: (paint: rgb("#aaaaaa"), thickness: 0.3pt))
  }

  // ---------------- 伊斯兰堡（Islamic qaleh） ----------------
  // 顶部堡址
  draw.rect(P(118, 44), P(146, 82), fill: none, stroke: (paint: rgb("#666666"), thickness: 0.6pt))
  draw.rect(P(123, 50), P(141, 76), fill: none, stroke: (paint: rgb("#777777"), thickness: 0.5pt))
  draw.line(P(123, 62), P(141, 62), stroke: (paint: rgb("#777777"), thickness: 0.4pt))
  // 左侧堡址（斜置）
  draw.line(P(38, 182), P(52, 178), P(58, 208), P(44, 212), close: true, fill: none, stroke: (paint: rgb("#666666"), thickness: 0.6pt))
  draw.line(P(42, 190), P(54, 187), stroke: (paint: rgb("#777777"), thickness: 0.4pt))

  // ---------------- 探方与遗迹点（黑圆点） ----------------
  let spots = (
    (52, 182, 3.0), (94, 132, 3.0), (123, 152, 2.6), (132, 178, 2.8), (160, 168, 3.0),
    (188, 162, 2.4), (206, 126, 3.4), (216, 132, 3.0), (224, 120, 2.8), (236, 140, 2.6),
    (248, 132, 3.0), (262, 146, 2.8), (272, 122, 2.4), (196, 146, 2.2), (180, 132, 2.4),
    (250, 204, 2.8), (236, 232, 3.6), (220, 236, 3.6), (206, 232, 3.0), (196, 248, 2.8),
    (232, 254, 2.6),
  )
  for (x, y, r) in spots {
    draw.circle(P(x, y), radius: r * u, fill: ink, stroke: none)
  }
  // 东北部一组孤点
  for (x, y, r) in ((273, 174, 2.2), (281, 170, 2.0), (297, 128, 2.0)) {
    draw.circle(P(x, y), radius: r * u, fill: ink, stroke: none)
  }
  // 土丘东侧小丘点
  draw.circle(P(340, 205), radius: 6 * u, fill: none, stroke: (paint: gray, thickness: 0.5pt))
  draw.circle(P(340, 205), radius: 2.4 * u, fill: ink, stroke: none)

  // ---------------- 文字标注 ----------------
  draw.content(P(122, 36), text(size: 6.2pt)[伊斯兰城堡], anchor: "center")
  draw.content(P(78, 176), text(size: 6.2pt)[伊斯兰城堡], anchor: "center")
  draw.content(P(108, 148), text(size: 6.0pt)[Tr. 24], anchor: "center")
  draw.content(P(118, 160), text(size: 6.0pt)[Tr. 62], anchor: "center")
  draw.content(P(150, 180), text(size: 6.0pt)[萨珊], anchor: "center")
  draw.content(P(150, 190), text(size: 6.0pt)[建筑], anchor: "center")
  draw.content(P(190, 178), text(size: 6.0pt)[ twins], anchor: "center")
  draw.content(P(322, 88), text(size: 6.0pt)[Railroad], anchor: "center")
  draw.content(P(340, 190), text(size: 6.2pt)[古土丘], anchor: "center")

  // ---------------- 指北针（右上） ----------------
  draw.line(P(370, 56), P(386, 28), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(386, 28), P(379, 36), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(386, 28), P(389, 39), stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(368, 18), text(size: 7.0pt)[N], anchor: "center")

  // ---------------- 比例尺（底部） ----------------
  let sx = 250
  let sy = 348
  draw.line(P(sx, sy), P(sx + 60, sy), stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(sx, sy - 4), P(sx, sy + 4), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(sx + 60, sy - 4), P(sx + 60, sy + 4), stroke: (paint: ink, thickness: 0.7pt))
  draw.rect(P(sx, sy - 2), P(sx + 20, sy + 2), fill: ink, stroke: none)
  draw.rect(P(sx + 40, sy - 2), P(sx + 60, sy + 2), fill: ink, stroke: none)
  draw.content(P(sx, sy - 9), text(size: 6.0pt)[0], anchor: "center")
  draw.content(P(sx + 60, sy - 9), text(size: 6.0pt)[100 m], anchor: "center")
})
