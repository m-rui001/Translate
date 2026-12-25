// 图 3.46 —— 使用 “Bauhaus 93” 字体的四基因 ECDF 图（原图 1125×1125，ggplot 风格）
// 四个基因的累积分布阶梯曲线：Fgf4（红）、Gata4（绿）、Gata6（青绿）、Sox2（紫）。
#import "/figures/_vec_common.typ": *
#let W = 1125
#let H = 1125
#let u = 11 / W
#let cF = rgb("#F8766D")
#let cG4 = rgb("#7CAF00")
#let cG6 = rgb("#00B0C4")
#let cS = rgb("#B07CE8")

// 阶梯曲线：jump 列表为 (x, 跃升后的 y)；起点 (xstart,0)，终点延伸至 xend
#let steps(P, jump, col, xstart, xend, xmap, ymap, sw: 2.2pt) = {
  let pts = ((xmap(xstart), ymap(0.0)),)
  let prev = 0.0
  for (x, y) in jump {
    pts.push((xmap(x), ymap(prev)))
    pts.push((xmap(x), ymap(y)))
    prev = y
  }
  pts.push((xmap(xend), ymap(prev)))
  ln(P, pts, paint: col, sw: sw)
}

#fig(W, H, u, P => {
  // 面板与坐标映射
  let px0 = 150
  let px1 = 930
  let py0 = 40
  let py1 = 920
  let x(v) = 165 + (v - 1.5) * 68.0 // 1.5..12.5
  let y(v) = 900 - v * 840
  gpanel(P, px0, py0, px1, py1, xg: (x(2.5), x(5.0), x(7.5), x(10.0), x(12.5)), yg: (y(0.0), y(0.25), y(0.5), y(0.75), y(1.0)))
  // 四条阶梯曲线
  steps(P, ((2.55, 0.02), (2.60, 0.50), (2.85, 0.53), (3.2, 0.56), (4.2, 0.58), (5.5, 0.62), (7.5, 0.68), (8.8, 0.80), (9.6, 0.90), (10.3, 0.97), (10.9, 1.0)), cF, 1.5, 12.8, x, y)
  steps(P, ((2.8, 0.02), (3.0, 0.18), (3.15, 0.42), (3.4, 0.55), (3.8, 0.60), (4.2, 0.76), (4.6, 0.82), (5.0, 0.85), (5.5, 0.88), (6.0, 0.92), (6.8, 0.97), (7.5, 1.0)), cG4, 1.5, 12.8, x, y)
  steps(P, ((3.25, 0.02), (3.35, 0.55), (3.6, 0.68), (3.9, 0.76), (4.2, 0.82), (4.6, 0.87), (5.2, 0.91), (6.0, 0.95), (7.0, 0.98), (7.6, 1.0)), cG6, 1.5, 12.8, x, y)
  steps(P, ((1.9, 0.02), (2.1, 0.04), (2.4, 0.08), (2.8, 0.14), (3.2, 0.17), (4.5, 0.20), (5.5, 0.22), (6.5, 0.27), (7.5, 0.30), (8.5, 0.38), (9.2, 0.48), (9.7, 0.60), (10.2, 0.70), (10.7, 0.82), (11.1, 0.95), (11.4, 1.0)), cS, 1.5, 12.8, x, y)
  // 坐标轴标签
  for (v, lab) in ((2.5, "2.5"), (5.0, "5.0"), (7.5, "7.5"), (10.0, "10.0"), (12.5, "12.5")) {
    t(P, x(v), py1 + 24, lab, size: 11pt, anchor: "center")
  }
  for (v, lab) in ((0.0, "0.00"), (0.25, "0.25"), (0.5, "0.50"), (0.75, "0.75"), (1.0, "1.00")) {
    t(P, px0 - 10, y(v), lab, size: 11pt, anchor: "end")
  }
  t(P, (px0 + px1) / 2, 1010, "值", size: 13pt, anchor: "center", weight: "bold")
  t(P, 50, (py0 + py1) / 2, "ecdf", size: 14pt, anchor: "center", rot: 90deg, weight: "bold")
  // 图例
  let lx = 960
  let ly = 330
  t(P, lx, ly - 45, "基因", size: 13pt, weight: "bold")
  for (i, col, lab) in ((0, cF, "Fgf4"), (1, cG4, "Gata4"), (2, cG6, "Gata6"), (3, cS, "Sox2")) {
    let yy = ly + 10 + i * 60
    seg(P, lx, yy, lx + 36, yy, paint: col, sw: 2.4pt)
    t(P, lx + 46, yy + 4, lab, size: 12pt, anchor: "start", weight: "bold")
  }
}, size: 10pt)
