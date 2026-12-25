// 图 8.12  磁场/电流梯形波形与注入、引出时间窗口：B(t) 或 I(t) 随 t 变化
// 原图 1063×550 px，黑色坐标轴、蓝色波形、红色标注
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 7.76cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.7pt)
#let W = 1063
#let H = 550
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let blk = rgb("#111111")
#let blue = rgb("#2647b8")
#let red = rgb("#d02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 坐标轴：原点 (55, 380)
  draw.line(P(55, 385), P(1055, 385), stroke: 2.0pt, mark: (end: "stealth", fill: blk, scale: 0.6))
  draw.line(P(55, 385), P(55, 42), stroke: 2.0pt, mark: (end: "stealth", fill: blk, scale: 0.6))
  draw.content(P(1045, 355), anchor: "east", text(size: 9.6pt)[$t$])
  draw.content(P(10, 150), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt)[$B(t) "  or  " I(t)$]))
  // 蓝色梯形波形
  let yb = 378
  let yt = 134
  let wv = (
    P(55, yb), P(122, yb), P(192, yt), P(368, yt), P(430, yb),
    P(497, yb), P(570, yt), P(735, yt), P(805, yb),
    P(868, yb), P(942, yt), P(1035, yt),
  )
  draw.line(..wv, stroke: (paint: blue, thickness: 2.2pt))
  // 第三周期平顶后的虚线
  draw.line(P(942, yt), P(1035, yt), stroke: (paint: blue, thickness: 2.2pt, dash: "dashed"))
  // 关键点字母
  for (x, y, lab, dx, dy) in (
    (122, yb, "A", 0, 32), (192, yt, "B", 0, 38), (368, yt, "C", 0, 38), (430, yb, "D", 0, 32),
    (497, yb, "A'", 0, 32), (570, yt, "B'", 0, 38), (735, yt, "C'", 0, 38), (805, yb, "D'", 0, 32),
  ) {
    draw.content(P(x + dx, y + dy), anchor: "center", text(size: 12pt)[#lab])
  }
  // 斜率角弧与文字
  draw.line(..range(0, 15).map(i => {
    let t = (35 + i * 4) * calc.pi / 180
    P(320 + 48 * calc.cos(t), yb - 48 * calc.sin(t))
  }), stroke: 1.8pt, mark: (end: "stealth", fill: blk, scale: 0.45))
  draw.content(P(285, 302), anchor: "center", text(size: 12pt)[斜率])
  // 注入区（红）
  draw.content(P(102, 500), anchor: "center", text(size: 11pt, fill: red)[注入])
  draw.content(P(102, 526), anchor: "center", text(size: 11pt, fill: red)[区域])
  draw.line(P(102, 466), P(102, 402), stroke: (paint: red, thickness: 1.6pt), mark: (end: "stealth", fill: red, scale: 0.5))
  // 引出区（红）
  draw.content(P(272, 20), anchor: "center", text(size: 12pt, fill: red)[引出])
  draw.content(P(272, 50), anchor: "center", text(size: 12pt, fill: red)[区域])
  draw.line(P(278, 66), P(278, 122), stroke: (paint: red, thickness: 1.6pt), mark: (end: "stealth", fill: red, scale: 0.5))
})
