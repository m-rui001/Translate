// 图 19.21 累积正态分布（标准正态密度与 N(d) 阴影）
#import "../cf_common.typ": *

#fig(685, 403, {
  let x0 = 86
  let x1 = 678
  let ytop = 8
  let ybot = 340
  let mu = 400
  let sig = 122
  let dval = 495
  // 网格与 y 刻度（0.00–0.45）
  for i in range(10) {
    let v = i * 0.05
    let y = ym(v, 0, 0.45, ytop, ybot)
    line(x0, y, x1, y, color: rgb("#ededed"), w: 0.8)
    tc(x0 - 8, y, if i == 0 { "0.00" } else if i == 1 { "0.05" } else { str(i) + ".0" }, size: 12, anchor: "east")
  }
  // 纵轴标签与刻度线
  line(x0, ytop, x0, ybot, color: rgb("#7f7f7f"), w: 1)
  for i in range(10) {
    let y = ym(i * 0.05, 0, 0.45, ytop, ybot)
    line(x0 - 4, y, x0, y, color: rgb("#7f7f7f"), w: 1)
  }
  for v in (-3, -2, -1, 0, 1, 2, 3) {
    let x = mu + v * sig
    line(x, ybot, x, ybot + 5, color: rgb("#7f7f7f"), w: 1)
  }
  line(x0, ybot, x1, ybot, color: rgb("#7f7f7f"), w: 1)
  draw.content((16, -170), text(size: 13pt, rotate(-90deg, reflow: true)[概率]), anchor: "center")
  // 标准正态密度曲线与阴影
  let pts = ()
  for i in range(0, 121) {
    let xv = i / 120
    let x = x0 + xv * (x1 - x0)
    let z = (x - mu) / sig
    let yv = 1 / calc.sqrt(2 * 3.14159265) * calc.exp(-z * z / 2)
    pts.push((x, -ym(yv, 0, 0.45, ytop, ybot)))
  }
  // 左阴影（x <= d）填浅蓝
  let shade = ()
  for i in range(0, 121) {
    let xv = i / 120
    let x = x0 + xv * (x1 - x0)
    if x <= dval {
      let z = (x - mu) / sig
      let yv = 1 / calc.sqrt(2 * 3.14159265) * calc.exp(-z * z / 2)
      shade.push((x, -ym(yv, 0, 0.45, ytop, ybot)))
    }
  }
  let shadearea = shade + ((dval, -ybot), (x0, -ybot))
  draw.line(..shadearea, close: true, fill: rgb("#9db6dc").transparentize(20%), stroke: none)
  draw.line(..pts, stroke: (paint: rgb("#2e5b9e"), thickness: 3.2pt))
  // d 处竖线
  let zd = (dval - mu) / sig
  let yd = 1 / calc.sqrt(2 * 3.14159265) * calc.exp(-zd * zd / 2)
  line(dval, ym(yd, 0, 0.45, ytop, ybot), dval, ybot, color: black, w: 2.2)
  line(mu, ym(0.3989, 0, 0.45, ytop, ybot), mu, ybot, color: rgb("#9db6dc"), w: 1.4)
  tc(mu, ybot + 24, "0", size: 18)
  tc(dval, ybot + 24, "d", size: 18, italic: true)
  tc(356, 228, "N(d)", size: 22, italic: true, weight: "bold")
})
