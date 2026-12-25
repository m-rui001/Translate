// 图 4.4 水下打桩脉冲波形（上）与累积平方声压（下）
#set page(width: 10.5cm, height: 16.45cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 507
#let H = 710
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let grey = luma(150)
#let red = rgb("#d02020")
#let blue = rgb("#2a3fa0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 上图：波形 =====
  draw.content(P(250, 8), anchor: "center", text(size: 12pt, fill: ink)[108 水下打桩脉冲])
  let x0 = 38
  let x1 = 500
  let y0 = 28
  let y1 = 242
  let zero = (y0 + y1) / 2
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + ink)
  // 水平零线
  draw.line(P(x0, zero), P(x1, zero), stroke: 0.5pt + luma(90))
  // y 轴刻度
  for (v, y) in ((10, 48), (5, 96), (0, zero), (-5, 192)) {
    draw.content(P(x0 - 12, y), anchor: "east", text(size: 10pt, fill: ink)[#v])
  }
  draw.content(P(7, zero), anchor: "center", text(size: 7.4pt, fill: ink, rotate(-90deg, reflow: true)[压力 [Pa]]))
  // 波形：脉冲在 x≈200 突发，随后衰减
  // 左侧零线
  draw.line(P(x0, zero), P(196, zero), stroke: 1.2pt + ink)
  // 突发脉冲（上下大幅）
  draw.line(P(200, y0 + 8), P(200, y1 - 6), stroke: 1.0pt + luma(70))
  let amp(x) = {
    let t = calc.max(0, x - 200)
    let env = 90 * calc.exp(-t / 38) * (if t < 4 { 1.6 } else { 1.0 })
    env * calc.sin(t * 1.15) + env * 0.35 * calc.sin(t * 2.3 + 1)
  }
  let pts = ()
  for i in range(0, 300) {
    let x = 200 + i
    if x <= x1 {
      pts.push(P(x, zero - amp(x)))
    }
  }
  draw.line(..pts, stroke: 0.55pt + ink)
  // 尾部平线
  draw.line(P(465, zero), P(x1, zero), stroke: 0.9pt + ink)
  draw.circle(P(x0 + 4, y0 - 10), radius: 5 * u, stroke: 0.8pt + ink, fill: white)

  // ===== 下图：累积平方压力 =====
  draw.content(P(250, 288), anchor: "center", text(size: 12pt, fill: ink)[1015 累积平方压力])
  let bx0 = 60
  let bx1 = 500
  let by0 = 308
  let by1 = 690
  // 绘图区
  draw.rect(P(bx0, by0), P(bx1, by1), fill: white, stroke: 0.8pt + ink)
  // 坐标范围：x 0..~4 s（映射 60..500），y 0..4.2（映射 690..350）
  let gy = (v) => by1 - v / 4.2 * (by1 - 350)
  // 水平参考线（蓝色）
  for v in (4.0, 0.2) {
    draw.line(P(bx0, gy(v)), P(bx1, gy(v)), stroke: 0.6pt + blue)
  }
  // y 轴刻度
  for v in (0, 1, 2, 4) {
    draw.content(P(bx0 - 10, gy(v)), anchor: "east", text(size: 9.4pt, fill: ink)[#v])
  }
  draw.content(P(24, 520), anchor: "center", text(size: 9.4pt, fill: ink, rotate(-90deg, reflow: true)[sum(p² Δ t) [µPa²s]]))
  // 95% / 5% 标注
  draw.content(P(390, 420), anchor: "center", text(size: 11pt, fill: ink)[95 % 累积 E])
  draw.content(P(380, 612), anchor: "center", text(size: 11pt, fill: ink)[5 % 累积 E])
  // 两条红色竖线
  draw.line(P(236, by0), P(236, by1), stroke: 0.6pt + red)
  draw.line(P(300, by0), P(300, by1), stroke: 0.6pt + red)
  // 曲线：先 0，约 x=236 开始陡升，x≈300 达 4.0 后平台
  let cpts = ()
  for i in range(0, 441) {
    let x = bx0 + i
    let v = 0
    if x < 232 { v = 0.02 }
    else if x < 300 {
      let t = (x - 232) / 68
      v = 4.0 * calc.pow(t, 0.62)
    }
    else { v = 4.0 + 0.04 * calc.min(1, (x - 300) / 80) }
    cpts.push(P(x, gy(v)))
  }
  draw.line(..cpts, stroke: 1.5pt + ink)
  // 曲线后段变粗（饱和段）
  draw.line(P(370, gy(4.04)), P(500, gy(4.04)), stroke: 2.2pt + ink)
  draw.circle(P(bx0 + 4, by0 - 10), radius: 5 * u, stroke: 0.8pt + ink, fill: white)
})
