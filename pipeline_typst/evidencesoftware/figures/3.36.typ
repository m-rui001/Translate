// 图 3.36 —— 处理器价格与 wPrime32 运行时间（2003—2013，双对数散点）
// 原图：figures/3.36.png（761×741）
#import "hug13_kit.typ": *

#fig(761, 741, wcm: 10.5, (u, P) => {
  let X(v) = 150 + calc.log(v / 100, base: 10) * 330
  let Y(v) = 640 - calc.log(v / 10, base: 10) * 150
  let cols = (red, rgb("#ff8000"), rgb("#e0e000"), rgb("#00c000"), rgb("#00e0e0"), blue, rgb("#3040d0"), rgb("#8000e0"), rgb("#c000c0"), rgb("#e00060"), rgb("#a00020"))
  // 各年份组：在途线上加不同偏移
  for y in range(11) {
    let col = cols.at(y)
    // 拟合线：2003 最陡/最高 → 2013 最低
    let x1 = 50 + y * 2
    let y1 = 150 * calc.pow(1.25, 10 - y)
    let x2 = 1200
    let y2 = 150 * calc.pow(1.25, 10 - y) * calc.pow(1200 / x1, -0.65 - 0.03 * y)
    line(u, ((X(x1), Y(y1)), (X(x2), Y(y2))), color: col, w: 1.9pt)
    // 该年份的散点
    for i in range(7) {
      let px = 80 + 1000 * calc.abs(calc.sin((y * 7 + i) * 1.13))
      let py = 150 * calc.pow(1.25, 10 - y) * calc.pow(calc.pow(10, 0.9 + 1.0 * calc.abs(calc.sin((y * 3 + i) * 1.7))), -0.65) * (0.75 + 0.45 * calc.abs(calc.cos(i * 2.3 + y)))
      if px > 60 and px < 1200 and py > 12 and py < 350 {
        mark(u, "plus", X(px), Y(py), s: 6.5, color: col, w: 1.8pt)
      }
    }
  }
  line(u, ((140, 20), (140, 640)), color: ink, w: 1.8pt)
  line(u, ((140, 640), (730, 640)), color: ink, w: 1.8pt)
  for v in (100, 200, 500, 1000) {
    line(u, ((X(v), 640), (X(v), 650)), color: ink, w: 1.3pt)
    txt(u, X(v), 678, str(v), size: 9.75pt)
  }
  for v in (10, 20, 50, 100) {
    line(u, ((140, Y(v)), (152, Y(v))), color: ink, w: 1.3pt)
    txt(u, 128, Y(v), str(v), size: 9.75pt, anchor: "east")
  }
  txt(u, 430, 710, [价格], size: 11pt)
  txt(u, 48, 330, [wPrime32（时间）], size: 9.75pt, rot: -90deg)
  // 图例
  for i in range(11) {
    let yy = 210 + i * 34
    swatch(u, 420, yy, 21, fill: cols.at(i), color: ink, w: 1.7pt)
    txt(u, 465, yy + 13, str(2003 + i), size: 8.5pt, anchor: "west")
  }
})
