// 图 16.4 四层 PCB 过孔处的层间回流电流（Layer 1-4：Signal、GND、Power、Signal）
#import "./_kit.typ": *
#fig(502, 147, 12.5, u => {
  let blue = rgb("#2f6fb5")
  let bc = rgb("#1f4e9c")
  // 四个层名
  txt(u, 6, 32, "第 1 层。信号。", size: 7pt, anchor: "left")
  txt(u, 6, 62, "第 2 层。接地。", size: 7pt, anchor: "left")
  txt(u, 6, 86, "第 3 层：电源。", size: 7pt, anchor: "left")
  txt(u, 6, 122, "第 4 层。信号。", size: 7pt, anchor: "left")
  // 板边盒（两块蓝色框，中间过孔）
  rect(u, 114, 26, 404, 108, fill: white, stroke: 1.0pt + blue)
  rect(u, 426, 26, 498, 108, fill: white, stroke: 1.0pt + blue)
  // GND / Power 层条
  rect(u, 114, 60, 404, 70, fill: rgb("#b8b8b8"), stroke: none)
  rect(u, 114, 76, 404, 86, fill: rgb("#b8b8b8"), stroke: none)
  rect(u, 426, 60, 498, 70, fill: rgb("#b8b8b8"), stroke: none)
  rect(u, 426, 76, 498, 86, fill: rgb("#b8b8b8"), stroke: none)
  // 顶层走线（灰色条）
  rect(u, 114, 26, 310, 40, fill: rgb("#b8b8b8"), stroke: none)
  // 底层走线（灰色条）
  rect(u, 380, 98, 470, 112, fill: rgb("#b8b8b8"), stroke: none)
  // 过孔
  ln(u, (408, 10), (408, 120), stroke: 1.4pt + ink)
  ln(u, (418, 10), (418, 120), stroke: 1.4pt + ink)
  txt(u, 404, 8, "经由", size: 7pt, anchor: "right")
  txt(u, 486, 20, "PCB", size: 7pt)
  arr(u, (458, 24), (462, 26), col: ink, t: 0.5pt, scale: 0.3)
  // 前向/回流电流箭头与标注
  txt(u, 196, 18, "正向电流", size: 7pt)
  arr(u, (150, 36), (190, 36), t: 0.8pt, scale: 0.35)
  txt(u, 132, 52, "返回电流", size: 7pt)
  arr(u, (270, 52), (240, 52), t: 0.8pt, scale: 0.35)
  // 层间小箭头
  for i in range(0, 3) {
    arr(u, (356 - i * 8, 64), (356 - i * 8, 82), col: ink, t: 0.6pt, scale: 0.25)
    arr(u, (438 + i * 8, 64), (438 + i * 8, 82), col: ink, t: 0.6pt, scale: 0.25)
  }
  arr(u, (388, 64), (396, 64), col: ink, t: 0.6pt, scale: 0.25)
  txt(u, 352, 96, "返回电流", size: 7pt, anchor: "right")
  arr(u, (346, 74), (310, 74), t: 0.8pt, scale: 0.35)
  txt(u, 430, 124, "正向电流", size: 7pt)
  arr(u, (376, 104), (330, 104), t: 0.8pt, scale: 0.35)
})
