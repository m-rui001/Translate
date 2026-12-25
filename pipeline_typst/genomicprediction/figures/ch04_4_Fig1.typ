// 图 4.1：三种分类模型（欠拟合 M1、适度 M2、过拟合 M3）示意图
#import "../fig_common.typ": *
#let W = 1381
#let H = 478
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 三个面板的坐标系
  let panels = ((40, 440, "M1：欠拟合", 0), (510, 910, "M2：合适", 1), (980, 1380, "M3：过拟合", 2))
  // 圆点（类 0）与叉号（类 1）共用坐标（相对坐标 0..1）
  let cs = ((0.55, 0.45), (0.68, 0.58), (0.78, 0.42), (0.62, 0.72), (0.82, 0.72), (0.72, 0.30), (0.58, 0.62), (0.86, 0.55), (0.64, 0.50), (0.74, 0.46))
  let xs = ((0.28, 0.30), (0.42, 0.68), (0.18, 0.62), (0.35, 0.52), (0.20, 0.82), (0.48, 0.86), (0.32, 0.76), (0.12, 0.45), (0.45, 0.42), (0.38, 0.18))
  for (x0, x1, lab, idx) in panels {
    // 坐标轴
    draw.line(P(x0, 15), P(x0, 345), P(x1, 345), stroke: (paint: black, thickness: 0.8pt))
    // 数据点
    for (cx, cy) in cs {
      let px = x0 + 20 + cx * (x1 - x0 - 40)
      let py = 330 - cy * 290
      draw.circle(P(px, py), radius: 7 * u, fill: none, stroke: (paint: rgb("#666666"), thickness: 1pt))
    }
    for (cx, cy) in xs {
      let px = x0 + 20 + cx * (x1 - x0 - 40)
      let py = 330 - cy * 290
      ln(P, px - 7, py - 7, px + 7, py + 7, color: rgb("#333333"), w: 1.2pt)
      ln(P, px - 7, py + 7, px + 7, py - 7, color: rgb("#333333"), w: 1.2pt)
    }
    // 红色决策边界
    if idx == 0 {
      // 欠拟合：一条斜直线
      ln(P, x0 + 5, 260, x1 - 5, 110, color: rgb("#e03030"), w: 1.6pt)
    } else if idx == 1 {
      // 适度：平滑 S 形曲线
      let pts = range(25).map(i => {
        let t = i / 24
        (x0 + 10 + t * (x1 - x0 - 20), 240 - 120 * (1 / (1 + calc.exp(-(t - 0.45) * 9))))
      })
      poly(P, pts, color: rgb("#e03030"), w: 1.6pt)
    } else {
      // 过拟合：绕每个点的波动曲线
      let pts = range(49).map(i => {
        let t = i / 48
        (x0 + 10 + t * (x1 - x0 - 20), 190 - 70 * calc.sin(t * 17) - 40 * calc.cos(t * 9))
      })
      poly(P, pts, color: rgb("#e03030"), w: 1.6pt)
    }
    draw.content(P((x0 + x1) / 2, 385), text(font: sans-font, size: 15pt, lab), anchor: "center", padding: 0pt)
  }
})
