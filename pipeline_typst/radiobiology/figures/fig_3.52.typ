// =====================================================================
// 图 3.52 —— 低剂量超放射敏感性（HRS）与诱导/高剂量放射抗性（IRR）的存活曲线
// 原图：fig_3.52.png（1248×823 px）
// 左：0–16 Gy 半对数存活曲线与单次靶击切线；右：0–2 Gy 局部放大。
// 重新排布坐标轴与标注，避免中文标签与刻度/曲线重叠。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 1248
#set page(width: W * 1cm, height: 823 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-dark = rgb(55, 35, 85)
#let c-purp = rgb(135, 85, 150)
#let c-purp2 = rgb(120, 55, 145)

// 左图：x 0..16 Gy → 170..600；y log 1..1E-4 → 30..710
#let lx(d) = 170 + d / 16 * 430
#let ly(v) = 30 - 170 * calc.log(v, base: 10)
// 右图：x 0..2.0 Gy → 800..1170；y 0.5..1 → 690..95
#let rx(d) = 800 + d / 2.0 * 370
#let ry(v) = 690 - (v - 0.5) / 0.5 * 595

#let point(x, y, col, eh: 0) = {
  if eh > 0 {
    draw.line(P(x, y - eh), P(x, y + eh), stroke: 0.9pt + col)
    draw.line(P(x - 7, y - eh), P(x + 7, y - eh), stroke: 0.9pt + col)
    draw.line(P(x - 7, y + eh), P(x + 7, y + eh), stroke: 0.9pt + col)
  }
  draw.rect(P(x - 4.5, y - 4.5), P(x + 4.5, y + 4.5), fill: col, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 823), fill: white, stroke: none)

  // ================= 左图：全剂量存活曲线 =================
  draw.line(P(170, 30), P(170, 720), P(600, 720), stroke: 1.2pt + black)
  for (t, v) in (("1", 1.0), ("0.1", 0.1), ("0.01", 0.01), ("0.001", 0.001), ("1E-4", 0.0001)) {
    let y = ly(v)
    draw.line(P(163, y), P(170, y), stroke: 1pt + black)
    draw.content(P(153, y), text(size: 10pt)[#t], anchor: "mid-east")
  }
  for k in range(9) {
    let d = k * 2
    let x = lx(d)
    draw.line(P(x, 720), P(x, 712), stroke: 1pt + black)
    draw.content(P(x, 745), text(size: 10pt)[#d], anchor: "center")
  }
  draw.content(P(385, 795), text(size: 11pt)[剂量 (Gy)], anchor: "center")
  draw.content(P(28, 380), rotate(-90deg, reflow: true, text(size: 12pt)[存活分数]), anchor: "center")

  let curve = ((0, 0.95), (0.5, 0.88), (1, 0.79), (1.5, 0.71), (2, 0.62), (3, 0.50), (4, 0.36),
    (6, 0.17), (7.5, 0.10), (9, 0.042), (10.5, 0.018), (12, 0.0068), (14, 0.0018), (16, 0.00045))
  let pts = ()
  for (d, v) in curve { pts.push(P(lx(d), ly(v))) }
  draw.line(..pts, stroke: 2pt + c-dark)
  for (d, v, eh) in ((0, 0.95, 0.03), (0.5, 0.885, 0.02), (1, 0.77, 0.03), (2, 0.64, 0.03),
    (6, 0.17, 0.015), (9, 0.042, 0.01), (12.5, 0.007, 0.003), (16, 0.00045, 0.00015)) {
    point(lx(d), ly(v), c-dark, eh: 170 * calc.log(1 + (eh / v), base: 10))
  }
  // 单次靶击切线
  draw.line(P(lx(0), ly(1.0)), P(lx(15.5), ly(0.0011)), stroke: 1.4pt + c-purp)
  // 低剂量区椭圆与放大连线
  draw.circle(P(lx(1.0), ly(0.9)), radius: (48 * u, 24 * u), fill: none, stroke: 1.2pt + c-purp)
  draw.line(P(lx(1.0), ly(0.93)), P(745, 30), stroke: 1pt + c-purp)

  // ================= 右图：0–2 Gy 局部放大 =================
  draw.line(P(800, 60), P(800, 720), P(1170, 720), stroke: 1.2pt + black)
  for (k, t) in ((0, "0.5"), (1, "0.6"), (2, "0.7"), (3, "0.8"), (4, "0.9"), (5, "1.0")) {
    let v = 0.5 + k * 0.1
    let y = ry(v)
    draw.line(P(793, y), P(800, y), stroke: 1pt + black)
    draw.content(P(783, y), text(size: 10pt)[#t], anchor: "mid-east")
  }
  for k in range(46) {
    let v = 0.5 + k * 0.01
    let y = ry(v)
    draw.line(P(796, y), P(800, y), stroke: 0.6pt + black)
  }
  for (k, t) in ((0, "0.0"), (1, "0.5"), (2, "1.0"), (3, "1.5"), (4, "2.0")) {
    let d = k * 0.5
    let x = rx(d)
    draw.line(P(x, 720), P(x, 712), stroke: 1pt + black)
    draw.content(P(x, 745), text(size: 10pt)[#t], anchor: "center")
  }
  draw.content(P(985, 795), text(size: 11pt)[剂量 (Gy)], anchor: "center")
  draw.content(P(722, 400), rotate(-90deg, reflow: true, text(size: 12pt)[存活分数]), anchor: "center")

  // 直线外推
  draw.line(P(rx(0), ry(1.0)), P(rx(1.0), ry(0.685)), P(rx(2.0), ry(0.60)), stroke: (paint: c-purp2, thickness: 1.4pt, dash: "dashed"))
  // HRS/IRR 实线
  let hcur = ((0, 1.0), (0.05, 0.93), (0.1, 0.86), (0.16, 0.81), (0.22, 0.79), (0.3, 0.775), (0.4, 0.77),
    (0.55, 0.772), (0.7, 0.766), (0.85, 0.755), (1.0, 0.735), (1.2, 0.705), (1.5, 0.66), (1.8, 0.625), (2.0, 0.598))
  let hpts = ()
  for (d, v) in hcur { hpts.push(P(rx(d), ry(v))) }
  draw.line(..hpts, stroke: 2pt + c-purp2)
  for (d, v, eh) in ((0.08, 0.85, 0.02), (0.18, 0.81, 0.015), (0.28, 0.835, 0.015), (0.5, 0.778, 0.012),
    (0.74, 0.752, 0.012), (1.0, 0.722, 0.015), (2.0, 0.595, 0.022)) {
    point(rx(d), ry(v), c-purp2, eh: eh / 0.5 * 595)
  }

  // 文字标注（置于空白区）
  draw.content(P(1010, 110), text(size: 11pt, fill: c-purp2)[约每个细胞 10 个 DSB], anchor: "center")
  draw.line(P(950, 132), P(880, 225), stroke: 1.4pt + c-purp2)
  draw.line(P(880, 225), P(891, 216), stroke: 1.4pt + c-purp2)
  draw.line(P(880, 225), P(893, 222), stroke: 1.4pt + c-purp2)

  draw.content(P(845, 505), text(size: 14pt, fill: c-purp2)[HRS], anchor: "center")
  draw.line(P(835, 480), P(815, 370), stroke: 1.4pt + c-purp2)
  draw.line(P(815, 370), P(808, 382), stroke: 1.4pt + c-purp2)
  draw.line(P(815, 370), P(818, 383), stroke: 1.4pt + c-purp2)

  draw.content(P(1045, 565), text(size: 14pt, fill: c-purp2)[IRR], anchor: "center")
  draw.line(P(1030, 545), P(995, 455), stroke: 1.4pt + c-purp2)
  draw.line(P(995, 455), P(1000, 468), stroke: 1.4pt + c-purp2)
  draw.line(P(995, 455), P(1007, 464), stroke: 1.4pt + c-purp2)
})
