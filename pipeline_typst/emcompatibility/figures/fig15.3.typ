// 图 15.3 二阶低通滤波器的时域阶跃响应：(左) 时域波形；(右) CL 与 LC 滤波器电路
#import "./_kit.typ": *
#fig(538, 244, 12.0, u => {
  let bc = rgb("#1f4e9c")
  // ---------- 左：时域响应 ----------
  let x0 = 44.0
  let y0 = 212.0
  let x1 = 328.0
  let y1 = 34.0
  txt(u, 186, 11, "LC 二阶低通", size: 6.5pt)
  txt(u, 186, 27, "CL 二阶低通", size: 6.5pt, fill: bc)
  // y 轴 0..1.8V
  for (i, lab) in ((0, "0.0V"), (1, "0.2V"), (2, "0.4V"), (3, "0.6V"), (4, "0.8V"), (5, "1.0V"), (6, "1.2V"), (7, "1.4V"), (8, "1.6V"), (9, "1.8V")) {
    let y = y0 - i * (y0 - y1) / 9.0
    ln(u, (x0, y), (x1, y), stroke: 0.4pt + rgb("#9a9a9a"), dash: (2pt, 2pt))
    txt(u, x0 - 5, y, lab, size: 5.2pt, anchor: "right")
  }
  for (i, lab) in ((0, "0us"), (1, "20us"), (2, "40us"), (3, "60us"), (4, "80us"), (5, "100us")) {
    let x = x0 + i * (x1 - x0) / 5.0
    ln(u, (x, y1), (x, y0), stroke: 0.4pt + rgb("#9a9a9a"), dash: (2pt, 2pt))
    txt(u, x, y0 + 12, lab, size: 5.2pt)
  }
  ln(u, (x0, y1), (x0, y0), stroke: 0.7pt + ink)
  ln(u, (x0, y0), (x1, y0), stroke: 0.7pt + ink)
  let yv(v) = y0 - v / 1.8 * (y0 - y1)
  let xv(t) = x0 + t / 100.0 * (x1 - x0)
  // 蓝色：CL 拓扑（阶跃到 1V，无过冲）
  curve(u, ((xv(0), yv(0)), (xv(3), yv(1.0)), (xv(20), yv(1.0)), (x1, yv(1.0))), stroke: 1.3pt + bc)
  // 黑灰色：LC 拓扑（有振铃，峰值 1.58V，衰减振荡）
  let pts = range(0, 160).map(i => {
    let t = i / 159.0 * 100.0
    let v = 1.0 - calc.pow(calc.e, -0.028 * t) * calc.cos(0.19 * t)
    (xv(t), yv(calc.min(1.8, v)))
  })
  curve(u, pts, stroke: 1.0pt + rgb("#555555"))
  // 小图例
  ln(u, (200, 30), (222, 30), stroke: 1.0pt + rgb("#555555"))
  ln(u, (200, 40), (222, 40), stroke: 1.0pt + bc)

  // ---------- 右：电路图 ----------
  // 上方 CL filter 框
  let filter(y, isCL) = {
    // 输入 Vin
    txt(u, 342, y, "输入 $V_\"in\"$", size: 5.5pt)
    ln(u, (356, y), (368, y), stroke: 0.7pt + ink)
    // 电阻 Rs
    pl(u, ((368, y - 4), (374, y), (368, y + 4), (362, y)), stroke: 0.7pt + ink)
    ln(u, (374, y), (382, y), stroke: 0.7pt + ink)
    // 竖直支路电容 C2 / C3 到地
    ln(u, (382, y), (382, y + 14), stroke: 0.7pt + ink)
    ln(u, (374, y + 14), (390, y + 14), stroke: 1.0pt + ink)
    ln(u, (374, y + 18), (390, y + 18), stroke: 1.0pt + ink)
    ln(u, (382, y + 18), (382, y + 26), stroke: 0.7pt + ink)
    pl(u, ((374, y + 26), (390, y + 26), (382, y + 34)), close: true, stroke: 0.7pt + ink)
    txt(u, 392, y + 12, if isCL { "$C_2$" } else { "$C_3$" }, size: 5pt, anchor: "left")
    txt(u, 392, y + 20, if isCL { "100n" } else { "100n" }, size: 5pt, anchor: "left")
    // 电感（黑块）
    ln(u, (382, y), (392, y), stroke: 0.7pt + ink)
    rect(u, 392, y - 7, 430, y + 7, fill: ink, stroke: 0.5pt + ink)
    txt(u, 411, y - 13, if isCL { "$L_2$" } else { "$L_1$" }, size: 5pt)
    txt(u, 411, y + 22, if isCL { "100u" } else { "100u" }, size: 5pt)
    ln(u, (430, y), (448, y), stroke: 0.7pt + ink)
    // 输出标注与负载
    txt(u, 444, y - 12, if isCL { "CL 二阶低通" } else { "LC 二阶低通" }, size: 5pt)
    ln(u, (448, y), (448, y - 12), stroke: 0.7pt + ink)
    ln(u, (526, y), (526, y - 16), stroke: 0.7pt + ink)
    pl(u, ((526, y - 16), (534, y - 22), (526, y - 28), (518, y - 22)), stroke: 0.7pt + ink)
    txt(u, 526, y + 8, if isCL { "$R_2$" } else { "$R_1$" }, size: 5pt)
    txt(u, 526, y + 16, "1 MΩ", size: 5pt)
    // 框
    rect(u, 372, y - 30, 450, y + 38, fill: none, stroke: 0.7pt + ink)
    // 底部地线
    ln(u, (382, y + 34), (382, y + 38), stroke: 0.7pt + ink)
    ln(u, (382, y + 38), (382, y + 46), stroke: 0.7pt + ink)
    ln(u, (448, y + 30), (448, y + 38), stroke: 0.7pt + ink)
    ln(u, (382, y + 46), (360, y + 46), stroke: 0.7pt + ink)
    pl(u, ((360, y + 46), (354, y + 52), (348, y + 46)), close: true, stroke: 0.7pt + ink)
    txt(u, 404, y - 36, if isCL { "CL 滤波器" } else { "LC 滤波器" }, size: 5.5pt)
  }
  filter(68, true)
  filter(170, false)
})
