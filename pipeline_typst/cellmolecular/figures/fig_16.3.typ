// 图 16.3 磷脂双分子层膜结构
#import "_kit.typ": *

#fig(1212, 305, (u, P) => {
  let fs(n) = fpt(n, u) * 0.7020
  txt(P(606, 32), "磷脂双层膜的结构", size: fs(42), weight: "bold")
  // 膜区域
  let x0 = 240; let x1 = 965; let y_top = 102; let y_mid = 172; let y_bot = 246
  // 上排圆形头部（三排透视）
  for row in range(3) {
    let y = y_top - row * 16
    let n = 20
    for i in range(n + 1) {
      let x = x0 + 18 + i * (x1 - x0 - 36) / n + row * 8
      circ(P(x, y), 12, fill: white, stroke: (paint: black, thickness: 1.2pt))
    }
  }
  // 下排圆形头部
  for row in range(2) {
    let y = y_bot + row * 13
    let n = 20
    for i in range(n + 1) {
      let x = x0 + 10 + i * (x1 - x0 - 20) / n
      circ(P(x, y), 12, fill: white, stroke: (paint: black, thickness: 1.2pt))
    }
  }
  // 中间疏水尾部（橙色波浪线）
  for i in range(44) {
    let x = x0 + 15 + i * 16.5
    // 上排尾部向下
    let y0 = y_top - 28
    let q = ()
    for k in range(7) {
      let yy = y0 + k * 8
      let off = if calc.even(k) { -4 } else { 4 }
      q.push(P(x + off, yy))
    }
    draw.line(..q, stroke: (paint: rgb(240, 140, 20), thickness: 2pt))
    let q2 = ()
    for k in range(7) {
      let yy = y_mid + k * 8
      let off = if calc.even(k) { -4 } else { 4 }
      q2.push(P(x + off, yy))
    }
    draw.line(..q2, stroke: (paint: rgb(240, 140, 20), thickness: 2pt))
    // 棕色小菱形（胆固醇/蛋白示意）
    if calc.rem(i, 4) == 1 {
      rect(P(x - 4, y_mid - 12), P(x + 4, y_mid + 12), fill: rgb(140, 80, 40), color: rgb(140, 80, 40), lw: 0.1pt)
    }
  }
  // 左右括号
  let brk(x, y0, y1) = {
    seg(P(x, y0), P(x - 10, y0), lw: 2pt, color: black)
    seg(P(x, y0), P(x, y1), lw: 2pt, color: black)
    seg(P(x, y1), P(x - 10, y1), lw: 2pt, color: black)
  }
  brk(255, y_top - 20, y_bot + 6)
  // 左右黑色三角箭头
  let tri(x, y, dir) = {
    if dir < 0 {
      poly((P(x, y), P(x + 26, y - 18), P(x + 26, y + 18)), close: true, fill: black, color: black, lw: 0.5pt)
    } else {
      poly((P(x, y), P(x - 26, y - 18), P(x - 26, y + 18)), close: true, fill: black, color: black, lw: 0.5pt)
    }
  }
  tri(1005, y_top - 2, -1)
  tri(1005, y_bot + 5, 1)
  // 文字
  txtl(P(120, 210), ("疏水性的", "脂肪酸尾部"), size: fs(34), lh: 1.05, weight: "bold")
  txtl(P(1090, 210), ("极性", "磷脂", "头"), size: fs(34), lh: 1.05, weight: "bold")
  // 外框（膜区）
  rect(P(x0 - 10, y_top - 52), P(x1 + 15, y_bot + 32), fill: none, color: rgb(190, 190, 190), lw: 1pt)
})
