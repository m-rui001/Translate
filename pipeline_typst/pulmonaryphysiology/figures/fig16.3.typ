// =====================================================================
// 图 16.3 —— 肺（A）、组织（B）与代谢活跃组织（C）中的血红蛋白饱和度
//            （CeTZ 手绘矢量重绘）
// 原图：figures/fig16.3.png（1500×357 px），三面板并排：
//   A  肺泡/肺毛细血管：P_O2 = 100 mmHg，饱和度 ≈ 98%，Hb 结合 4 个 O2；
//   B  静息组织：P_O2 = 40 mmHg，饱和度 ≈ 73%，Hb 结合 3 个 O2；
//   C  代谢活跃组织：P_O2 ≈ 27.5 mmHg，饱和度 = 50%，Hb 结合 2 个 O2。
// 每幅均为氧解离曲线（S 形），虚线标示该处 PO2 与对应饱和度；
// 曲线旁的四聚体图标表示血红蛋白（4 个亚基），棕色小圆点表示溶解的 O2。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 357
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#ffffff")
#let INK = rgb("#1a1a1a")
#let GUIDE = rgb("#b4b0b0")
#let CURVE = rgb("#5c1013")
#let MAROON = rgb("#661e22")
#let MAROON_EDGE = rgb("#b56a6a")
#let TAN = rgb("#917556")

// 文本辅助：默认居中
#let t(x, y, body, size: 4pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}

// 氧解离曲线采样点（按原图像素逐点量取，横轴 PO2/mmHg，纵轴饱和度 %）
#let SAT_PTS = (
  (0, 0.0), (5, 2.9), (10, 7.6), (15, 14.6), (20, 25.0), (25, 40.8),
  (30, 55.7), (35, 66.2), (40, 73.4), (45, 78.7), (50, 83.0), (55, 86.3),
  (60, 88.9), (65, 91.0), (70, 92.6), (75, 94.1), (80, 95.3), (85, 96.3),
  (90, 97.1), (95, 97.7), (100, 98.2), (105, 98.6), (110, 98.8), (115, 99.0),
  (120, 99.0), (125, 98.9), (130, 98.8), (135, 98.6), (140, 98.4),
)

// Catmull-Rom 样条：由采样点生成平滑折线点列
#let cr(pts, n: 12) = {
  let out = ()
  for i in range(pts.len() - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < pts.len() { pts.at(i + 2) } else { pts.at(i + 1) }
    for k in range(n) {
      let s = k / n
      let s2 = s * s
      let s3 = s2 * s
      let f(a0, a1, a2, a3) = 0.5 * (2 * a1 + (-a0 + a2) * s + (2 * a0 - 5 * a1 + 4 * a2 - a3) * s2 + (-a0 + 3 * a1 - 3 * a2 + a3) * s3)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out.push(pts.last())
  out
}

// 绘制单个面板：
//   x0    纵轴像素 x 坐标
//   x1    横轴像素右端
//   ytop  纵轴顶端（100%）
//   ybot  横轴（0%）
//   gx,gy 虚线标示的 PO2 与饱和度数据坐标
//   hb    血红蛋白四聚体中心像素坐标
//   dots  溶解 O2 小圆点像素坐标列表
//   label 面板字母 A/B/C
#let panel(x0, x1, ytop, ybot, gx, gy, hb, dots, label) = {
  let sx(p) = x0 + p * (x1 - x0) / 140
  let sy(s) = ybot - s * (ybot - ytop) / 100

  // 坐标轴
  draw.line(P(x0, ytop), P(x0, ybot), stroke: 1pt + INK)
  draw.line(P(x0, ybot), P(x1, ybot), stroke: 1pt + INK)

  // 刻度与刻度标签
  for v in range(0, 141, step: 10) {
    let x = sx(v)
    draw.line(P(x, ybot), P(x, ybot + 7), stroke: 0.8pt + INK)
    t(x, ybot + 19, str(v), size: 3.6pt)
  }
  for v in range(0, 101, step: 10) {
    let y = sy(v)
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 0.8pt + INK)
    t(x0 - 10, y, str(v), size: 3.6pt, anchor: "east")
  }

  // 坐标轴标题
  t((x0 + x1) / 2, 332, [PO#sub[2]], size: 4.6pt)
  t((x0 + x1) / 2, 348, [(mmHg)], size: 4.6pt)
  draw.content(
    P(x0 - 47, 161),
    anchor: "center",
    rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 4.6pt, fill: INK)[血红蛋白饱和度 (%)]),
  )

  // 虚线参考线（先画，曲线覆盖其上）
  let gpx = sx(gx)
  let gpy = sy(gy)
  draw.line(P(x0, gpy), P(gpx, gpy), stroke: (paint: GUIDE, thickness: 0.7pt, dash: (2pt, 2pt)))
  draw.line(P(gpx, gpy), P(gpx, ybot), stroke: (paint: GUIDE, thickness: 0.7pt, dash: (2pt, 2pt)))

  // 氧解离曲线（平滑 S 形）
  let pts = cr(SAT_PTS.map(p => (sx(p.at(0)), sy(p.at(1)))))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: CURVE, thickness: 1.5pt, join: "round", cap: "round"))

  // 溶解的 O2（棕色小圆点）
  for (dx, dy) in dots {
    draw.circle(P(dx, dy), radius: 4.5 * u, fill: TAN, stroke: none)
  }

  // 血红蛋白四聚体：四个亚基（深栗色圆）+ 四个血红素/结合 O2（棕色小点）
  for (ox, oy) in ((-8.8, -8.5), (8.8, -8.7), (-8.8, 7.6), (8.8, 7.8)) {
    draw.circle(P(hb.at(0) + ox, hb.at(1) + oy), radius: 9.6 * u, fill: MAROON, stroke: 0.7pt + MAROON_EDGE)
  }
  for (ox, oy) in ((-8.5, -8.4), (8.7, -8.4), (-8.5, 7.7), (8.7, 7.7)) {
    draw.circle(P(hb.at(0) + ox, hb.at(1) + oy), radius: 4.5 * u, fill: TAN, stroke: none)
  }

  // 面板字母
  t((x0 + x1) / 2 + 8, 10, label, size: 7pt, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // A：肺，PO2≈100 mmHg、饱和度≈98%，Hb 携 4 个 O2
  panel(53, 470, 33, 289, 100, 99, (390, 231), (), [一个])

  // B：静息组织，PO2≈40 mmHg、饱和度≈73%，Hb 携 3 个 O2
  panel(561, 977, 32, 288, 40, 73, (750, 229), ((722, 190),), [B])

  // C：代谢活跃组织，PO2≈27.5 mmHg、饱和度 50%，Hb 携 2 个 O2
  panel(1073, 1490, 31, 287, 27.5, 50, (1215, 222), ((1180, 197), (1239, 168)), [C])
})
