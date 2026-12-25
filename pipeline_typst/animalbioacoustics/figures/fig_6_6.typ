// 图 6.6 三种海洋环境中的声速剖面（蓝：温度/盐度，红：对比剖面，虚线为外推）
#set page(width: 10.5cm, height: 7.76cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 674
#let H = 498
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let blue = rgb("#1f5fa8")
#let red = rgb("#c94a1a")
#let gl = luma(205)

// 绘制单个垂直剖面子图：两条曲线（蓝/红）
// bprof(depth 0..1) 返回 (blue_offset, red_offset) ∈ 0..1 归一化水平位置
#let vprofile(x0, y0, x1, y1, bfun, rfun) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.0pt + ink)
  // 网格（4 竖、5 横）
  for i in range(1, 4) {
    draw.line(P(x0 + i / 4 * (x1 - x0), y0), P(x0 + i / 4 * (x1 - x0), y1), stroke: 0.3pt + luma(220))
  }
  for i in range(1, 5) {
    draw.line(P(x0, y0 + i / 5 * (y1 - y0)), P(x1, y0 + i / 5 * (y1 - y0)), stroke: 0.3pt + luma(220))
  }
  // 上下左右刻度
  for i in range(0, 5) {
    draw.line(P(x0 + i / 4 * (x1 - x0), y1), P(x0 + i / 4 * (x1 - x0), y1 + 4), stroke: 0.5pt + ink)
  }
  for i in range(0, 6) {
    draw.line(P(x0, y0 + i / 5 * (y1 - y0)), P(x0 - 4, y0 + i / 5 * (y1 - y0)), stroke: 0.5pt + ink)
  }
  // 蓝曲线
  let pb = ()
  let pr = ()
  for i in range(0, 201) {
    let d = i / 200
    let yy = y0 + d * (y1 - y0)
    pb.push(P(x0 + bfun(d) * (x1 - x0), yy))
    pr.push(P(x0 + rfun(d) * (x1 - x0), yy))
  }
  draw.line(..pb, stroke: 2.2pt + blue)
  draw.line(..pr, stroke: 2.2pt + red)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三幅竖向剖面
  // 子图 1：上层混合层（蓝 ~0.22 恒定到 0.1，然后略降到 0.18；红 0.55→0.45）
  vprofile(40, 10, 190, 486,
    d => if d < 0.10 { 0.20 + 0.04 * (d / 0.10) } else if d < 0.45 { 0.20 } else if d < 0.85 { 0.22 - 0.16 * (d - 0.45) / 0.40 } else { 0.06 + 0.04 * calc.sin((d - 0.85) * 20) },
    d => if d < 0.12 { 0.62 - 0.10 * d / 0.12 } else if d < 0.5 { 0.50 - 0.22 * (d - 0.12) / 0.38 } else { 0.28 - 0.12 * (d - 0.5) / 0.5 })
  // 子图 2：声速极小值在中层（蓝先左后右，红呈 S 形）
  vprofile(240, 10, 390, 486,
    d => if d < 0.12 { 0.16 + 0.20 * (d / 0.12) } else if d < 0.55 { 0.36 + 0.30 * (d - 0.12) / 0.43 } else if d < 0.75 { 0.66 - 0.10 * (d - 0.55) / 0.20 } else { 0.56 + 0.10 * calc.sin((d - 0.75) * 16) },
    d => if d < 0.12 { 0.60 - 0.06 * d / 0.12 } else if d < 0.5 { 0.54 - 0.34 * calc.pow((d - 0.12) / 0.38, 1.5) } else { 0.20 + 0.48 * calc.pow((d - 0.5) / 0.5, 0.8) })
  // 子图 3：强温跃层（蓝快速降到左侧，红保持右侧）
  vprofile(440, 10, 590, 486,
    d => if d < 0.08 { 0.24 + 0.10 * (d / 0.08) } else if d < 0.55 { 0.34 - 0.28 * (d - 0.08) / 0.47 } else { 0.06 + 0.04 * calc.sin((d - 0.55) * 14) },
    d => if d < 0.10 { 0.64 - 0.10 * d / 0.10 } else if d < 0.6 { 0.54 - 0.20 * (d - 0.10) / 0.50 } else { 0.34 + 0.16 * calc.sin((d - 0.6) * 10) })
})
