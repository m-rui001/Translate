// 图 K.40 IEC 61000-4-11 电压跌落测试装置示例
// CeTZ 手绘：Phase/Neutral 输入、两台可调变压器与开关、蓝框 EUT、电压测量示波器。
#import "./_kit.typ": *

#fig(640, 324, 13.5, u => {
  let w = 1.2pt + rgb("#444444")
  let bl = rgb("#1f5fa8")
  // 虚线测试框
  draw.rect(P(u, 128, 5), P(u, 410, 318), stroke: (paint: rgb("#444444"), thickness: 0.8pt, dash: (5pt, 3pt)), fill: none)
  // 输入端子
  circ(u, 100, 95, 4.5, fill: white, stroke: 1pt + rgb("#444444"))
  txt(u, 90, 95, [阶段], size: 8.4pt, anchor: "right")
  circ(u, 104, 270, 4.5, fill: white, stroke: 1pt + rgb("#444444"))
  txt(u, 95, 262, [中性], size: 8pt, anchor: "right")
  txt(u, 95, 276, [（或测试阶段）], size: 7.4pt, anchor: "right")
  txt(u, 95, 288, [阶段之间）], size: 7.4pt, anchor: "right")
  // 母线
  ln(u, (100, 95), (185, 95), stroke: w)
  ln(u, (104, 270), (430, 270), stroke: w)
  circ(u, 158, 95, 2.6, fill: rgb("#444444"))
  circ(u, 182, 270, 2.6, fill: rgb("#444444"))
  // 可调变压器 1（竖直灰条）与分支到中性线
  rect(u, 185, 55, 196, 150, fill: rgb("#707070"), stroke: none)
  ln(u, (158, 95), (158, 187), stroke: w)
  ln(u, (158, 187), (185, 187), stroke: w)
  ln(u, (185, 187), (185, 150), stroke: w)
  txt(u, 176, 173, [可变变压器1], size: 8pt, anchor: "left")
  // 变压器 1 滑动触头与 Switch 1
  draw.line(P(u, 193, 100), P(u, 203, 88), stroke: 0.9pt + ink, mark: (end: "stealth", scale: 0.4, fill: ink))
  ln(u, (203, 88), (210, 88), stroke: w)
  circ(u, 210, 88, 4, fill: white, stroke: 1pt + rgb("#444444"))
  ln(u, (210, 88), (250, 88), stroke: w)
  // 开关 1
  draw.line(P(u, 250, 88), P(u, 295, 62), stroke: 1pt + rgb("#444444"))
  circ(u, 300, 88, 4, fill: white, stroke: 1pt + rgb("#444444"))
  ln(u, (300, 88), (328, 88), stroke: w)
  txt(u, 283, 105, [开关1], size: 8pt)
  // 变压器 2
  rect(u, 185, 165, 196, 255, fill: rgb("#707070"), stroke: none)
  ln(u, (182, 270), (185, 270), stroke: w)
  ln(u, (185, 270), (185, 255), stroke: w)
  txt(u, 178, 262, [可变变压器2], size: 8pt, anchor: "left")
  draw.line(P(u, 193, 205), P(u, 203, 193), stroke: 0.9pt + ink, mark: (end: "stealth", scale: 0.4, fill: ink))
  ln(u, (203, 193), (210, 193), stroke: w)
  circ(u, 210, 193, 4, fill: white, stroke: 1pt + rgb("#444444"))
  ln(u, (210, 193), (250, 193), stroke: w)
  draw.line(P(u, 250, 193), P(u, 295, 167), stroke: 1pt + rgb("#444444"))
  circ(u, 300, 193, 4, fill: white, stroke: 1pt + rgb("#444444"))
  ln(u, (300, 193), (328, 193), stroke: w)
  txt(u, 283, 210, [开关2], size: 8pt)
  // 两开关汇合节点
  ln(u, (328, 88), (328, 193), stroke: w)
  ln(u, (328, 140), (380, 140), stroke: w)
  circ(u, 328, 140, 3, fill: rgb("#444444"))
  circ(u, 385, 140, 4.5, fill: white, stroke: 1pt + rgb("#444444"))
  ln(u, (385, 140), (440, 140), stroke: w)
  circ(u, 430, 270, 4.5, fill: white, stroke: 1pt + rgb("#444444"))
  ln(u, (430, 270), (440, 270), stroke: w)
  // EUT
  rect(u, 440, 110, 520, 260, fill: white, stroke: 1.6pt + bl)
  txt(u, 480, 180, [EUT], size: 8.4pt, fill: bl)
  // 电压测量示波器
  rect(u, 555, 160, 636, 212, fill: white, stroke: 1.2pt + rgb("#444444"))
  txt(u, 595, 172, [电压], size: 8pt)
  txt(u, 595, 184, [测量], size: 8pt)
  txt(u, 595, 196, [示波器], size: 8pt)
  // 示波器测量引线（接 EUT 输入节点）
  draw.line(P(u, 440, 115), P(u, 430, 115), P(u, 430, 60), P(u, 636, 60), P(u, 636, 160), stroke: w)
  draw.line(P(u, 440, 112), P(u, 385, 112), P(u, 385, 140), stroke: w)
})
