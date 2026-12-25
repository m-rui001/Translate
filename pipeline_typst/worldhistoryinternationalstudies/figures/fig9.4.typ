// 图 9.4 日本绘制的世界地图（手工 CeTZ 重绘）
// 黄色边框、顶部列国旗与题签，下方为淡彩世界地图，标有日文地名与大洋名。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 507
#let H = 379
#let width = 15cm
#let u = width / W
#let P(x, y) = (x * u, (H - y) * u)

#set page(width: width, height: H * u, margin: 0pt)
#set text(font: ("Noto Serif SC", "Times New Roman"), lang: "zh", size: 7pt)

#let yellow = rgb("#E8D35A")
#let seac = rgb("#A9D3CB")
#let inkc = rgb("#222222")
#let pink = rgb("#F2C9B8")
#let green = rgb("#B7D49A")
#let palegreen = rgb("#D8E7C4")
#let bluec = rgb("#A7C7DF")
#let redc = rgb("#D94B3D")
#let cream = rgb("#F7F0D8")

#let poly(pts, fill, st: 0.5pt + rgb("#6A6A5A")) = {
  draw.line(..pts.map(p => P(..p)), close: true, fill: fill, stroke: st)
}

// 简化的条纹旗：条纹方向 vertical / horizontal / cross
#let flag(x, y, w, h, cols, kind: "v") = {
  let n = cols.len()
  if kind == "v" {
    for i in range(n) {
      draw.rect(P(x + i * w / n, y), P(x + (i + 1) * w / n, y + h), fill: cols.at(i), stroke: none)
    }
  } else if kind == "h" {
    for i in range(n) {
      draw.rect(P(x, y + i * h / n), P(x + w, y + (i + 1) * h / n), fill: cols.at(i), stroke: none)
    }
  } else if kind == "cross" {
    draw.rect(P(x, y), P(x + w, y + h), fill: cols.at(0), stroke: none)
    draw.line(P(x + w / 2, y), P(x + w / 2, y + h), stroke: (paint: cols.at(1), thickness: h * 0.22 * u))
    draw.line(P(x, y + h / 2), P(x + w, y + h / 2), stroke: (paint: cols.at(1), thickness: w * 0.28 * u))
  } else if kind == "us" {
    for i in range(7) {
      draw.rect(P(x, y + i * h / 7), P(x + w, y + (i + 1) * h / 7), fill: if calc.even(i) { redc } else { white }, stroke: none)
    }
    draw.rect(P(x, y), P(x + w * 0.42, y + h * 3 / 7), fill: rgb("#223B7A"), stroke: none)
  } else if kind == "japan" {
    draw.rect(P(x, y), P(x + w, y + h), fill: white, stroke: none)
    draw.circle(P(x + w / 2, y + h / 2), radius: w * 0.26 * u, fill: redc, stroke: none)
  }
  draw.rect(P(x, y), P(x + w, y + h), stroke: (paint: inkc, thickness: 0.5pt))
}

// 旗帜与旗杆
#let pole(x0, y0, x1, y1, w, h, cols, kind: "v") = {
  draw.line(P(x0, y0), P(x1, y1), stroke: (paint: rgb("#5A5038"), thickness: 0.8pt))
  flag(x0 - w * 0.1, y0 + 2, w, h, cols, kind: kind)
}

#canvas({
  draw.rect(P(0, 0), P(W, H), fill: yellow, stroke: none)

  // ================= 顶部国旗 =================
  pole(38, 8, 26, 88, 44, 34, (), kind: "us")
  pole(76, 10, 70, 90, 42, 34, (rgb("#2B4C8C"), white, redc), kind: "v")
  pole(114, 12, 112, 92, 44, 32, (), kind: "japan")
  pole(152, 14, 152, 94, 42, 32, (rgb("#2E8B57"), white, redc), kind: "v")
  pole(188, 12, 186, 92, 40, 30, (inkc, white, redc), kind: "h")
  pole(220, 14, 220, 92, 40, 30, (bluec, white, bluec), kind: "v")
  pole(252, 10, 252, 90, 42, 30, (redc, cream, rgb("#2B6E3B")), kind: "v")
  // 右侧旗帜
  pole(340, 10, 340, 90, 42, 32, (redc, white), kind: "cross")
  pole(372, 12, 374, 92, 42, 32, (rgb("#E5C52E"), rgb("#2B6E3B"), redc), kind: "v")
  pole(404, 14, 408, 94, 42, 32, (rgb("#2E4E9E"), white, rgb("#2E4E9E")), kind: "v")
  pole(436, 12, 442, 92, 42, 32, (white, redc, white), kind: "v")
  pole(468, 8, 478, 88, 42, 32, (rgb("#2B3F8C"), white, redc), kind: "us")

  // ================= 中央题签 =================
  draw.rect(P(188, 8), P(322, 96), fill: cream, stroke: (paint: inkc, thickness: 1.2pt))
  draw.rect(P(192, 12), P(318, 92), stroke: (paint: inkc, thickness: 0.6pt))
  draw.content(P(255, 24), anchor: "center", text(size: 17pt, fill: inkc, weight: "bold")[世界地圖])
  // 图例色块
  let sw = (rgb("#8CBF6E"), rgb("#8FB8D8"), rgb("#E8B4A4"), rgb("#D94B3D"))
  for i in range(4) {
    draw.rect(P(210 + i * 22, 38), P(222 + i * 22, 48), fill: sw.at(i), stroke: (paint: inkc, thickness: 0.5pt))
  }
  // 题签内竖排说明（用短行表示小字，保留可读关键词）
  let cols1 = ("世界各國", "國旗並", "地圖", "大日本", "帝國", "臺灣", "朝鮮", "滿洲")
  for i in range(4) {
    draw.content(P(212 + i * 24, 66), anchor: "center", text(size: 5pt, fill: inkc)[#cols1.at(i)])
  }
  draw.line(P(200, 52), P(310, 52), stroke: (paint: inkc, thickness: 0.4pt))

  // ================= 地图区域 =================
  draw.rect(P(14, 104), P(493, 362), fill: seac, stroke: (paint: inkc, thickness: 1.2pt))

  // 北美洲
  poly(((52, 118), (86, 112), (120, 114), (150, 122), (172, 138), (160, 154), (146, 170), (128, 178), (118, 192), (104, 196), (92, 184), (82, 168), (70, 154), (58, 138)), pink)
  // 南美洲
  poly(((112, 200), (140, 204), (156, 218), (162, 236), (154, 252), (144, 266), (132, 284), (120, 300), (110, 292), (108, 272), (100, 250), (98, 228), (102, 212)), green)
  // 格陵兰
  poly(((188, 118), (212, 112), (224, 126), (212, 140), (192, 138)), palegreen)
  // 欧洲
  poly(((246, 124), (272, 116), (300, 118), (316, 128), (304, 142), (286, 148), (268, 146), (254, 152), (242, 142)), bluec)
  // 非洲
  poly(((256, 160), (286, 154), (316, 162), (334, 182), (342, 206), (338, 234), (326, 258), (310, 280), (294, 284), (282, 268), (276, 244), (266, 222), (258, 196), (252, 176)), pink)
  // 亚洲
  poly(((312, 124), (348, 112), (390, 108), (430, 114), (462, 124), (480, 142), (470, 160), (452, 176), (430, 184), (414, 194), (398, 188), (386, 174), (370, 168), (354, 162), (340, 154), (326, 144), (314, 136)), pink)
  // 印度
  poly(((360, 172), (380, 174), (392, 190), (384, 208), (372, 198), (360, 184)), pink)
  // 东南亚
  poly(((408, 188), (430, 192), (444, 206), (436, 220), (420, 210), (408, 200)), green)
  // 印尼群岛
  poly(((436, 222), (458, 222), (468, 232), (450, 238), (436, 230)), green)
  poly(((462, 238), (486, 236), (494, 244), (470, 250)), green)
  // 日本
  poly(((474, 132), (488, 128), (494, 142), (486, 154), (476, 150), (474, 140)), pink)
  // 澳大利亚
  poly(((418, 272), (446, 266), (470, 272), (484, 290), (476, 308), (452, 314), (428, 308), (414, 292)), pink)
  // 新西兰
  poly(((488, 318), (496, 314), (498, 326), (492, 330)), pink)
  // 马达加斯加
  poly(((344, 264), (352, 260), (358, 274), (352, 288), (344, 284)), pink)
  // 英属殖民地红色标记
  let redp = (
    ((336, 198), (352, 206), (348, 222), (336, 214)),
    ((350, 224), (364, 230), (358, 246), (346, 238)),
    ((300, 196), (314, 202), (308, 216), (296, 208)),
    ((452, 290), (470, 294), (466, 304), (450, 300)),
    ((420, 280), (432, 282), (430, 292), (418, 290)),
    ((482, 140), (492, 138), (494, 148), (484, 152)),
  )
  for p in redp { poly(p, redc) }

  // 日文地名
  let jl = (
    ("北米", 108, 148, 11pt),
    ("南米", 130, 238, 10pt),
    ("欧羅巴", 278, 132, 9pt),
    ("亜弗利加", 292, 206, 10pt),
    ("亞細亞", 400, 140, 12pt),
    ("豪太剌利", 448, 288, 8pt),
    ("印度", 376, 188, 7pt),
    ("露西亜", 400, 118, 7pt),
    ("中華民国", 436, 150, 7pt),
    ("太平洋", 28, 250, 15pt),
    ("大西洋", 200, 206, 16pt),
    ("印度洋", 370, 262, 14pt),
    ("太平洋", 470, 210, 9pt),
  )
  for (t, x, y, fs) in jl {
    draw.content(P(x, y), anchor: "center", text(size: fs, fill: inkc, weight: "bold")[#t])
  }
})
