// ============================================================
//  图 4.4（原 ch04_fig4.png） 按社会位置与学习者中心教学实践（LCPs）
//  划分的抑郁（教师报告），LCPs 以距均值半个标准差为增量。
//  原图 858×667；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 858
#let H = 667
#let wcm = 15.5
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let x0 = 176
  let x1 = 842
  let yz = 293        // y = 0 位置
  let yscale = 896.7  // 每单位对应的像素
  let y(v) = yz - v * yscale

  // 菱形标记
  let diamond(x, y, r, fill) = {
    pl(((x, y - r), (x + r, y), (x, y + r), (x - r, y)), fill: fill, stroke: none, close: true)
  }

  // 纵轴与刻度
  ln((x0, y(0.30)), (x0, y(-0.30)), stroke: st(c-ink, 1.0pt))
  ln((x0, y(-0.30)), (x1, y(-0.30)), stroke: st(c-ink, 1.0pt))
  let yticks = ((-0.30, "−0.30"), (-0.23, "−0.23"), (-0.15, "−0.15"), (-0.08, "−0.08"), (0.0, "0"), (0.08, "0.08"), (0.15, "0.15"), (0.23, "0.23"), (0.30, "0.30"))
  for (v, s) in yticks {
    ln((x0 - 6, y(v)), (x0, y(v)), stroke: st(c-ink, 0.8pt))
    txt(x0 - 12, y(v), s, size: 7.6pt, anchor: "east")
  }

  // 五个 LCPs 组：High → Low 的抑郁预测值
  let series = (
    (0.285, -0.260, rgb("#111111"), "最低 LCPs（−1 SD）"),
    (0.220, -0.190, rgb("#333333"), "较低 LCPs（−0.5 SD）"),
    (0.140, -0.140, rgb("#666666"), "平均 LCPs（均值）"),
    (0.075, -0.095, rgb("#999999"), "较高 LCPs（+0.5 SD）"),
    (0.000, -0.050, rgb("#bbbbbb"), "最高 LCPs（+1 SD）"),
  )
  let xl = 170
  let xr = 808
  for (hi, lo, col, lab) in series {
    ln((xl, y(lo)), (xr, y(hi)), stroke: st(col, 1.2pt))
    diamond(xl, y(lo), 10, col)
    diamond(xr, y(hi), 10, col)
  }

  // 横轴刻度与标签
  ln((xl, y(-0.30)), (xl, y(-0.30) + 10), stroke: st(c-ink, 1.0pt))
  ln((xr, y(-0.30)), (xr, y(-0.30) + 10), stroke: st(c-ink, 1.0pt))
  txt(xl, y(-0.30) + 34, [高], size: 8.2pt)
  txt(xr, y(-0.30) + 34, [低], size: 8.2pt)

  // 图例（左上）
  for (i, item) in series.enumerate() {
    let yy = 40 + i * 36
    ln((248, yy), (300, yy), stroke: st(item.at(2), 1.2pt))
    diamond(274, yy, 9, item.at(2))
    txt(318, yy, item.at(3), size: 7.8pt, anchor: "west")
  }

  // 统计标注
  txt(378, 510, [z = −2.10, p < .05], size: 8.0pt)

  // 轴标题
  txt(22, 293, [教师报告抑郁], size: 8.4pt, weight: "bold", angle: -90deg)
  txt(510, 642, [社会位置], size: 9.0pt, weight: "bold")
}, length: 1cm))
