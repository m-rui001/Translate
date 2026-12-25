// =====================================================================
// 图 9.3  置信度与检测质量的相关性散点图（4 面板）
// 原图：fig_9_3.png（842×714 px）。星形散点（按原图近似取值），
// (a)(c) 为上升趋势 + 红色虚线拟合；(b)(d) 为下降趋势 + 红色虚线拟合。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 842
#let H = 714
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh")
#let star-col = rgb("#173f4f")

// 星形标记（五角星折线）
#let star(cx, cy, r) = {
  let pts = ()
  for i in range(10) {
    let a = -calc.pi / 2 + i * calc.pi / 5
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.42 }
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: star-col, stroke: none)
}

// 单个面板绘制
// x0,y0：绘图区左上；pw,ph：宽高；xr,yr：(min,max)；ticks；pts：数据点；
// fit：((x1,y1),(x2,y2)) 拟合虚线；xlab,ylab
#let panel(x0, y0, pw, ph, xr, yr, xticks, yticks, pts, fit, xlab, ylab, xfmt: 1) = {
  let X(x) = x0 + (x - xr.at(0)) / (xr.at(1) - xr.at(0)) * pw
  let Y(y) = y0 + ph - (y - yr.at(0)) / (yr.at(1) - yr.at(0)) * ph
  // 网格
  for t in yticks {
    draw.line(P(x0, Y(t)), P(x0 + pw, Y(t)), stroke: 0.4pt + luma(205))
  }
  for t in xticks {
    draw.line(P(X(t), y0), P(X(t), y0 + ph), stroke: 0.4pt + luma(205))
  }
  draw.rect(P(x0, y0), P(x0 + pw, y0 + ph), fill: none, stroke: 0.8pt + luma(70))
  // 拟合虚线
  draw.line(P(X(fit.at(0).at(0)), Y(fit.at(0).at(1))), P(X(fit.at(1).at(0)), Y(fit.at(1).at(1))),
    stroke: (paint: rgb("#c0504d"), thickness: 0.9pt, dash: "dashed"))
  // 散点
  for p in pts { star(X(p.at(0)), Y(p.at(1)), 5.0) }
  // 刻度标签
  for t in xticks {
    draw.content(P(X(t), y0 + ph + 12), text(size: 7.4pt)[#if xfmt == 1 { str(t) } else { str(t) }], anchor: "center")
  }
  for t in yticks {
    draw.content(P(x0 - 5, Y(t)), text(size: 7.4pt)[#str(t)], anchor: "east")
  }
  draw.content(P(x0 + pw / 2, y0 + ph + 30), text(size: 9pt)[#xlab], anchor: "center")
  draw.content(P(x0 - 34, y0 + ph / 2), text(size: 9pt, rotate(-90deg)[#ylab]), anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(842, 714), fill: white, stroke: none)
  // (a) Precision vs Average Confidence：x 0..1，y 0..1
  let pa = ((0.07, 0.79), (0.11, 0.82), (0.17, 0.84), (0.22, 0.85), (0.28, 0.86), (0.34, 0.88), (0.39, 0.89), (0.44, 0.905), (0.49, 0.915), (0.54, 0.92), (0.59, 0.925), (0.64, 0.932), (0.69, 0.938), (0.74, 0.942), (0.79, 0.95), (0.84, 0.955), (0.89, 0.96), (0.94, 0.975), (0.96, 1.0))
  panel(55, 30, 300, 240, (0, 1), (0, 1), (0, 0.2, 0.4, 0.6, 0.8, 1.0), (0, 0.2, 0.4, 0.6, 0.8, 1.0), pa, ((0, 0), (1, 1)), [平均置信度], [精确率])
  // (a) 图例
  draw.rect(P(196, 194), P(346, 256), fill: rgb("#ffffffdd"), stroke: 0.6pt + luma(120), radius: 2pt)
  draw.line(P(202, 212), P(244, 212), stroke: 1pt + rgb("#2e7d32"))
  draw.content(P(252, 212), text(size: 7.6pt)[完美校准], anchor: "west")
  draw.line(P(202, 238), P(244, 238), stroke: 1pt + star-col)
  star(223, 238, 5)
  draw.content(P(252, 238), text(size: 7.6pt)[模型], anchor: "west")
  draw.content(P(205, 312), text(size: 9.5pt)[（a）平均置信度], anchor: "center")
  draw.content(P(205, 334), text(size: 9.5pt)[与精确率的相关性，], anchor: "center")
  draw.content(P(205, 356), text(size: 9.5pt, weight: "bold")[相关系数：0.18], anchor: "center")
  // (b) Precision vs Classification stddev：x 0..13，y 40..102
  let pb = ((0.6, 100), (2.0, 93.5), (4.0, 85), (5.7, 77), (7.0, 65), (8.0, 54.5), (9.0, 48), (10.2, 50.5), (11.0, 52), (12.0, 53))
  panel(470, 30, 300, 240, (0, 13), (35, 102), (0, 2, 4, 6, 8, 10, 12), (40, 50, 60, 70, 80, 90, 100), pb, ((0.4, 102), (12.6, 36)), [分类标准差（%）], [Precision (%)])
    draw.content(P(620, 312), text(size: 9.5pt)[（b）分类标准差], anchor: "center")
  draw.content(P(620, 334), text(size: 9.5pt)[与精确率的相关性，], anchor: "center")
  draw.content(P(620, 356), text(size: 9.5pt, weight: "bold")[相关系数：−0.97], anchor: "center")
  // (c) IoU vs Confidence (%)：x 30..90，y 0.35..1.02
  let pc = ((35.5, 0.40), (36.5, 0.45), (37.5, 0.50), (38.3, 0.53), (39.2, 0.55), (40.0, 0.58), (41, 0.60), (42, 0.62), (43, 0.64), (44, 0.63), (45, 0.61), (46, 0.63), (47, 0.66), (48, 0.69), (49, 0.72), (50, 0.73), (52, 0.68), (53, 0.72), (55, 0.74), (58, 0.77), (61, 0.79), (64, 0.81), (67, 0.83), (70, 0.85), (73, 0.87), (76, 0.89), (79, 0.91), (82, 0.93), (84, 0.94), (85.5, 0.99))
  panel(55, 420, 300, 240, (30, 90), (0.35, 1.02), (40, 50, 60, 70, 80), (0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0), pc, ((35, 0.44), (85, 1.0)), [置信度（%）], [IoU])
  // (d) IoU vs Bbox stddev：x 0.115..0.185，y 0.35..1.02
  let pd = ((0.117, 0.99), (0.125, 0.96), (0.132, 0.93), (0.138, 0.90), (0.144, 0.87), (0.149, 0.84), (0.152, 0.80), (0.155, 0.77), (0.158, 0.75), (0.161, 0.73), (0.164, 0.70), (0.166, 0.68), (0.168, 0.64), (0.170, 0.62), (0.172, 0.60), (0.174, 0.57), (0.175, 0.52), (0.176, 0.45), (0.177, 0.42), (0.180, 0.57), (0.182, 0.49))
  panel(470, 420, 300, 240, (0.113, 0.187), (0.35, 1.02), (0.12, 0.13, 0.14, 0.15, 0.16, 0.17, 0.18), (0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0), pd, ((0.114, 1.02), (0.184, 0.49)), [边界框标准差], [IoU])
})
