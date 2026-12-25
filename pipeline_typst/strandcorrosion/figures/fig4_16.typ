// 图 4.16 弯曲荷载—应变增量曲线（PS0~PS8 九根试件，横轴在 0.006 处断开）
#set page(width: 11cm, height: 7.78cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11, 7.78)
  // 左段 0~0.006、右段 0~0.006 拼合为同一坐标框
  let m = mapper(1.15, 1.0, 9.2, 6.15, (0, 0.012), (0, 30))
  // 画完整坐标框；中间 0.006 处省略号断开
  axes(1.15, 1.0, 9.2, 6.15, xr: (0, 0.012), yr: (0, 30), xt: (0, 0.002, 0.004, 0.006, 0.008, 0.01, 0.012), yt: (0, 5, 10, 15, 20, 25, 30),
       xf: v => str(calc.round(v, digits: 3)), xl: [应变增量], yl: [弯曲荷载（kN）], fs: 6.6pt, yl-pos: (0.42, 4.1))
  // 在 0.006 处画断开线
  line(m(0.006, 0), m(0.006, 30), stroke: (paint: white, thickness: 6pt))
  for yy in (0, 30) { let q = m(0.006, yy); line((q.at(0) - 0.07, q.at(1)), (q.at(0) + 0.07, q.at(1)), stroke: 0.8pt + ink) }
  line((m(0.006, 0).at(0), 0.72), (m(0.006, 0).at(0) + 0.18, 0.72), stroke: 0.6pt + ink)
  line((m(0.006, 0).at(0) - 0.18, 0.72), (m(0.006, 0).at(0), 0.72), stroke: 0.6pt + ink)

  let cols = (ink, red, blue, green, orange, purple, teal, lblue, purple)
  let names = ("PS0", "PS1", "PS2", "PS3", "PS4", "PS5", "PS6", "PS7", "PS8")
  // 9 条曲线两段：左段（0~0.005）向右上，右段（0.006~0.011）继续向右上但更平缓
  for (i, nm) in names.enumerate() {
    let f = 1 - i * 0.055
    let a = ((0, 0), (0.001, 4.2 * f), (0.002, 8.5 * f), (0.003, 12.5 * f), (0.004, 16.5 * f), (0.005, 20.0 * f))
    let b = ((0.006, 20.2 * f), (0.0075, 22.5 * f), (0.009, 24.5 * f), (0.011, 27.0 * f))
    curry(m, a, col: cols.at(i), th: 0.85pt)
    curry(m, b, col: cols.at(i), th: 0.85pt)
    content((m(0.0105, 27.0 * f).at(0), m(0.0105, 27.0 * f).at(1)), anchor: "west", text(size: 5.8pt, fill: cols.at(i), nm))
  }
})
