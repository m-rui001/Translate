// 图 18.23 肌球蛋白单体的构象状态（负染电镜三幅图，示意近似）
#import "_kit.typ": *

// 单幅负染面板：白底 + 黑色颗粒 + 大黑团
#let panel(P, x0, x1, seed) = {
  rect(P(x0, 65), P(x1, 635), fill: white, color: rgb(180, 180, 180), lw: 1pt)
  for k in range(520) {
    let x = x0 + 4 + calc.rem(k * (seed * 19.7 + 31.3), x1 - x0 - 8)
    let y = 72 + calc.rem(k * (seed * 11.3 + 23.9), 555.0)
    let r = 1.5 + calc.rem(k * (seed * 3.7), 4.2)
    let br = 20 + int(calc.rem(k * 7.3, 60.0))
    circ(P(x, y), r, fill: rgb(br, br, br))
  }
  // 大黑团（模拟蛋白分子）
  for k in range(26) {
    let x = x0 + 50 + calc.rem(k * (seed * 37.3 + 17.1), x1 - x0 - 90)
    let y = 110 + calc.rem(k * (seed * 43.7 + 29.3), 480.0)
    let r = 8 + calc.rem(k * 5.3, 13.0)
    circ(P(x, y), r, fill: rgb(10, 10, 10))
  }
}

#fig(1367, 657, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4487
  txt(P(683, 32), "肌球蛋白单体的构象状态", size: fs(60), weight: "bold")
  panel(P, 20, 448, 1)
  panel(P, 472, 900, 2)
  panel(P, 924, 1352, 3)
})
