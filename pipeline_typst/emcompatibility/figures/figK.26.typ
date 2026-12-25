// 图 K.26 ESD 测试发生器电路原理图（VDC、充电开关、Rc、Cs、Rd、放电开关）
#import "./_kit.typ": *

#fig(620, 179, 12.5, u => {
  let gr = rgb("#2e7d32")
  let br = rgb("#8a3a18")
  let bl = rgb("#1f4e9c")
  let rd = rgb("#b03020")
  let gw = 0.9pt + gr
  // 标题
  txt(u, 310, 10, "ESD 发生器电路图", size: 9.5pt, fill: bl)
  // 顶部与底部母线
  ln(u, (80, 71), (537, 71), stroke: gw)
  ln(u, (80, 159), (537, 159), stroke: gw)
  // 右端输出端口（开口端子）
  ln(u, (537, 71), (537, 86), stroke: gw)
  ln(u, (537, 159), (537, 145), stroke: gw)
  txt(u, 530, 118, "ESD 发生器输出", size: 9pt, fill: bl, anchor: "right")
  // 左侧高压源与接地
  ln(u, (80, 71), (80, 58), stroke: gw)
  circ(u, 80, 45, 13, fill: white, stroke: 0.9pt + rd)
  txt(u, 80, 45, "+", size: 11pt, fill: rd)
  txt(u, 80, 22, "VDC", size: 8.5pt, fill: bl)
  ln(u, (80, 159), (80, 166), stroke: gw)
  ln(u, (68, 166), (92, 166), stroke: 1.0pt + gr)
  ln(u, (73, 170), (87, 170), stroke: 0.9pt + gr)
  ln(u, (78, 174), (82, 174), stroke: 0.8pt + gr)
  txt(u, 5, 113, "静电放电高电压：", size: 8.5pt, fill: bl, anchor: "left")
  txt(u, 5, 136, "±2kV、±4kV、±6kV、±8kV、±15kV", size: 8.5pt, fill: bl, anchor: "left")
  // 充电开关（1-2）
  txt(u, 230, 47, "负载开关", size: 8.5pt, fill: br)
  circ(u, 184, 71, 3.0, fill: white, stroke: 0.8pt + br)
  dot(u, 184, 71, r: 2.0, fill: br)
  ln(u, (194, 69), (225, 62), stroke: 0.9pt + rd)
  circ(u, 225, 71, 3.0, fill: white, stroke: 0.8pt + br)
  txt(u, 200, 86, "1", size: 8pt, fill: br)
  txt(u, 242, 86, "2", size: 8pt, fill: br)
  // 充电电阻 Rc
  rect(u, 270, 64, 308, 80, fill: rgb("#e8c8b0"), stroke: 0.9pt + br)
  txt(u, 289, 50, "50–100M", size: 8.5pt, fill: br)
  txt(u, 289, 93, "RC", size: 8.5pt, fill: br)
  // 储能电容 Cs
  dot(u, 340, 71, r: 3.0, fill: gr)
  ln(u, (340, 71), (340, 112), stroke: gw)
  ln(u, (326, 114), (354, 114), stroke: 1.6pt + rd)
  ln(u, (326, 122), (354, 122), stroke: 1.6pt + rd)
  ln(u, (340, 124), (340, 159), stroke: gw)
  dot(u, 340, 159, r: 3.0, fill: gr)
  txt(u, 352, 104, "铯", size: 8.5pt, fill: br, anchor: "left")
  txt(u, 352, 140, "150pF", size: 8.5pt, fill: br, anchor: "left")
  // 放电电阻 Rd
  rect(u, 380, 64, 415, 80, fill: rgb("#e8c8b0"), stroke: 0.9pt + br)
  txt(u, 397, 50, "330", size: 8.5pt, fill: br)
  txt(u, 397, 93, "路", size: 8.5pt, fill: br)
  // 放电开关（1-2）
  txt(u, 470, 47, "放电开关", size: 8.5pt, fill: br)
  circ(u, 438, 71, 3.0, fill: white, stroke: 0.8pt + br)
  dot(u, 438, 71, r: 2.0, fill: br)
  ln(u, (448, 69), (500, 62), stroke: 0.9pt + rd)
  circ(u, 500, 71, 3.0, fill: white, stroke: 0.8pt + br)
  txt(u, 448, 86, "1", size: 8pt, fill: br)
  txt(u, 512, 86, "2", size: 8pt, fill: br)
})
