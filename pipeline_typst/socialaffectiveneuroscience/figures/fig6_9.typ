// =====================================================================
// 图 6.9 —— 情绪影响量表（自陈问卷）数据：按图像类型与性别
// 原图：fig6_9.png（461×583 px）
// 折线图：Sex F（蓝）与 Sex M（红），六类图像内容，0（完全没有）–4（极其）
// 评分均带误差棒；左侧标注 Not at all / Fairly / Extremely。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 461
#let PH = 583
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let c-f = rgb("#1f4e9c")
#let c-m = rgb("#c00000")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 标题 ----------
  draw.content(P(250, 14), text(size: 9.8pt)[情绪影响量表：自我评估], anchor: "center")

  // ---------- 坐标框与网格 ----------
  let x0 = 116
  let x1 = 438
  let y0 = 330   // 0.0
  let y1 = 30    // 4.0
  let vy(v) = y0 - v / 4.0 * (y0 - y1)
  draw.rect(P(x0, y1), P(x1, y0), fill: none, stroke: (paint: black, thickness: 1.2pt))
  for i in range(0, 9) {
    let v = i * 0.5
    let y = vy(v)
    draw.line(P(x0, y), P(x1, y), stroke: (paint: rgb("#444444"), thickness: 0.7pt, dash: if i == 0 or i == 8 { none } else { (1pt, 2pt) }))
    draw.line(P(x0 - 4, y), P(x0, y), stroke: (paint: black, thickness: 1pt))
    draw.content(P(x0 - 8, y), text(size: 8pt)[#(calc.round(v, digits: 1))], anchor: "east")
  }
  for x in (188, 235, 287, 340, 395) {
    draw.line(P(x, y1), P(x, y0), stroke: (paint: rgb("#444444"), thickness: 0.7pt, dash: (1pt, 2pt)))
  }
  // 左侧文字刻度
  draw.content(P(45, 34), text(size: 9pt)[极其], anchor: "center")
  draw.content(P(45, 170), text(size: 9pt)[相当], anchor: "center")
  draw.content(P(45, 330), text(size: 9pt)[一点也不], anchor: "center")

  // ---------- 数据：六类图像内容 ----------
  let xs = (146, 195, 243, 295, 350, 408)
  let f = (1.85, 1.85, 2.18, 2.50, 2.62, 3.22)
  let fe = (0.42, 0.38, 0.48, 0.42, 0.42, 0.45)
  let m = (1.15, 1.05, 1.32, 1.34, 2.00, 2.16)
  let me = (0.36, 0.38, 0.45, 0.40, 0.42, 0.45)
  // 误差棒
  for i in range(0, 6) {
    draw.line(P(xs.at(i), vy(m.at(i) + me.at(i))), P(xs.at(i), vy(m.at(i) - me.at(i))), stroke: (paint: c-m, thickness: 1.2pt))
    draw.line(P(xs.at(i) - 5, vy(m.at(i) + me.at(i))), P(xs.at(i) + 5, vy(m.at(i) + me.at(i))), stroke: (paint: c-m, thickness: 1.2pt))
    draw.line(P(xs.at(i) - 5, vy(m.at(i) - me.at(i))), P(xs.at(i) + 5, vy(m.at(i) - me.at(i))), stroke: (paint: c-m, thickness: 1.2pt))
    draw.line(P(xs.at(i), vy(f.at(i) + fe.at(i))), P(xs.at(i), vy(f.at(i) - fe.at(i))), stroke: (paint: c-f, thickness: 1.2pt))
    draw.line(P(xs.at(i) - 5, vy(f.at(i) + fe.at(i))), P(xs.at(i) + 5, vy(f.at(i) + fe.at(i))), stroke: (paint: c-f, thickness: 1.2pt))
    draw.line(P(xs.at(i) - 5, vy(f.at(i) - fe.at(i))), P(xs.at(i) + 5, vy(f.at(i) - fe.at(i))), stroke: (paint: c-f, thickness: 1.2pt))
  }
  // 折线
  for i in range(0, 5) {
    draw.line(P(xs.at(i), vy(m.at(i))), P(xs.at(i + 1), vy(m.at(i + 1))), stroke: (paint: c-m, thickness: 1.4pt, dash: (4pt, 3pt)))
    draw.line(P(xs.at(i), vy(f.at(i))), P(xs.at(i + 1), vy(f.at(i + 1))), stroke: (paint: c-f, thickness: 1.6pt))
  }
  // 数据点（方框/空心点）
  for i in range(0, 6) {
    draw.rect(P(xs.at(i) - 4, vy(f.at(i)) - 4), P(xs.at(i) + 4, vy(f.at(i)) + 4), fill: white, stroke: (paint: c-f, thickness: 1.4pt))
    draw.rect(P(xs.at(i) - 4, vy(m.at(i)) - 4), P(xs.at(i) + 4, vy(m.at(i)) + 4), fill: white, stroke: (paint: c-m, thickness: 1.4pt))
  }

  // ---------- x 轴类别标签（旋转 90°） ----------
  let cats = ("自然灾难", "战争", "恐怖袭击", "恐怖", "营养不良", "尸体")
  for i in range(0, 6) {
    draw.content(P(xs.at(i), 342), rotate(90deg, reflow: true, origin: left+top, text(size: 8.6pt)[#cats.at(i)]), anchor: "north")
  }
  draw.content(P(275, 566), text(size: 9.4pt)[图像内容], anchor: "center")

  // ---------- 图例 ----------
  draw.line(P(14, 448), P(44, 448), stroke: (paint: c-f, thickness: 1.6pt))
  draw.rect(P(25, 444), P(33, 452), fill: white, stroke: (paint: c-f, thickness: 1.4pt))
  draw.content(P(50, 439), text(size: 8.8pt)[性别], anchor: "west")
  draw.content(P(50, 456), text(size: 8.8pt)[F], anchor: "west")
  draw.line(P(14, 496), P(44, 496), stroke: (paint: c-m, thickness: 1.4pt, dash: (4pt, 3pt)))
  draw.rect(P(25, 492), P(33, 500), fill: white, stroke: (paint: c-m, thickness: 1.4pt))
  draw.content(P(50, 487), text(size: 8.8pt)[性别], anchor: "west")
  draw.content(P(50, 504), text(size: 8.8pt)[M], anchor: "west")
})
