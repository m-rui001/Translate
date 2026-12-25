// 图 2.5：OSGM15 大地水准面模型（GB）的似大地水准面差距栅格图，单位 m
// 原图 1339×957 px；灰度为定性示意（分带近似），橙色为 GB 与北爱海岸线。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1339
#let H = 957
#let w-cm = 14
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")

#let orange = rgb("#ff7f0e")

// 地图梯形边界（上窄下宽的内框）
#let mapBox = ((364, 58), (896, 50), (849, 867), (443, 873))
// 左右边界随 y 的插值（用于裁剪灰度分带）
#let leftX(y) = 364 + (y - 58) * (443 - 364) / (873 - 58)
#let rightX(y) = 896 + (y - 50) * (849 - 896) / (867 - 50)

// 简化海岸线控制点（像素坐标，手绘近似）
#let gb = (
  (543, 72), (580, 65), (620, 64), (632, 72), (614, 100), (604, 125),
  (594, 150), (584, 162), (578, 178), (585, 190), (610, 196), (626, 192),
  (638, 170), (650, 150), (662, 155), (668, 180), (675, 210), (665, 250),
  (650, 275), (640, 300), (655, 310), (668, 285), (675, 260), (680, 300),
  (672, 340), (660, 370), (650, 395), (662, 410), (680, 420), (700, 440),
  (720, 450), (735, 470), (740, 500), (755, 530), (765, 555), (775, 590),
  (760, 600), (790, 625), (795, 660), (800, 700), (780, 725), (760, 740),
  (755, 760), (720, 770), (700, 785), (675, 800), (640, 805), (610, 795),
  (585, 805), (560, 815), (552, 840), (530, 850), (520, 835), (535, 815),
  (520, 795), (540, 775), (560, 760), (590, 745), (575, 725), (550, 715),
  (535, 700), (555, 690), (570, 675), (600, 660), (585, 640), (570, 620),
  (545, 605), (530, 580), (555, 565), (575, 550), (565, 535), (545, 520),
  (560, 500), (585, 480), (600, 465), (610, 445), (590, 430), (570, 410),
  (555, 395), (540, 370), (530, 350), (525, 320), (530, 295), (520, 270),
  (515, 240), (518, 215), (525, 190), (535, 165), (545, 150), (545, 130),
  (538, 105), (543, 90), (543, 72),
)
#let ni = (
  (445, 490), (480, 488), (510, 505), (520, 535), (505, 565),
  (480, 575), (455, 565), (442, 540), (445, 490),
)

// 灰度分带：右深左浅，边界带轻微波动（定性近似）
#let yLevels = (58, 200, 350, 500, 650, 780, 867)
// 各带边界在 y 方向上的基准横向位置与波动幅度
#let bounds = (
  (0.00, 0.0), (0.22, 22), (0.38, 28), (0.52, 24), (0.64, 20),
  (0.74, 16), (0.82, 12), (0.89, 10), (0.94, 8), (0.98, 5),
)
#let grays = (
  rgb("#e0e0e0"), rgb("#c9c9c9"), rgb("#b2b2b2"), rgb("#9b9b9b"), rgb("#848484"),
  rgb("#6d6d6d"), rgb("#565656"), rgb("#3f3f3f"), rgb("#282828"), rgb("#161616"),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 灰度分带（自左向右逐带填充） ----
  for bi in range(0, bounds.len() - 1) {
    let (fa, wa) = bounds.at(bi)
    let (fb, wb) = bounds.at(bi + 1)
    let poly = ()
    // 上边界（自左向右）
    for (k, y) in yLevels.enumerate() {
      let xa = leftX(y) + fa * (rightX(y) - leftX(y)) + wa * calc.sin(k * 1.4 + bi * 0.7)
      poly.push(P(calc.max(leftX(y), calc.min(rightX(y), xa)), y))
    }
    // 下边界反向
    for kk in range(yLevels.len()) {
      let k = yLevels.len() - 1 - kk
      let y = yLevels.at(k)
      let xb = leftX(y) + fb * (rightX(y) - leftX(y)) + wb * calc.sin(k * 1.4 + (bi + 1) * 0.7)
      poly.push(P(calc.max(leftX(y), calc.min(rightX(y), xb)), y))
    }
    draw.line(..poly, close: true, fill: grays.at(bi), stroke: none)
  }

  // ---- 橙色海岸线 ----
  let gbPts = gb.map(p => P(p.at(0), p.at(1)))
  draw.line(..gbPts, close: false, stroke: 1.2pt + orange)
  let niPts = ni.map(p => P(p.at(0), p.at(1)))
  draw.line(..niPts, close: false, stroke: 1.1pt + orange)

  // ---- 坐标轴 ----
  // 左侧纬度轴
  draw.line(P(78, 216), P(78, 880), stroke: 1.0pt + black)
  for (v, yy) in ((60, 165), (58, 310), (56, 455), (54, 592), (52, 738), (50, 872)) {
    draw.line(P(70, yy), P(78, yy), stroke: 0.9pt + black)
    draw.content(P(58, yy), text(size: 8.5pt)[#v°N])
  }
  // 底部经度轴
  draw.line(P(130, 879), P(1180, 879), stroke: 1.0pt + black)
  for (lab, xx) in (("15°W", 176), ("10°W", 368), ("5°W", 552), ("0°", 748), ("5°E", 934), ("10°E", 1128)) {
    draw.line(P(xx, 879), P(xx, 887), stroke: 0.9pt + black)
    draw.content(P(xx, 903), text(size: 8.5pt)[#lab])
  }

  // ---- 标题 ----
  draw.content(P(640, 28), text(size: 9.5pt)[uk_os_OSGM15_GB.tif [m]])

  // ---- 右侧灰度色标（10 级） ----
  let bx0 = 1222
  let bx1 = 1262
  let by0 = 200
  let by1 = 710
  let nb = 10
  let bh = (by1 - by0) / nb
  for i in range(nb) {
    draw.rect(P(bx0, by0 + i * bh), P(bx1, by0 + (i + 1) * bh), fill: grays.at(i), stroke: none)
  }
  draw.rect(P(bx0, by0), P(bx1, by1), stroke: black + 0.7pt)
  for (v, yy) in ((55, 265), (50, 430), (45, 592)) {
    draw.line(P(bx0, yy), P(bx0 - 8, yy), stroke: 0.8pt + black)
    draw.content(P(bx0 - 24, yy), text(size: 8pt)[#v])
  }
})
