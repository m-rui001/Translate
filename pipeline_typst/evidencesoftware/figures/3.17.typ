// 图 3.17 —— 各项目的个人项目时间（小时）随周数增长
// 原图：figures/3.17.png（748×740）
#import "hug13_kit.typ": *

#fig(748, 740, wcm: 10.5, (u, P) => {
  let cols = (red, rgb("#00a000"), rgb("#00c000"), blue, cyan, magenta, rgb("#e0e000"), rgb("#ff8000"), rgb("#8000e0"), rgb("#40c0c0"))
  let X(v) = 135 + v * 2.65
  let Y(v) = 675 - v * 0.20
  // 多个项目：不同起止周与斜率（确定性生成）
  for k in range(20) {
    let start = if k < 8 { 0 } else { 20 + calc.rem(k * 19, 110) }
    let end = 230 - calc.rem(k * 13, 50)
    let slope = 4.5 + calc.rem(k * 3.7, 10.5)
    let pts = ()
    let y = 0
    for w in range(start, end, step: 3) {
      let inc = slope * 3 * (0.7 + 0.6 * calc.abs(calc.sin(w * 0.31 + k)))
      y = y + inc
      // 后期部分项目趋于平台
      if k == 6 and y > 2040 { y = 2040 + 8 * calc.sin(w) }
      if k == 7 and y > 1090 { y = 1090 + 6 * calc.sin(w) }
      pts.push((X(w), Y(y)))
    }
    line(u, pts, color: cols.at(calc.rem(k, cols.len())), w: 1.8pt)
  }
  line(u, ((130, 20), (130, 680)), color: ink, w: 1.8pt)
  line(u, ((130, 680), (740, 680)), color: ink, w: 1.8pt)
  for v in (0, 50, 100, 150, 200) {
    line(u, ((X(v), 680), (X(v), 690)), color: ink, w: 1.3pt)
    txt(u, X(v), 718, str(v), size: 9.75pt)
  }
  for v in (0, 500, 1000, 1500, 2000, 2500, 3000) {
    line(u, ((130, Y(v)), (142, Y(v))), color: ink, w: 1.3pt)
    txt(u, 118, Y(v), str(v), size: 9.75pt, anchor: "east")
  }
  txt(u, 430, 738, [周], size: 11pt)
  txt(u, 48, 330, [个人项目时间（小时）], size: 8.5pt, rot: -90deg)
})
