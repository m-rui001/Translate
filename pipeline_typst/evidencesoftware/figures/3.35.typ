// 图 3.35 —— 应用数量与发布版本（双对数散点与指数衰减）
// 原图：figures/3.35.png（747×715）
#import "hug13_kit.typ": *

#fig(747, 715, wcm: 11.0, (u, P) => {
  let X(v) = 135 + calc.log(v, base: 10) * 230
  let Y(v) = 640 - calc.log(v, base: 10) * 110
  // 红色直线
  line(u, ((X(1), Y(1500000)), (X(30), Y(900))), color: red, w: 2.0pt)
  // 青色散点（幂律尾部，沿直线分布）
  for i in range(150) {
    let xv = if i < 70 { 2 + i * 0.28 } else { 22 + (i - 70) * 3.0 }
    let base = 1500000 * calc.pow(xv, -3.2)
    let yv = base * (0.7 + 0.6 * calc.abs(calc.sin(i * 2.7)))
    if yv > 1.0 and yv < 1400000 {
      mark(u, "plus", X(xv), Y(yv), s: 5.5, color: cyan, w: 1.7pt)
    }
  }
  line(u, ((125, 20), (125, 640)), color: ink, w: 1.8pt)
  line(u, ((125, 640), (710, 640)), color: ink, w: 1.8pt)
  for v in (1, 2, 5, 10, 20, 50, 100, 200) {
    line(u, ((X(v), 640), (X(v), 650)), color: ink, w: 1.2pt)
    txt(u, X(v), 678, str(v), size: 9.75pt)
  }
  for v in (1, 100, 10000, 1000000) {
    line(u, ((125, Y(v)), (137, Y(v))), color: ink, w: 1.3pt)
    txt(u, 112, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 420, 705, [发布版本], size: 11pt)
  txt(u, 48, 330, [应用], size: 11pt, rot: -90deg)
})
