// =====================================================================
// 图 4.11 —— 适应性突变与应激
// 原图：pipeline_typst/bacterialgenomes/figures/fig4.11.png（1504×1571）
// 实验室进化获得的乙醇耐受菌株突变率（相对野生型）与乙醇耐受百分比的关系；
// 红色=高乙醇耐受/高突变率，蓝色=低乙醇耐受/低突变率。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1504
#set page(width: W * 1cm, height: 1571 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let red = rgb("#e02020")
#let blue = rgb("#1f45c8")

#context canvas({
  draw.rect(P(0, 0), P(1504, 1571), fill: white, stroke: none)

  // 坐标映射：x 4.5..8.8 → 420..1420；y 0..30 → 1180..120（在 10 与 15 间有断轴）
  // 为简单起见使用连续映射，断轴以两条斜线标记
  let xv(v) = 420 + (v - 4.5) / 4.3 * (1420 - 420)
  let yv(v) = 1180 - v / 30 * (1180 - 120)

  // 面板字母与说明
  draw.content(P(102, 70), text(size: 22pt)[a.], anchor: "north-west")
  draw.content(P(980, 18), text(size: 22pt, weight: "bold", fill: red)[高乙醇耐受], anchor: "north-west")
  draw.content(P(980, 88), text(size: 22pt, weight: "bold", fill: red)[高突变率], anchor: "north-west")
  draw.content(P(1000, 1245), text(size: 17pt, weight: "bold", fill: blue)[低乙醇耐受], anchor: "north-west")
  draw.content(P(1000, 1320), text(size: 17pt, weight: "bold", fill: blue)[低突变率], anchor: "north-west")

  // 坐标轴
  draw.line(P(322, 120), P(322, 1180), stroke: 2pt)
  draw.line(P(322, 1180), P(1420, 1180), stroke: 2pt)
  // y 轴刻度
  for (v, lab) in ((0, "0"), (5, "5"), (10, "10"), (20, "20"), (30, "30")) {
    let yy = if v == 20 { 330 } else if v == 30 { 110 } else { yv(v) }
    draw.line(P(322, yy), P(296, yy), stroke: 1.5pt)
    draw.content(P(280, yy), text(size: 19pt)[#lab], anchor: "east")
  }
  // 轴标题
  draw.content(P(100, 480), text(size: 24pt, weight: "bold", rotate(-90deg, reflow: true)[突变率]), anchor: "center")
  draw.content(P(100, 720), text(size: 24pt, weight: "bold", rotate(-90deg, reflow: true)[（相对于野生型）]), anchor: "center")
  // x 轴刻度
  for v in (5, 6, 7, 8) {
    draw.line(P(xv(v), 1180), P(xv(v), 1200), stroke: 2pt)
    draw.content(P(xv(v), 1222), text(size: 19pt)[#v], anchor: "center")
  }
  draw.content(P(900, 1495), text(size: 28pt, weight: "bold")[乙醇耐受百分比], anchor: "center")

  // Wild type 参考线与灰色带
  draw.rect(P(322, yv(0)), P(1420, yv(21.0 / 30 * 30 / 21 * 0 + 1.0)), fill: rgb("#e6e6e6"), stroke: none)
  let ywt = yv(1.0)
  draw.line(P(322, ywt), P(1420, ywt), stroke: (paint: black, thickness: 1.8pt, dash: "dashed"))
  draw.content(P(300, ywt), text(size: 19pt)[野生型], anchor: "east")

  // 数据点：(x, y, 标签, 标签偏移 dx, dy, 颜色)
  let pts = (
    (8.18, 19.5, "E1", -40, 0, red),
    (7.02, 9.0, "E12", -70, 0, red),
    (7.75, 8.9, "E2", -55, 0, red),
    (8.08, 4.55, "E5", -60, 0, red),
    (7.42, 3.95, "E9", -60, 0, red),
    (8.38, 2.75, "E19", -85, 10, red),
    (8.60, 2.75, "E14", -20, 90, red),
    (4.92, 1.35, "E17", -20, -30, blue),
    (4.95, 1.05, "E3", -10, 60, blue),
    (5.15, 0.95, "E7", 0, 80, blue),
    (5.45, 1.05, "E4", -60, 0, blue),
    (5.98, 1.55, "E16", -70, -5, blue),
    (5.98, 1.30, "E15", -120, 25, blue),
    (6.00, 1.02, "E13", 10, 105, blue),
    (6.02, 0.70, "E18", 55, 140, blue),
  )
  // 误差棒
  let errs = (25, 75, 75, 28, 60, 25, 22, 15, 30, 25, 15, 15, 15, 15, 15)
  for i in range(pts.len()) {
    let p = pts.at(i)
    let xx = xv(p.at(0))
    let yy = yv(p.at(1))
    let e = errs.at(i) * 2.0
    draw.line(P(xx, yy - e), P(xx, yy + e), stroke: 1.6pt + black)
    draw.circle(P(xx, yy), radius: 7pt, fill: p.at(5), stroke: none)
    draw.content(P(xx + p.at(3), yy + p.at(4)), text(size: 20pt, weight: "bold", fill: p.at(5))[#(p.at(2))], anchor: "center")
  }

  // ================= 插图 b =================
  draw.rect(P(332, 100), P(812, 490), stroke: 2pt, fill: white)
  draw.content(P(575, 122), text(size: 15pt, weight: "bold")[相对突变率], anchor: "center")
  draw.content(P(772, 160), text(size: 20pt, weight: "bold")[b.], anchor: "center")
  let ix(v) = 420 + (v - 5) / 3.5 * 320
  let iy(v) = 390 - (v - 1) / 24 * 280
  draw.line(P(450, 380), P(450, 150), stroke: 1.6pt)
  draw.line(P(450, 380), P(790, 380), stroke: 1.6pt)
  for (v, lab) in ((5, "5"), (6, "6"), (7, "7"), (8, "8")) {
    draw.line(P(ix(v - 0.1), 380), P(ix(v - 0.1), 388), stroke: 1.2pt)
    draw.content(P(ix(v - 0.1), 402), text(size: 10pt)[#lab], anchor: "center")
  }
  // 虚线趋势线
  draw.line(P(490, 360), P(780, 180), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  // 插图点
  for (x, y, c) in ((5.05, 21.5, blue), (5.02, 19.5, blue), (5.04, 17.5, blue),
    (5.45, 18.5, blue), (5.75, 19.2, blue), (6.0, 18.5, blue), (6.0, 20.5, blue), (6.05, 21.5, blue),
    (5.85, 16.5, red), (6.15, 16.5, red), (6.6, 16.8, red), (7.1, 17.6, red), (7.4, 16.2, red), (7.6, 16.8, red)) {
    draw.circle(P(ix(x), iy(y)), radius: 3.2pt, fill: c, stroke: none)
  }
  draw.content(P(520, 205), text(size: 12pt, fill: red)[更高], anchor: "center")
  draw.content(P(520, 225), text(size: 12pt, fill: red)[（较野生型）], anchor: "center")
  draw.content(P(690, 320), text(size: 12pt, fill: blue)[更低], anchor: "center")
  draw.content(P(690, 340), text(size: 12pt, fill: blue)[（较野生型）], anchor: "center")
  draw.content(P(740, 240), text(size: 10pt)[p=0.0003], anchor: "center")
  draw.content(P(640, 262), text(size: 10pt)[Spearman r=0.8787], anchor: "center")
})
