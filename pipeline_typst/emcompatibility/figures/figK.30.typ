// 图 K.30 电快速瞬变脉冲群（EFT/Burst）发生器电路原理图
#import "./_kit.typ": *

#fig(557, 130, 12.2, u => {
  let gr = rgb("#2e7d32")
  let br = rgb("#8a3a18")
  let bl = rgb("#1f4e9c")
  let rd = rgb("#b03020")
  let gw = 0.9pt + gr
  // 母线与外框
  ln(u, (70, 44), (486, 44), stroke: gw)
  ln(u, (70, 102), (486, 102), stroke: gw)
  ln(u, (70, 44), (70, 31), stroke: gw)
  ln(u, (70, 102), (70, 108), stroke: gw)
  ln(u, (486, 44), (486, 66), stroke: gw)
  ln(u, (486, 102), (486, 84), stroke: gw)
  // 高压源与接地
  circ(u, 70, 21, 10, fill: white, stroke: 0.9pt + rd)
  txt(u, 70, 21, "+", size: 10pt, fill: rd)
  txt(u, 70, 4, "VDC", size: 7.5pt, fill: bl)
  ln(u, (70, 102), (70, 108), stroke: gw)
  ln(u, (58, 108), (82, 108), stroke: 1.0pt + gr)
  ln(u, (63, 112), (77, 112), stroke: 0.9pt + gr)
  ln(u, (68, 116), (72, 116), stroke: 0.8pt + gr)
  txt(u, 3, 71, "突发高电压：", size: 7.8pt, fill: bl, anchor: "left")
  txt(u, 3, 87, "±0.25kV、±0.5kV、±1kV、±2kV、±4kV", size: 7.8pt, fill: bl, anchor: "left")
  // Rc
  rect(u, 153, 35, 182, 53, fill: rgb("#e8c8b0"), stroke: 0.9pt + br)
  txt(u, 168, 27, "RC", size: 8pt, fill: br)
  // Cc
  dot(u, 237, 44, r: 2.8, fill: gr)
  ln(u, (237, 44), (237, 67), stroke: gw)
  ln(u, (224, 67), (250, 67), stroke: 1.5pt + rd)
  ln(u, (224, 75), (250, 75), stroke: 1.5pt + rd)
  ln(u, (237, 77), (237, 102), stroke: gw)
  dot(u, 237, 102, r: 2.8, fill: gr)
  txt(u, 254, 68, "抄送", size: 8pt, fill: br, anchor: "left")
  // 放电开关
  txt(u, 290, 25, "放电开关", size: 7.8pt, fill: br)
  dot(u, 260, 44, r: 2.2, fill: br)
  ln(u, (265, 42), (290, 35), stroke: 0.9pt + rd)
  circ(u, 295, 44, 3.0, fill: white, stroke: 0.8pt + br)
  txt(u, 263, 57, "1", size: 7.5pt, fill: br)
  txt(u, 300, 57, "2", size: 7.5pt, fill: br)
  // Rs（并联电阻）
  dot(u, 329, 44, r: 2.8, fill: gr)
  dot(u, 329, 102, r: 2.8, fill: gr)
  rect(u, 322, 62, 337, 93, fill: rgb("#e8c8b0"), stroke: 0.9pt + br)
  txt(u, 343, 78, "卢比", size: 8pt, fill: br, anchor: "left")
  // Rm
  rect(u, 354, 36, 385, 52, fill: rgb("#e8c8b0"), stroke: 0.9pt + br)
  txt(u, 369, 28, "室", size: 8pt, fill: br)
  txt(u, 369, 60, "≈50", size: 7.5pt, fill: br)
  // Cd
  ln(u, (405, 44), (414, 44), stroke: gw)
  ln(u, (414, 44), (414, 56), stroke: gw)
  ln(u, (401, 56), (427, 56), stroke: 1.5pt + rd)
  ln(u, (401, 64), (427, 64), stroke: 1.5pt + rd)
  ln(u, (414, 64), (414, 44), stroke: gw)
  txt(u, 414, 37, "镉", size: 8pt, fill: br)
  txt(u, 414, 80, "10nF", size: 7.5pt, fill: br)
  // 输出端口说明
  txt(u, 432, 74, "突发发生器输出", size: 7.8pt, fill: bl, anchor: "left")
  txt(u, 432, 90, "（50 欧姆，同轴）", size: 7.8pt, fill: bl, anchor: "left")
})
