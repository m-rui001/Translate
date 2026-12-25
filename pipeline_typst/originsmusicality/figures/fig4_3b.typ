// 图 4-3（C、D）　双声部偏差条件时序与细胞发放热图（CeTZ 重绘）
// C：2 voice deviant condition 与 2 voice control condition 两种条件下的
//    高音（B♭4）/低音（G3）先后呈现时序（500–5000 ms）；
// D：Standard、Low tone early、High tone early 三种条件的发放计数灰度热图
//    （横轴 Time 0–500 ms，纵轴 CF 0.2–5 kHz，灰度标尺 0–80 spikes）。
// 注：D 中热图为按原图结构与灰度分布重绘的矢量示意。
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#set page(width: 13cm, height: 695 / 675 * 13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let W = 675
#let H = 695
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let g(v) = luma(calc.clamp(v, 0, 255) / 255 * 100%)

#context canvas({
  rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ═══════════ 面板 C ═══════════
  content(P(2, 2), anchor: "north-west", text(size: 9pt)[C])
  // 圆角条件框
  rect(P(4, 37), P(102, 85), radius: 10, fill: g(212), stroke: 1.2pt + black)
  rect(P(4, 147), P(102, 195), radius: 10, fill: g(212), stroke: 1.2pt + black)
  content(P(53, 53), anchor: "center", text(size: 8.2pt)[双声部偏差])
  content(P(53, 67), anchor: "center", text(size: 8.2pt)[条件])
  content(P(53, 163), anchor: "center", text(size: 8.2pt)[双声部对照])
  content(P(53, 177), anchor: "center", text(size: 8.2pt)[条件])

  // 坐标轴
  line(P(106, 8), P(106, 217), stroke: 1.1pt + black)
  line(P(106, 217), P(652, 217), stroke: 1.1pt + black)
  line(P(652, 217), P(636, 208), P(636, 226), close: true, fill: black, stroke: black)

  let evx = (157, 207, 257, 307, 358, 408, 458, 508, 558, 609)
  let times = ("500", "1000", "1500", "2000", "2500", "3000", "3500", "4000", "4500", "5000")
  for (i, x) in evx.enumerate() {
    line(P(x, 217), P(x, 224), stroke: 0.8pt + black)
    content(P(x - 2, 230), anchor: "north", angle: -55deg, text(size: 7.6pt)[#times.at(i)])
  }
  content(P(355, 268), anchor: "center", text(size: 8.4pt)[时间])

  // 音符对：高音 B♭4（上）与低音 G3（下）；early 音用灰色并向左偏移
  let notehead(x, y, gray: false) = circle(P(x, y), radius: (3.2 * u, 2.5 * u),
    fill: if gray { g(160) } else { black }, stroke: 0.5pt + black)
  let stem(x, y) = line(P(x + 2.8, y - 2), P(x + 2.8, y - 20), stroke: 0.8pt + black)
  let pair(x, dy: 0, hi-early: false, lo-early: false) = {
    let (hx, hy, hg) = if hi-early { (x - 12, 67 + dy, true) } else { (x, 75 + dy, false) }
    let (lx, ly, lg) = if lo-early { (x - 12, 77 + dy, true) } else { (x, 85 + dy, false) }
    notehead(hx, hy, gray: hg); stem(hx, hy)
    notehead(lx, ly, gray: lg); stem(lx, ly)
    if not hi-early and not lo-early {
      line(P(x, 75 + dy), P(x, 85 + dy), stroke: 1.2pt + black)
    }
  }
  // 上排：deviant condition
  for i in range(10) {
    let x = evx.at(i)
    if i == 4 { pair(x, hi-early: true) } else if i == 8 { pair(x, lo-early: true) } else { pair(x) }
  }
  // 下排：control condition（低/高音提前各半交替）
  for i in range(10) {
    let x = evx.at(i)
    if calc.rem(i, 2) == 0 { pair(x, dy: 88, lo-early: true) } else { pair(x, dy: 88, hi-early: true) }
  }
  // 音符标签与引线
  content(P(122, 65), anchor: "east", text(size: 7.4pt)[B♭4])
  content(P(122, 82), anchor: "east", text(size: 7.4pt)[G3])
  line(P(124, 65), P(140, 65), stroke: 0.6pt + black)
  line(P(124, 82), P(140, 82), stroke: 0.6pt + black)
  content(P(122, 163), anchor: "east", text(size: 7.4pt)[B♭4])
  content(P(122, 180), anchor: "east", text(size: 7.4pt)[G3])
  line(P(124, 163), P(140, 163), stroke: 0.6pt + black)
  line(P(124, 180), P(140, 180), stroke: 0.6pt + black)

  // 条件说明文字
  content(P(215, 34), anchor: "center", text(size: 7.2pt)[同时起始])
  content(P(215, 45), anchor: "center", text(size: 7.2pt)[标准刺激（80%）])
  content(P(392, 34), anchor: "center", text(size: 7.2pt)[高音提前])
  content(P(392, 45), anchor: "center", text(size: 7.2pt)[偏差刺激（10%）])
  content(P(560, 34), anchor: "center", text(size: 7.2pt)[低音提前])
  content(P(560, 45), anchor: "center", text(size: 7.2pt)[偏差刺激（10%）])
  content(P(185, 116), anchor: "center", text(size: 7.2pt)[低音提前])
  content(P(185, 127), anchor: "center", text(size: 7.2pt)[“标准”（50%）])
  content(P(300, 116), anchor: "center", text(size: 7.2pt)[高音提前])
  content(P(300, 127), anchor: "center", text(size: 7.2pt)[“标准”（50%）])

  // ═══════════ 面板 D ═══════════
  content(P(2, 286), anchor: "north-west", text(size: 9pt)[D])
  let panels = ((title: "标准刺激", y0: 310, y1: 392), (title: "低音提前", y0: 440, y1: 523), (title: "高音提前", y0: 575, y1: 657))
  let px0 = 108
  let px1 = 518
  for (pi, pl) in panels.enumerate() {
    let y0 = pl.y0
    let y1 = pl.y1
    content(P(300, y0 - 18), anchor: "center", text(size: 8.4pt)[#pl.title])
    // 背景深灰（自发发放）
    rect(P(px0, y0), P(px1, y1), fill: g(62), stroke: 1pt + black)
    // 刺激期间（约 55–370 ms）的亮带与像素化发放块
    let xa = px0 + (px1 - px0) * 55 / 520
    let xb = px0 + (px1 - px0) * 370 / 520
    let rows = 22
    for r in range(rows) {
      let yy0 = y0 + (y1 - y0) * r / rows
      let yy1 = y0 + (y1 - y0) * (r + 1) / rows
      // 频率方向上的强度轮廓：中心频段较亮、两端较暗
      let fc = 1 - calc.abs((r + 0.5) / rows - 0.45) * 1.6
      // 分块绘制以模拟像素噪声
      let (sx, w) = (xa, xb - xa)
      let cells = 34
      for c in range(cells) {
        let q1 = calc.sin(c * 12.9898 + r * 78.233 + pi * 37.719) * 43758.5453
        let f1 = q1 - calc.floor(q1)
        let q2 = calc.sin(c * 39.346 + r * 11.135 + pi * 7.13) * 23421.631
        let f2 = q2 - calc.floor(q2)
        let decay = calc.exp(-((c / cells) * 1.8))
        let base = if pi == 0 { 175 + 70 * decay * (0.5 + 0.5 * f1) } else if pi == 1 { 170 + 75 * decay * (0.5 + 0.5 * f2) } else { 180 + 65 * decay * (0.5 + 0.5 * f1) }
        let lowboost = if pi == 1 and r > rows * 0.72 { 40 } else if pi == 2 and r < rows * 0.3 { 35 } else { 0 }
        let bri = calc.clamp(base * fc + lowboost + 30 * (f1 - 0.5), 55, 240)
        let c0 = sx + w * c / cells
        let c1 = sx + w * (c + 1) / cells
        rect(P(c0, yy0), P(c1, yy1), fill: g(bri), stroke: none)
      }
    }
    // 坐标刻度
    for (k, lab) in ((0, "0"), (1, "100"), (2, "200"), (3, "300"), (4, "400"), (5, "500")) {
      let xx = px0 + (px1 - px0) * k / 5
      line(P(xx, y1), P(xx, y1 + 4), stroke: 0.6pt + black)
      content(P(xx, y1 + 6), anchor: "north", text(size: 7pt)[#lab])
    }
    for (k, lab) in ((0, "0.2"), (1, "0.5"), (2, "1"), (3, "2"), (4, "5")) {
      let yy = y1 - (y1 - y0) * (k + 0.5) / 5
      line(P(px0 - 4, yy), P(px0, yy), stroke: 0.6pt + black)
      content(P(px0 - 6, yy), anchor: "east", text(size: 7pt)[#lab])
    }
    // 面板 D 左侧 CF 标签（仅中间图）
  }
  content(P(72, 485), anchor: "center", angle: 90deg, text(size: 8pt)[CF（kHz）])
  content(P(300, 686), anchor: "center", text(size: 8.4pt)[时间（ms）])

  // 灰度标尺（右侧）
  let cbx0 = 535
  let cbx1 = 562
  let cby0 = 440
  let cby1 = 523
  let nn = 30
  for i in range(nn) {
    let t = i / (nn - 1)
    let yy0 = cby0 + (cby1 - cby0) * i / nn
    let yy1 = cby0 + (cby1 - cby0) * (i + 1) / nn
    rect(P(cbx0, yy0), P(cbx1, yy1), fill: g(30 + 195 * t), stroke: none)
  }
  rect(P(cbx0, cby0), P(cbx1, cby1), fill: none, stroke: 1pt + black)
  for (k, lab) in ((0, "0"), (1, "20"), (2, "40"), (3, "60"), (4, "80")) {
    let yy = cby1 - (cby1 - cby0) * k / 4
    line(P(cbx1, yy), P(cbx1 + 4, yy), stroke: 0.6pt + black)
    content(P(cbx1 + 6, yy), anchor: "west", text(size: 7pt)[#lab])
  }
  content(P(596, 482), anchor: "center", angle: 90deg, text(size: 8pt)[放电数])
})
