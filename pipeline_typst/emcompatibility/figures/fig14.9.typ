// 图 14.9 四种隔离方式消除地环路：(上左) 电容隔离；(上右) 光耦/晶体管隔离；(下左) 变压器隔离；(下右) 光纤隔离
#import "./_kit.typ": *
#fig(686, 404, 12.5, u => {
  let bc = rgb("#1f4e9c")
  let panel(x0, y0, mode) = {
    let x1 = x0 + 120.0
    let xc = (x0 + x1) / 2
    // 两个电路框
    rect(u, x0, y0, x0 + 48, y0 + 44, fill: white, stroke: 1.0pt + ink)
    txt(u, x0 + 24, y0 + 24, "电路1", size: 6.5pt)
    rect(u, x1 - 48, y0, x1, y0 + 44, fill: white, stroke: 1.0pt + ink)
    txt(u, x1 - 24, y0 + 24, "电路2", size: 6.5pt)
    // 地线
    ln(u, (x0 - 4, y0 + 104), (x1 + 4, y0 + 104), stroke: 1.0pt + ink)
    for i in range(0, 12) {
      let x = x0 + i * 10.2
      ln(u, (x, y0 + 110), (x + 4, y0 + 104), stroke: 0.35pt + rgb("#777777"))
    }
    ln(u, (x0 - 4, y0 + 107), (x1 + 4, y0 + 107), stroke: 0.7pt + ink)
    // 左右下引线与接地
    ln(u, (x0 + 12, y0 + 44), (x0 + 12, y0 + 64), stroke: 0.8pt + ink)
    circ(u, x0 + 12, y0 + 64, 2.5, fill: ink)
    ln(u, (x0 + 12, y0 + 64), (x0 + 12, y0 + 104), stroke: 0.8pt + ink)
    ln(u, (x0 + 12, y0 + 116), (x0 + 12, y0 + 120), stroke: 0.8pt + ink)
    ln(u, (x0 + 3, y0 + 120), (x0 + 21, y0 + 120), stroke: 0.9pt + ink)
    ln(u, (x0 + 6, y0 + 124), (x0 + 18, y0 + 124), stroke: 0.9pt + ink)
    ln(u, (x1 - 12, y0 + 44), (x1 - 12, y0 + 64), stroke: 0.8pt + ink)
    circ(u, x1 - 12, y0 + 64, 2.5, fill: ink)
    ln(u, (x1 - 12, y0 + 64), (x1 - 12, y0 + 104), stroke: 0.8pt + ink)
    ln(u, (x1 - 12, y0 + 116), (x1 - 12, y0 + 120), stroke: 0.8pt + ink)
    ln(u, (x1 - 21, y0 + 120), (x1 - 3, y0 + 120), stroke: 0.9pt + ink)
    ln(u, (x1 - 18, y0 + 124), (x1 - 6, y0 + 124), stroke: 0.9pt + ink)
    // 噪声源 Vg（蓝色圆圈）
    circ(u, xc, y0 + 104, 11, fill: white, stroke: 1.0pt + bc)
    curve(u, ((xc - 5, y0 + 106), (xc - 1, y0 + 100), (xc + 4, y0 + 100), (xc + 8, y0 + 106)), stroke: 0.8pt + bc)
    txt(u, xc, y0 + 90, "$V_g$", size: 6.5pt, fill: bc)
    // 隔离元件
    if mode == "帽" {
      // 两块电容极板 + 上接电路
      ln(u, (x0 + 48, y0 + 18), (xc - 8, y0 + 18), stroke: 0.8pt + ink)
      ln(u, (xc - 8, y0 + 8), (xc - 8, y0 + 30), stroke: 1.6pt + ink)
      ln(u, (xc + 8, y0 + 8), (xc + 8, y0 + 30), stroke: 1.6pt + ink)
      ln(u, (xc + 8, y0 + 18), (x1 - 48, y0 + 18), stroke: 0.8pt + ink)
      // 虚线 Cstray 框
      dbox(u, xc - 24, y0 - 8, xc + 24, y0 + 48, col: rgb("#7a7a7a"))
      txt(u, xc, y0 - 12, "$C_\\text{stray}$", size: 6pt, fill: bc)
      // 下支路电容
      ln(u, (xc - 8, y0 + 46), (xc - 8, y0 + 62), stroke: 0.8pt + ink)
      ln(u, (xc - 16, y0 + 62), (xc, y0 + 62), stroke: 1.3pt + ink)
      ln(u, (xc - 16, y0 + 68), (xc, y0 + 68), stroke: 1.3pt + ink)
      ln(u, (xc - 8, y0 + 68), (xc - 8, y0 + 86), stroke: 0.8pt + ink)
      ln(u, (xc - 8, y0 + 86), (xc - 8, y0 + 104), stroke: 0.8pt + ink)
      txt(u, xc + 8, y0 + 64, "", size: 5pt)
    } else if mode == "光电" {
      // 发光二极管 + 光敏三极管
      // LED
      pl(u, ((xc - 16, y0 + 8), (xc - 16, y0 + 28), (xc - 2, y0 + 18)), close: true, fill: white, stroke: 0.8pt + ink)
      ln(u, (x0 + 48, y0 + 40), (xc - 16, y0 + 40), stroke: 0.8pt + ink)
      ln(u, (xc - 16, y0 + 40), (xc - 16, y0 + 28), stroke: 0.8pt + ink)
      // 光箭头
      arr(u, (xc - 2, y0 + 14), (xc + 8, y0 + 10), col: rgb("#7a7a7a"), t: 0.7pt, scale: 0.35)
      arr(u, (xc - 2, y0 + 22), (xc + 8, y0 + 26), col: rgb("#7a7a7a"), t: 0.7pt, scale: 0.35)
      // 光敏三极管
      ln(u, (xc + 12, y0 + 6), (xc + 12, y0 + 30), stroke: 0.8pt + ink)
      ln(u, (xc + 12, y0 + 16), (xc + 8, y0 + 12), stroke: 0.8pt + ink)
      ln(u, (xc + 12, y0 + 18), (xc + 8, y0 + 24), stroke: 0.8pt + ink)
      ln(u, (xc + 12, y0 + 8), (xc + 20, y0 + 2), stroke: 0.8pt + ink)
      ln(u, (xc + 12, y0 + 28), (xc + 20, y0 + 34), stroke: 0.8pt + ink)
      ln(u, (xc + 20, y0 + 2), (x1 - 48, y0 + 2), stroke: 0.8pt + ink)
      ln(u, (x1 - 48, y0 + 2), (x1 - 48, y0 + 18), stroke: 0.8pt + ink)
      ln(u, (xc + 20, y0 + 34), (x1 - 48, y0 + 34), stroke: 0.8pt + ink)
      ln(u, (x1 - 48, y0 + 34), (x1 - 48, y0 + 30), stroke: 0.8pt + ink)
      dbox(u, xc - 20, y0 - 14, xc + 14, y0 + 66, col: rgb("#7a7a7a"))
      txt(u, xc, y0 - 18, "$C_\\text{stray}$", size: 6pt, fill: bc)
    } else if mode == "反式" {
      // 变压器
      ln(u, (x0 + 48, y0 + 18), (xc - 12, y0 + 18), stroke: 0.8pt + ink)
      ln(u, (x0 + 48, y0 + 34), (xc - 12, y0 + 34), stroke: 0.8pt + ink)
      for i in range(0, 3) {
        curve(u, ((xc - 12, y0 + 12 + i * 9), (xc - 3, y0 + 14 + i * 9), (xc - 3, y0 + 20 + i * 9), (xc - 12, y0 + 22 + i * 9)), stroke: 0.9pt + ink)
      }
      ln(u, (xc, y0 + 10), (xc, y0 + 38), stroke: 0.8pt + ink)
      ln(u, (xc + 4, y0 + 10), (xc + 4, y0 + 38), stroke: 0.8pt + ink)
      for i in range(0, 3) {
        curve(u, ((xc + 16, y0 + 12 + i * 9), (xc + 7, y0 + 14 + i * 9), (xc + 7, y0 + 20 + i * 9), (xc + 16, y0 + 22 + i * 9)), stroke: 0.9pt + ink)
      }
      ln(u, (xc + 16, y0 + 18), (x1 - 48, y0 + 18), stroke: 0.8pt + ink)
      ln(u, (xc + 16, y0 + 34), (x1 - 48, y0 + 34), stroke: 0.8pt + ink)
      dbox(u, xc - 22, y0 - 6, xc + 24, y0 + 58, col: rgb("#7a7a7a"))
      txt(u, xc, y0 - 12, "$C_\\text{stray}$", size: 6pt, fill: bc)
      // 蓝色短线
      for i in range(0, 3) {
        ln(u, (x0 + 48, y0 + 24 + i * 3), (x0 + 56, y0 + 24 + i * 3), stroke: 0.8pt + bc)
      }
    } else {
      // 光纤
      ln(u, (x0 + 48, y0 + 18), (xc - 20, y0 + 18), stroke: 0.8pt + ink)
      pl(u, ((xc - 20, y0 + 12), (xc + 20, y0 + 12), (xc + 20, y0 + 24), (xc - 20, y0 + 24)), close: true, fill: rgb("#cfe0f2"), stroke: 0.8pt + bc)
      txt(u, xc, y0 + 18, "玻璃纤维", size: 5.5pt, fill: bc)
      ln(u, (xc + 20, y0 + 18), (x1 - 48, y0 + 18), stroke: 0.8pt + ink)
      // 光端机三角形
      pl(u, ((x0 + 48, y0 + 34), (x0 + 60, y0 + 34), (x0 + 54, y0 + 42)), close: true, fill: white, stroke: 0.8pt + ink)
      pl(u, ((x1 - 48, y0 + 34), (x1 - 60, y0 + 34), (x1 - 54, y0 + 42)), close: true, fill: white, stroke: 0.8pt + ink)
    }
  }
  panel(64, 30, "帽")
  panel(400, 30, "光电")
  panel(64, 220, "反式")
  panel(400, 220, "纤维")
})
