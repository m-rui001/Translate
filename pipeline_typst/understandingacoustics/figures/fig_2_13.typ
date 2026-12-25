// 图 2.13：共振曲线（信号幅值随频率变化）与 Q₁、f₁、A₁ 拟合参数表
#set page(width: 14cm, height: 11.2cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 14pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 874
#let H = 700
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let orange = rgb("#e07a2a")

// x：900 @ 88 → 1300 @ 790；y：0 @ 630 → 7 @ 18
#let fx(f) = 88 + (f - 900) / 400 * 702
#let fy(a) = 630 - a / 7 * 612

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(88, 630), P(792, 630), stroke: 2pt + ink)
  draw.line(P(88, 630), P(88, 14), stroke: 2pt + ink)
  // x 轴刻度 900..1300
  for k in range(0, 5) {
    let x = fx(900 + k * 100)
    draw.line(P(x, 630), P(x, 640), stroke: 1.8pt + ink)
    let lab = if k == 0 { "900" } else if k == 4 { "1,300" } else { "1,#(k * 100)" }
    draw.content(P(x, 668), anchor: "center", text(size: 17pt, fill: ink)[#lab])
  }
  // y 轴刻度 0..7
  for k in range(0, 8) {
    let y = fy(k)
    draw.line(P(78, y), P(88, y), stroke: 1.8pt + ink)
    draw.content(P(66, y), anchor: "east", text(size: 17pt, fill: ink)[#k])
  }
  // 拟合曲线（含基线 1.2）
  let fit = range(0, 401).map(i => {
    let f = 900 + i
    let a = 1.2 + 5.65 / (1 + calc.pow((f - 1107.3) / 29.5, 2))
    P(fx(f), fy(a))
  })
  draw.line(..fit, stroke: (paint: rgb("#c03030"), thickness: 1.8pt, dash: (5pt, 4pt)))
  // 测量点：黑圆点（基线散点）与橙色菱形（共振峰附近）
  let dots = ((905, 1.15), (920, 1.35), (940, 1.42), (960, 1.5), (980, 1.62), (1000, 1.85),
    (1020, 2.2), (1040, 2.6), (1060, 3.2), (1080, 4.2), (1100, 5.5), (1115, 6.55),
    (1130, 5.65), (1145, 4.45), (1160, 3.3), (1180, 2.5), (1200, 2.05), (1220, 1.75),
    (1240, 1.55), (1260, 1.42), (1280, 1.32), (1295, 1.22))
  for (f, a) in dots {
    draw.circle(P(fx(f), fy(a)), radius: 6 * u, fill: ink, stroke: none)
  }
  let markers = ((952, 1.75), (978, 1.68), (1008, 2.28), (1028, 2.72), (1048, 3.45), (1059, 3.85),
    (1088, 5.45), (1105, 6.6), (1112, 6.68), (1129, 5.55), (1147, 4.4), (1161, 3.4), (1176, 2.82),
    (1194, 2.6), (1205, 2.35), (1227, 2.2), (1246, 1.72), (1268, 1.5), (1281, 1.55))
  for (f, a) in markers {
    let (px, py) = P(fx(f), fy(a))
    let s = 7 * u
    draw.line((px, py - s), (px + s, py), (px, py + s), (px - s, py), close: true, fill: orange, stroke: none)
  }
  // 右上参数表
  draw.rect(P(530, 45), P(862, 185), stroke: 2pt + ink)
  draw.line(P(610, 45), P(610, 185), stroke: 1.6pt + ink)
  draw.line(P(750, 45), P(750, 185), stroke: 1.6pt + ink)
  draw.line(P(530, 92), P(862, 92), stroke: 1.6pt + ink)
  draw.line(P(530, 138), P(862, 138), stroke: 1.6pt + ink)
  draw.content(P(570, 68), anchor: "center", text(size: 19pt, fill: ink)[Q₁])
  draw.content(P(680, 68), anchor: "center", text(size: 19pt, fill: ink)[18.75])
  draw.content(P(570, 115), anchor: "center", text(size: 19pt, fill: ink)[f₁])
  draw.content(P(680, 115), anchor: "center", text(size: 19pt, fill: ink)[1,107.3])
  draw.content(P(806, 115), anchor: "center", text(size: 19pt, fill: ink)[Hz])
  draw.content(P(570, 162), anchor: "center", text(size: 19pt, fill: ink)[A₁])
  draw.content(P(680, 162), anchor: "center", text(size: 19pt, fill: ink)[6.839])
  draw.content(P(806, 162), anchor: "center", text(size: 19pt, fill: ink)[V_ac])
  // 轴标题
  draw.content(P(26, 324), anchor: "center", text(size: 19pt, fill: ink, rotate(-90deg, reflow: true)[Signal Amplitude [V_rms]]))
  draw.content(P(440, 692), anchor: "center", text(size: 19pt, fill: ink)[Frequency [Hz]])
})
