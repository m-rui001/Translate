// 图 5.24 梁 PS8 的预测与试验荷载—位移曲线
#set page(width: 10.5cm, height: 7.72cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 7.72)
  let m = mapper(1.15, 1.0, 9.05, 6.2, (0, 12), (0, 300))
  axes(1.15, 1.0, 9.05, 6.2, xr: (0, 12), yr: (0, 300), xt: (0, 2, 4, 6, 8, 10, 12), yt: (0, 50, 100, 150, 200, 250, 300),
       xl: [滑移（mm）], yl: [荷载（kN）], fs: 7.4pt, yl-pos: (0.5, 4.05))
  // 预测曲线（黑色虚线）：线性上升至屈服后平台（约 70 kN）
  let pred = ((0, 0), (0.8, 35), (1.6, 55), (2.2, 67), (3.2, 72), (5.0, 75), (7.0, 78), (9.0, 80))
  curry(m, pred, col: ink, th: 1.2pt, dash: "dashed")
  // 试验曲线（橙色实心点 + 连线）
  let exp = ((0.1, 6), (0.5, 28), (0.9, 44), (1.4, 58), (1.9, 65), (2.4, 70), (3.0, 73), (3.7, 76), (4.5, 79), (5.3, 82), (6.2, 85), (7.2, 88), (8.2, 90), (9.4, 93), (10.5, 95))
  curry(m, exp, col: orange, th: 1.0pt)
  marks(m, exp, col: orange, kind: "circle", r: 0.055, filled: true)
  // 标注
  content((m(3.2, 235).at(0), m(3.2, 235).at(1)), text(size: 8pt)[$τ_max = 0.25 τ_max$])
  content((m(4.4, 128).at(0), m(4.4, 128).at(1)), text(size: 8pt)[试验曲线])
  arrow((m(4.6, 125).at(0), m(4.6, 125).at(1)), (m(6.0, 86).at(0), m(6.0, 86).at(1)), th: 0.55pt)
  content((m(2.1, 145).at(0), m(2.1, 145).at(1)), text(size: 8pt)[预测曲线])
  arrow((m(2.8, 142).at(0), m(2.8, 142).at(1)), (m(2.45, 74).at(0), m(2.45, 74).at(1)), th: 0.55pt)
})
