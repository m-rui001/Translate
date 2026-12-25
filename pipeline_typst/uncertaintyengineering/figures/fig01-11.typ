// =====================================================================
// 图 1.11 —— 车辆悬架设计的三目标（F1 努力、F2 可用性、F3 可接受性）权衡
// 原图：pipeline_typst/uncertaintyengineering/figures/fig01-11.png（999×591 px）
// 画面：3D 坐标系：
//   横轴 时间平均每车轮可用驱动功率（以 W，0–100）；
//   竖轴 车身加速度 σ(z̈_b)（以 m/s²，0–2）；
//   深度轴 标准的瞬态相对车轮载荷 σ(F_w)/F_w,0（0.1–0.2）；
// 一组帕累托前沿曲线，被动基准车辆圆点，理想主动系统刻度线；
// 左侧 F3 功能质量，下方 F1 努力方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 999
#set page(width: 14cm + 0.50 * 1cm, height: 591 * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let gl = rgb("#cfcfcf")

#let arrow(x0, y0, x1, y1, color: ink) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.2pt + color)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - 12 * ux + 5 * uy, y1 - 12 * uy - 5 * ux),
            P(x1 - 12 * ux - 5 * uy, y1 - 12 * uy + 5 * ux),
            close: true, fill: color, stroke: none)
}

// 一条从左上到右下的帕累托曲线（3D 透视：起点 (x0,y0)，终点偏移 dx,dy）
#let drop-curve(x0, y0, dx, dy, bend: 0.25) = {
  let pts = ()
  for i in range(0, 31) {
    let t = i / 30
    let xx = x0 + dx * t
    let yy = y0 + dy * (t * t * (1 - bend) + t * bend) - 40 * calc.sin(t * 3.14)
    pts.push(P(xx, yy))
  }
  pts
}

#canvas({
  draw.rect(P(0, 0), P(999, 591), fill: white, stroke: none)

  // 3D 坐标轴：原点 O=(180,440)
  let ox = 180
  let oy = 440
  arrow(ox, oy, 960, oy)          // 横轴
  arrow(ox, oy, ox, 70)           // 竖轴
  arrow(ox, oy, 105, 505, color: ink)  // 深度轴（向前左下）
  // 淡淡的透视网格
  for i in range(1, 5) {
    draw.line(P(ox, oy - i * 82), P(950, oy - i * 82), stroke: 0.5pt + gl)
  }
  for i in range(1, 5) {
    draw.line(P(ox + i * 155, oy), P(ox + i * 155, oy - 330), stroke: 0.5pt + gl)
  }

  // 横轴刻度 0,20,40,60,80,100
  for (i, t) in (0, 20, 40, 60, 80, 100).enumerate() {
    let x = ox + i * 156
    draw.line(P(x, oy), P(x, oy + 7), stroke: 0.9pt + ink)
    draw.content(P(x, oy + 22), text(size: 8pt)[#t], anchor: "center")
  }
  // 竖轴刻度 0,0.5,1,1.5,2
  for (i, t) in (0, 0.5, 1, 1.5, 2).enumerate() {
    let y = oy - i * 82
    draw.line(P(ox - 7, y), P(ox, y), stroke: 0.9pt + ink)
    draw.content(P(ox - 18, y), text(size: 8pt)[#t], anchor: "center")
  }
  // 深度轴刻度 0.1,0.15,0.2
  for (i, t) in ("0.1", "0.15", "0.2").enumerate() {
    draw.content(P(140 + i * 28, 470 + i * 16), text(size: 7.5pt)[#t], anchor: "center")
  }

  // 帕累托曲线族（4 条标准 + 1 条理想主动系统）
  draw.line(..drop-curve(300, 155, 105, 260), stroke: 1.2pt + ink)
  draw.line(..drop-curve(410, 140, 115, 270), stroke: 1.2pt + ink)
  draw.line(..drop-curve(540, 130, 120, 290), stroke: 1.2pt + ink)
  draw.line(..drop-curve(680, 120, 125, 310), stroke: 1.2pt + ink)
  // 理想主动系统：曲线 + 右侧短刻度
  draw.line(..drop-curve(800, 118, 105, 300), stroke: 1.4pt + ink)
  for i in range(0, 9) {
    let t = 0.08 + i * 0.1
    let xx = 800 + 105 * t
    let yy = 118 + 300 * t - 40 * calc.sin(t * 3.14)
    draw.line(P(xx, yy), P(xx + 22, yy - 4), stroke: 1.0pt + ink)
  }

  // 被动基准车辆点与标注
  draw.circle(P(300, 265), radius: 5 * u, fill: white, stroke: 1.2pt + ink)
  draw.line(P(300, 265), P(295, 160), stroke: 0.8pt + ink)
  draw.content(P(295, 95), text(size: 9.5pt)[被动], anchor: "center")
  draw.content(P(295, 125), text(size: 9.5pt)[基准], anchor: "center")
  draw.content(P(295, 155), text(size: 9.5pt)[车辆], anchor: "center")

  // 帕累托前沿 / 理想主动系统标注
  draw.line(P(825, 210), P(860, 175), stroke: 0.8pt + ink)
  draw.content(P(890, 75), text(size: 10pt)[帕累托前沿], anchor: "center")
  draw.content(P(890, 105), text(size: 10pt)[理想], anchor: "center")
  draw.content(P(890, 135), text(size: 10pt)[主动系统], anchor: "center")

  // 横轴标题
  draw.content(P(610, 478), text(size: 10pt)[时间平均], anchor: "center")
  draw.content(P(610, 506), text(size: 10pt)[每车轮], anchor: "center")
  draw.content(P(800, 478), text(size: 10pt)[可用驱动], anchor: "center")
  draw.content(P(800, 506), text(size: 10pt)[功率 以 W], anchor: "center")

  // 竖轴标题（两列竖排）
  draw.content(P(135, 250), text(size: 9.5pt, rotate(-90deg, reflow: true)[车身加速度 $sigma(dot.double(z)_b)$]), anchor: "center")
  draw.content(P(105, 250), text(size: 9.5pt, rotate(-90deg, reflow: true)[以 m/s²]), anchor: "center")

  // 左侧：F3 功能质量
  arrow(40, 470, 40, 80)
  draw.content(P(22, 55), text(size: 10pt)[功能质量], anchor: "center")
  draw.content(P(22, 82), text(size: 10pt, style: "italic")[$F_3$], anchor: "center")

  // 深度轴标题（瞬态相对车轮载荷）
  arrow(130, 450, 75, 400)
  draw.content(P(45, 430), text(size: 9.5pt)[标准], anchor: "center")
  draw.content(P(45, 460), text(size: 9.5pt)[的], anchor: "center")
  draw.content(P(45, 490), text(size: 9.5pt)[瞬态], anchor: "center")
  draw.content(P(45, 520), text(size: 9.5pt)[相对], anchor: "center")
  draw.content(P(45, 550), text(size: 9.5pt)[车轮载荷], anchor: "center")
  draw.content(P(45, 580), text(size: 8.5pt)[$sigma(F_w) \/ F_(w,0)$], anchor: "center")

  // 右下：F1 努力方向
  draw.content(P(890, 545), text(size: 10pt)[努力 $F_1$], anchor: "center")
  arrow(800, 570, 960, 570)
})
