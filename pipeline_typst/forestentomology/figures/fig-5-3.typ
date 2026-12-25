// 图 5.3 种群动态类型与波动性增加的驱动因素（左侧 5 幅时间序列 + 右侧 R–N 关系）
// 原图 1376×1076 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 1076
#let W = 14cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

#let panel(px0, py0, pw, ph, ymax, f, yticks, show-x: false) = {
  draw.rect(P(px0, py0), P(px0 + pw, py0 + ph), stroke: 1.2pt + rgb("#555555"))
  // 虚线 K
  let yK = py0 + ph - ph * 100 / ymax
  draw.line(P(px0, yK), P(px0 + pw, yK),
    stroke: (paint: rgb("#333333"), thickness: 0.9pt, dash: "dashed"))
  // 折线
  let poly = ()
  for k in range(401) {
    let t = 40 * k / 400
    let v = f(t)
    poly.push(P(px0 + pw * t / 40, py0 + ph - ph * calc.max(0, calc.min(ymax, v)) / ymax))
  }
  draw.line(..poly, stroke: 1.8pt + rgb("#4A5FA8"))
  // 刻度（仅左侧 y）
  for v in yticks {
    let y = py0 + ph - ph * v / ymax
    draw.line(P(px0, y), P(px0 - 4, y), stroke: 0.8pt)
    draw.content(P(px0 - 8, y), anchor: "east", text(size: 4.8pt)[#v])
  }
  if show-x {
    for v in (0, 10, 20, 30, 40) {
      let x = px0 + pw * v / 40
      draw.line(P(x, py0 + ph), P(x, py0 + ph + 5), stroke: 0.8pt)
      draw.content(P(x, py0 + ph + 10), anchor: "north", text(size: 5.4pt)[#v])
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  draw.rect(P(12, 12), P(PW - 12, PH - 12), stroke: 1.2pt + rgb("#555555"))

  // ---- 左侧 5 幅时间序列 ----
  // 1 简单收敛/单型阻尼
  panel(112, 68, 190, 160, 200, t => 100 / (1 + 150 * calc.exp(-0.9 * t)), (0, 50, 100, 150, 200))
  // 2 阻尼振荡
  panel(112, 258, 190, 160, 200, t => 100 + 120 * calc.exp(-0.35 * t) * calc.sin(2.4 * t), (0, 50, 100, 150, 200))
  // 3 简单周期（极限环）
  panel(112, 448, 190, 160, 200, t => 100 + 60 * calc.sin(2.2 * t), (0, 50, 100, 150, 200))
  // 4 复杂周期
  panel(112, 638, 190, 160, 200, t => 100 + 55 * calc.sin(2.3 * t) * calc.sin(0.7 * t) + 25 * calc.sin(5.9 * t), (0, 50, 100, 150, 200))
  // 5 混沌
  panel(112, 828, 190, 160, 400, t => 100 + 150 * calc.abs(calc.sin(t * 1.3 + 0.4)) * (0.5 + 0.5 * calc.sin(t * 0.71)) + 40 * calc.sin(t * 4.7), (0, 100, 200, 300, 400), show-x: true)

  // 左侧竖排总标题
  draw.content(P(55, 540), anchor: "center",
    text(size: 19.2pt)[#rotate(-90deg, reflow: true)[种群丰度（N#sub[t]）]])
  draw.content(P(210, 1030), anchor: "center", text(size: 12.6pt)[世代数（t）])

  // 各面板名称
  let names = (
    (("简单", "收敛", "/单型", "阻尼"), 100),
    (("阻尼", "振荡"), 300),
    (("简单", "周期"), 490),
    (("复杂", "周期"), 680),
    (("混沌",), 865),
  )
  for (row, yc) in names {
    for (i, ln) in row.enumerate() {
      draw.content(P(345, yc + i * 46 - (row.len() - 1) * 23), anchor: "center", text(size: 16.2pt)[#ln])
    }
  }

  // ---- 中间上下大箭头 ----
  draw.line(P(570, 970), P(570, 80), stroke: 8pt + rgb("#111111"),
    mark: (end: "stealth", fill: rgb("#111111"), scale: 1.6))
  draw.line(P(615, 80), P(615, 970), stroke: 9pt + rgb("#111111"),
    mark: (end: "stealth", fill: rgb("#111111"), scale: 1.6))
  draw.content(P(508, 500), anchor: "center",
    text(size: 18.0pt)[#rotate(-90deg, reflow: true)[可预测性]])
  draw.content(P(678, 500), anchor: "center",
    text(size: 18.0pt)[#rotate(-90deg, reflow: true)[波动性]])

  // ---- 右侧标题与文字 ----
  draw.content(P(1030, 70), anchor: "center", text(size: 18.6pt)[波动性增加的驱动因素])
  draw.content(P(960, 195), anchor: "center", text(size: 15.0pt)[1. 内在增长率升高])
  draw.content(P(880, 255), anchor: "center", text(size: 13.8pt)[率])
  draw.content(P(980, 730), anchor: "center", text(size: 15.0pt)[2. 滞后内源])
  draw.content(P(980, 790), anchor: "center", text(size: 15.0pt)[反馈])
  draw.content(P(980, 872), anchor: "center", text(size: 15.0pt)[3. 争夺竞争])

  // ---- 右下 R–N 线性关系图 ----
  let rx0 = 800
  let rx1 = 1060
  let ry0 = 270
  let ry1 = 640
  // 轴
  draw.line(P(rx0, ry0), P(rx0, ry1), stroke: 1.4pt + rgb("#333333"))
  draw.line(P(rx0, 420), P(rx1, 420), stroke: 1.4pt + rgb("#333333"))
  for v in (0, 50, 100, 150, 200) {
    let x = rx0 + (rx1 - rx0) * v / 200
    draw.line(P(x, 420), P(x, 432), stroke: 1.0pt)
    draw.content(P(x, 444), anchor: "north", text(size: 7.8pt)[#v])
  }
  draw.content(P((rx0 + rx1) / 2, 488), anchor: "north", text(size: 10.2pt)[种群丰度（N）])
  draw.content(P(rx0 - 22, 300), anchor: "center",
    text(size: 3.6pt)[#rotate(-90deg, reflow: true)[人均增长率（R）]])
  // 竖虚线 K=100
  let xK = rx0 + (rx1 - rx0) * 100 / 200
  draw.line(P(xK, ry0), P(xK, ry1),
    stroke: (paint: rgb("#222222"), thickness: 1.2pt, dash: "dotted"))
  draw.content(P(xK + 20, ry1 + 8), anchor: "north", text(size: 7.8pt)[K=100])
  // 多条直线（截距 n，斜率 -n/100）：黑 n=0.5、蓝 n=1.5、品红 n=2.3、绿 n=2.7、青 n=3.5
  let scaleY = 32  // 每单位 R 的像素
  for (nval, col, dash) in (
    (0.5, rgb("#111111"), "solid"),
    (1.5, rgb("#2B4CA8"), "dashed"),
    (2.3, rgb("#C83E9E"), "dashed"),
    (2.7, rgb("#2E9E3E"), "dashed"),
    (3.5, rgb("#3EB8C8"), "dashed"),
  ) {
    let y0 = 420 - nval * scaleY
    let y1 = 420 + nval * scaleY
    draw.line(P(rx0, y0), P(rx1, y1),
      stroke: if dash == "solid" { 2pt + col } else { (paint: col, thickness: 1.6pt, dash: "dashed") })
  }
  // 交点黑点
  draw.circle(P(xK, 420), radius: 6 * u, fill: rgb("#111111"), stroke: none)
  // 左侧 n 值标注
  for (i, nval) in (3.5, 2.7, 2.3, 1.5, 0.5).enumerate() {
    draw.content(P(rx0 - 12, 420 - nval * scaleY), anchor: "east",
      text(size: 5.4pt)[#if nval == 0.5 { "n=0.5" } else if nval == 1.5 { "n=1.5" } else if nval == 2.3 { "n=2.3" } else if nval == 2.7 { "n=2.7" } else { "n=3.5" }])
  }
})
