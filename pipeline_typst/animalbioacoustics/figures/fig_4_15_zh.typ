// 图 4.15 左侧：均方声压谱密度与积分频带；右侧：1/1、1/3、1/12 倍频带级与谱密度级
#set page(width: 14cm, height: 6.16cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1095
#let H = 482
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let blue = rgb("#1f3fa8")
#let red = rgb("#d02020")
#let green = rgb("#2a9a2a")
#let grey = luma(90)
#let gl = luma(175)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 左图：均方声压谱密度 ============
  let x0 = 60
  let x1 = 420
  let y0 = 28
  let y1 = 420
  // 坐标轴（带箭头）
  draw.line(P(x0, y1), P(x0, y0), stroke: 1.4pt + ink)
  draw.line(..(P(x0, y0), P(x0 - 7, y0 + 14), P(x0 + 7, y0 + 14)), close: true, fill: ink, stroke: none)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.4pt + ink)
  draw.line(..(P(x1, y1), P(x1 - 14, y1 - 7), P(x1 - 14, y1 + 7)), close: true, fill: ink, stroke: none)
  // 轴标题
  draw.content(P(22, (y0 + y1) / 2), anchor: "center", text(size: 10pt, fill: ink, rotate(-90deg, reflow: true)[均方声压谱密度]))
  draw.content(P(340, y1 - 12), anchor: "center", text(size: 10pt, fill: ink)[频率])
  // 频谱曲线：主峰群（约 80..240），之后平滑衰减
  let spec = ((60, 235), (80, 238), (100, 248), (118, 268), (132, 310), (140, 330), (146, 260), (152, 168), (160, 118), (166, 150), (174, 240), (180, 300), (186, 248), (192, 175), (200, 145), (208, 170), (216, 248), (224, 292), (232, 240), (240, 205), (250, 228), (260, 272), (270, 250), (280, 252), (290, 278), (300, 310), (310, 288), (320, 270), (330, 300), (340, 328), (348, 296), (356, 280), (364, 300), (372, 322), (380, 340), (392, 380), (408, 405))
  draw.line(..spec.map(((x, y)) => P(x, y)), stroke: 2.6pt + blue)
  // 两条黑色竖向虚线 f_low / f_up
  draw.line(P(158, 52), P(158, y1), stroke: (paint: ink, thickness: 1.4pt, dash: (6pt, 4pt)))
  draw.line(P(290, 52), P(290, y1), stroke: (paint: ink, thickness: 1.4pt, dash: (6pt, 4pt)))
  draw.content(P(158, y1 + 26), anchor: "center", text(size: 12pt, style: "italic", fill: ink)[f#sub[低]])
  draw.content(P(290, y1 + 26), anchor: "center", text(size: 12pt, style: "italic", fill: ink)[f#sub[上]])
  // 红色水平线（平均均方声压）
  draw.line(P(162, 258), P(288, 258), stroke: 3.2pt + red)
  draw.content(P(330, 170), anchor: "center", text(size: 15pt, fill: red)[p̄#super[2]#sub[f]])

  // ============ 右图：带级与谱密度级 ============
  let bx0 = 480
  let bx1 = 1080
  let by0 = 36
  let by1 = 440
  draw.line(P(bx0, by0), P(bx0, by1), stroke: 1.2pt + ink)
  draw.line(P(bx0, by1), P(bx1, by1), stroke: 1.2pt + ink)
  // 网格与 y 轴刻度（30..90）
  let fy(v) = by1 - (v - 25) / 65 * (by1 - by0)
  for v in range(6).map(i => 30 + i * 10) {
    draw.line(P(bx0, fy(v)), P(bx1, fy(v)), stroke: 0.3pt + luma(215))
    draw.line(P(bx0 - 6, fy(v)), P(bx0, fy(v)), stroke: 0.7pt + ink)
    draw.content(P(bx0 - 12, fy(v)), anchor: "east", text(size: 11pt, fill: ink)[#v])
  }
  // x 轴对数网格（约 10 Hz .. 20 kHz），用象素 x 480..1080 近似放置对数刻度
  for i in range(1, 18) {
    let x = bx0 + (bx1 - bx0) * i / 18
    draw.line(P(x, by0), P(x, by1), stroke: (paint: luma(200), thickness: 0.3pt, dash: (1pt, 2pt)))
  }
  draw.content(P(bx0 + 16, (by0 + by1) / 2), anchor: "center", text(size: 7pt, fill: ink, rotate(-90deg, reflow: true)[频带级 [dB re 1 Pa²]]))

  // 黑色 1/1 倍频带级（阶梯折线）
  let oct = ((490, 71), (540, 71), (540, 81), (600, 81), (600, 84), (650, 84), (650, 86), (700, 86), (700, 84), (760, 84), (760, 82), (820, 82), (820, 81), (880, 81), (880, 79), (940, 79), (940, 77), (980, 77), (980, 75), (1010, 75), (1010, 74), (1060, 74), (1060, 74))
  draw.line(..oct.map(((x, v)) => P(x, fy(v))), stroke: 1.2pt + ink)
  // 红色 1/3 倍频带级（密阶梯）
  let third = ()
  let lv3 = (75, 82, 79, 80, 81, 81.5, 82.5, 83, 84, 84.5, 84.8, 85, 85.3, 84.8, 84.3, 84, 83.5, 83, 82.3, 81.5, 80.5, 79.5, 78.5, 77.8, 77, 76.2, 75.5, 74.5, 73.5, 72.5, 71.5, 71, 70.5, 70.3, 70.8, 71.5, 72, 72.5, 72.8, 73.2)
  for i in range(lv3.len()) {
    let x = 490 + i * 14
    third.push(P(x, fy(lv3.at(i))))
    third.push(P(x + 14, fy(lv3.at(i))))
  }
  draw.line(..third, stroke: 1.1pt + red)
  // 绿色 1/12 倍频带级
  let twelfth = ()
  let lv12 = ()
  for i in range(56) {
    let v = 66 + 13 * calc.exp(-calc.pow((i - 12) / 12, 2)) + 2 * calc.sin(i * 0.7)
    if i > 36 { v -= (i - 36) * 0.36 }
    lv12.push(v)
    let x = 490 + i * 10
    twelfth.push(P(x, fy(v)))
    twelfth.push(P(x + 10, fy(v)))
  }
  draw.line(..twelfth, stroke: 1.0pt + green)
  // 蓝色谱密度级曲线
  let sd = ()
  for i in range(0, 150) {
    let t = i / 149
    let x = 500 + t * 570
    let v = 58 + 4 * calc.sin(t * 2.2) * (1 - t) - 18 * calc.pow(calc.max(0, t - 0.25), 1.2) * 1.7 + 4 * calc.pow(calc.max(0, t - 0.85), 1.4) * 2.2
    if t < 0.18 { v = 57 + 12 * t }
    sd.push(P(x, fy(v)))
  }
  draw.line(..sd, stroke: 2.0pt + blue)
  // 曲线文字标注
  draw.content(P(800, 80), anchor: "center", text(size: 11pt, fill: ink)[倍频程带级])
  draw.content(P(640, 160), anchor: "center", text(size: 11pt, fill: ink)[1/3 倍频程带级])
  draw.content(P(590, 240), anchor: "center", text(size: 11pt, fill: ink)[1/12 倍频程带级])
  draw.content(P(660, 350), anchor: "center", text(size: 11pt, fill: ink)[谱密度级（1 Hz 带宽级）])
})
