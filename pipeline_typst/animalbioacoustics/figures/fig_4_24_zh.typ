// 图 4.24 互相关定位中的偏移与最大相关系数散点曲线（蓝/红两条轨迹）
#set page(width: 12cm, height: 7.13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 759
#let H = 451
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(30)
#let blue = rgb("#1f3fbf")
#let red = rgb("#d02020")
#let gl = luma(215)

// 在 (ox,oy) 面板内绘制两条带尖峰的散点轨迹
#let panel(ox, oy, w, h, xmax, title, spikes) = {
  // 外框
  draw.rect(P(ox, oy), P(ox + w, oy + h), fill: white, stroke: 0.7pt + ink)
  // x 刻度网格每 10
  for k in range(0, calc.floor(xmax / 10) + 1) {
    let x = ox + k * 10 / xmax * w
    draw.line(P(x, oy), P(x, oy + h), stroke: 0.35pt + gl)
    draw.line(P(x, oy + h), P(x, oy + h + 6), stroke: 0.6pt + ink)
    draw.content(P(x, oy + h + 18), anchor: "center", text(size: 9pt, fill: ink)[#(k * 10)])
  }
  // 顶部刻度
  for k in range(0, calc.floor(xmax / 10) + 1) {
    let x = ox + k * 10 / xmax * w
    draw.line(P(x, oy), P(x, oy + 5), stroke: 0.5pt + ink)
  }
  // 标题
  draw.content(P(ox + w * 0.72, oy + 20), anchor: "center", text(size: 10pt, fill: ink)[#title])
  // 轴范围：中心线 y=oy+h*0.42
  let mid = oy + h * 0.42
  let base(v) = mid - v * h * 0.30
  // 蓝色散点轨迹
  for i in range(0, 240) {
    let xx = i / 239 * xmax
    let x = ox + i / 239 * w
    let v = 0.07 * calc.sin(i * 0.95) + 0.04 * calc.sin(i * 2.41 + 1) + 0.025 * calc.cos(i * 4.1)
    draw.circle(P(x, base(v)), radius: 1.6 * u, fill: blue, stroke: none)
  }
  // 红色散点轨迹
  for i in range(0, 240) {
    let xx = i / 239 * xmax
    let x = ox + i / 239 * w
    let v = 0.06 * calc.sin(i * 0.88 + 0.6) + 0.035 * calc.sin(i * 2.2) + 0.03 * calc.cos(i * 3.7 + 2)
    // 避开蓝尖峰位置略作偏移
    draw.circle(P(x, base(v)), radius: 1.6 * u, fill: red, stroke: none)
  }
  // 尖峰
  for s in spikes {
    let (pos, col, amp, wd) = s
    let x0 = ox + pos / xmax * w
    for j in range(-14, 15) {
      let dx = j * wd / 14
      let xx = x0 + dx
      if xx >= ox and xx <= ox + w {
        let val = amp * calc.exp(-calc.pow(j / 4.5, 2))
        let colmix = if calc.rem(calc.abs(j), 2) == 0 { col } else { if col == red { blue } else { red } }
        draw.circle(P(xx, base(val)), radius: 1.7 * u, fill: colmix, stroke: none)
      }
    }
  }
  // 红色小箭头（仅上方面板标题左侧）
  draw.line(P(ox + 76, oy + 20), P(ox + 118, oy + 20), stroke: 1.0pt + red)
  draw.line(..(P(ox + 118, oy + 20), P(ox + 108, oy + 15), P(ox + 108, oy + 25)), close: true, fill: red, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 上方面板：偏移 低相关系数
  panel(20, 10, 725, 196, 120, "偏移 低相关系数", ((21.5, red, 0.95, 8), (41.5, blue, 0.85, 8), (31, red, 0.35, 5)))
  // 下方面板：最大相关系数
  panel(20, 232, 725, 196, 120, "最大相关系数", ((41.5, red, 0.85, 8), (42.2, blue, 0.70, 8)))
})
