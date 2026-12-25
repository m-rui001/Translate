// 图 10.13：左：τ 的密度分布与 1-α 临界线；右：Severity 随 Δ 变化的 S 曲线与 p 值
// 原图为 R 基础绘图；高斯密度参数按原图峰值位置与宽度量取。
#set page(width: 14cm, height: 14cm * 861 / 1433, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_vkit.typ": *

#let W = 1433
#let H = 861
#let u = 14cm / W

// 左图坐标：x 像素直接使用；密度 d 映射到 y
#let L-y(d) = 683 - d * 1.355
// 高斯密度（峰值 h、中心 c、标准差 s）
#let gauss(x, c, s, h) = h * calc.exp(-((x - c) * (x - c)) / (2 * s * s))

#context canvas(length: 1cm, {
  rect(u, 0, 0, W, H, fill: white, color: none)

  // 顶部残留的表格边框与文字（原图截图包含）
  seg(u, 30, 31, 1425, 31, color: luma(120), thick: 0.7pt)
  for x in (258, 458, 650, 860, 1130) { seg(u, x, 10, x, 31, color: luma(120), thick: 0.7pt) }
  lbl(u, 1220, 12, [支持], size: 11pt)

  // ================= 左面板 =================
  // 填充区（先画填充，再画曲线与边框）
  let fill-region(x0, x1, yfun, col, hatch-col) = {
    // 用竖线密排近似原图斜线阴影
    for x in range(int(x0), int(x1)) {
      if calc.rem(x, 3) != 0 { continue }
      let yy = yfun(x)
      if yy < 683 {
        seg(u, x, yy, x, 683, color: hatch-col, thick: 0.75pt)
      }
    }
  }
  // 黑色曲线右侧尾部（灰色阴影）
  fill-region(443, 468, x => L-y(gauss(x, 423, 25.6, 384)), luma(220), luma(205))
  // 红色分布（红斜线）
  fill-region(507, 562, x => L-y(gauss(x, 560, 23.5, 345)), rgb("#F2B8B4"), rgb("#E84A3C"))
  // 蓝色分布（蓝斜线）
  fill-region(562, 668, x => L-y(gauss(x, 580, 24.5, 390)), rgb("#B8C6F0"), rgb("#3050C8"))

  // 黑色密度曲线（在 x=467 处截断）
  let pts = ()
  for x in range(300, 468) { pts.push((x, L-y(gauss(x, 423, 25.6, 384)))) }
  poly(u, pts, color: ink, thick: 1.3pt)
  // 红色密度曲线
  let rpts = ()
  for x in range(480, 660) { rpts.push((x, L-y(gauss(x, 560, 23.5, 345)))) }
  poly(u, rpts, color: rgb("#E4341E"), thick: 1.3pt)
  // 蓝色密度曲线
  let bpts = ()
  for x in range(480, 680) { bpts.push((x, L-y(gauss(x, 580, 24.5, 390)))) }
  poly(u, bpts, color: rgb("#2E4FC4"), thick: 1.3pt)

  // 水平基线
  seg(u, 176, 683, 500, 683, color: rgb("#E4341E"), thick: 1.2pt)
  seg(u, 640, 683, 678, 683, color: rgb("#2E4FC4"), thick: 1.2pt)
  // 竖线：1-α 处虚线、红蓝分界点线
  seg(u, 467, 147, 467, 683, color: ink, thick: 1.1pt, dash: "dashed")
  seg(u, 561, 145, 561, 683, color: ink, thick: 1.0pt, dash: (1pt, 2.5pt))
  // 标注：τ₁₋α（旋转）、×
  lbl(u, 452, 185, [$tau_(1 - alpha)$], size: 11pt, rot: -90deg)
  lbl(u, 540, 148, [×], size: 10pt)

  // 左面板边框与刻度
  rect(u, 156, 138, 691, 704, fill: none, color: ink, thick: 1.3pt)
  for (x, s) in ((176, "−0.010"), (423, "0.000"), (547, "0.005"), (671, "0.010")) {
    seg(u, x, 704, x, 716, color: ink, thick: 1.1pt)
    lbl(u, x, 752, s, size: 10.5pt)
  }
  seg(u, 300, 704, 300, 716, color: ink, thick: 1.1pt)
  for (y, s) in ((141, "400"), (276, "300"), (412, "200"), (548, "100"), (683, "0")) {
    seg(u, 145, y, 156, y, color: ink, thick: 1.1pt)
    lbl(u, 122, y, s, size: 10.5pt, rot: -90deg)
  }
  lbl(u, 55, 420, [密度], size: 11.5pt, rot: -90deg)
  lbl(u, 423, 812, [$tau$], size: 11pt)

  // ================= 右面板 =================
  // S 形曲线采样点
  let sc = ((880, 158), (960, 158), (1000, 159), (1030, 165), (1060, 183), (1080, 208), (1100, 254), (1120, 315), (1140, 395), (1153, 437), (1170, 500), (1190, 575), (1210, 625), (1230, 655), (1250, 670), (1280, 680), (1310, 683), (1390, 683))
  spline(u, sc, color: ink, thick: 1.8pt)
  // 参考线
  seg(u, 1147, 138, 1147, 704, color: ink, thick: 1.1pt, dash: "dashed")
  seg(u, 858, 264, 1393, 264, color: ink, thick: 1.0pt, dash: (6pt, 3pt, 1pt, 3pt))
  seg(u, 858, 683, 1393, 683, color: ink, thick: 0.9pt, dash: (1pt, 2.5pt))
  lbl(u, 1132, 675, [p 值], size: 10.5pt)

  // 右面板边框与刻度
  rect(u, 858, 138, 1393, 704, fill: none, color: ink, thick: 1.3pt)
  for (x, s) in ((883, "0.000"), (1076, "0.004"), (1274, "0.008")) {
    seg(u, x, 704, x, 716, color: ink, thick: 1.1pt)
    lbl(u, x, 752, s, size: 10.5pt)
  }
  for x in (977, 1175, 1373) { seg(u, x, 704, x, 716, color: ink, thick: 1.1pt) }
  for (y, s) in ((159, "1.0"), (264, "0.8"), (369, "0.6"), (473, "0.4"), (578, "0.2"), (683, "0.0")) {
    seg(u, 847, y, 858, y, color: ink, thick: 1.1pt)
    lbl(u, 820, y, s, size: 10.5pt, rot: -90deg)
  }
  lbl(u, 752, 420, [严重性], size: 11.5pt, rot: -90deg)
  lbl(u, 1105, 812, [$Delta$], size: 11pt)
})
