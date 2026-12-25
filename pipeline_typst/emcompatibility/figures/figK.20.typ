// 图 K.20 谐波电流测试装置（电源 S、阻抗 Z_S、电流测量 M、EUT）
#import "./_kit.typ": *

#fig(419, 269, 11.8, u => {
  let dk = rgb("#222222")
  let bl = rgb("#1f4e9c")
  let g = rgb("#555555")
  let w = 0.9pt + dk
  // 电源 S 外框及内部阻抗、发生器符号
  rect(u, 16, 106, 78, 217, fill: white, stroke: w)
  txt(u, 8, 161, "S", size: 9pt, anchor: "right")
  rect(u, 42, 113, 55, 151, fill: white, stroke: w)
  txt(u, 64, 133, [Z#sub[S]], size: 8.5pt, anchor: "left")
  circ(u, 49, 186, 11, fill: white, stroke: w)
  txt(u, 49, 186, "G", size: 9pt)
  // 顶部/底部导线与节点
  let wire = (
    (49, 106), (49, 55), (193, 55),
  )
  pl(u, wire, stroke: w)
  // 测量单元 M
  rect(u, 193, 4, 250, 83, fill: white, stroke: w)
  txt(u, 178, 22, "M", size: 9pt, anchor: "right")
  circ(u, 221, 27, 12, fill: white, stroke: w)
  rect(u, 206, 53, 237, 68, fill: white, stroke: w)
  txt(u, 228, 70, [Z#sub[M]], size: 8pt, anchor: "left")
  pl(u, ((250, 55), (349, 55), (349, 104)), stroke: w)
  // EUT
  rect(u, 349, 104, 414, 219, fill: white, stroke: 1.2pt + bl)
  txt(u, 381, 161, "EUT", size: 9pt)
  // 底部回路
  pl(u, ((383, 219), (383, 250), (49, 250), (49, 217)), stroke: w)
  // 节点（空心圆）
  for (cx, cy) in ((122, 55), (304, 55), (122, 250), (304, 250)) {
    circ(u, cx, cy, 3.2, fill: white, stroke: w)
  }
  // 电压测量支路 U
  arr(u, (304, 132), (304, 85), col: g, t: 0.9pt, scale: 0.42)
  arr(u, (304, 178), (304, 238), col: g, t: 0.9pt, scale: 0.42)
  txt(u, 304, 156, [U], size: 10pt)
  // 电流 I_h 箭头与标注
  arr(u, (260, 74), (322, 74), col: dk, t: 0.9pt, scale: 0.42)
  txt(u, 287, 88, [I#sub[h]], size: 9pt)
})
