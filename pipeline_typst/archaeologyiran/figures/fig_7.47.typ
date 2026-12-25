// =====================================================================
// 图 7.47 —— 苏萨及周边地区聚落面积随时间变化（公顷）
// 原图：figures/fig_7.47.jpg（1041×583）
// 说明：斜投影三维折线图，橙色与蓝色两条曲线表示不同估算序列；
//       上方斜面带为苏萨 I–XI 期，下方斜面带为伊朗西南部文化分期。
//       坐标按原图像素量取（左上原点），y 轴翻转。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 583
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.6pt, lang: "zh", region: "cn")

#let ink = rgb("#3d3d3d")
#let gridc = rgb("#666666")

// 图表矩形：x 125–874，y 167.5（500 ha）–454（0 ha）
#let xl = 125
#let xr = 874
#let yt = 167.5
#let yb = 454
#let yh(h) = yb - h * (yb - yt) / 500

// 顶部透视面：前缘 (125..874,167.5)，后缘右移 156、上移 165
#let top-dx = 156
#let top-dy = -165
// 底部透视面：前缘 (125..874,454)，后缘左移 109、下移 125
#let bot-dx = -109
#let bot-dy = 125

// 顶部期别分界线（像素 x）
#let susa-lines = (296, 409, 523, 637, 751, 865)
// 底部文化期分界/标注位置（像素 x，前缘）
#let bot-marks = (
  (170, "Jari"), (215, "Shamsabad"), (270, "Bakun"), (330, "Lapui"),
  (390, "Banesh"), (445, "间断"), (500, "Kaftari"),
  (585, "Qaleh/Shogha/Teimuran"), (655, "间断"), (705, "阿契美尼德"),
  (750, "Seleuco-帕提亚"), (800, "Sasanian"), (845, "伊斯兰"),
)

// 顶部期别标签（沿透视面自左下向右上排列）
#let susa-labels = (
  (298, 157, "苏萨 I"), (418, 151, "苏萨 II（乌鲁克）"), (492, 141, "苏萨 III（原埃兰）"),
  (561, 129, "苏萨 IV（阿万/古埃兰 I）"), (621, 115, "苏萨 V（西马什基/古埃兰 II）"),
  (678, 102, "苏萨 VI（苏卡尔马赫/古埃兰 III）"), (727, 91, "苏萨 VII（中埃兰 I）"),
  (769, 81, "苏萨 VIII（中埃兰 II）"), (807, 71, "苏萨 IX（晚埃兰 I）"),
  (842, 62, "苏萨 X（晚埃兰 II）"), (875, 53, "苏萨 XI（阿契美尼德）"),
)

// 蓝色曲线实测点（x, 公顷）
#let blue-pts = (
  (140, 16), (155, 18), (170, 26), (185, 33), (200, 42), (215, 62), (230, 91),
  (245, 129), (260, 163), (275, 178), (290, 175), (305, 161), (320, 135),
  (335, 112), (350, 101), (365, 98), (380, 94), (395, 92), (410, 88), (425, 79),
  (440, 70), (455, 72), (470, 96), (485, 172), (500, 257), (515, 281),
  (530, 284), (545, 272), (560, 233), (575, 190), (590, 151), (605, 116),
  (620, 93), (635, 74), (650, 60), (665, 65), (680, 78), (695, 91),
  (710, 106), (725, 112), (740, 119), (755, 127), (770, 140), (785, 158),
  (800, 175), (815, 195), (830, 219), (845, 249), (860, 282), (872, 305),
)
// 橙色曲线实测点
#let orange-pts = (
  (140, 40), (170, 52), (185, 65), (200, 77), (215, 87), (230, 99), (245, 111),
  (260, 120), (275, 119), (290, 100), (305, 85), (320, 78), (335, 88),
  (350, 124), (365, 141), (380, 117), (395, 70), (410, 51), (425, 52),
  (440, 83), (455, 102), (470, 112), (485, 124), (500, 145), (515, 174),
  (530, 219), (545, 295), (560, 323), (575, 337), (590, 339), (605, 337),
  (620, 323), (635, 283), (650, 190), (665, 162), (680, 162), (695, 168),
  (710, 190), (725, 235), (740, 296), (755, 360), (770, 386), (785, 393),
  (800, 400), (815, 414), (830, 445), (845, 462), (860, 462),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 顶部透视面（苏萨期别带） ----------------
  draw.line(P(xl, yt), P(xr, yt), P(xr + top-dx, yt + top-dy), P(xl + top-dx, yt + top-dy),
    close: true, fill: rgb("#fbe3bf"), stroke: (paint: rgb("#8a7f6c"), thickness: 0.5pt))
  // 交替深浅条带（按分界线在前缘的等价位置分割）
  let top-bands = (125, 296, 409, 523, 637, 751, 865, 874)
  for i in range(0, top-bands.len() - 1) {
    if calc.rem(i, 2) == 1 {
      let a = top-bands.at(i)
      let b = top-bands.at(i + 1)
      draw.line(
        P(a, yt), P(b, yt), P(b + top-dx, yt + top-dy), P(a + top-dx, yt + top-dy),
        close: true, fill: rgb("#f7d4a2"), stroke: none)
    }
  }
  // 用与底图一致的分界线再裁出斜边（简单叠加斜线）
  for x in susa-lines {
    draw.line(P(x, yt), P(x + top-dx, yt + top-dy), stroke: (paint: rgb("#c9a878"), thickness: 0.65pt))
  }

  // ---------------- 底部透视面（文化分期带） ----------------
  draw.line(P(xl, yb), P(xr, yb), P(xr + bot-dx, yb + bot-dy), P(xl + bot-dx, yb + bot-dy),
    close: true, fill: rgb("#dedef0"), stroke: (paint: rgb("#7f7f95"), thickness: 0.5pt))
  let bot-bands = (125, 170, 215, 270, 330, 390, 445, 500, 585, 655, 705, 750, 800, 845, 900)
  for i in range(0, bot-bands.len() - 1) {
    if calc.rem(i, 2) == 1 {
      let a = bot-bands.at(i)
      let b = bot-bands.at(i + 1)
      draw.line(
        P(a, yb), P(b, yb), P(b + bot-dx, yb + bot-dy), P(a + bot-dx, yb + bot-dy),
        close: true, fill: rgb("#c7c7e2"), stroke: none)
    }
  }

  // ---------------- 图表矩形与坐标轴 ----------------
  draw.rect(P(xl, yt), P(xr, yb), fill: white, stroke: (paint: gridc, thickness: 0.7pt))
  // 纵轴刻度与标签（100–500 公顷）
  for h in (100, 200, 300, 400, 500) {
    let yy = yh(h)
    draw.line(P(xl - 8, yy), P(xl, yy), stroke: (paint: gridc, thickness: 0.7pt))
    draw.content(P(xl - 13, yy), text(size: 8.6pt)[#h], anchor: "east")
  }
  draw.content(P(63, 310), text(size: 9.2pt, rotate(-90deg, reflow: true)[公顷]), anchor: "center")

  // 横轴年份标签（顶边内侧）
  let years = ((191, "5000"), (269, "4000"), (348, "3000"), (430, "2000"), (518, "1000"),
               (631, "公元前/公元后"), (758, "1000"))
  for (xx, lab) in years {
    draw.line(P(xx, yt), P(xx, yt + 7), stroke: (paint: ink, thickness: 0.6pt))
    draw.content(P(xx, yt + 17), text(size: 8.4pt)[#lab], anchor: "center")
  }

  // ---------------- 顶部期别分界竖线与标签 ----------------
  for x in susa-lines {
    draw.line(P(x, yt), P(x, yb), stroke: (paint: rgb("#d98a2b"), thickness: 0.7pt))
  }
  for (px, py, lab) in susa-labels {
    // 标签沿透视方向放在顶部斜面上（固定锚点，自左下向右上阅读）
    draw.content(P(px, py), text(size: 6.4pt, rotate(-48deg, reflow: true)[#lab]), anchor: "south-west")
  }

  // ---------------- 底部文化期标签 ----------------
  for (xx, lab) in bot-marks {
    // 分界线在底部斜面内的短竖线
    draw.line(P(xx, yb), P(xx + bot-dx * 0.45, yb + bot-dy * 0.45), stroke: (paint: rgb("#6d6d8a"), thickness: 0.5pt))
    // 标签沿 -45° 排列在斜面中
    let px = xx - 12
    let py = yb + 8
    draw.content(P(px, py), text(size: 6.2pt, rotate(-45deg, reflow: true)[#lab]), anchor: "north-east")
  }

  // ---------------- 曲线下方垂直投影线 ----------------
  for (xx, _) in bot-marks {
    draw.line(P(xx, yt), P(xx, yb), stroke: (paint: rgb("#8d8d8d"), thickness: 0.4pt))
  }

  // ---------------- 两条折线 ----------------
  // 橙色曲线
  let op = orange-pts.map(p => P(p.at(0), yh(p.at(1))))
  draw.line(..op, stroke: (paint: rgb("#e08a2e"), thickness: 1.15pt))
  // 蓝色曲线（含两段虚线缺口）
  let solid1 = blue-pts.filter(p => p.at(0) <= 425).map(p => P(p.at(0), yh(p.at(1))))
  let dash1 = blue-pts.filter(p => p.at(0) >= 425 and p.at(0) <= 470).map(p => P(p.at(0), yh(p.at(1))))
  let solid2 = blue-pts.filter(p => p.at(0) >= 470 and p.at(0) <= 635).map(p => P(p.at(0), yh(p.at(1))))
  let dash2 = blue-pts.filter(p => p.at(0) >= 635 and p.at(0) <= 695).map(p => P(p.at(0), yh(p.at(1))))
  let solid3 = blue-pts.filter(p => p.at(0) >= 695).map(p => P(p.at(0), yh(p.at(1))))
  draw.line(..solid1, stroke: (paint: rgb("#30308c"), thickness: 1.15pt))
  draw.line(..dash1, stroke: (paint: rgb("#30308c"), thickness: 1.0pt, dash: (4pt, 3pt)))
  draw.line(..solid2, stroke: (paint: rgb("#30308c"), thickness: 1.15pt))
  draw.line(..dash2, stroke: (paint: rgb("#30308c"), thickness: 1.0pt, dash: (4pt, 3pt)))
  draw.line(..solid3, stroke: (paint: rgb("#30308c"), thickness: 1.15pt))
})
