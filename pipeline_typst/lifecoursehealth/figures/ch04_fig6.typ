// ============================================================
//  图 4.6（原 ch04_fig6.png） 按家庭 SES 与 BDNF 多态性划分的
//  日常基础皮质醇表达（秋季基线；N. Bush 未发表数据）。
//  原图 635×518；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 635
#let H = 518
#let wcm = 13
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let x0 = 82
  let x1 = 590
  let yz = 305        // y = 0 位置
  let yscale = 226    // 每单位像素
  let y(v) = yz - v * yscale

  // 纵轴刻度（1.0 至 −0.8）
  ln((x0, y(1.0) - 10), (x0, y(-0.8) + 10), stroke: st(c-ink, 0.9pt))
  let ylabs = ((1.0, "1.0"), (0.7, "0.7"), (0.4, "0.4"), (0.1, "0.1"), (-0.2, "−0.2"), (-0.5, "−0.5"), (-0.8, "−0.8"))
  for (v, s) in ylabs {
    ln((x0 - 6, y(v)), (x0, y(v)), stroke: st(c-ink, 0.8pt))
    txt(x0 - 14, y(v), s, size: 9.2pt, anchor: "east")
  }
  // 零参考线
  ln((x0, y(0)), (x1, y(0)), stroke: st(c-ink, 0.9pt))

  // 蓝线：Met 携带者（0.92 → −0.53）
  let xl = 108
  let xr = 555
  let blue = rgb("#1f4e9c")
  let red = rgb("#a01c4a")
  ln((xl, y(0.925)), (xr, y(-0.53)), stroke: st(blue, 2.6pt))
  // 红线：Val/Val（−0.10 → −0.16）
  ln((xl, y(-0.10)), (xr, y(-0.16)), stroke: st(red, 2.6pt))
  // 空心圆数据点
  circle(xl, y(0.925), 8, fill: white, stroke: st(blue, 2.6pt))
  circle(xr, y(-0.53), 8, fill: white, stroke: st(blue, 2.6pt))
  circle(xl, y(-0.10), 8, fill: white, stroke: st(red, 2.6pt))
  circle(xr, y(-0.16), 8, fill: white, stroke: st(red, 2.6pt))

  // 图例（顶部）
  ln((196, 17), (232, 17), stroke: st(blue, 2.6pt))
  circle(214, 17, 7, fill: white, stroke: st(blue, 2.6pt))
  txt(244, 17, [Met 携带者], size: 10.0pt, weight: "bold", anchor: "west")
  ln((388, 17), (424, 17), stroke: st(red, 2.6pt))
  circle(406, 17, 7, fill: white, stroke: st(red, 2.6pt))
  txt(436, 17, [Val/Val], size: 10.0pt, weight: "bold", anchor: "west")

  // 横轴标签
  txt(xl, 490, [−1 SD], size: 9.4pt, weight: "bold")
  txt(xr, 490, [+1 SD], size: 9.4pt, weight: "bold")
  txt(330, 507, [家庭收入], size: 10.5pt, weight: "bold")

  // 纵轴标题（旋转两行）
  txt(20, 250, [秋季基线每日], size: 9.4pt, weight: "bold", angle: -90deg)
  txt(52, 250, [皮质醇表达], size: 9.4pt, weight: "bold", angle: -90deg)
}, length: 1cm))
