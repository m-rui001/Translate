// =====================================================================
// 图 4.30 —— 小鼠肾脏与小鼠皮肤的等效应耐受曲线（分次照射总剂量）
// 双对数坐标：(a) 晚反应肾（α/β = 3 Gy）；(b) 早反应皮肤（α/β ≈ 12 Gy）。
// 横轴为分次数（下排为对应的每次分次剂量），纵轴为总剂量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1100
#set page(width: W * 1cm, height: 560 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.5pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 对数纵轴：10..100 Gy → 400..90；对数横轴：1..256 次
#let dy(t) = 400 - calc.log(t, base: 10) * 310
#let dxf(x0, f) = x0 + calc.log(f, base: 2) / 8 * 400

#let panel(x0, lbl, title, kidney: true) = {
  let x1 = x0 + 400
  // 坐标轴
  draw.line(P(x0, 90), P(x0, 400), P(x1, 400), stroke: 1.3pt + black)
  draw.content(P(x0 + 200, 52), text(size: 11.5pt, weight: "bold")[#lbl　#title], anchor: "center")
  // y 刻度 10..100
  for t in (10, 20, 30, 40, 60, 80, 100) {
    let y = dy(t)
    draw.line(P(x0 - 8, y), P(x0, y), stroke: 1pt + black)
    draw.content(P(x0 - 12, y), text(size: 8.5pt)[#t], anchor: "mid-east")
  }
  draw.content(P(x0 - 42, 245), rotate(-90deg, reflow: true, text(size: 10.5pt)[总剂量 (Gy)]), anchor: "center")
  // 分数刻度
  for k in range(9) {
    let f = calc.pow(2, k)
    let x = dxf(x0, f)
    draw.line(P(x, 400), P(x, 408), stroke: 1pt + black)
    draw.content(P(x, 426), text(size: 8.5pt)[#f], anchor: "center")
  }
  draw.content(P(x0 + 200, 444), text(size: 10pt)[分次数], anchor: "center")
  // 下排：每次分次剂量
  draw.line(P(x0, 456), P(x1, 456), stroke: 1pt + black)
  let dvals = if kidney {
    ((1, "16"), (2, "10"), (4, "5.9"), (8, "3.4"), (16, "1.9"), (32, "1.0"))
  } else {
    ((1, "16"), (2, "10"), (4, "6"), (8, "3.5"), (16, "2.0"), (32, "1.0"))
  }
  for (f, t) in dvals {
    let x = dxf(x0, f)
    draw.line(P(x, 456), P(x, 462), stroke: 1pt + black)
    draw.content(P(x, 478), text(size: 8.5pt)[#t], anchor: "center")
  }
  draw.content(P(x0 + 200, 498), text(size: 10pt)[每次分次剂量（Gy）], anchor: "center")

  // 等效应曲线
  let curve = if kidney {
    ((1, 16.5), (2, 30), (4, 42), (8, 52), (16, 60), (32, 65), (64, 67.5), (128, 69), (256, 69))
  } else {
    ((1, 24), (2, 31), (4, 39), (8, 47), (16, 55), (32, 61.5), (64, 64.5), (128, 65.5), (256, 65.5))
  }
  let ps = ()
  for (f, t) in curve { ps.push(P(dxf(x0, f), dy(t))) }
  draw.line(..ps, stroke: 2.1pt + black)
  // 数据点
  for (f, t) in curve {
    draw.circle(P(dxf(x0, f), dy(t)), radius: 4.5 * u, fill: white, stroke: black + 1.3pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1100, 560), fill: white, stroke: none)
  panel(85, "a", "晚反应肾（α/β = 3 Gy）", kidney: true)
  panel(600, "b", "早反应皮肤（α/β ≈ 12 Gy）", kidney: false)
})