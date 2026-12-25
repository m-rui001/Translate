// 差异表达分析 MA 图：log fold change 对归一化计数均值。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let frac(x) = x - calc.floor(x)
// 正弦哈希：确定性产生伪随机数以布点（非图像描摹）
#let rnd(i, k) = frac(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 绘图区边框
  let x0 = 160
  let x1 = 879
  let y0 = 158
  let y1 = 768
  // x 轴为 log10 均值（1e-1 到 1e+7），y 轴 log2FC（-5 到 5）
  let px(lx) = x0 + (x1 - x0) * (lx + 1) / 8.5
  let py(v) = y1 - (y1 - y0) * (v + 5) / 10
  // 灰色背景点：低差异基因
  for i in range(1400) {
    let lx = -0.3 + 7.6 * rnd(i, 1)
    let v = (rnd(i, 2) - 0.5) * 3.6 * calc.max(0.2, 1 - calc.abs(lx - 4) / 9)
    // 收缩到 ±1 区间内
    let vv = calc.max(-3.5, calc.min(3.5, v))
    draw.circle(P(px(lx), py(vv)), radius: 2.6 * u, fill: rgb("#8c8c8c"), stroke: none)
  }
  // 蓝色前景点：显著差异基因（|logFC|>1）
  for i in range(900) {
    let lx = 2.0 + 5.4 * rnd(i, 3)
    let sgn = if rnd(i, 4) > 0.5 { 1 } else { -1 }
    let mag = 1.05 + 3.9 * calc.pow(rnd(i, 5), 1.3)
    let v = sgn * calc.min(4.9, mag)
    draw.circle(P(px(lx), py(v)), radius: 2.6 * u, fill: rgb("#1a1aff"), stroke: none)
  }
  // 上下封顶处的三角标记
  for i in range(44) {
    let lx = 1.8 + 5.7 * rnd(i, 6) * 0.95
    let up = calc.rem(i, 2) == 0
    let yy = if up { py(4.9) } else { py(-4.9) }
    let d = 3.0 * u
    draw.line(P(px(lx) - d, yy), P(px(lx), yy - d), P(px(lx) + d, yy), close: true,
      fill: rgb("#1a1aff"), stroke: 0.4pt + rgb("#1a1aff"))
  }
  // 左侧灰色弯曲边界（均值低时点收缩）
  draw.line(P(px(-0.3), py(4.8)), P(px(0.0), py(4.8)), stroke: 3.0pt + rgb("#8c8c8c"))
  draw.line(P(px(-0.3), py(-4.8)), P(px(0.0), py(-4.8)), stroke: 3.0pt + rgb("#8c8c8c"))
  // y=0 横线
  draw.line(P(x0, py(0)), P(x1, py(0)), stroke: 2.2pt + rgb("#333333"))
  // 坐标框
  draw.rect(P(x0, y0), P(x1, y1), stroke: 0.8pt + black)
  // y 轴刻度
  for v in (-4, -2, 0, 2, 4) {
    draw.line(P(x0 - 9, py(v)), P(x0, py(v)), stroke: 0.8pt + black)
    draw.content(P(x0 - 18, py(v)), text(size: 11pt)[#v], anchor: "east")
  }
  // x 轴刻度
  for (lx, lab) in ((-1, "1e-01"), (1, "1e+01"), (3, "1e+03"), (5, "1e+05"), (7, "1e+07")) {
    draw.line(P(px(lx), y1), P(px(lx), y1 + 9), stroke: 0.8pt + black)
    draw.content(P(px(lx), y1 + 26), text(size: 11pt)[#lab], anchor: "center")
  }
  draw.content(P(45, 460), text(size: 12pt, rot(-90deg, reflow: true)[对数倍数变化]), anchor: "center")
  draw.content(P(480, 890), text(size: 12pt)[归一化计数均值], anchor: "center")
})
