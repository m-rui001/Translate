// 图 11.11 深海声道声速剖面：左为原始扫描曲线，右为分段平均声速剖面与参数表
#set page(width: 14cm, height: 11.75cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 935
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 左：原始扫描图（重绘示意） =====
  // 绘图区 x 22..282，深度 0..3900 对应 y 20..870
  draw.rect(P(22, 20), P(282, 870), stroke: 1.2pt + ink)
  // 深度轴刻度
  for k in range(0, 20) {
    let d = k * 200
    let y = 20 + 850 * d / 3900
    if d <= 3800 {
      draw.line(P(22, y), P(30, y), stroke: 0.7pt + ink)
      draw.content(P(18, y), anchor: "east", text(size: 6pt)[#d])
    }
  }
  draw.content(P(8, 450), anchor: "center", rotate(-90deg, reflow: true, text(size: 7pt)[深度（米）]))
  // 顶部声速刻度
  for k in range(7) {
    let v = 1490 + k * 10
    let x = 22 + 260 * (v - 1490) / 60
    draw.line(P(x, 20), P(x, 28), stroke: 0.7pt + ink)
    draw.content(P(x, 12), anchor: "center", text(size: 6pt)[#v])
  }
  draw.content(P(150, 2), anchor: "center", text(size: 7pt)[声速（m/s）])
  // 声速剖面主曲线（带轻微波动）
  let prof(d) = {
    if d < 560 { 1531 - 0.014 * d }
    else if d < 1112 { 1523 - (d - 560) * 37 / 552 }
    else { 1486 + (d - 1112) * 37 / 2588 }
  }
  let pts = range(79).map(k => k * 50).map(d => {
    let x = 22 + 260 * (prof(d) - 1490) / 60 + 1.6 * calc.sin(d / 37)
    P(x, 20 + 850 * d / 3900)
  })
  draw.line(..pts, stroke: 1.2pt + ink)
  // 辅助虚线
  let dash1 = range(40).map(k => k * 100).map(d => P(22 + 260 * (1490 + 30 + 2.5 * calc.sin(d / 80) - 1490) / 60, 20 + 850 * d / 3900))
  draw.line(..dash1, stroke: 0.7pt + luma(90), dash: "dashed")
  draw.content(P(150, 445), anchor: "center", text(size: 8pt, style: "italic")[深海声道])
  draw.line(P(120, 470), P(70, 320), stroke: 0.7pt + ink)
  draw.content(P(100, 540), anchor: "center", rotate(78deg, reflow: true, text(size: 6.5pt)[声速（m/s）]))
  // ===== 右：平均声速剖面 =====
  // 标题与顶部轴 1480..1540（x 730..1020）
  draw.line(P(730, 60), P(1020, 60), stroke: 1.2pt + ink)
  for k in range(7) {
    let v = 1480 + k * 10
    let x = 730 + 290 * (v - 1480) / 60
    draw.line(P(x, 60), P(x, 68), stroke: 0.7pt + ink)
    draw.content(P(x, 48), anchor: "center", text(size: 7pt)[#v])
  }
  draw.content(P(860, 18), anchor: "center", text(size: 9pt)[平均声速剖面])
  draw.content(P(875, 34), anchor: "center", text(size: 7.5pt)[声速 [m/s]])
  // 剖面区域：x 730..1020，深度 0..3700 对应 y 100..880
  draw.rect(P(730, 100), P(1020, 880), stroke: 1pt + ink)
  // 水平网格（深度每 500 m）
  for k in range(0, 8) {
    let d = k * 500
    let y = 100 + 780 * d / 3700
    draw.line(P(730, y), P(1020, y), stroke: 0.5pt + luma(170))
    draw.content(P(724, y), anchor: "east", text(size: 6.5pt)[#(if k == 0 { "0" } else { "−" + str(d) })])
  }
  draw.content(P(700, 490), anchor: "center", rotate(-90deg, reflow: true, text(size: 7.5pt)[深度 [m]]))
  // 平均剖面折线
  let xp(v) = 730 + 290 * (v - 1480) / 60
  let yp(d) = 100 + 780 * d / 3700
  draw.line(..(P(xp(1531), yp(0)), P(xp(1523), yp(560)), P(xp(1486), yp(1112)), P(xp(1523), yp(3700))), stroke: 1.6pt + ink)
  // 分段标注（右侧）
  let segs = ((250, "季节性温跃层"), (760, "主温跃层"), (2600, "深部等温层"))
  for (d, lab) in segs {
    draw.content(P(1028, yp(d)), anchor: "west", text(size: 7pt)[#lab])
  }
  // 右上角参数表
  let tx = 860
  let ty = 120
  draw.rect(P(tx, ty), P(1050, ty + 150), fill: white, stroke: 1pt + ink)
  draw.line(P(tx, ty + 24), P(1050, ty + 24), stroke: 0.8pt + ink)
  draw.line(P(tx + 45, ty), P(tx + 45, ty + 150), stroke: 0.8pt + ink)
  draw.line(P(tx + 105, ty), P(tx + 105, ty + 150), stroke: 0.8pt + ink)
  draw.content(P(tx + 22, ty + 12), anchor: "center", text(size: 6.5pt)[深度])
  draw.content(P(tx + 75, ty + 12), anchor: "center", text(size: 6.5pt)[速度])
  draw.content(P(tx + 135, ty + 12), anchor: "center", text(size: 6.5pt)[梯度])
  let rows = (
    ("0", "1,531", ""),
    ("", "", "−0.0283"),
    ("300", "1,523", ""),
    ("", "", "0.0019"),
    ("560", "1,523", ""),
    ("", "", "−0.067"),
    ("1,112", "1,486", ""),
    ("", "", "0.0143"),
    ("3,700", "1,523", ""),
  )
  for (i, row) in rows.enumerate() {
    let yy = ty + 36 + i * 12.5
    draw.content(P(tx + 22, yy), anchor: "center", text(size: 6.2pt)[#row.at(0)])
    draw.content(P(tx + 75, yy), anchor: "center", text(size: 6.2pt)[#row.at(1)])
    draw.content(P(tx + 135, yy), anchor: "center", text(size: 6.2pt)[#row.at(2)])
  }
})
