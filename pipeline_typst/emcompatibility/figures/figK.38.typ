// 图 K.38 IEC 61000-4-8 测试发生器（原理电路）
// CeTZ 手绘：市电输入、调压与可控整流、电流互感器 Tc、感应线圈输出。
#import "./_kit.typ": *

#fig(422, 266, 10.5, u => {
  let w = 1.3pt + ink
  // 端子
  let term(x, y) = circ(u, x, y, 4.5, fill: white, stroke: 1.1pt + ink)
  term(24, 57); term(24, 188); term(392, 47); term(392, 188)
  // 上下主回路
  ln(u, (24, 57), (103, 57), stroke: w)
  ln(u, (24, 188), (103, 188), stroke: w)
  ln(u, (248, 57), (392, 47), stroke: w)
  ln(u, (248, 188), (392, 188), stroke: w)
  // 左铁芯（粗黑条）
  rect(u, 103, 57, 116, 188, fill: black, stroke: none)
  ln(u, (121, 57), (121, 188), stroke: 0.8pt + ink)
  // 中央调制电路：控制框 C 与双向可控硅模块
  rect(u, 161, 5, 201, 27, fill: white, stroke: 1.1pt + ink)
  txt(u, 181, 16, [C], size: 9pt)
  ln(u, (181, 27), (181, 58), stroke: w)
  rect(u, 158, 58, 205, 104, fill: white, stroke: 1.1pt + ink)
  // 内部可控硅符号（两个反向三角形 + 门极折线）
  draw.line(P(u, 170, 70), P(u, 190, 70), P(u, 180, 84), close: true, stroke: 1pt + ink, fill: white)
  draw.line(P(u, 170, 92), P(u, 190, 92), P(u, 180, 78), close: true, stroke: 1pt + ink, fill: white)
  ln(u, (180, 70), (180, 92), stroke: 0.8pt + ink)
  draw.line(P(u, 187, 81), P(u, 199, 81), P(u, 194, 76), stroke: 0.8pt + ink)
  // U_t 可调电压指示（从模块向左的箭头）
  draw.line(P(u, 158, 84), P(u, 123, 84), stroke: 1pt + ink, mark: (end: "stealth", scale: 0.5, fill: ink))
  txt(u, 130, 72, [$U_t$], size: 9pt)
  // 模块右侧连线至铁芯/互感器
  draw.line(P(u, 205, 79), P(u, 220, 79), P(u, 220, 57), stroke: w)
  // 中间第二铁芯与 Tc 绕组
  rect(u, 236, 57, 249, 188, fill: black, stroke: none)
  ln(u, (256, 57), (256, 188), stroke: 0.8pt + ink)
  ln(u, (248, 57), (292, 57), stroke: w)
  ln(u, (248, 188), (292, 188), stroke: w)
  ln(u, (292, 47), (292, 188), stroke: w)
  // Tc 副边黑条（电流互感器）
  rect(u, 266, 112, 279, 162, fill: black, stroke: none)
  txt(u, 263, 45, [$T_c$], size: 10pt)
  // 文字标注
  txt(u, 8, 120, [电源], size: 10pt, anchor: "left")
  txt(u, 8, 138, [电源], size: 10pt, anchor: "left")
  txt(u, 392, 122, [感应线圈], size: 10pt, anchor: "right")
  txt(u, 150, 222, [$U_t$  可调电压], size: 9pt, anchor: "left")
  txt(u, 150, 240, [C 控制电路], size: 9pt, anchor: "left")
  txt(u, 150, 258, [$T_c$  电流互感器], size: 9pt, anchor: "left")
})
