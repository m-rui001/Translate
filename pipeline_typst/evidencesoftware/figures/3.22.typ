// 图 3.22 —— 代际与评级（红/青散点及参考线）
// 原图：figures/3.22.png（757×733）
#import "hug13_kit.typ": *

#fig(757, 733, wcm: 10.5, (u, P) => {
  let X(v) = 130 + (v - 1) * 60
  let Y(v) = 615 - v * 9.6
  let redc = rgb("#ff2020")
  let cyanc = rgb("#20e0e0")
  // 参考线
  line(u, ((X(1), Y(25)), (X(10), Y(25))), color: redc, w: 2.0pt)
  line(u, ((X(1), Y(18)), (X(10), Y(55))), color: cyanc, w: 2.0pt)
  // 散点：每代若干组
  for g in range(1, 11) {
    for k in range(7) {
      let jitter = (k - 3) * 1.1
      let yr = Y(15 + 40 * calc.abs(calc.sin(g * 1.7 + k * 2.3)))
      mark(u, "plus", X(g) + jitter * 6, yr, s: 6, color: redc, w: 1.8pt)
      let yc = Y(10 + 45 * calc.abs(calc.sin(g * 2.1 + k * 1.7 + 0.6)))
      mark(u, "plus", X(g) - jitter * 6, yc, s: 6, color: cyanc, w: 1.8pt)
    }
  }
  line(u, ((130, 15), (130, 615)), color: ink, w: 1.8pt)
  line(u, ((130, 615), (730, 615)), color: ink, w: 1.8pt)
  for v in (2, 4, 6, 8, 10) {
    line(u, ((X(v), 615), (X(v), 625)), color: ink, w: 1.3pt)
    txt(u, X(v), 655, str(v), size: 8.5pt)
  }
  for v in (0, 10, 20, 30, 40, 50) {
    line(u, ((130, Y(v)), (142, Y(v))), color: ink, w: 1.3pt)
    txt(u, 118, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 430, 700, [代际], size: 11pt)
  txt(u, 55, 315, [评级], size: 9.75pt, rot: -90deg)
})
