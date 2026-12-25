// 图 13.22：波导中模态的归一化相速度曲线（截止频率 ω/ω₁,₀ = 1.0 与 2.0）
#set page(width: 14cm, height: 10.14cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 953
#let H = 690
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 坐标换算：x 轴 0..3.0 对应 x=95..920；y 轴 0..7 对应 y=590..25
#let fx(v) = 95 + v * 275
#let fy(v) = 590 - v * 80.7

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴
  draw.line(P(95, 590), P(925, 590), stroke: 2pt + ink)
  draw.line(P(95, 590), P(95, 15), stroke: 2pt + ink)
  // 横轴刻度 0.0..3.0（每 0.2）
  for k in range(0, 16) {
    let x = fx(k * 0.2)
    draw.line(P(x, 590), P(x, 576), stroke: 1.6pt + ink)
    let s = str((k / 5.0))
    // 格式化一位小数
    let lab = if k == 0 { "0.0" } else if k == 15 { "3.0" } else { s }
    draw.content(P(x, 628), anchor: "center", text(size: 15pt, fill: ink)[#lab])
  }
  // 纵轴刻度 0..7
  for k in range(0, 8) {
    let y = fy(k)
    draw.line(P(95, y), P(108, y), stroke: 1.6pt + ink)
    draw.content(P(84, y), anchor: "east", text(size: 15pt, fill: ink)[#k])
  }
  // 轴标题
  draw.content(P(52, 300), anchor: "center", text(size: 17pt, fill: ink, rotate(-90deg, reflow: true)[Normalized Phase Speed  [c#sub[ph]/c]]))
  draw.content(P(500, 672), anchor: "center", text(size: 18pt, fill: ink)[$omega \/ omega_(1,0)$])

  // 截止频率处的竖直点线
  for v in (1.0, 2.0) {
    draw.line(P(fx(v), 30), P(fx(v), 590), stroke: (paint: ink, thickness: 1.2pt, dash: (2pt, 3pt)))
  }
  // 基模与高阶模的相速度曲线：c_ph/c = 1/sqrt(1-(u_c/u)^2)
  for (uc, style) in ((1.0, "thin"), (2.0, "thick")) {
    let pts = range(0, 301).map(i => {
      let v = uc + 0.01 + i * (2.95 - uc) / 300
      let cp = 1 / calc.sqrt(1 - calc.pow(uc / v, 2))
      P(fx(v), fy(cp))
    })
    let stroke = if style == "thin" { (paint: ink, thickness: 1.8pt, dash: (6pt, 4pt)) } else { (paint: ink, thickness: 3pt, dash: (10pt, 6pt)) }
    // 裁剪到 0..7 范围内
    let vis = pts.filter(p => p.at(1) >= -fy(7) * u and p.at(1) <= -fy(0) * u)
    draw.line(..vis, stroke: stroke)
  }
  // 归一化基准线 c_ph/c = 1
  draw.line(P(95, fy(1)), P(920, fy(1)), stroke: 2.4pt + ink)
})
