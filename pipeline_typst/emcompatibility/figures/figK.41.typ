// 图 K.41 IEC 61000-4-11 70% 电压跌落持续 25 个周期
// CeTZ 手绘：先全幅正弦，再 70% 幅值正弦，最后恢复；垂直点划线标出阶跃与零交点。
#import "./_kit.typ": *

#fig(644, 270, 15, u => {
  let y0 = 158.0
  let amp1 = 88.0
  let amp07 = 61.0
  let xL = 55.0
  // 标题
  txt(u, 315, 12, [70% 电压跌落正弦波图。], size: 9pt)
  txt(u, 315, 30, [电压下降至 70%，持续 25 个周期。进入零交叉点。], size: 9pt)
  // 坐标轴
  draw.line(P(u, xL, y0), P(u, 598, y0), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.55, fill: ink))
  draw.line(P(u, 18, y0), P(u, 18, 40), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.55, fill: ink))
  txt(u, 12, 30, [V], size: 9pt, style: "italic")
  txt(u, 600, y0 - 12, [t（周期）], size: 9pt)
  // 波形分段：每周期 52px
  let per = 52.0
  let yAt(x) = {
    let k = (x - (xL + 16)) / per
    if k < 0 { 5pt } else { k }
  }
  // 第 1 个全幅周期（从 0 开始）
  let x0 = xL + 8.0
  let pts = ()
  let n = 220
  for i in range(n + 1) {
    let x = x0 + i * (540.0 / n)
    let t = (x - x0) / per
    let amp = if t < 1.0 { amp1 } else if t < 6.2 { amp07 } else { amp1 }
    let y = y0 - amp * calc.sin(2 * calc.pi * t) - if t < 1.0 { 0 } else { 0 }
    // 70% 段整体下移（原图 70% 正弦以零为中心，基线不变）
    pts.push((x, y))
  }
  curve(u, pts, stroke: 1.4pt + blue)
  // 阶跃点划线（两处，位于第 5/6 周期之间）
  let xs1 = x0 + 5.55 * per
  let xs2 = x0 + 5.95 * per
  draw.line(P(u, xs1, 60), P(u, xs1, 225), stroke: (paint: rgb("#444444"), thickness: 0.7pt, dash: (6pt, 3pt, 1.5pt, 3pt)))
  draw.line(P(u, xs2, 60), P(u, xs2, 225), stroke: (paint: rgb("#444444"), thickness: 0.7pt, dash: (6pt, 3pt, 1.5pt, 3pt)))
  // 周期编号
  let labels = ((1.0, "0"), (2.0, "1"), (3.0, "2"), (4.0, "3"), (5.0, "4"))
  for (k, s) in labels {
    txt(u, x0 + (k - 0.5) * per, y0 + 14, s, size: 8pt)
  }
  txt(u, x0 + 6.45 * per, y0 + 14, [25], size: 8pt)
})
