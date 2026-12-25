// 图 6.3　SuperKamiokande I 与 II 的 8B 太阳中微子数据：扩散熵分析（DEA）
// 手写 CeTZ 矢量重绘：MATLAB 风格半对数坐标，蓝色 DEA 曲线由若干“拱形”组成，
// 红色 0.88·ln(t) 与绿色 0.5·ln(t) 为参考直线。
#set page(width: 16cm, height: 13.5cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let blue = rgb("#1f3fa8")
#let red = rgb("#c0392b")
#let green = rgb("#2e8b2e")
#let ink = rgb("#222222")

// 坐标映射：x=log10(t) ∈ [0,4]，y=熵 ∈ [0,8]
#let X(x) = 0.95 + x * 3.45
#let Y(y) = 0.85 + y * 1.42

// 由拱形（cusps）参数生成蓝色 DEA 曲线：每个拱形从红线起、隆起到红线以上再陡降
#let cusp-x = {
  let xs = ()
  let x = 2.46
  let d = 0.17
  for k in range(46) {
    xs.push(x)
    x += d
    d *= 0.925
  }
  xs
}

#context canvas({
  draw.rect((0cm, 0cm), (16cm, 13.5cm), fill: white, stroke: none)
  let draw-axis = () => {
    for k in range(5) {
      let xp = X(k)
      draw.line((xp, Y(0)), (xp, Y(0) - 0.09), stroke: 0.6pt + ink)
      draw.line((xp, Y(8)), (xp, Y(8) + 0.09), stroke: 0.6pt + ink)
      draw.content((xp, Y(0) - 0.34), text(size: 8pt)[$10^#k$])
      // 对数次刻度（2..9）
      if k < 4 {
        for m in range(2, 10) {
          let xp2 = X(k + calc.log(m))
          draw.line((xp2, Y(0)), (xp2, Y(0) - 0.05), stroke: 0.45pt + ink)
          draw.line((xp2, Y(8)), (xp2, Y(8) + 0.05), stroke: 0.45pt + ink)
        }
      }
    }
    for k in range(9) {
      draw.line((X(0), Y(k)), (X(0) - 0.09, Y(k)), stroke: 0.6pt + ink)
      draw.line((X(4), Y(k)), (X(4) + 0.09, Y(k)), stroke: 0.6pt + ink)
      draw.content((X(0) - 0.45, Y(k)), text(size: 8pt)[#k])
    }
    draw.rect((X(0), Y(0)), (X(4), Y(8)), stroke: 0.7pt + ink)
    draw.content(((X(0) + X(4)) / 2, 0.28), text(size: 9.5pt)[时间（对数）])
    draw.content((0.18, (Y(0) + Y(8)) / 2), rotate(-90deg, reflow: true, text(size: 9.5pt)[熵]))
    draw.content(((X(0) + X(4)) / 2, Y(8) + 0.78), text(size: 9.5pt)[Bohr - DEA])
  }
  draw-axis()

  // 参考直线：0.88·ln(t) 与 0.5·ln(t)（横轴为 log10(t)）
  let ln10 = calc.ln(10)
  let ref-line(alpha, col) = {
    let y0 = 0
    let y1 = alpha * ln10 * 4
    draw.line((X(0), Y(y0)), (X(4), Y(y1)), stroke: 0.8pt + col)
  }
  ref-line(0.88, red)
  ref-line(0.5, green)

  // 蓝色 DEA 主曲线：第一段为宽弧（先低于红线、后高于红线），其后为递减间距的拱形
  let pts = ()
  // 第一段 [0, 2.46]（t: 1 → 约 288）
  let x1 = 2.46
  for i in range(0, 121) {
    let u = i / 120
    let x = u * x1
    let red-y = 0.88 * ln10 * x
    let yy = red-y - 0.22 * calc.sin(calc.pow(u, 1.4) * 2 * calc.pi)
    pts.push((X(x), Y(yy)))
  }
  // 后续拱形
  for k in range(45) {
    let xa = cusp-x.at(k)
    let xb = if k + 1 < cusp-x.len() { cusp-x.at(k + 1) } else { 4.0 }
    if xa >= 4.0 { break }
    let xb = calc.min(xb, 4.0)
    for i in range(1, 25) {
      let u = i / 24
      let x = xa + (xb - xa) * u
      let red-y = 0.88 * ln10 * x
      // 峰高随 t 略有增长（体现扩散熵偏离）
      let amp = 0.30
      let yy = red-y + amp * calc.sin(u * calc.pi)
      pts.push((X(x), Y(yy)))
    }
  }
  for i in range(pts.len() - 1) {
    draw.line(pts.at(i), pts.at(i + 1), stroke: 0.9pt + blue)
  }

  // 图例（左上角，MATLAB 默认样式）
  draw.rect((X(0) + 0.55, Y(8) - 1.85), (X(0) + 3.95, Y(8) - 0.65), stroke: 0.6pt + ink, fill: white)
  draw.line((X(0) + 0.65, Y(8) - 0.80), (X(0) + 1.30, Y(8) - 0.80), stroke: 0.8pt + blue)
  draw.content((X(0) + 1.42, Y(8) - 0.83), text(size: 8pt)[DEA], anchor: "west")
  draw.line((X(0) + 0.65, Y(8) - 1.28), (X(0) + 1.30, Y(8) - 1.28), stroke: 0.8pt + red)
  draw.content((X(0) + 1.42, Y(8) - 1.31), text(size: 8pt, "0.88 * ln(t)"), anchor: "west")
  draw.line((X(0) + 0.65, Y(8) - 1.75), (X(0) + 1.30, Y(8) - 1.75), stroke: 0.8pt + green)
  draw.content((X(0) + 1.42, Y(8) - 1.77), text(size: 8pt, "0 + 0.5 * ln(t)"), anchor: "west")
})
