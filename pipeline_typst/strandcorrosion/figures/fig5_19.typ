// 图 5.19 改进的局部黏结应力—滑移模型（四阶段：黏着—齿力与螺旋摩擦—混凝土齿剪切破坏—残余摩擦）
#set page(width: 11cm, height: 8.5cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11, 8.5)
  let m = mapper(1.15, 1.0, 9.35, 6.7, (0, 1.0), (0, 3.0))
  // 坐标轴（τ 纵轴、slip 横轴，均带箭头）
  arrow((1.15, 1.0), (1.15, 8.15), th: 1.0pt)
  arrow((1.15, 1.0), (10.9, 1.0), th: 1.0pt)
  content((1.0, 8.35), anchor: "south-west", text(size: 8pt)[$τ$])
  content((10.8, 0.75), anchor: "north-west", text(size: 8pt)[滑移])

  // 分段曲线：黏着（线性升）→ 齿力/摩擦（峰值 τmax）→ 下降 → 残余摩擦平台
  let s1 = 0.14
  let s2 = 0.34
  let s3 = 0.56
  let tmax = 2.65
  let tres = 0.55
  let p1 = ((0, 0), (s1 * 0.8, tmax * 0.62))
  curry(m, p1, col: ink, th: 1.15pt)
  // 上升段
  let p2 = ((s1 * 0.8, tmax * 0.62), (s1, tmax * 0.78), ((s1 + s2) / 2, tmax * 0.93), (s2, tmax))
  curry(m, p2, col: ink, th: 1.15pt)
  // 下降段
  let p3 = ((s2, tmax), (s2 + (s3 - s2) * 0.35, tmax * 0.74), (s2 + (s3 - s2) * 0.7, tmax * 0.38), (s3, tres))
  curry(m, p3, col: ink, th: 1.15pt)
  // 残余平台
  curry(m, ((s3, tres), (0.98, tres)), col: ink, th: 1.15pt)

  // 标注：s1、s2、s3 竖虚线
  for (sx, lab) in ((s1, "$s_1$"), (s2, "$s_2$"), (s3, "$s_3$")) {
    line(m(sx, 0), m(sx, 0.16), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))
    lbl(m(sx, 0).at(0), m(sx, 0).at(1) - 0.22, lab, size: 8pt, style: "italic")
  }
  // τmax 水平虚线
  line(m(0, tmax), m(s2, tmax), stroke: (paint: ink, thickness: 0.5pt, dash: "dashed"))
  lbl(m(0, tmax).at(0) - 0.12, m(0, tmax).at(1), [$τ_max$], size: 8pt, style: "italic", anchor: "east")
  // 阶段文字说明
  lbl(m(0.07, 0.75).at(0), m(0.07, 0.75).at(1), "黏着", size: 7.2pt)
  content((m(0.16, 1.55).at(0), m(0.16, 1.55).at(1)), text(size: 7.2pt)[齿力与螺旋摩擦力])
  arrow((m(0.12, 1.68).at(0), m(0.12, 1.68).at(1)), (m(0.24, 2.15).at(0), m(0.24, 2.15).at(1)), th: 0.55pt)
  content((m(0.36, 2.95).at(0), m(0.36, 2.95).at(1)), text(size: 7.2pt)[混凝土齿剪切破坏])
  arrow((m(0.5, 2.86).at(0), m(0.5, 2.86).at(1)), (m(0.45, 2.62).at(0), m(0.45, 2.62).at(1)), th: 0.55pt)
  content((m(0.62, 1.12).at(0), m(0.62, 1.12).at(1)), text(size: 7.2pt)[残余摩擦力])
  arrow((m(0.73, 1.3).at(0), m(0.73, 1.3).at(1)), (m(0.76, 1.0).at(0), m(0.76, 1.0).at(1)), th: 0.55pt)
  content((m(0.55, 1.78).at(0), m(0.55, 1.78).at(1)), text(size: 7.2pt)[混凝土齿剪断])
  arrow((m(0.62, 1.9).at(0), m(0.62, 1.9).at(1)), (m(0.54, 1.6).at(0), m(0.54, 1.6).at(1)), th: 0.55pt)
})
