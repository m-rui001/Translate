// 图 5.11 预测结果与试验结果的比较（归一化最大黏结强度随腐蚀损失变化）
#set page(width: 11cm, height: 8.72cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11, 8.72)
  let m = mapper(1.3, 1.0, 8.9, 6.75, (0, 0.4), (0, 1.0))
  axes(1.3, 1.0, 8.9, 6.75, xr: (0, 0.4), yr: (0, 1.0), xt: (0, 0.05, 0.1, 0.15, 0.2, 0.25, 0.3, 0.35, 0.4), yt: (0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0),
       xf: v => str(calc.round(v, digits: 2)), yf: v => str(calc.round(v, digits: 1)),
       xl: [腐蚀损失], yl: [归一化最大黏结强度], fs: 7.2pt, yl-pos: (0.5, 4.4))
  // 临界值：6.0% 与 6.6%（以小数或百分比标出）
  let ca = 0.06
  let cb = 0.066
  // 本研究模型（红虚线）：6.0% 前为 1，之后抛物线下降
  let p1 = ()
  for i in range(41) {
    let x = i * 0.01
    let y = if x < ca { 1.0 } else { calc.max(0.0, 1 - calc.pow((x - ca) / 0.29, 2)) }
    p1.push((x, y))
  }
  curry(m, p1, col: red, th: 1.1pt, dash: "dashed")
  // Wang et al. (2016)（蓝实线）：6.6% 后线性/抛物线下降
  let p2 = ()
  for i in range(41) {
    let x = i * 0.01
    let y = if x < cb { 1.0 } else { calc.max(0.0, 1 - calc.pow((x - cb) / 0.31, 1.7)) }
    p2.push((x, y))
  }
  curry(m, p2, col: blue, th: 1.1pt)
  // 标注 6.0%、6.6%
  line(m(ca, 0), m(ca, 0.9), stroke: (paint: ink, thickness: 0.55pt, dash: "dashed"))
  line(m(cb, 0), m(cb, 0.9), stroke: (paint: ink, thickness: 0.55pt, dash: "dashed"))
  content((m(ca, 0.92).at(0), m(ca, 0.92).at(1)), text(size: 8pt)[$6.0%$])
  content((m(cb, 0.66).at(0) + 0.15, m(cb, 0.66).at(1)), text(size: 8pt)[$6.6%$])
  // 图例
  line((m(0.06, 0.62).at(0), m(0.06, 0.62).at(1)), (m(0.14, 0.62).at(0), m(0.14, 0.62).at(1)), stroke: (paint: red, thickness: 1.1pt, dash: "dashed"))
  content((m(0.15, 0.62).at(0), m(0.15, 0.62).at(1)), anchor: "west", text(size: 7.2pt)[本文提出的])
  content((m(0.15, 0.56).at(0), m(0.15, 0.56).at(1)), anchor: "west", text(size: 7.2pt)[黏结模型])
  line((m(0.06, 0.38).at(0), m(0.06, 0.38).at(1)), (m(0.14, 0.38).at(0), m(0.14, 0.38).at(1)), stroke: 1.2pt + blue)
  content((m(0.15, 0.38).at(0), m(0.15, 0.38).at(1)), anchor: "west", text(size: 7.2pt)[Wang 等提出的])
  content((m(0.15, 0.32).at(0), m(0.15, 0.32).at(1)), anchor: "west", text(size: 7.2pt)[黏结模型（2016）])
})
