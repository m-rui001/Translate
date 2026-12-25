// =====================================================================
// 图 10.2  ToA / TDoA 定位原理：三个接收机的 CIR 与到达时间差
// 原图：fig_10_2.png（1033×545 px）。左侧三个蓝色 CIR 波形框（红线标出首达
// 径）；右侧灰色接收窗口链、黑框与红色起始线；虚线箭头标注 TDoA_{0,2}、
// TDoA_{0,5}，竖线标注 ToA_0。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.5
#let u = W / 1033
#let H = 545
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let red = rgb("#e01a1a")
#let blue = rgb("#1f8fd0")

#canvas({
  draw.rect(P(0, 0), P(1033, 545), fill: white, stroke: none)
  // 波形绘制：在框内 y0..y1 之间画 CIR（峰值位于 px 处）
  let wave(x1, y1, x2, y2, peak-x) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: white, stroke: 1.2pt + black)
    let pts = ()
    let n = 90
    for i in range(n + 1) {
      let x = x1 + (x2 - x1) * i / n
      let d = (x - peak-x) / 8
      let y = (y1 + y2) / 2 - 22 * calc.exp(-0.5 * d * d) - 8 * calc.sin(x * 0.35) * calc.exp(-calc.abs(x - peak-x) / 70)
      pts.push(P(x, y))
    }
    draw.line(..pts, stroke: 0.9pt + blue)
    draw.line(P(peak-x, y1 + 2), P(peak-x, y2 - 2), stroke: 1.5pt + red)
  }
  wave(8, 58, 320, 190, 108)
  wave(62, 212, 356, 368, 160)
  wave(30, 404, 336, 545, 145)
  // 右侧灰色接收窗口链（粗浅灰框）
  let grey = rgb("#bfbfbf")
  draw.rect(P(360, 90), P(1005, 148), fill: none, stroke: 5pt + grey)
  draw.rect(P(392, 160), P(800, 218), fill: none, stroke: 5pt + grey)
  draw.rect(P(462, 300), P(830, 358), fill: none, stroke: 5pt + grey)
  // 黑色窗口框与红色起始线
  draw.rect(P(360, 92), P(685, 150), fill: white, stroke: 1.6pt + black)
  draw.line(P(364, 94), P(364, 150), stroke: 2pt + red)
  draw.rect(P(580, 218), P(975, 276), fill: white, stroke: 1.6pt + black)
  draw.line(P(738, 220), P(738, 276), stroke: 2pt + red)
  draw.rect(P(446, 404), P(818, 462), fill: white, stroke: 1.6pt + black)
  draw.line(P(664, 406), P(664, 462), stroke: 2pt + red)
  // 竖线 ToA0
  draw.line(P(354, 60), P(354, 505), stroke: 2.4pt + black)
  draw.content(P(384, 34), text(size: 13pt)[$T o A_0$], anchor: "center")
  draw.content(P(398, 296), text(size: 13pt)[$T D o A_(0,2)$], anchor: "center")
  draw.content(P(370, 490), text(size: 13pt)[$T D o A_(0,5)$], anchor: "center")
  // 实线箭头：波形首达径 → 窗口起始
  let arr(x1, y1, x2, y2, dash: none, sw: 1.4pt) = draw.line(
    P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: sw, dash: dash),
    mark: (end: ">", fill: black, scale: 0.55),
  )
  arr(320, 118, 360, 118)
  arr(200, 290, 736, 240, sw: 1.3pt)
  arr(198, 428, 662, 428, sw: 1.3pt)
  // 虚线箭头（表示时间差）
  arr(364, 266, 736, 266, dash: "dashed", sw: 1.3pt)
  arr(364, 446, 662, 446, dash: "dashed", sw: 1.3pt)
})
