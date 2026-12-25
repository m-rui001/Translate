// 图 12.23 噪声影响类型与距噪声源距离的关系：横轴为距噪声源距离（对数尺度），不同颜色箭头表示不同类型的效应范围
#set page(width: 13.5cm, height: 7.0cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1080
#let H = 560
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#let bands = (
  ("死亡、损伤", rgb("#c03020"), 120, 260, 0),
  ("生理应激", rgb("#e08a20"), 140, 380, 1),
  ("掩蔽／交流", rgb("#2a9a4a"), 160, 500, 2),
  ("行为干扰", rgb("#2a5aa8"), 180, 620, 3),
  ("动物探测", rgb("#8a4aa8"), 200, 730, 4),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 260
  let x1 = 1030
  let y1 = 460
  // 对数距离轴 1 m..100 km
  let fx(d) = x0 + (calc.log(d, base: 10) - 0) / 5 * (x1 - x0)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.0pt + ink)
  draw.line(P(x0, 40), P(x0, y1), stroke: 1.0pt + ink)
  for (d, lab) in ((1, "1 m"), (10, "10 m"), (100, "100 m"), (1000, "1 km"), (10000, "10 km"), (100000, "100 km")) {
    let x = fx(d)
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 0.8pt + ink)
    draw.line(P(x, 40), P(x, y1), stroke: 0.3pt + luma(220))
    draw.content(P(x, y1 + 18), anchor: "center", text(size: 7.6pt, fill: ink)[#lab])
  }
  // 左侧竖直轴标题
  draw.content(P(40, (40 + y1) / 2), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[效应类型]))
  draw.content(P((x0 + x1) / 2, y1 + 48), anchor: "center", text(size: 9pt, fill: ink)[距噪声源距离])
  // 每行：标签 + 水平双向箭头带
  for (i, (lab, col, d0, d1, row)) in bands.enumerate() {
    let y = 100 + i * 78
    // 标签
    draw.content(P(x0 - 14, y), anchor: "east", text(size: 7.6pt, fill: ink)[#lab])
    // 范围带（从中心向右渐窄的箭头形）
    let xa = fx(d0)
    let xb = fx(d1)
    let h = 22
    // 左侧渐入
    draw.line(..(P(xa, y), P(xa + 40, y - h), P(xb, y - h * 0.55), P(xb + 30, y), P(xb, y + h * 0.55), P(xa + 40, y + h)), close: true, fill: col.transparentize(55%), stroke: 1.0pt + col)
    // 中心线
    draw.line(P(xa - 10, y), P(xb + 40, y), stroke: 1.6pt + col)
  }
})
