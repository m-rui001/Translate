// 图 12.8 气泡总阻尼及热、辐射、黏性阻尼分量随共振频率 f0 的双对数曲线
#set page(width: 12.8cm, height: 12.28cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 796
#let H = 764
#let u = 12.8 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 坐标映射：x 1..1000 对数（左 150，右 760）；y 0.0001..0.2 对数（底 700，顶 20）
#let gx(x) = 150 + 610 * calc.log(x, base: 10) / 3
#let gy(y) = 700 - 680 * calc.log(y / 0.0001, base: 10) / calc.log(2000, base: 10)

// 由控制点在对数坐标中插值生成折线
#let curve(ctrl) = {
  let pts = ()
  for i in range(ctrl.len() - 1) {
    let (x0, y0) = ctrl.at(i)
    let (x1, y1) = ctrl.at(i + 1)
    for j in range(12) {
      let t = j / 12
      let x = calc.pow(10, calc.log(x0, base: 10) + (calc.log(x1, base: 10) - calc.log(x0, base: 10)) * t)
      let y = calc.pow(10, calc.log(y0, base: 10) + (calc.log(y1, base: 10) - calc.log(y0, base: 10)) * t)
      pts.push(P(gx(x), gy(y)))
    }
  }
  let (x0, y0) = ctrl.at(ctrl.len() - 1)
  pts.push(P(gx(x0), gy(y0)))
  pts
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 网格线（对数）
  for (x, lab) in ((1, "1"), (4, "4"), (10, "10"), (40, "40"), (100, "100"), (400, "400"), (1000, "1000")) {
    draw.line(P(gx(x), 20), P(gx(x), 700), stroke: 0.6pt + luma(110))
    draw.line(P(gx(x), 700), P(gx(x), 708), stroke: 0.8pt + ink)
    draw.content(P(gx(x), 726), anchor: "center", text(size: 9.5pt)[#lab])
  }
  for (y, lab) in ((0.0001, "0.0001"), (0.0002, "0.0002"), (0.0004, "0.0004"), (0.001, "0.0010"), (0.002, "0.0020"), (0.004, "0.0040"), (0.010, "0.0100"), (0.020, "0.0200"), (0.040, "0.0400"), (0.100, "0.1000"), (0.200, "0.2000")) {
    draw.line(P(150, gy(y)), P(760, gy(y)), stroke: 0.6pt + luma(110))
    draw.line(P(150, gy(y)), P(142, gy(y)), stroke: 0.8pt + ink)
    draw.content(P(136, gy(y)), anchor: "east", text(size: 9pt)[#lab])
  }
  draw.rect(P(150, 20), P(760, 700), stroke: 1.1pt + ink)
  draw.content(P(455, 758), anchor: "center", text(size: 11pt)[共振频率 $f_0$（千周/秒）])
  draw.content(P(36, 360), anchor: "center", rotate(-90deg, reflow: true, text(size: 11pt)[阻尼常数]))
  // 四条曲线：总阻尼、热、辐射、黏性
  let total = ((1, 0.030), (4, 0.043), (10, 0.056), (40, 0.086), (100, 0.118), (250, 0.150), (350, 0.160), (500, 0.155), (700, 0.140), (1000, 0.075))
  let thermal = ((1, 0.014), (4, 0.021), (10, 0.029), (40, 0.048), (100, 0.063), (250, 0.073), (400, 0.070), (700, 0.067), (1000, 0.065))
  let radiation = ((1, 0.015), (4, 0.024), (10, 0.034), (40, 0.058), (100, 0.082), (250, 0.132), (350, 0.146), (500, 0.140), (700, 0.112), (1000, 0.065))
  let viscous = ((2.2, 0.0001), (4, 0.00024), (10, 0.00062), (40, 0.0027), (100, 0.007), (400, 0.027), (1000, 0.070))
  draw.line(..curve(total), stroke: 1.4pt + ink)
  draw.line(..curve(thermal), stroke: 1.4pt + ink)
  draw.line(..curve(radiation), stroke: 1.4pt + ink)
  draw.line(..curve(viscous), stroke: 1.4pt + ink)
  // 曲线名称标注
  draw.content(P(gx(7.5), gy(0.13)), anchor: "center", text(size: 9.5pt)[总阻尼])
  draw.content(P(gx(6), gy(0.025)), anchor: "center", text(size: 9.5pt)[热阻尼])
  draw.content(P(gx(30), gy(0.013)), anchor: "center", text(size: 9.5pt)[辐射阻尼])
  draw.content(P(gx(95), gy(0.0028)), anchor: "center", text(size: 9.5pt)[黏性阻尼])
})
