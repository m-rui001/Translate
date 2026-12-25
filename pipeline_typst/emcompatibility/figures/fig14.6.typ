// 图 14.6 多电路共地时低频/高频回流电流的分布（Cg1..Cg3 与 Ig,HF）
#import "./_kit.typ": *
#fig(740, 254, 12.5, u => {
  let bc = rgb("#1f4e9c")
  // 三个电路框
  let boxes = ((54, 32, 130, 110, "电路1"), (176, 32, 252, 110, "电路2"), (298, 32, 374, 110, "电路3"))
  for b in boxes {
    rect(u, b.at(0), b.at(1), b.at(2), b.at(3), fill: white, stroke: 1.0pt + ink)
    txt(u, (b.at(0) + b.at(2)) / 2, (b.at(1) + b.at(3)) / 2 - 10, b.at(4), size: 8pt)
  }
  // 地母线 + 阴影
  ln(u, (12, 172), (410, 172), stroke: 1.0pt + ink)
  ln(u, (12, 178), (410, 178), stroke: 0.8pt + ink)
  for i in range(0, 55) {
    let x = 16 + i * 7.2
    ln(u, (x, 186), (x + 5, 176), stroke: 0.35pt + rgb("#777777"))
  }
  // 左端接地
  ln(u, (22, 178), (22, 190), stroke: 0.9pt + ink)
  ln(u, (12, 190), (32, 190), stroke: 1.0pt + ink)
  ln(u, (16, 195), (28, 195), stroke: 1.0pt + ink)
  // 各电路垂直连接与电容
  for (i, x) in (88.0, 214.0, 336.0).enumerate() {
    ln(u, (x, 110), (x, 128), stroke: 0.9pt + ink)
    circ(u, x, 128, 3, fill: ink)
    ln(u, (x, 128), (x, 140), stroke: 0.9pt + ink)
    ln(u, (x - 10, 140), (x + 10, 140), stroke: 1.3pt + ink)
    ln(u, (x - 10, 146), (x + 10, 146), stroke: 1.3pt + ink)
    ln(u, (x, 146), (x, 172), stroke: 0.9pt + ink)
    circ(u, x, 172, 3, fill: ink)
    txt(u, x + 14, 138, "$C_(g" + str(i + 1) + ")$", size: 6.5pt, anchor: "left")
    // 高频电流
    arr(u, (x, 150), (x, 166), col: bc, t: 0.9pt, scale: 0.35)
    txt(u, x + 6, 160, "$I_(g" + str(i + 1) + ",\"HF\")$", size: 5.8pt, fill: bc, anchor: "left")
    // 地符号
    ln(u, (x - 10, 184), (x + 10, 184), stroke: 0.9pt + ink)
    ln(u, (x - 6, 189), (x + 6, 189), stroke: 0.9pt + ink)
    ln(u, (x - 2, 194), (x + 2, 194), stroke: 0.9pt + ink)
  }
  // 水平母线（连接电容顶部节点）
  ln(u, (12, 128), (410, 128), stroke: 0.9pt + ink)
  circ(u, 22, 128, 3, fill: ink)
  // 低频回流标注与箭头
  txt(u, 30, 118, "$I_(g1,\"LF\")=I_(1,\"LF\")+I_(2,\"LF\")+I_(3,\"LF\")$", size: 6.5pt)
  arr(u, (22, 140), (40, 140), col: bc, t: 0.8pt, scale: 0.3)
  arr(u, (22, 142), (22, 160), col: bc, t: 0.9pt, scale: 0.35)
  txt(u, 156, 118, "$I_(g2,\"LF\")=I_(2,\"LF\")+I_(3,\"LF\")$", size: 6.5pt)
  arr(u, (160, 134), (178, 134), col: bc, t: 0.8pt, scale: 0.3)
  txt(u, 286, 118, "$I_(g3,\"LF\")=I_(3,\"LF\")$", size: 6.5pt)
  arr(u, (300, 134), (318, 134), col: bc, t: 0.8pt, scale: 0.3)
})
