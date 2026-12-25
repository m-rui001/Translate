// =====================================================================
// 图 3.7 —— 周期弹簧-质量链的色散曲线（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_3_7.png（796×464 px）
//
// 纵轴 u 范围 -5~40，横轴 x 范围 0~8；黑色实线在 x=3、x=6 处有垂直渐近线，
// 三条从原点出发的斜线分别标 (M/m_s)=3（点划线）、2（虚线）、1/2（点线）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 796
#let H = 464
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.4pt)

// 数据坐标 → 像素坐标：x∈[0,8] → 30+87.5x；u∈[-5,40] → 400-9.9u
#let X(x) = 30 + 87.5 * x
#let Y(v) = 400 - 9.9 * v

// 绘制一条由 (x, u) 参数点构成的曲线（自动裁剪到绘图区域）
#let plot-curve(f, x0, x1, n: 400, stroke-obj: st) = {
  let pts = ()
  let last-ok = false
  for i in range(0, n + 1) {
    let x = x0 + (x1 - x0) * i / n
    let v = f(x)
    let y = Y(v)
    if y >= 5 and y <= 445 {
      pts.push(P(X(x), y))
    } else {
      if pts.len() > 1 {
        draw.line(..pts, stroke: stroke-obj)
      }
      pts = ()
    }
  }
  if pts.len() > 1 {
    draw.line(..pts, stroke: stroke-obj)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(30, 445), P(30, 10), stroke: st)
  draw.line(P(30, 400), P(786, 400), stroke: st, mark: (end: "stealth", scale: 0.8))
  draw.content(P(780, 418), text(size: 11pt, fill: ink, style: "italic", $x$), anchor: "center")

  // 纵轴刻度与标签
  for v in (40, 35, 30, 25, 20, 15, 10, 5, 0, -5) {
    let y = Y(v)
    draw.line(P(30, y), P(38, y), stroke: st)
    draw.content(P(24, y), text(size: 8.5pt, fill: ink, font: ("Arial",), str(v)), anchor: "east")
  }
  // 横轴刻度与标签（0,2,4,6,8）
  for v in (0, 2, 4, 6, 8) {
    let x = X(v)
    draw.line(P(x, 400), P(x, 408), stroke: st)
    draw.content(P(x, 422), text(size: 8.5pt, fill: ink, font: ("Arial",), str(v)), anchor: "center")
  }

  // ---------- 三条斜线 ----------
  // (M/m_s) = 3：点划线，u = 5x
  let line3 = ()
  for i in range(0, 81) {
    let x = 0.05 + i * 0.1
    line3.push(P(X(x), Y(5 * x)))
  }
  draw.line(..line3, stroke: (paint: ink, thickness: 1.2pt, dash: (8pt, 3pt, 2pt, 3pt)))
  // (M/m_s) = 2：虚线，u = 2.45x
  let line2 = ()
  for i in range(0, 81) {
    let x = 0.05 + i * 0.1
    line2.push(P(X(x), Y(2.45 * x)))
  }
  draw.line(..line2, stroke: (paint: ink, thickness: 1.3pt, dash: (6pt, 4pt)))
  // (M/m_s) = 1/2：点线，u = 0.56x
  let lineh = ()
  for i in range(0, 81) {
    let x = 0.05 + i * 0.1
    lineh.push(P(X(x), Y(0.56 * x)))
  }
  draw.line(..lineh, stroke: (paint: ink, thickness: 1.3pt, dash: (1.6pt, 2.6pt)))

  // 斜线标签
  draw.content(P(690, 12), text(size: 9.5pt, fill: ink, font: ("Arial",))[$(M \/ m_s) = 3$], anchor: "center")
  draw.content(P(666, 238), text(size: 9.5pt, fill: ink, font: ("Arial",))[$(M \/ m_s) = 2$], anchor: "center")
  draw.content(P(686, 326), text(size: 9.5pt, fill: ink, font: ("Arial",))[$(M \/ m_s) = 1 \/ 2$], anchor: "center")

  // ---------- 渐近线（x = 3, x = 6） ----------
  draw.line(P(X(3), 15), P(X(3), 455), stroke: stroke(paint: ink, thickness: 1.4pt))
  draw.line(P(X(6), 15), P(X(6), 455), stroke: stroke(paint: ink, thickness: 1.4pt))

  // ---------- 实线色散曲线（分段） ----------
  // 第一支：x∈(0.06, 3)，从高值下降、过零后趋向 -∞（x→3⁻）
  plot-curve(x => 2.2 * (1 / x - 1) - 0.6 / calc.pow(3 - x, 1.2), 0.08, 2.985, n: 600)
  // 第二支：x∈(3, 6)，从 +∞ 下降到零再趋向 -∞（x→6⁻）
  plot-curve(x => 0.42 / (x - 3) - 0.42 / (6 - x), 3.015, 5.985, n: 600)
  // 第三支：x∈(6, 8.5)，从 +∞ 衰减到零
  plot-curve(x => 0.8 / (x - 6), 6.015, 8.4, n: 400)
})
