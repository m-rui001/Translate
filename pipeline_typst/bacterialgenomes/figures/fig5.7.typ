// =====================================================================
// 图 5.7 —— H-NS 与毒力基因的结合
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.7.png（1280×492）
// (A) SPI-1 致病岛及其侧翼区；(B) SPI-2 致病岛。
// 上半部分为 H-NS 结合富集度曲线（实心圆=野生型/富集，空心圆=对照），
// 下半部分为基因箭头轨道。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1280
#set page(width: W * 1cm, height: 492 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 由确定性公式生成曲线纵坐标（模拟原图锯齿状富集曲线）
#let curve-y(i, n, phase, amp, base) = {
  base + amp * (0.55 + 0.45 * calc.sin(i * 0.9 + phase)) * (0.65 + 0.35 * calc.sin(i * 2.3 + phase * 2)) + 0.18 * calc.sin(i * 5.1 + phase)
}

// 绘制一个面板
#let panel(x0, x1, ticks, tick-labs, genes, highlights, y-gene) = {
  let y0 = y-gene          // 基因轨道中心线
  let ytop = 92
  let ybot = 196
  let yv(v) = ybot - v / 5 * (ybot - ytop)
  let xv(v, lo, hi) = x0 + (v - lo) / (hi - lo) * (x1 - x0)
  let lo = ticks.first()
  let hi = ticks.last()
  // 坐标框
  draw.line(P(x0, ytop), P(x0, ybot), stroke: 0.8pt)
  draw.line(P(x0, ybot), P(x1, ybot), stroke: 0.8pt)
  draw.line(P(x0, ytop), P(x1, ytop), stroke: 0.8pt)
  draw.line(P(x1, ytop), P(x1, ybot), stroke: 0.8pt)
  // y 轴刻度
  for v in (0, 1, 2, 3, 4, 5) {
    draw.line(P(x0, yv(v)), P(x0 - 6, yv(v)), stroke: 0.7pt)
    draw.content(P(x0 - 10, yv(v)), text(size: 8.5pt)[#v], anchor: "east")
  }
  draw.content(P(x0 - 34, (ytop + ybot) / 2), text(size: 10pt, weight: "bold", rotate(-90deg, reflow: true)[富集]), anchor: "center")
  // x 轴刻度
  for (t, lab) in ticks.zip(tick-labs) {
    draw.line(P(xv(t, lo, hi), 72), P(xv(t, lo, hi), 77), stroke: 0.7pt)
    draw.content(P(xv(t, lo, hi), 58), text(size: 8.5pt)[#lab], anchor: "center")
  }
  // 曲线：实心圆（富集）+ 空心圆（对照）
  let n = 240
  let prev-s = none
  let prev-o = none
  for i in range(n + 1) {
    let t = i / n
    let xx = x0 + (x1 - x0) * t
    // 富集曲线：在全段 1.0–2.5，若干区段出现高峰（由函数 + 调制）
    let ys = calc.max(0.2, calc.min(4.6,
      curve-y(i, n, 2.1, 1.3, 1.1) + 1.4 * calc.max(0, calc.sin(t * 34 + 1.0)) * calc.max(0, calc.sin(t * 6.5 + 0.2))
    ))
    let yo = 0.55 + 0.25 * calc.sin(i * 0.7 + 4.0) + 0.1 * calc.sin(i * 3.1)
    if prev-s != none {
      draw.line(P(..prev-s), P(xx, yv(ys)), stroke: 0.35pt)
      draw.line(P(..prev-o), P(xx, yv(yo)), stroke: 0.35pt)
    }
    if calc.rem(i, 2) == 0 {
      draw.circle(P(xx, yv(ys)), radius: 1.2pt, fill: black, stroke: none)
      draw.circle(P(xx, yv(yo)), radius: 1.2pt, fill: white, stroke: 0.7pt + black)
    }
    prev-s = (xx, yv(ys))
    prev-o = (xx, yv(yo))
  }
  // 基因轨道
  draw.line(P(x0, y0), P(x1, y0), stroke: 0.8pt)
  // 基因箭头：按给定列表 (start, end, dir, fill)
  for g in genes {
    let xa = x0 + (x1 - x0) * g.at(0)
    let xb = x0 + (x1 - x0) * g.at(1)
    let dir = g.at(2)
    let filled = g.at(3)
    let h = 6
    let tip = 5
    if dir > 0 {
      draw.line(P(xa, y0 - h), P(xb - tip, y0 - h), P(xb, y0), P(xb - tip, y0 + h), P(xa, y0 + h), close: true, fill: if filled { rgb("#333333") } else { white }, stroke: 0.7pt)
    } else {
      draw.line(P(xa, y0), P(xa + tip, y0 - h), P(xb, y0 - h), P(xb, y0 + h), P(xa + tip, y0 + h), close: true, fill: if filled { rgb("#333333") } else { white }, stroke: 0.7pt)
    }
  }
  // 高亮基因名称与引线
  for h in highlights {
    let xx = x0 + (x1 - x0) * h.at(0)
    draw.line(P(xx, y0 + 10), P(xx, y0 + 22), P(xx + h.at(3), y0 + 30), stroke: 0.7pt)
    draw.content(P(xx + h.at(3), y0 + 40), text(size: 10pt, weight: "bold")[#(h.at(1))], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1280, 492), fill: white, stroke: none)

  // ---------- 面板 A：SPI-1 ----------
  draw.content(P(18, 108), text(size: 10pt)[A], anchor: "north-west")
  let genes-a = (
    (0.00, 0.05, 1, false), (0.05, 0.10, 1, false), (0.10, 0.15, 1, false), (0.15, 0.20, 1, false),
    (0.20, 0.26, 1, false), (0.26, 0.31, 1, false), (0.31, 0.35, 1, false), (0.35, 0.39, 1, false),
    (0.41, 0.47, 1, false), (0.48, 0.53, -1, false), (0.53, 0.58, -1, false),
    (0.60, 0.66, 1, false), (0.66, 0.71, 1, false), (0.71, 0.76, 1, false), (0.76, 0.81, 1, false),
    (0.81, 0.85, 1, false), (0.85, 0.90, 1, false), (0.90, 0.95, 1, false), (0.95, 1.00, 1, false),
  )
  // 添加 SPI-1 区段密集实心箭头
  let spi1 = ()
  for k in range(0, 26) {
    spi1.push((0.60 + k * 0.011, 0.60 + (k + 1) * 0.011 - 0.002, if calc.rem(k, 2) == 0 { 1 } else { -1 }, true))
  }
  panel(90, 645, (2990000, 3005000, 3020000, 3035000, 3050000, 3065000),
    ("2990000", "3005000", "3020000", "3035000", "3050000", "3065000"),
    genes-a + spi1,
    ((0.235, "avrA", 0, -55), (0.72, "SPI1", 0, 0), (0.86, "STM2908", 0, 45)), 250)

  // ---------- 面板 B：SPI-2 ----------
  draw.content(P(668, 108), text(size: 10pt)[B], anchor: "north-west")
  let genes-b = (
    (0.00, 0.05, 1, false), (0.05, 0.10, 1, false), (0.10, 0.14, 1, false), (0.14, 0.18, 1, false),
    (0.18, 0.22, -1, false), (0.22, 0.27, 1, false), (0.27, 0.31, 1, false), (0.31, 0.35, 1, false),
    (0.38, 0.43, 1, false), (0.43, 0.48, -1, false),
    (0.52, 0.57, 1, false), (0.57, 0.62, 1, false), (0.62, 0.67, 1, false), (0.67, 0.72, 1, false),
    (0.72, 0.77, 1, false), (0.77, 0.82, 1, false), (0.82, 0.87, 1, false), (0.87, 0.92, 1, false),
    (0.92, 0.96, 1, false), (0.96, 1.00, 1, false),
  )
  let spi2 = ()
  for k in range(0, 26) {
    spi2.push((0.52 + k * 0.011, 0.52 + (k + 1) * 0.011 - 0.002, if calc.rem(k, 2) == 0 { -1 } else { 1 }, true))
  }
  panel(740, 1225, (1457000, 1472000, 1487000, 1502000, 1517000, 1532000),
    ("1457000", "1472000", "1487000", "1502000", "1517000", "1532000"),
    genes-b + spi2,
    ((0.30, "ssrB", 0, -40), (0.68, "SPI2", 0, 0), (0.76, "ssaU", 0, 45)), 250)
})
