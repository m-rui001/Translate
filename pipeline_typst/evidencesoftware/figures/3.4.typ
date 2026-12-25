// 图 3.4 —— 软件开发成本与收入（对数散点）
// 原图：figures/3.4.png（758×761）
#import "hug13_kit.typ": *

#fig(758, 761, wcm: 11.0, (u, P) => {
  let X(v) = 125 + calc.log(v / 100, base: 10) * 175
  let Y(v) = 600 - calc.log(v / 10, base: 10) * 139
  let cyanc = rgb("#40e0e0")
  // 红色拟合/参考线
  line(u, ((X(95), Y(9.5)), (X(50000), Y(10500))), color: red, w: 1.9pt)
  // 散点（确定性生成，围绕 y ≈ 0.05 x^1.08 的对数分布）
  for i in range(44) {
    let t = i / 43
    let lx = 2.0 + t * 2.7
    let xv = calc.pow(10, lx)
    let fit = 0.05 * calc.pow(xv, 1.08)
    let noise = 0.38 * calc.sin(i * 2.3 + 0.5) + 0.22 * calc.cos(i * 1.1)
    let yv = fit * calc.pow(10, noise)
    if i == 3 { yv = 13 }
    if i == 9 { yv = 180 }
    if i == 17 { yv = 3.2 }
    if i == 24 { yv = 3200 }
    if i == 33 { yv = 7.0 }
    // 转换回像素（对数轴）
    let px = X(xv)
    let py = 600 - (calc.log(yv / 10, base: 10)) * 139
    if py > 35 and py < 630 {
      mark(u, "plus", px, py, s: 8, color: cyanc, w: 1.9pt)
    }
  }
  line(u, ((115, 35), (115, 600)), color: ink, w: 1.6pt)
  line(u, ((115, 600), (700, 600)), color: ink, w: 1.6pt)
  for v in (100, 500, 5000, 50000) {
    line(u, ((X(v), 600), (X(v), 590)), color: ink, w: 1.3pt)
    txt(u, X(v), 628, str(v), size: 9.33pt)
  }
  for v in (10, 50, 100, 500, 1000, 5000, 10000) {
    line(u, ((115, Y(v)), (127, Y(v))), color: ink, w: 1.3pt)
    txt(u, 102, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 400, 678, [收入（百万美元）], size: 11pt)
  txt(u, 50, 330, [软件开发成本（百万美元）], size: 10.17pt, rot: -90deg)
})
