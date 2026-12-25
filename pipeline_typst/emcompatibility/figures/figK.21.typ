// 图 K.21 闪烁测试装置（三相电源 S 经 R_A、jX_A 与 R_N、jX_N 接 EUT，电压经开关接测量仪 M）
#import "./_kit.typ": *

#fig(495, 400, 13.0, u => {
  let dk = rgb("#222222")
  let bl = rgb("#1f4e9c")
  let gy = rgb("#666666")
  let w = 0.9pt + dk
  let rows = (45.0, 130.0, 217.0, 304.0)
  let names = ("L1", "L2", "L3", "N")
  // 虚线电源框 S
  dbox(u, 9, 5, 243, 362, col: dk, t: 0.8pt, dash: (3pt, 2pt))
  txt(u, 17, 17, "S", size: 9pt, anchor: "left")
  // 左侧公共母线
  ln(u, (17, 45), (17, 304), stroke: w)
  // 四行支路：发生器、R、jX、端子
  for (k, y) in rows.enumerate() {
    let lbl = names.at(k)
    ln(u, (17, y), (40, y), stroke: w)
    circ(u, 55, y, 14, fill: white, stroke: w)
    txt(u, 55, y - 4, "G", size: 8.5pt)
    txt(u, 55, y + 7, "~", size: 8.5pt)
    ln(u, (69, y), (113, y), stroke: w)
    rect(u, 113, y - 7, 145, y + 7, fill: white, stroke: w)
    txt(u, 129, y - 15, if k < 3 { [R#sub[A]] } else { [R#sub[N]] }, size: 8pt)
    ln(u, (145, y), (183, y), stroke: w)
    rect(u, 183, y - 8, 217, y + 7, fill: gy, stroke: w)
    txt(u, 200, y - 16, if k < 3 { [jX#sub[A]] } else { [jX#sub[N]] }, size: 8pt)
    ln(u, (217, y), (397, y), stroke: w)
    circ(u, 253, y, 3.4, fill: white, stroke: w)
    circ(u, 358, y, 3.4, fill: white, stroke: w)
    txt(u, 253, y - 14, lbl, size: 7.5pt)
  }
  // EUT 蓝色实心框
  rect(u, 397, 15, 492, 350, fill: bl, stroke: 1.0pt + bl)
  txt(u, 444, 182, "EUT", size: 10pt, fill: white)
  // 三根取样竖线（自 L1/L2/L3 引下）
  ln(u, (291, 45), (291, 331), stroke: w)
  ln(u, (304, 130), (304, 331), stroke: w)
  ln(u, (316, 217), (316, 331), stroke: w)
  for cx in (291, 304, 316) {
    ln(u, (cx - 8, 331), (cx + 8, 331), stroke: w)
  }
  // 选择开关与测量仪 M
  ln(u, (282, 337), (298, 354), stroke: w)
  circ(u, 298, 356, 4, fill: white, stroke: w)
  pl(u, ((298, 360), (298, 374), (319, 374)), stroke: w)
  circ(u, 338, 374, 20, fill: white, stroke: w)
  txt(u, 338, 374, "M", size: 10pt)
  // N 线取样点（实心）与引线
  dot(u, 335, 304, r: 3.2, fill: dk)
  ln(u, (335, 304), (335, 354), stroke: w)
})
