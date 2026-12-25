// 图 7.16 管束前排换热系数修正（h̄_N / h̄_many 随前排排数 N 的变化）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.02cm, height: 7.48cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1640
#let ph = 628
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.5pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: "stealth", fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 绘图区：N ∈ [0, 20]，比值 ∈ [0.6, 1.1]
  let x0 = 660.0
  let x1 = 1600.0
  let yt = 25.0
  let yb = 525.0
  let X(n) = x0 + (x1 - x0) * n / 21.0 // 0 在 x0, 20 在 x0+(x1-x0)*20/21
  let Y(v) = yb - (yb - yt) * (v - 0.6) / 0.5
  draw.rect(P(x0, yt), P(x1, yb), stroke: 3.0pt)
  // x 轴刻度：0..20，每 2 标数字
  for k in range(0, 21) {
    let xx = X(k)
    draw.line(P(xx, yb), P(xx, yb - 26), stroke: 2.0pt)
    draw.line(P(xx, yt), P(xx, yt + 26), stroke: 2.0pt)
    if calc.even(k) {
      L(xx, yb + 38, str(k), size: 9.5pt)
    }
  }
  // y 轴刻度 0.6..1.1
  for k in range(0, 6) {
    let v = 0.6 + k * 0.1
    let yy = Y(v)
    draw.line(P(x0, yy), P(x0 + 26, yy), stroke: 2.0pt)
    draw.line(P(x1, yy), P(x1 - 26, yy), stroke: 2.0pt)
    L(x0 - 45, yy + 4, str(v), size: 9pt)
  }
  // 次刻度
  for k in range(1, 51) {
    let v = 0.6 + k * 0.01
    let yy = Y(v)
    if calc.rem(k, 10) != 0 {
      draw.line(P(x0, yy), P(x0 + 12, yy), stroke: 1.2pt)
      draw.line(P(x1, yy), P(x1 - 12, yy), stroke: 1.2pt)
    }
  }
  // 轴标题
  L(x0 - 130, (yt + yb) / 2, [$ overline(h) "（" N " 排）" \/ overline(h) "（多排）" $], size: 10pt, rot: -90deg)
  L((x0 + x1) / 2, yb + 82, [自迎风面起算的排数 N], size: 10pt)
  // 四条曲线：近似形式 ratio = 1 - a * exp(-b (N-1))，N=1 起点
  // 对齐（实线/长虚线）与叉排（虚/点划）；两组 Re 范围
  let curves = (
    ((1, 0.69), 0.32, 0.42, (20pt, 12pt)),   // staggered Re>1e3 长虚线
    ((1, 0.68), 0.33, 0.38, (6pt, 7pt)),     // aligned Re>1e3 短虚线
    ((1, 0.83), 0.18, 0.45, (20pt, 12pt)),   // staggered 1e2-1e3 长虚线
    ((1, 0.80), 0.21, 0.40, (6pt, 7pt)),     // aligned 1e2-1e3 短虚线
  )
  for c in curves {
    let pts = ()
    for i in range(0, 101) {
      let n = 1.0 + 16.0 * i / 100.0
      let yv = 1.0 - c.at(0).at(1) * calc.exp(-c.at(1) * (n - 1.0))
      // 高位组曲线起点略高，形状略不同
      if c.at(2) == 0.45 { yv = 1.0 - 0.17 * calc.exp(-0.6 * (n - 1.0)) }
      if c.at(2) == 0.40 { yv = 1.0 - 0.20 * calc.exp(-0.5 * (n - 1.0)) }
      pts.push(P(X(n), Y(calc.min(1.0, yv))))
    }
    draw.line(..pts, stroke: 2.6pt, dash: c.at(3))
  }
  // 实线/虚线实线：用图例显示的线型重新画两条平滑实/虚线曲线（如图例：aligned solid, staggered dashed）
  let p1 = ()
  let p2 = ()
  for i in range(0, 101) {
    let n = 1.0 + 16.0 * i / 100.0
    let ya = 1.0 - 0.155 * calc.exp(-0.55 * (n - 1.0))
    let ys = 1.0 - 0.17 * calc.exp(-0.45 * (n - 1.0))
    p1.push(P(X(n), Y(ya)))
    p2.push(P(X(n), Y(ys)))
  }
  draw.line(..p1, stroke: 2.8pt)
  draw.line(..p2, stroke: 2.8pt, dash: (20pt, 12pt))
  // 水平线 1.0
  draw.line(P(x0, Y(1.0)), P(X(20), Y(1.0)), stroke: 2.0pt)
  // Re 范围标注与引线
  L(890, 105, $10^2 < "Re"_D < 10^3$, size: 16pt)
  draw.line(P(810, 105), P(760, 105), P(700, 140), stroke: 2.0pt)
  arrow((760, 105), (720, 112), stroke: 2.0pt)
  draw.line(P(790, 125), P(830, 150), P(850, 195), stroke: 2.0pt)
  arrow((830, 150), (820, 195), stroke: 2.0pt)
  L(1090, 325, $"Re"_D > 10^3$, size: 16pt)
  draw.line(P(1030, 318), P(980, 318), P(920, 360), stroke: 2.0pt)
  arrow((980, 318), (940, 345), stroke: 2.0pt)
  draw.line(P(1010, 335), P(940, 370), P(900, 382), stroke: 2.0pt)
  arrow((940, 370), (910, 395), stroke: 2.0pt)
  // 图例（右侧）
  draw.line(P(1280, 330), P(1410, 330), stroke: 2.8pt)
  L(1430, 330, [顺列], size: 10pt, anchor: "start")
  draw.line(P(1280, 400), P(1410, 400), stroke: 2.8pt, dash: (20pt, 12pt))
  L(1430, 400, [错列], size: 10pt, anchor: "start")
  // 左侧说明文字（原图截断文字完整补全）
  let lines = (
    "管束前排换热系数修正",
    "（前排管束的传热系数）",
    "[7.43]",
  )
  for i in range(0, lines.len()) {
    L(30, 380 + i * 44, lines.at(i), size: 10pt, anchor: "start")
  }
})
