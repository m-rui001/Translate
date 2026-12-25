// ============================================================
//  图：双耳强度差（FoN_OER_30-4_Interaural-Intensity-Difference-1，1281x~650）
//  双耳经听神经投射到脑干：内侧斜方体核（红三角）与外侧上橄榄核
//  （蓝色），由二者比较双耳声音强度差。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 650 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 650), fill: white, stroke: none)

  // 脑干横切面
  let cx = 520
  let cy = 280
  let w = 320
  let h = 240
  draw.bezier(P(cx - w, cy - h / 2), P(cx, cy - h * 0.52), P(cx - w / 2, cy - h * 0.56), P(cx - w / 4, cy - h * 0.52), stroke: 2pt + black)
  draw.bezier(P(cx, cy - h * 0.52), P(cx + w, cy - h / 2), P(cx + w / 4, cy - h * 0.52), P(cx + w / 2, cy - h * 0.56), stroke: 2pt + black)
  draw.bezier(P(cx + w, cy - h / 2), P(cx + w, cy + h / 2), P(cx + w * 1.06, cy), P(cx + w, cy + h / 4), stroke: 2pt + black)
  draw.bezier(P(cx + w, cy + h / 2), P(cx, cy + h * 0.52), P(cx + w / 2, cy + h * 0.56), P(cx + w / 4, cy + h * 0.52), stroke: 2pt + black)
  draw.bezier(P(cx, cy + h * 0.52), P(cx - w, cy + h / 2), P(cx - w / 4, cy + h * 0.52), P(cx - w / 2, cy + h * 0.56), stroke: 2pt + black)
  draw.bezier(P(cx - w, cy + h / 2), P(cx - w, cy - h / 2), P(cx - w * 1.06, cy + h / 4), P(cx - w * 1.06, cy), stroke: 2pt + black)
  // 浅色沟回纹理
  for (x, y) in ((420, 330), (450, 345), (610, 330), (640, 345), (380, 300), (660, 300)) {
    draw.bezier(P(x, y), P(x + 40, y + 8), P(x + 15, y), P(x + 30, y + 5), stroke: 1.4pt + rgb("#9a9a9a"))
  }
  // 背侧小核团（浅蓝）
  draw.circle(P(490, 190), radius: (18 * u, 10 * u), fill: rgb("#9fc0e0"), stroke: 1.4pt + black)
  draw.circle(P(550, 190), radius: (18 * u, 10 * u), fill: rgb("#9fc0e0"), stroke: 1.4pt + black)

  // 耳（左、右）
  let ear(cx, cy, side) = {
    draw.bezier(P(cx, cy - 50), P(cx + side * 45, cy - 70), P(cx + side * 22, cy - 65), P(cx + side * 38, cy - 60), stroke: 2pt + black)
    draw.bezier(P(cx + side * 45, cy - 70), P(cx + side * 60, cy - 5), P(cx + side * 55, cy - 40), P(cx + side * 60, cy - 20), stroke: 2pt + black)
    draw.bezier(P(cx + side * 60, cy - 5), P(cx + side * 45, cy + 60), P(cx + side * 55, cy + 30), P(cx + side * 50, cy + 45), stroke: 2pt + black)
    draw.bezier(P(cx + side * 45, cy + 60), P(cx, cy + 40), P(cx + side * 22, cy + 55), P(cx + side * 8, cy + 45), stroke: 2pt + black)
    draw.bezier(P(cx, cy + 40), P(cx, cy - 50), P(cx - side * 8, cy + 5), P(cx - side * 8, cy - 25), stroke: 2pt + black)
    draw.circle(P(cx + side * 28, cy - 8), radius: (15 * u, 24 * u), fill: rgb("#f4d0c8"), stroke: 1.6pt + black)
    // 耳蜗
    for i in range(3) {
      draw.arc(P(cx + side * 5, cy + 70), start: 0deg, stop: 330deg, radius: (24 - i * 6.5) * u, stroke: 2pt + black)
    }
  }
  ear(100, 230, -1)
  ear(940, 230, 1)

  // 听神经（耳 -> 耳蜗核）
  draw.bezier(P(140, 300), P(210, 340), P(170, 320), P(195, 335), stroke: 2.4pt + black)
  draw.bezier(P(900, 300), P(830, 340), P(870, 320), P(845, 335), stroke: 2.4pt + black)
  // 耳蜗核（蓝色椭圆）
  draw.circle(P(255, 360), radius: (34 * u, 16 * u), fill: rgb("#7fb0dc"), stroke: 2pt + black)
  draw.circle(P(785, 360), radius: (34 * u, 16 * u), fill: rgb("#7fb0dc"), stroke: 2pt + black)

  // 斜方体纤维交叉（左右交错）
  draw.bezier(P(280, 380), P(430, 420), P(350, 410), P(400, 420), stroke: 2pt + black)
  draw.bezier(P(760, 380), P(610, 420), P(690, 410), P(640, 420), stroke: 2pt + black)
  // 外侧上橄榄核（蓝色，左右各一）
  for (x, y) in ((380, 400), (660, 400)) {
    draw.circle(P(x, y), radius: (36 * u, 18 * u), fill: rgb("#7fb0dc"), stroke: 2pt + black)
    draw.bezier(P(x - 20, y), P(x, y - 10), P(x - 10, y - 8), P(x - 4, y - 9), stroke: 1.6pt + black)
    draw.bezier(P(x, y - 10), P(x + 20, y), P(x + 8, y - 8), P(x + 16, y - 4), stroke: 1.6pt + black)
    draw.bezier(P(x + 20, y), P(x, y + 10), P(x + 12, y + 8), P(x + 6, y + 9), stroke: 1.6pt + black)
    draw.bezier(P(x, y + 10), P(x - 20, y), P(x - 8, y + 8), P(x - 16, y + 4), stroke: 1.6pt + black)
  }
  // 内侧斜方体核（红三角，居中）
  draw.line(..(P(520, 385), P(545, 430), P(495, 430)), close: true, fill: rgb("#c0302a"), stroke: 2pt + black)
  // 通向内侧核的纤维
  draw.bezier(P(300, 380), P(490, 415), P(390, 405), P(440, 415), stroke: 2pt + black)
  draw.bezier(P(740, 380), P(560, 415), P(660, 405), P(610, 415), stroke: 2pt + black)

  // 标签
  T(P(230, 545), [外侧], size: 13pt, anchor: "end")
  T(P(230, 573), [上橄榄核], size: 13pt, anchor: "end")
  draw.line(P(240, 540), P(350, 432), stroke: 1.8pt + black)
  T(P(520, 570), [内侧核团], size: 13pt)
  T(P(520, 598), [  斜方体], size: 13pt)
  draw.line(P(520, 545), P(520, 445), stroke: 1.8pt + black)
})
