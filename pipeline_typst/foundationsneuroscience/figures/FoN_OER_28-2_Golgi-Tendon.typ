// ============================================================
//  图：高尔基腱器官（FoN_OER_28-2_Golgi-Tendon，1281x~550）
//  左：肌纤维；中央：腱器官囊（内含黑色胶原纤维网与红色 Ib 传入轴突分支）；
//  右：肌腱；下方图例 Axon（红）与 Collagen fibers（黑）。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 550 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 550), fill: white, stroke: none)

  // ---------- 左侧肌纤维（粉色束） ----------
  for i in range(4) {
    draw.circle(P(200 + i * 22, 250 + (i - 1) * 16), radius: (26 * u, 20 * u), fill: rgb("#f0c8c8"), stroke: 1.4pt + black)
  }
  for i in range(4) {
    draw.circle(P(210 + i * 22, 270 + (i - 1) * 16), radius: (26 * u, 20 * u), fill: rgb("#f0c8c8"), stroke: 1.4pt + black)
  }
  // 肌纤维→腱器官的过渡（浅灰锥形）
  draw.line(..(P(290, 220), P(360, 170), P(420, 170), P(420, 350), P(360, 350), P(290, 300)), close: true, fill: rgb("#f4e8e8"), stroke: 1.6pt + black)

  // ---------- 中央腱器官囊（梭形） ----------
  draw.line(..(P(400, 180), P(520, 160), P(700, 155), P(860, 160), P(950, 190), P(980, 260), P(950, 330), P(860, 360), P(700, 365), P(520, 360), P(400, 340), P(370, 260)), close: true, fill: rgb("#f4f4f4"), stroke: 2pt + black)
  // 胶原纤维网（黑色交织曲线）
  for k in range(14) {
    let y = 180 + k * 12
    draw.bezier(P(410, y), P(600, y + 30), P(490, y + 26), P(550, y - 6), stroke: 1.2pt + black)
    draw.bezier(P(600, y + 30), P(760, y - 10), P(670, y + 2), P(720, y + 12), stroke: 1.2pt + black)
    draw.bezier(P(760, y - 10), P(940, y + 24), P(840, y + 22), P(890, y + 4), stroke: 1.2pt + black)
  }
  // Ib 传入轴突（红色）分支进入囊内
  draw.bezier(P(650, 30), P(650, 150), P(655, 90), P(645, 130), stroke: 2.6pt + rgb("#c83030"))
  draw.bezier(P(650, 150), P(610, 230), P(635, 185), P(620, 215), stroke: 2.6pt + rgb("#c83030"))
  draw.bezier(P(610, 230), P(700, 250), P(650, 245), P(680, 240), stroke: 2.2pt + rgb("#c83030"))
  draw.bezier(P(610, 230), P(480, 235), P(550, 220), P(515, 228), stroke: 2.2pt + rgb("#c83030"))
  draw.bezier(P(700, 250), P(820, 230), P(760, 245), P(795, 235), stroke: 2.2pt + rgb("#c83030"))
  draw.bezier(P(700, 250), P(640, 310), P(675, 285), P(650, 300), stroke: 2.2pt + rgb("#c83030"))
  draw.bezier(P(480, 235), P(430, 260), P(455, 250), P(440, 258), stroke: 2.2pt + rgb("#c83030"))
  draw.bezier(P(820, 230), P(880, 255), P(850, 245), P(870, 252), stroke: 2.2pt + rgb("#c83030"))
  // 轴突终末小分支
  for (x, y) in ((450, 245), (770, 240), (650, 290), (870, 250)) {
    draw.line(P(x, y), P(x + 14, y - 8), stroke: 1.6pt + rgb("#c83030"))
    draw.line(P(x, y), P(x + 10, y + 10), stroke: 1.6pt + rgb("#c83030"))
  }

  // ---------- 右侧肌腱（灰色横纹） ----------
  draw.rect(P(970, 190), P(1150, 350), fill: rgb("#d8d8d8"), stroke: 1.8pt + black)
  for i in range(8) {
    draw.line(P(975, 205 + i * 18), P(1145, 205 + i * 18), stroke: 1pt + DGRAY)
  }

  // ---------- 标签 ----------
  T(P(300, 60), [肌纤维], size: 12pt)
  ARR(P(300, 80), P(265, 200), stroke: 1pt + black, scale: 0.45)
  T(P(780, 50), [Ib 类], size: 12pt)
  T(P(780, 80), [传入轴突], size: 12pt)
  ARR(P(760, 100), P(660, 140), stroke: 1pt + black, scale: 0.45)
  T(P(1100, 80), [肌腱], size: 12pt)
  ARR(P(1100, 100), P(1080, 185), stroke: 1pt + black, scale: 0.45)

  // 图例
  draw.rect(P(780, 400), P(806, 426), fill: rgb("#c83030"), stroke: 1.2pt + black)
  T(P(820, 413), [轴突], size: 11pt, anchor: "start")
  draw.rect(P(780, 450), P(806, 476), fill: black, stroke: 1.2pt + black)
  T(P(820, 463), [胶原纤维], size: 11pt, anchor: "start")
})
