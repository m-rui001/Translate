// 图 8.23 蝙蝠回声定位脉冲序列的声谱与波形特征（搜索、接近、终末蜂鸣三个阶段的频率变化）
#set page(width: 13.5cm, height: 10.28cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1110
#let H = 845
#let u = 13.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let red = rgb("#c94a2a")
#let blue = rgb("#2a4fa8")
#let green = rgb("#2a8a3a")
#let gl = luma(215)

// 单个脉冲的曲线（上扫/下扫）
#let pulse(x, y0, y1, w, up: true) = {
  let pts = ()
  for i in range(0, 11) {
    let t = i / 10
    let yy = if up { y1 - t * (y1 - y0) } else { y0 + t * (y1 - y0) }
    pts.push(P(x + t * w, yy))
  }
  draw.line(..pts, stroke: 2.2pt + luma(40))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== 主声谱面板 =====
  let x0 = 96
  let x1 = 1060
  let y0 = 34
  let y1 = 536
  // 坐标映射：时间 0..?，频率 0..120 kHz
  let fx(t) = x0 + t / 100 * (x1 - x0)
  let fy(f) = y1 - f / 120 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), fill: luma(246), stroke: 0.8pt + luma(160))
  // 背景噪声
  for i in range(0, 300) {
    let x = x0 + 4 + calc.rem(calc.abs(calc.sin(i * 12.9898) * 437), (x1 - x0 - 8))
    let y = y0 + 4 + calc.rem(calc.abs(calc.sin(i * 78.233) * 437), (y1 - y0 - 8))
    draw.line(P(x, y), P(x + 8, y + 1), stroke: 1.4pt + luma(215))
  }
  // 阶段 1：搜索脉冲（宽间隔、下扫）
  for k in range(0, 7) {
    let t = 4 + k * 5.2
    draw.line(P(fx(t), fy(46)), P(fx(t + 1.2), fy(56)), stroke: 2.4pt + luma(45))
  }
  // 阶段 2：接近脉冲（间隔缩短、上扫）
  for k in range(0, 10) {
    let t = 40 + k * 2.9
    draw.line(P(fx(t), fy(60)), P(fx(t + 1.0), fy(75)), stroke: 2.4pt + luma(45))
  }
  // 阶段 3：终末蜂鸣（很密）
  for k in range(0, 20) {
    let t = 70 + k * 1.15
    draw.line(P(fx(t), fy(55)), P(fx(t + 0.6), fy(62)), stroke: 2.2pt + luma(45))
  }
  // 阶段标注（顶部蓝/绿/红）
  draw.content(P(fx(18), y0 + 24), anchor: "center", text(size: 12pt, fill: blue)[搜索])
  draw.content(P(fx(55), y0 + 24), anchor: "center", text(size: 12pt, fill: green)[接近])
  draw.content(P(fx(82), y0 + 24), anchor: "center", text(size: 12pt, fill: red)[终末蜂鸣])
  // 阶段分界虚线
  draw.line(P(fx(38), y0), P(fx(38), y1), stroke: (paint: luma(120), thickness: 0.8pt, dash: (5pt, 4pt)))
  draw.line(P(fx(66), y0), P(fx(66), y1), stroke: (paint: luma(120), thickness: 0.8pt, dash: (5pt, 4pt)))
  // 坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.9pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 0.9pt + ink)
  for f in (0, 20, 40, 60, 80, 100, 120) {
    draw.line(P(x0 - 5, fy(f)), P(x0, fy(f)), stroke: 0.7pt + ink)
    draw.content(P(x0 - 10, fy(f)), anchor: "east", text(size: 12pt, fill: ink)[#f])
  }
  for t in (0, 20, 40, 60, 80, 100) {
    draw.line(P(fx(t), y1), P(fx(t), y1 + 6), stroke: 0.7pt + ink)
    draw.content(P(fx(t), y1 + 20), anchor: "center", text(size: 12pt, fill: ink)[#t])
  }
  draw.content(P((x0 + x1) / 2, y1 + 50), anchor: "center", text(size: 15pt, fill: ink)[时间 (ms)])
  draw.content(P(38, (y0 + y1) / 2), anchor: "center", text(size: 15pt, fill: ink, rotate(-90deg, reflow: true)[频率 (kHz)]))

  // ===== 底部波形（对应脉冲振幅） =====
  let wy0 = 650
  let wy1 = 810
  draw.rect(P(x0, wy0), P(x1, wy1), fill: white, stroke: 0.8pt + luma(160))
  let wm = (wy0 + wy1) / 2
  for i in range(0, 900) {
    let t = i / 900 * 100
    let env = 0
    // 与上方脉冲对应
    for k in range(0, 7) {
      let tt = 4 + k * 5.2
      env += 0.35 * calc.exp(-calc.pow((t - tt - 0.6) / 0.7, 2))
    }
    for k in range(0, 10) {
      let tt = 40 + k * 2.9
      env += 0.55 * calc.exp(-calc.pow((t - tt - 0.5) / 0.5, 2))
    }
    for k in range(0, 20) {
      let tt = 70 + k * 1.15
      env += 0.7 * calc.exp(-calc.pow((t - tt - 0.3) / 0.3, 2))
    }
    env = calc.min(1.0, env)
    draw.line(P(fx(t), wm - env * 60), P(fx(t), wm + env * 60), stroke: 0.45pt + ink)
  }
  draw.content(P(x0 - 26, (wy0 + wy1) / 2), anchor: "center", text(size: 13pt, fill: ink, rotate(-90deg, reflow: true)[相对振幅]))
})
