// 图 1.19：无量纲分子间势能 V/ε 随 r/σ 的变化（原点附近的陡峭排斥壁与 r_m 处的势阱）
#set page(width: 12cm, height: 11.11cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 16pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1080
#let H = 1000
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x: 0 @ 88，每单位 315 px；y: V=5 @ 48，每单位 160 px（向下为正像素）
#let fx(r) = 88 + r * 315
#let fy(v) = 748 - v * 140

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 图框
  draw.rect(P(88, 20), P(1068, 918), stroke: 2pt + ink)
  // 零势能线
  draw.line(P(88, fy(0)), P(1068, fy(0)), stroke: 1.8pt + ink)
  // y 轴刻度
  for k in range(-1, 6) {
    let y = fy(k)
    if y >= 20 and y <= 918 {
      draw.line(P(80, y), P(88, y), stroke: 1.6pt + ink)
      let lab = if k < 0 { "−1" } else { str(k) }
      draw.content(P(70, y), anchor: "east", text(size: 26pt, fill: ink)[#lab])
    }
  }
  draw.content(P(46, 170), anchor: "center", text(size: 26pt, fill: ink, rotate(-90deg, reflow: true)[V/ε]))
  // x 轴刻度与标签
  for k in range(0, 6) {
    let r = k * 0.5
    let x = fx(r)
    draw.line(P(x, 918), P(x, 930), stroke: 1.6pt + ink)
    if k % 2 == 0 {
      draw.content(P(x, 960), anchor: "center", text(size: 26pt, fill: ink)[#(k / 2)])
    }
  }
  draw.content(P(1020, 985), anchor: "center", text(size: 28pt, fill: ink)[r/σ])

  // 排斥壁（r ≈ 1.0–1.03 附近陡降）
  let rep = ((1.00, 5.2), (1.012, 4.4), (1.022, 3.2), (1.030, 1.8), (1.038, 0.6), (1.044, 0.0))
  draw.line(..rep.map(((r, v)) => P(fx(r), fy(v))), stroke: 2.2pt + ink)
  // 势阱：零交叉到 r_m 的抛物线，之后按高斯型缓慢回到 0
  let rm = 1.42
  let pts = range(0, 141).map(i => {
    let r = 1.044 + i * (2.4 - 1.044) / 140
    let v = if r <= rm {
      -calc.pow((r - 1.044) / (rm - 1.044), 2)
    } else {
      -calc.exp(-calc.pow((r - rm) / 0.45, 2))
    }
    P(fx(r), fy(v))
  })
  draw.line(..pts, stroke: 2.4pt + ink)
  // 势阱底：水平参考线与 r_m 标记
  draw.line(P(88, fy(-1)), P(fx(rm), fy(-1)), stroke: 1.4pt + ink)
  draw.circle(P(fx(rm), fy(-1)), radius: 8 * u, fill: ink, stroke: none)
  draw.line(P(fx(rm), fy(-1)), P(fx(rm), 918), stroke: (paint: ink, thickness: 1.4pt, dash: (8pt, 6pt)))
  draw.content(P(fx(rm), 958), anchor: "center", text(size: 26pt, fill: ink)[r])
  draw.content(P(fx(rm) + 22, 974), anchor: "west", text(size: 22pt, fill: ink)[m])
})
