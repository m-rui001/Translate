// 图 6.7 荷载—挠度曲线（黏结强度随挠度退化曲线）
#set page(width: 8.5cm, height: 5.0cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(8.5, 5.0)
  let m = mapper(1.0, 0.85, 7.2, 3.85, (0, 1.0), (0.75, 1.65))
  // 仅画左轴和横轴
  line((1.0, 0.85), (1.0, 4.7), stroke: 0.8pt + ink)
  line((1.0, 0.85), (8.2, 0.85), stroke: 0.8pt + ink)
  for t in (0.8, 1.0, 1.2, 1.4, 1.6) {
    let py = 0.85 + (t - 0.75) / (1.65 - 0.75) * 3.85
    line((1.0, py), (1.08, py), stroke: 0.55pt + ink)
    content((0.92, py), anchor: "east", text(size: 7pt, str(calc.round(t, digits: 1))))
  }
  lbl(0.22, 2.8, [归一化], size: 7pt, anchor: "center")
  lbl(0.22, 2.5, [黏结强度], size: 7pt, anchor: "center")
  for t in (0.2, 0.4, 0.6, 0.8) {
    let px = 1.0 + t * 7.2
    line((px, 0.85), (px, 0.93), stroke: 0.5pt + ink)
  }
  // 红色曲线：从 1.42 快速下降，约 x=0.55 处降到 0.8
  let pts = ((0.02, 1.42), (0.16, 1.38), (0.3, 1.26), (0.42, 1.12), (0.52, 0.98), (0.62, 0.87), (0.74, 0.78))
  curry(m, pts, col: red, th: 2.2pt)
  // 水平/竖向虚线标记
  line(m(0, 1.0), m(0.52, 1.0), stroke: (paint: ink, thickness: 0.55pt, dash: "dashed"))
  line(m(0.52, 0.8), m(0.52, 1.0), stroke: (paint: ink, thickness: 0.55pt, dash: "dashed"))
  // 文字
  content((m(0.45, 1.18).at(0), m(0.45, 1.18).at(1)), anchor: "west", text(size: 8pt)[黏结强度曲线])
})
