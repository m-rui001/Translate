// 图 5.21 未锈蚀试件的试验与计算荷载—位移曲线
#set page(width: 10.5cm, height: 7.86cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 7.86)
  let m = mapper(1.15, 1.0, 9.05, 6.3, (0, 12), (0, 300))
  axes(1.15, 1.0, 9.05, 6.3, xr: (0, 12), yr: (0, 300), xt: (0, 2, 4, 6, 8, 10, 12), yt: (0, 50, 100, 150, 200, 250, 300),
       xl: [滑移（mm）], yl: [荷载（kN）], fs: 7.4pt, yl-pos: (0.5, 4.1))
  // 计算曲线（黑色虚线）
  let cpts = ()
  for i in range(61) {
    let x = i * 0.2
    let y = 277 * (1 - calc.exp(-x / 2.45)) * (1 - 0.004 * x)
    cpts.push((x, y))
  }
  curry(m, cpts, col: ink, th: 1.2pt, dash: "dashed")
  // 试验散点（橙色实心圆）
  let exp = ()
  for i in range(21) {
    let x = 0.15 + i * 0.42
    let y = 275 * (1 - calc.exp(-x / 2.45)) * (1 - 0.004 * x) + 4 * calc.sin(i * 1.7)
    exp.push((x, y))
  }
  marks(m, exp, col: orange, kind: "circle", r: 0.055, filled: true)
  // 图例
  circle((2.1, 7.45), radius: 0.06, fill: orange, stroke: none)
  content((2.25, 7.45), anchor: "west", text(size: 7.4pt)[试验曲线])
  line((2.1, 7.1), (2.9, 7.1), stroke: (paint: ink, thickness: 1.2pt, dash: "dashed"))
  content((3.0, 7.1), anchor: "west", text(size: 7.4pt)[计算曲线])
})
