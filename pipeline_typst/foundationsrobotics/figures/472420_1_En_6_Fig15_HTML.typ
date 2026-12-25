// 图 6.15  t 分布与 z 分布（标准正态）的概率密度对比
// 原图 886×386
#import "_kit.typ": *
#fig(886, 386, wcm: 12, h => {
  let (P, rect, txt, ln, curve, pl) = (h.P, h.rect, h.txt, h.ln, h.curve, h.pl)
  let bgc = rgb("#ebebeb")
  let blue = rgb("#2b4c9b")
  let redc = rgb("#d62728")
  // 绘图区
  let X0 = 60
  let X1 = 652
  let Y0 = 0
  let B = 360
  rect(X0, Y0, X1, B, fill: bgc, stroke: none)
  for i in range(1, 9) {
    let x = X0 + i * (X1 - X0) / 9
    ln((x, Y0), (x, B), stroke: st(white, 1.2pt))
  }
  for j in range(0, 6) {
    ln((X0, j * 64), (X1, j * 64), stroke: st(white, 1.2pt))
  }
  // 曲线采样：z（红）、t（蓝）
  let zpts = ()
  let tpts = ()
  for i in range(0, 121) {
    let x = X0 + i * (X1 - X0) / 120
    let u = (x - 355) / 108
    let z = 344 * calc.exp(-0.5 * u * u)
    let t = 300 * calc.pow(1 + u * u / 5, -3)
    zpts.push((x, B - z))
    tpts.push((x, B - t))
  }
  // t 填充（淡蓝）
  let fp = ((X0, B),)
  for q in tpts { fp.push(q) }
  fp.push((X1, B))
  pl(fp, fill: rgb("#b9c6e6"), stroke: none, close: true)
  // z 填充（淡红）
  let fp2 = ((X0, B),)
  for q in zpts { fp2.push(q) }
  fp2.push((X1, B))
  pl(fp2, fill: rgb("#e8b0b0"), stroke: none, close: true)
  curve(tpts, stroke: st(blue, 1.8pt))
  curve(zpts, stroke: st(redc, 1.8pt))
  // 图例
  rect(690, 88, 722, 116, fill: rgb("#b9c6e6"), stroke: st(blue, 1.4pt))
  txt(734, 100, [t 分布], size: 9.5pt, anchor: "west", font: "Arial")
  rect(690, 150, 722, 178, fill: rgb("#e8b0b0"), stroke: st(redc, 1.4pt))
  txt(734, 162, [z 分布], size: 9.5pt, anchor: "west", font: "Arial")
  // 纵轴标题
  txt(34, 180, [概率密度函数], size: 10.5pt, angle: -90deg, weight: "bold", font: "Arial")
})
