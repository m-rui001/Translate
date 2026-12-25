// 图 15.1 EMI 滤波器插入在源阻抗 Zsource 与负载阻抗 Zload 之间
#import "./_kit.typ": *
#fig(479, 172, 11.5, u => {
  let bc = rgb("#1f4e9c")
  // 上方回路
  ln(u, (66, 126), (66, 66), stroke: 0.9pt + ink)
  ln(u, (66, 66), (96, 66), stroke: 0.9pt + ink)
  rect(u, 96, 54, 156, 78, fill: white, stroke: 1.0pt + ink)
  txt(u, 126, 44, "$Z_\"source\"$", size: 9pt)
  ln(u, (156, 66), (180, 66), stroke: 0.9pt + ink)
  circ(u, 184, 66, 3.5, fill: ink)
  ln(u, (188, 66), (208, 66), stroke: 0.9pt + ink)
  // Filter 蓝色框
  rect(u, 208, 40, 316, 146, fill: white, stroke: 1.6pt + bc)
  txt(u, 262, 30, "筛选", size: 10pt, fill: bc)
  txt(u, 262, 72, "$h(t) <-> H(j omega)$", size: 8pt)
  txt(u, 262, 96, "$s(t) <-> S(j omega)$", size: 8pt)
  // 框外右侧
  ln(u, (316, 66), (340, 66), stroke: 0.9pt + ink)
  circ(u, 344, 66, 3.5, fill: ink)
  ln(u, (348, 66), (374, 66), stroke: 0.9pt + ink)
  ln(u, (374, 66), (374, 76), stroke: 0.9pt + ink)
  // 负载
  rect(u, 362, 76, 386, 128, fill: white, stroke: 1.0pt + ink)
  txt(u, 392, 102, "$Z_\"load\"$", size: 9pt, anchor: "left")
  ln(u, (374, 128), (374, 146), stroke: 0.9pt + ink)
  // 下方回路
  ln(u, (66, 126), (66, 146), stroke: 0.9pt + ink)
  ln(u, (66, 146), (208, 146), stroke: 0.9pt + ink)
  ln(u, (316, 146), (374, 146), stroke: 0.9pt + ink)
  // 源符号
  circ(u, 66, 104, 20, stroke: 1.0pt + ink)
  curve(u, ((58, 106), (62, 100), (70, 100), (74, 106)), stroke: 0.9pt + ink)
  ln(u, (66, 124), (66, 126), stroke: 0.9pt + ink)
  // 地
  let gnd(x, y) = {
    ln(u, (x, y), (x, y + 6), stroke: 0.9pt + ink)
    ln(u, (x - 12, y + 6), (x + 12, y + 6), stroke: 1.0pt + ink)
    ln(u, (x - 7, y + 11), (x + 7, y + 11), stroke: 1.0pt + ink)
    ln(u, (x - 3, y + 16), (x + 3, y + 16), stroke: 1.0pt + ink)
  }
  gnd(66, 146)
  gnd(374, 146)
  // 蓝色输入输出标注与向下箭头
  txt(u, 172, 112, "$X(j omega)$", size: 9pt, fill: bc, anchor: "right")
  txt(u, 172, 128, "$x(t)$", size: 9pt, fill: bc, anchor: "right")
  arr(u, (192, 96), (192, 136), col: bc, t: 1.4pt, scale: 0.5)
  txt(u, 352, 112, "$Y(j omega)$", size: 9pt, fill: bc, anchor: "left")
  txt(u, 352, 128, "$y(t)$", size: 9pt, fill: bc, anchor: "left")
  arr(u, (334, 96), (334, 136), col: bc, t: 1.4pt, scale: 0.5)
})
